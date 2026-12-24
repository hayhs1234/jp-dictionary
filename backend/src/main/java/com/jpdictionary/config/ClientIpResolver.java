package com.jpdictionary.config;

import jakarta.servlet.http.HttpServletRequest;

import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.List;

final class ClientIpResolver {

    static final List<String> DEFAULT_TRUSTED_PROXIES = List.of(
            "127.0.0.1/32",
            "::1/128",
            "10.0.0.0/8",
            "172.16.0.0/12",
            "192.168.0.0/16"
    );

    private static final String UNKNOWN_IP = "unknown";
    private static final String HEADER_REAL_IP = "X-Real-IP";
    private static final String HEADER_FORWARDED_FOR = "X-Forwarded-For";
    private static final int IPV4_BYTE_LENGTH = 4;
    private static final int IPV6_BYTE_LENGTH = 16;
    private static final int IPV6_HEXTET_COUNT = 8;

    private final boolean trustForwardedHeaders;
    private final List<CidrRange> trustedProxyRanges;

    ClientIpResolver(boolean trustForwardedHeaders, List<String> trustedProxies) {
        this.trustForwardedHeaders = trustForwardedHeaders;
        this.trustedProxyRanges = parseTrustedProxies(trustedProxies);
    }

    String resolveClientIp(HttpServletRequest request) {
        byte[] remoteBytes = parseLiteralIp(request.getRemoteAddr());
        if (remoteBytes == null) {
            return UNKNOWN_IP;
        }
        if (!trustForwardedHeaders || !isTrustedProxy(remoteBytes)) {
            return formatKey(remoteBytes);
        }

        byte[] realIpBytes = parseLiteralIp(extractLastHeader(request, HEADER_REAL_IP));
        if (realIpBytes != null) {
            return formatKey(realIpBytes);
        }

        byte[] forwardedBytes = resolveFromForwardedFor(request);
        if (forwardedBytes != null) {
            return formatKey(forwardedBytes);
        }
        return formatKey(remoteBytes);
    }

    private byte[] resolveFromForwardedFor(HttpServletRequest request) {
        String lastHeader = extractLastHeader(request, HEADER_FORWARDED_FOR);
        if (lastHeader == null) {
            return null;
        }
        String[] tokens = lastHeader.split(",", -1);
        for (int i = tokens.length - 1; i >= 0; i--) {
            byte[] candidate = parseLiteralIp(tokens[i]);
            if (candidate == null) {
                return null;
            }
            if (!isTrustedProxy(candidate)) {
                return candidate;
            }
        }
        return null;
    }

    private String extractLastHeader(HttpServletRequest request, String headerName) {
        Enumeration<String> headers = request.getHeaders(headerName);
        if (headers == null) {
            return null;
        }
        String last = null;
        while (headers.hasMoreElements()) {
            last = headers.nextElement();
        }
        return last;
    }

    private boolean isTrustedProxy(byte[] addressBytes) {
        for (CidrRange range : trustedProxyRanges) {
            if (range.matches(addressBytes)) {
                return true;
            }
        }
        return false;
    }

    private static List<CidrRange> parseTrustedProxies(List<String> trustedProxies) {
        if (trustedProxies == null) {
            return List.of();
        }
        List<CidrRange> ranges = new ArrayList<>(trustedProxies.size());
        for (String raw : trustedProxies) {
            ranges.add(CidrRange.parse(raw));
        }
        return List.copyOf(ranges);
    }

    private static byte[] parseLiteralIp(String raw) {
        if (raw == null) {
            return null;
        }
        String trimmed = raw.trim();
        if (trimmed.isEmpty() || trimmed.indexOf('%') >= 0) {
            return null;
        }
        if (trimmed.indexOf(':') >= 0) {
            byte[] ipv6 = parseIpv6Bytes(trimmed);
            return ipv6 != null ? unwrapIpv4Mapped(ipv6) : null;
        }
        return parseIpv4Bytes(trimmed);
    }

