package com.jpdictionary.jlpt.enums;

import java.util.Arrays;
import java.util.Locale;

public enum JlptLevel {
    N5("N5", "JLPT N5 • Nhập môn",
            "Nền tảng tiếng Nhật sơ cấp: giao tiếp hằng ngày, ~100 chữ Hán và mẫu câu cơ bản.", 1),
    N4("N4", "JLPT N4 • Sơ cấp", "Mở rộng từ vựng đời sống, thể bị động, sai khiến và đọc hiểu đoạn văn ngắn.", 2),
    N3("N3", "JLPT N3 • Trung cấp", "Cầu nối giao tiếp tự nhiên, ngữ pháp văn viết và đọc hiểu báo chí đơn giản.", 3),
    N2("N2", "JLPT N2 • Trung - Cao cấp", "Tiếng Nhật công sở, tin tức thời sự và cấu trúc diễn đạt nâng cao.", 4),
    N1("N1", "JLPT N1 • Cao cấp", "Làm chủ sắc thái ngôn ngữ học thuật, văn học và thương mại chuyên sâu.", 5);

    private final String code;
    private final String title;
    private final String description;
    private final int displayOrder;

    JlptLevel(String code, String title, String description, int displayOrder) {
        this.code = code;
        this.title = title;
        this.description = description;
        this.displayOrder = displayOrder;
    }

    public String getCode() {
        return code;
    }

    public String getTitle() {
        return title;
    }

    public String getDescription() {
        return description;
    }

    public int getDisplayOrder() {
        return displayOrder;
    }

    public static JlptLevel fromCode(String raw) {
        if (raw == null) {
            return null;
        }
        String normalized = raw.trim().toUpperCase(Locale.ROOT);
        return Arrays.stream(values())
                .filter(level -> level.code.equals(normalized))
                .findFirst()
                .orElse(null);
    }
}
