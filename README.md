# Thực hiện thủ tục xuất nhập khẩu tại chỗ đúng quy định thuế và hải quan

> **Nhóm chuyên môn:** Xuất Nhập Khẩu, Hải quan & Logistics | **Kho độc lập:** `vbc-official/xnk-onspot-import-export` | **Giấy phép:** MIT

Hướng dẫn quy trình khai báo hải quan, phát hành hóa đơn và áp dụng thuế suất GTGT 0% cho giao dịch Xuất nhập khẩu tại chỗ (XNK tại chỗ) giữa doanh nghiệp nội địa, DNCX và thương nhân nước ngoài.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thực hiện thủ tục xuất nhập khẩu tại chỗ đúng quy định thuế và hải quan** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi doanh nghiệp Việt Nam bán hàng cho thương nhân nước ngoài nhưng được chỉ định giao hàng trực tiếp cho một doanh nghiệp khác tại Việt Nam (thường là DNCX hoặc đối tác gia công).
- Khi doanh nghiệp nội địa mua hàng từ thương nhân nước ngoài nhưng nhận hàng từ một nhà sản xuất tại Việt Nam.
- Khi cần phân biệt giao dịch XNK tại chỗ hợp lệ với giao dịch nội địa thông thường để tránh bị truy thu thuế GTGT 10%.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `xnk-onspot-import-export` để thực hiện: Thực hiện thủ tục xuất nhập khẩu tại chỗ đúng quy định thuế và hải quan."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thực hiện thủ tục xuất nhập khẩu tại chỗ đúng quy định thuế và hải quan."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thực hiện thủ tục xuất nhập khẩu tại chỗ đúng quy định thuế và hải quan."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Điều 35 Nghị định 08/2015/NĐ-CP và Điều 86 Thông tư 38/2015/TT-BTC (sửa đổi bởi Thông tư 39/2018/TT-BTC) về thủ tục hải quan đối với hàng hóa XNK tại chỗ.
- Luật Thuế GTGT và Thông tư 219/2013/TT-BTC về điều kiện áp dụng thuế suất GTGT 0% cho hàng hóa xuất khẩu tại chỗ.
- Các quy định cập nhật của Chính phủ và Tổng cục Hải quan về điều kiện thương nhân nước ngoài không có hiện diện tại Việt Nam.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Cấu trúc 3 bên tham gia** | Bên xuất khẩu tại chỗ (VN), Bên nhập khẩu tại chỗ (VN/DNCX), và Thương nhân nước ngoài chỉ định giao nhận. |
| **Kiểm tra hiện diện thương mại** | Xác minh thương nhân nước ngoài có văn phòng đại diện, chi nhánh hay hiện diện tại Việt Nam hay không. |
| **Hợp đồng mua bán / gia công** | Hợp đồng xuất khẩu có điều khoản chỉ định giao hàng tại Việt Nam và Hợp đồng nhập khẩu tương ứng. |
| **Hình thức thanh toán** | Chứng từ thanh toán qua ngân hàng bằng ngoại tệ tự do chuyển đổi hoặc theo quy định ngoại hối. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Cấu trúc 3 bên tham gia": "<Bên xuất khẩu tại chỗ (VN), Bên nhập khẩu tại ch>",
  "Kiểm tra hiện diện thương mại": "<Xác minh thương nhân nước ngoài có văn phòng đại>",
  "Hợp đồng mua bán / gia công": "<Hợp đồng xuất khẩu có điều khoản chỉ định giao h>",
  "Hình thức thanh toán": "<Chứng từ thanh toán qua ngân hàng bằng ngoại tệ >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra tính hợp pháp của mô hình XNK tại chỗ
  - Xác định giao dịch thuộc trường hợp nào tại Điều 35 Nghị định 08/2015/NĐ-CP (hàng gia công; hàng mua bán giữa DN nội địa với DNCX; hàng mua bán giữa DN VN với thương nhân nước ngoài không có hiện diện tại VN).
  - Nếu thương nhân nước ngoài có hiện diện tại VN (không thuộc trường hợp DNCX/khu phi thuế quan), cảnh báo rủi ro không được làm XNK tại chỗ.