    private static byte[] parseIpv4Bytes(String input) {
        String[] parts = input.split("\\.", -1);
        if (parts.length != IPV4_BYTE_LENGTH) {
            return null;
        }
        byte[] result = new byte[IPV4_BYTE_LENGTH];
        for (int i = 0; i < IPV4_BYTE_LENGTH; i++) {
            Integer octet = parseDecimalInRange(parts[i], 255, true);
            if (octet == null) {
                return null;
            }
            result[i] = octet.byteValue();
        }
        return result;
    }

    private static byte[] parseIpv6Bytes(String input) {
        String[] halves = input.split("::", -1);
        if (halves.length > 2) {
            return null;
        }
        List<Integer> left = parseIpv6SegmentList(halves[0], halves.length == 1);
        if (left == null) {
            return null;
        }
        if (halves.length == 1) {
            return left.size() == IPV6_HEXTET_COUNT ? toIpv6Bytes(left) : null;
        }
        List<Integer> right = parseIpv6SegmentList(halves[1], true);
        if (right == null || left.size() + right.size() >= IPV6_HEXTET_COUNT) {
            return null;
        }
        return mergeCompressedIpv6(left, right);
    }

    private static List<Integer> parseIpv6SegmentList(String segment, boolean allowIpv4Tail) {
        List<Integer> hextets = new ArrayList<>();
        if (segment.isEmpty()) {
            return hextets;
        }
        String[] parts = segment.split(":", -1);
        for (int i = 0; i < parts.length; i++) {
            String part = parts[i];
            if (allowIpv4Tail && i == parts.length - 1 && part.indexOf('.') >= 0) {
                if (!appendEmbeddedIpv4(hextets, part)) {
                    return null;
                }
                continue;
            }
            Integer hextet = parseHexHextet(part);
            if (hextet == null) {
                return null;
            }
            hextets.add(hextet);
        }
        return hextets;
    }

    private static boolean appendEmbeddedIpv4(List<Integer> hextets, String ipv4Part) {
        byte[] ipv4 = parseIpv4Bytes(ipv4Part);
        if (ipv4 == null) {
            return false;
        }
        hextets.add(((ipv4[0] & 0xFF) << 8) | (ipv4[1] & 0xFF));
        hextets.add(((ipv4[2] & 0xFF) << 8) | (ipv4[3] & 0xFF));
        return true;
    }

    private static byte[] mergeCompressedIpv6(List<Integer> left, List<Integer> right) {
        List<Integer> full = new ArrayList<>(IPV6_HEXTET_COUNT);
        full.addAll(left);
        int missing = IPV6_HEXTET_COUNT - left.size() - right.size();
        for (int i = 0; i < missing; i++) {
            full.add(0);
        }
        full.addAll(right);
        return toIpv6Bytes(full);
    }

    private static byte[] toIpv6Bytes(List<Integer> hextets) {
        byte[] result = new byte[IPV6_BYTE_LENGTH];
        for (int i = 0; i < IPV6_HEXTET_COUNT; i++) {
            int val = hextets.get(i);
            result[i * 2] = (byte) ((val >>> 8) & 0xFF);
            result[i * 2 + 1] = (byte) (val & 0xFF);
        }
        return result;
    }

    private static byte[] unwrapIpv4Mapped(byte[] ipv6) {
        for (int i = 0; i < 10; i++) {
            if (ipv6[i] != 0) {
                return ipv6;
            }
        }
        if (ipv6[10] != (byte) 0xFF || ipv6[11] != (byte) 0xFF) {
            return ipv6;
        }
        return Arrays.copyOfRange(ipv6, 12, IPV6_BYTE_LENGTH);
    }

    private static Integer parseDecimalInRange(String token, int max, boolean rejectLeadingZero) {
        if (token.isEmpty() || token.length() > 3) {
            return null;
        }
        if (rejectLeadingZero && token.length() > 1 && token.charAt(0) == '0') {
            return null;
        }
        int value = 0;
        for (int i = 0; i < token.length(); i++) {
            char ch = token.charAt(i);
            if (ch < '0' || ch > '9') {
                return null;
            }
            value = value * 10 + (ch - '0');
        }
        return value <= max ? value : null;
    }

