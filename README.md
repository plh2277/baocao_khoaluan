# Mẫu Báo cáo Khóa luận Tốt nghiệp (LaTeX)

Mẫu báo cáo Khóa luận / Đồ án tốt nghiệp bằng **LaTeX (XeLaTeX + Biber)** cho **Khoa Điện tử – Viễn thông, Trường Đại học Khoa học Tự nhiên – ĐHQG TP.HCM**, được căn chỉnh theo *Hướng dẫn về khóa luận tốt nghiệp và đồ án tốt nghiệp (cập nhật 8/2023)*.

Bản PDF biên dịch mẫu có thể xem trực tiếp tại [`main.pdf`](main.pdf).

---

## Quy chuẩn định dạng đã cấu hình

| Hạng mục | Cấu hình hiện tại |
|---|---|
| Khổ giấy & in ấn | A4 (`210 × 297 mm`), hỗ trợ in hai mặt (`twoside, openany`) |
| Căn lề | Trên `2 cm`, dưới `2 cm`, ngoài/phải `2 cm`, gáy/trái `2.5 cm` |
| Font & cỡ chữ | **Times New Roman**, thân văn bản **`13 pt`** (tự fallback sang `Liberation Serif` / `TeX Gyre Termes` nếu hệ thống thiếu font) |
| Giãn dòng | Tương đương Word `1.5` (`\setSpacing{1.45}`, khoảng cách đường cơ sở ≈ `22.5 pt`) |
| Đánh số trang | Góc dưới bên phải ở mọi trang có đánh số; bìa & trang xác nhận không đánh số; phần đầu dùng La Mã thường (`i, ii, ...`), nội dung chính từ Chương 1 dùng Ả Rập (`1, 2, ...`) |
| Hệ thống tiêu đề | Đánh số Ả Rập phân cấp thống nhất: `CHƯƠNG 1.` → `1.1` → `1.1.1` → `1.1.1.1` |
| Trang bìa & mẫu biểu | Khung viền 1 nét, căn trái từ `TÊN ĐỀ TÀI` trở xuống ở cả bìa ngoài và bìa trong; đủ Trang xác nhận chỉnh sửa và Trang cam kết tính trung thực đúng nguyên văn mẫu |
| Tài liệu tham khảo | `biblatex` + `biber` chuẩn **IEEE** (`[1]`, `[2]`, ... theo thứ tự xuất hiện), **in đậm** tên bài báo (trong ngoặc kép) và tên sách, *in nghiêng* tên tạp chí/hội nghị |
| Cấu trúc báo cáo | Đủ **15 đề mục** từ Trang bìa ngoài → Phụ lục |

---

## Cấu trúc thư mục dự án

```text
.
├── main.tex                              # Tệp chính: cấu hình gói, thông tin đề tài và lắp ghép 15 đề mục
├── caltech_thesis.cls                    # Lớp định dạng chuẩn KLTN (khổ giấy, font, bìa, mục lục, IEEE)
├── example.bib                           # Cơ sở dữ liệu tài liệu tham khảo (BibLaTeX)
├── main.pdf                              # Bản PDF mẫu đã biên dịch
├── frontmatter/                          # Các mục đầu báo cáo (thuần chữ)
│   ├── loi_cam_on.tex                    # (4) Lời cảm ơn
│   ├── tom_tat.tex                       # (6a) Tóm tắt (tiếng Việt)
│   ├── abstract.tex                      # (6b) Abstract (tiếng Anh)
│   └── chu_viet_tat.tex                  # (8) Danh sách chữ viết tắt
├── chapters/                             # Nội dung các chương chính
│   ├── chuong1_gioi_thieu.tex            # (11) Chương 1: Giới thiệu đề tài (chỉ có chữ, 3–5 trang)
│   ├── chuong2_co_so_ly_thuyet/          # (12a) Chương 2: Cơ sở lý thuyết (10–15 trang)
│   │   ├── chuong2_co_so_ly_thuyet.tex
│   │   ├── images/so_do_khoi.tex
│   │   └── data/
│   ├── chuong3_phuong_phap/              # (12b) Chương 3: Phương pháp & thiết kế hệ thống (10–15 trang)
│   │   ├── chuong3_phuong_phap.tex
│   │   ├── images/
│   │   └── data/
│   ├── chuong4_ket_qua/                  # (12c) Chương 4: Kết quả và thảo luận
│   │   ├── chuong4_ket_qua.tex
│   │   ├── images/
│   │   └── data/bang_tham_so.tex
│   └── chuong5_ket_luan.tex              # (13) Chương 5: Kết luận & hướng phát triển (1–2 trang)
└── appendix/                             # (15) Phụ lục (nếu có)
    ├── phu_luc.tex
    ├── images/
    └── data/
```