### Bước 2: Thực hiện mở Tờ khai xuất khẩu tại chỗ trước
  - Bên xuất khẩu khai tờ khai xuất khẩu tại chỗ (mã loại hình B11, E52, E62...) và ghi rõ tên DN nhập khẩu tại chỗ, số hợp đồng chỉ định giao hàng.
  - Hoàn tất thông quan tờ khai xuất khẩu tại chỗ trước khi giao hàng (hoặc theo đúng trình tự quy định).

### Bước 3: Thực hiện mở Tờ khai nhập khẩu tại chỗ trong thời hạn 15 ngày
  - Bên nhập khẩu tại chỗ mở tờ khai nhập khẩu (A11, A12, E21, E31, A42...) trong vòng tối đa 15 ngày làm việc kể từ ngày thông quan tờ khai xuất khẩu.
  - Khai báo đúng số tờ khai xuất khẩu đối ứng vào hệ thống VNACCS.

### Bước 4: Phát hành Hóa đơn và hoàn tất điều kiện hoàn thuế GTGT 0%
  - Lập hóa đơn thương mại (Commercial Invoice) hoặc Hóa đơn GTGT điện tử theo đúng quy định thuế hiện hành (chú ý phân biệt quy định giữa xuất khẩu thông thường và bán vào khu phi thuế quan/DNCX).
  - Thu thập đủ bộ chứng từ thanh toán không dùng tiền mặt qua ngân hàng để chứng minh đủ điều kiện thuế suất 0%.

### Bước 5: Xác nhận hoàn tất giao nhận và lưu hồ sơ
  - Lưu giữ Biên bản giao nhận hàng hóa có ký xác nhận của 2 bên tại Việt Nam, Tờ khai xuất - nhập đã thông quan và chứng từ thanh toán.
  - Đối chiếu định kỳ với kế toán thuế để đảm bảo kê khai đúng doanh thu xuất khẩu và hồ sơ hoàn thuế GTGT.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thời hạn vàng: Bên nhập khẩu tại chỗ PHẢI đăng ký tờ khai nhập khẩu trong vòng 15 ngày làm việc kể từ ngày thông quan tờ khai xuất khẩu tại chỗ.
- Bên xuất khẩu tại chỗ chỉ được đưa hàng vào giao sau khi hoàn tất thủ tục hải quan theo quy định.
- Để hưởng VAT 0%, bắt buộc phải có đủ 4 yếu tố: Hợp đồng, Tờ khai hải quan đã thông quan, Chứng từ thanh toán qua ngân hàng, Hóa đơn hợp lệ.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Giao hàng trước rồi mới mở tờ khai xuất - nhập tại chỗ, hoặc bên nhập khẩu quên mở tờ khai quá hạn 15 ngày làm việc dẫn đến bị xử phạt và hủy tờ khai xuất.
- [!] Thương nhân nước ngoài có chi nhánh/công ty con hoặc hiện diện tại Việt Nam nhưng vẫn khai XNK tại chỗ theo điểm c Khoản 1 Điều 35, dẫn đến rủi ro bị bác tờ khai và truy thu thuế GTGT 10%.
- [!] Thanh toán bù trừ hoặc thanh toán bằng tiền mặt/tài khoản cá nhân làm mất quyền khấu trừ, hoàn thuế GTGT đầu vào.

### Checklist đầu ra bắt buộc
- [ ] Sơ đồ luồng hàng, luồng tiền và luồng chứng từ 3 bên cho giao dịch XNK tại chỗ.
- [ ] Checklist kiểm tra điều kiện thương nhân nước ngoài và hiện diện tại Việt Nam.
- [ ] Trình tự phối hợp thời gian (15 ngày) giữa Bên xuất và Bên nhập.
- [ ] Danh mục chứng từ bảo vệ thuế suất GTGT 0% khi quyết toán thuế.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/xnk-onspot-import-export.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\xnk-onspot-import-export` (Windows) hoặc `~/.gemini/config/plugins/xnk-onspot-import-export` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/xnk-onspot-import-export/` vào `.agents/skills/xnk-onspot-import-export` hoặc `.claude/skills/xnk-onspot-import-export`.

### Cấu trúc tệp trong Repository
```text
xnk-onspot-import-export/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/xnk-onspot-import-export/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