    private static Integer parseHexHextet(String token) {
        if (token.isEmpty() || token.length() > 4) {
            return null;
        }
        int value = 0;
        for (int i = 0; i < token.length(); i++) {
            int digit = Character.digit(token.charAt(i), 16);
            if (digit < 0) {
                return null;
            }
            value = (value << 4) | digit;
        }
        return value;
    }

    private static String formatKey(byte[] addressBytes) {
        if (addressBytes.length == IPV4_BYTE_LENGTH) {
            try {
                return InetAddress.getByAddress(addressBytes).getHostAddress();
            } catch (UnknownHostException ex) {
                return UNKNOWN_IP;
            }
        }
        return formatIpv6Prefix64(addressBytes);
    }

    private static String formatIpv6Prefix64(byte[] ipv6Bytes) {
        int[] hextets = new int[IPV6_HEXTET_COUNT];
        for (int i = 0; i < 4; i++) {
            hextets[i] = ((ipv6Bytes[i * 2] & 0xFF) << 8) | (ipv6Bytes[i * 2 + 1] & 0xFF);
        }
        int[] bestRun = findLongestZeroRun(hextets);
        return buildCompressedIpv6(hextets, bestRun[0], bestRun[1]) + "/64";
    }

    private static int[] findLongestZeroRun(int[] hextets) {
        int bestStart = -1;
        int bestLen = 0;
        int curStart = -1;
        for (int i = 0; i < hextets.length; i++) {
            if (hextets[i] == 0) {
                curStart = curStart < 0 ? i : curStart;
                int curLen = i - curStart + 1;
                if (curLen > bestLen) {
                    bestStart = curStart;
                    bestLen = curLen;
                }
            } else {
                curStart = -1;
            }
        }
        return new int[]{bestStart, bestLen};
    }

    private static String buildCompressedIpv6(int[] hextets, int bestStart, int bestLen) {
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < hextets.length) {
            if (i == bestStart && bestLen >= 2) {
                sb.append("::");
                i += bestLen;
                continue;
            }
            if (i > 0 && sb.charAt(sb.length() - 1) != ':') {
                sb.append(':');
            }
            sb.append(Integer.toHexString(hextets[i]));
            i++;
        }
        return sb.toString();
    }

    private record CidrRange(byte[] network, int prefixLength) {

        static CidrRange parse(String raw) {
            if (raw == null || raw.isBlank()) {
                throw new IllegalStateException("Trusted proxy CIDR entry must not be null or blank.");
            }
            String trimmed = raw.trim();
            String[] parts = trimmed.split("/", -1);
            if (parts.length > 2) {
                throw new IllegalStateException("Invalid trusted proxy CIDR entry: '" + raw + "'.");
            }
            byte[] ipBytes = parseLiteralIp(parts[0]);
            if (ipBytes == null) {
                throw new IllegalStateException("Invalid trusted proxy IP address: '" + raw + "'.");
            }
            int maxPrefix = ipBytes.length * 8;
            int prefix = parts.length == 2 ? parsePrefix(parts[1], maxPrefix, raw) : maxPrefix;
            return new CidrRange(ipBytes, prefix);
        }

        private static int parsePrefix(String token, int maxPrefix, String raw) {
            Integer prefix = parseDecimalInRange(token, maxPrefix, false);
            if (prefix == null) {
                throw new IllegalStateException("Invalid trusted proxy CIDR prefix: '" + raw + "'.");
            }
            return prefix;
        }

        boolean matches(byte[] addressBytes) {
            if (addressBytes.length != network.length) {
                return false;
            }
            int fullBytes = prefixLength / 8;
            for (int i = 0; i < fullBytes; i++) {
                if (addressBytes[i] != network[i]) {
                    return false;
                }
            }
            int remainingBits = prefixLength % 8;
            if (remainingBits == 0) {
                return true;
            }
            int mask = (0xFF << (8 - remainingBits)) & 0xFF;
            return (addressBytes[fullBytes] & mask) == (network[fullBytes] & mask);
        }
    }
}