---

## Yêu cầu & cách biên dịch

### Yêu cầu môi trường
- **TeX Live** (khuyên dùng TeX Live 2022 trở lên trên Windows / WSL / Linux) hoặc **MiKTeX** đầy đủ gói: `memoir`, `fontspec`, `polyglossia`, `newtx`, `biblatex`, `biblatex-ieee`, `biber`, `tikz`, `import`, `booktabs`, `hyperref`.
- Font **Times New Roman** đã cài trên hệ thống (nếu chạy trên WSL/Linux chưa cài MS Core Fonts, mẫu tự chuyển sang `Liberation Serif` hoặc `TeX Gyre Termes`).

### Biên dịch bằng `latexmk` (khuyên dùng)
```bash
latexmk -xelatex -interaction=nonstopmode main.tex
```

### Hoặc biên dịch thủ công từng bước
```bash
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

> **Lưu ý:** Cần chạy đủ `biber main` (hoặc dùng `latexmk -xelatex`) để phần **Tài liệu tham khảo** và các trích dẫn `[1]`, `[2]` được tạo chính xác trong PDF.

---

## Hướng dẫn tùy biến nhanh

1. **Điền thông tin khóa luận:** Sửa trực tiếp các lệnh ở đầu [`main.tex`](main.tex) (`\title`, `\englishtitle`, `\author`, `\studentid`, `\major`, `\advisor`, `\thesisyear`, thông tin Hội đồng). Thông tin sẽ tự đồng bộ qua Bìa ngoài, Bìa trong, Trang xác nhận chỉnh sửa, Trang cam kết và Abstract.
2. **Đề tài 2 sinh viên / 2 GVHD:** Bỏ dấu `%` ở `\secondauthor`, `\secondstudentid`, `\coadvisor` trong `main.tex`.
3. **Chương trình đề án:** Để trống `\major{}` để tự ẩn dòng `CHUYÊN NGÀNH:` theo quy định.
4. **Đồ án / Seminar tốt nghiệp:** Đổi `\thesistype{ĐỒ ÁN TỐT NGHIỆP CỬ NHÂN}` và `\thesistypelower{đồ án tốt nghiệp}` trong `main.tex`.
5. **Nộp bản trước khi bảo vệ:** Thêm dấu `%` trước dòng `\makeconfirmationpage` trong `main.tex` để ẩn Trang xác nhận chỉnh sửa (chỉ bật lại khi nộp bản hoàn chỉnh sau bảo vệ).
6. **Cố định lề trái 2.5 cm ở mọi trang (không đối xứng in 2 mặt):** Đổi `twoside` thành `oneside` tại dòng 8 của [`caltech_thesis.cls`](caltech_thesis.cls).
7. **Chèn hình ảnh & dữ liệu theo từng chương:** Các chương trong thư mục con (`chapters/chuong2_...`, `chuong3_...`, `chuong4_...`, `appendix/`) được nạp bằng `\subimport`, nên bên trong chương chỉ cần gọi đường dẫn cục bộ:
   ```latex
   \includegraphics[width=0.8\textwidth]{images/ten_hinh.png}
   \input{data/ten_bang}
   ```
8. **Thêm tài liệu tham khảo:** Thêm mục BibTeX vào [`example.bib`](example.bib) và trích dẫn trong nội dung bằng `\cite{key}`.
