package com.jpdictionary.config;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.mock.web.MockHttpServletRequest;

import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class ClientIpResolverTest {

    @Test
    @DisplayName("Should ignore forwarded headers when trustForwardedHeaders is false")
    void ignoresForwardedHeadersWhenDisabled() {
        ClientIpResolver resolver = new ClientIpResolver(false, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("172.18.0.5");
        request.addHeader("X-Real-IP", "203.0.113.10");
        request.addHeader("X-Forwarded-For", "198.51.100.7");

        assertEquals("172.18.0.5", resolver.resolveClientIp(request));
    }

    @Test
    @DisplayName("Should ignore forwarded headers when remoteAddr is not in trustedProxies")
    void ignoresForwardedHeadersFromUntrustedRemoteAddr() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("198.51.100.5");
        request.addHeader("X-Real-IP", "203.0.113.10");
        request.addHeader("X-Forwarded-For", "1.2.3.4, 203.0.113.10");

        assertEquals("198.51.100.5", resolver.resolveClientIp(request));
    }

    @Test
    @DisplayName("Should prioritize X-Real-IP over X-Forwarded-For for trusted proxy")
    void prioritizesRealIpOverForwardedFor() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("172.18.0.5");
        request.addHeader("X-Real-IP", " 203.0.113.10 ");
        request.addHeader("X-Forwarded-For", "1.2.3.4, 198.51.100.99");

        assertEquals("203.0.113.10", resolver.resolveClientIp(request));
    }

    @Test
    @DisplayName("Should use last X-Real-IP header when multiple X-Real-IP headers are sent")
    void usesLastRealIpHeader() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("172.18.0.5");
        request.addHeader("X-Real-IP", "1.2.3.4");
        request.addHeader("X-Real-IP", "203.0.113.10");

        assertEquals("203.0.113.10", resolver.resolveClientIp(request));
    }

    @Test
    @DisplayName("Should fallback to rightmost X-Forwarded-For when X-Real-IP is missing or invalid")
    void fallsBackToForwardedForWhenRealIpMissingOrInvalid() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);

        MockHttpServletRequest missingRealIp = new MockHttpServletRequest();
        missingRealIp.setRemoteAddr("172.18.0.5");
        missingRealIp.addHeader("X-Forwarded-For", "1.2.3.4, 198.51.100.7");
        assertEquals("198.51.100.7", resolver.resolveClientIp(missingRealIp));

        MockHttpServletRequest invalidRealIp = new MockHttpServletRequest();
        invalidRealIp.setRemoteAddr("172.18.0.5");
        invalidRealIp.addHeader("X-Real-IP", "not-an-ip");
        invalidRealIp.addHeader("X-Forwarded-For", "1.2.3.4, 198.51.100.7");
        assertEquals("198.51.100.7", resolver.resolveClientIp(invalidRealIp));

        MockHttpServletRequest hostnameRealIp = new MockHttpServletRequest();
        hostnameRealIp.setRemoteAddr("172.18.0.5");
        hostnameRealIp.addHeader("X-Real-IP", "evil.example.com");
        hostnameRealIp.addHeader("X-Forwarded-For", "198.51.100.8");
        assertEquals("198.51.100.8", resolver.resolveClientIp(hostnameRealIp));
    }

    @Test
    @DisplayName("Should skip trusted proxy hops in X-Forwarded-For walking right to left")
    void skipsTrustedProxyHopsRightToLeft() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("172.18.0.5");
        request.addHeader("X-Forwarded-For", "1.2.3.4, 198.51.100.7, 172.18.0.2");

        assertEquals("198.51.100.7", resolver.resolveClientIp(request));
    }

    @Test
    @DisplayName("Should stop immediately at invalid rightmost token in X-Forwarded-For")
    void stopsAtInvalidRightmostForwardedForToken() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);

        MockHttpServletRequest trailingGarbage = new MockHttpServletRequest();
        trailingGarbage.setRemoteAddr("172.18.0.5");
        trailingGarbage.addHeader("X-Forwarded-For", "1.2.3.4, not-an-ip");
        assertEquals("172.18.0.5", resolver.resolveClientIp(trailingGarbage));

        MockHttpServletRequest trailingEmpty = new MockHttpServletRequest();
        trailingEmpty.setRemoteAddr("172.18.0.5");
        trailingEmpty.addHeader("X-Forwarded-For", "1.2.3.4, ");
        assertEquals("172.18.0.5", resolver.resolveClientIp(trailingEmpty));

        MockHttpServletRequest leadingZero = new MockHttpServletRequest();
        leadingZero.setRemoteAddr("172.18.0.5");
        leadingZero.addHeader("X-Forwarded-For", "1.2.3.4, 203.0.113.01");
        assertEquals("172.18.0.5", resolver.resolveClientIp(leadingZero));

        MockHttpServletRequest zoneId = new MockHttpServletRequest();
        zoneId.setRemoteAddr("172.18.0.5");
        zoneId.addHeader("X-Forwarded-For", "1.2.3.4, fe80::1%eth0");
        assertEquals("172.18.0.5", resolver.resolveClientIp(zoneId));
    }

    @Test
    @DisplayName("Should inspect only the last X-Forwarded-For header line")
    void usesOnlyLastForwardedForHeaderLine() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("172.18.0.5");
        request.addHeader("X-Forwarded-For", "1.2.3.4");
        request.addHeader("X-Forwarded-For", "198.51.100.7");

        assertEquals("198.51.100.7", resolver.resolveClientIp(request));
    }

    @Test
    @DisplayName("Should fallback to remoteAddr when all X-Forwarded-For entries are trusted proxies")
    void fallsBackToRemoteAddrWhenAllHopsAreTrusted() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("172.18.0.5");
        request.addHeader("X-Forwarded-For", "10.0.0.1, 172.18.0.2");

        assertEquals("172.18.0.5", resolver.resolveClientIp(request));
    }

    @Test
    @DisplayName("Should unwrap IPv4-mapped IPv6 before trusted check and key formatting")
    void unwrapsIpv4MappedIpv6Addresses() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("::ffff:172.18.0.5");
        request.addHeader("X-Real-IP", "::ffff:203.0.113.10");

        assertEquals("203.0.113.10", resolver.resolveClientIp(request));

        MockHttpServletRequest hexMapped = new MockHttpServletRequest();
        hexMapped.setRemoteAddr("::ffff:ac12:0005");
        hexMapped.addHeader("X-Real-IP", "::ffff:cb00:710a");

        assertEquals("203.0.113.10", resolver.resolveClientIp(hexMapped));
    }

    @Test
    @DisplayName("Should normalize IPv6 addresses to canonical /64 prefix")
    void normalizesIpv6ToSlash64Prefix() {
        ClientIpResolver resolver = new ClientIpResolver(true, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);

        MockHttpServletRequest first = new MockHttpServletRequest();
        first.setRemoteAddr("172.18.0.5");
        first.addHeader("X-Real-IP", "2001:0db8:0001:0002::1");

        MockHttpServletRequest second = new MockHttpServletRequest();
        second.setRemoteAddr("172.18.0.5");
        second.addHeader("X-Real-IP", "2001:db8:1:2:aaaa:bbbb:cccc:dddd");

        MockHttpServletRequest otherSubnet = new MockHttpServletRequest();
        otherSubnet.setRemoteAddr("172.18.0.5");
        otherSubnet.addHeader("X-Real-IP", "2001:db8:1:3::1");

        MockHttpServletRequest zeroRun = new MockHttpServletRequest();
        zeroRun.setRemoteAddr("172.18.0.5");
        zeroRun.addHeader("X-Real-IP", "2001:0:0:1::5");

        assertEquals("2001:db8:1:2::/64", resolver.resolveClientIp(first));
        assertEquals(resolver.resolveClientIp(first), resolver.resolveClientIp(second));
        assertNotEquals(resolver.resolveClientIp(first), resolver.resolveClientIp(otherSubnet));
        assertEquals("2001:0:0:1::/64", resolver.resolveClientIp(zeroRun));
    }

    @Test
    @DisplayName("Should normalize IPv6 remoteAddr when disabled and return unknown for invalid remoteAddr")
    void normalizesIpv6RemoteAddrAndHandlesUnknown() {
        ClientIpResolver resolver = new ClientIpResolver(false, ClientIpResolver.DEFAULT_TRUSTED_PROXIES);

        MockHttpServletRequest ipv6 = new MockHttpServletRequest();
        ipv6.setRemoteAddr("2001:db8:abcd:0012::42");
        assertEquals("2001:db8:abcd:12::/64", resolver.resolveClientIp(ipv6));

        MockHttpServletRequest loopback = new MockHttpServletRequest();
        loopback.setRemoteAddr("::1");
        assertEquals("::/64", resolver.resolveClientIp(loopback));

        MockHttpServletRequest invalid = new MockHttpServletRequest();
        invalid.setRemoteAddr("not-an-ip");
        assertEquals("unknown", resolver.resolveClientIp(invalid));

        MockHttpServletRequest blank = new MockHttpServletRequest();
        blank.setRemoteAddr("   ");
        assertEquals("unknown", resolver.resolveClientIp(blank));
    }

    @Test
    @DisplayName("Should support single IP entries without prefix in trustedProxies")
    void supportsSingleIpTrustedProxyEntries() {
        ClientIpResolver resolver = new ClientIpResolver(true, List.of("127.0.0.1", "::1"));

        MockHttpServletRequest ipv4 = new MockHttpServletRequest();
        ipv4.setRemoteAddr("127.0.0.1");
        ipv4.addHeader("X-Real-IP", "203.0.113.10");
        assertEquals("203.0.113.10", resolver.resolveClientIp(ipv4));

        MockHttpServletRequest ipv6 = new MockHttpServletRequest();
        ipv6.setRemoteAddr("::1");
        ipv6.addHeader("X-Real-IP", "203.0.113.11");
        assertEquals("203.0.113.11", resolver.resolveClientIp(ipv6));

        MockHttpServletRequest other = new MockHttpServletRequest();
        other.setRemoteAddr("127.0.0.2");
        other.addHeader("X-Real-IP", "203.0.113.12");
        assertEquals("127.0.0.2", resolver.resolveClientIp(other));
    }

    @Test
    @DisplayName("Should fail fast on invalid trustedProxies entries")
    void failsFastOnInvalidTrustedProxies() {
        List<String> invalidEntries = Arrays.asList(
                "999.0.0.1/24",
                "10.0.0.0/33",
                "10.0.0.0/-1",
                "::1/129",
                "10.0.0.0/abc",
                "abc",
                "",
                null
        );

        for (String entry : invalidEntries) {
            assertThrows(IllegalStateException.class,
                    () -> new ClientIpResolver(false, Arrays.asList(entry)),
                    "Expected IllegalStateException for trusted proxy entry: " + entry);
        }
    }
}

