# HCMUT CO2036 - Digital Signal Processing: Lab 6 (Scilab)

**Sinh viên:** Dương Quốc Anh — **MSSV:** 2410053  
**Môn học:** Xử lý tín hiệu số (CO2036) — Trường Đại học Bách Khoa, ĐHQG TP.HCM  
**Chủ đề:** Phân tích Tín hiệu và Hệ thống trong Miền Tần số (Frequency Analysis of Signals & LTI Systems)

## Cấu trúc thư mục

- `scilab/` — Mã nguồn Scilab 2026.1.0 cho toàn bộ phần mô phỏng, vẽ phổ và kiểm chứng số học:
  - `ex3_spectrums.sce` — Bài 3: Phổ biên độ và phổ pha của $x_1(n) = 0.1^n u(n)$ và $x_2(n) = \sum_{k=0}^{3}\delta(n-k)$
  - `ex4_lti_system.sce` — Bài 4: Đáp ứng tần số $H(\omega)$ của hệ thống LTI $y(n)+0.1y(n-1)+0.2y(n-2)=x(n)$
  - `ex5_lti_output.sce` — Bài 5: Tìm ngõ ra $y(n)$ bằng biến đổi Fourier và vẽ phổ $X(\omega), H(\omega), Y(\omega)$
  - `add_4_1_rectified.sce` — Bài tập bổ sung 4.1: Tín hiệu sin chỉnh lưu toàn kỳ, phổ mật độ công suất & kiểm chứng Parseval
  - `add_4_2_ctft.sce` — Bài tập bổ sung 4.2: Phổ biên độ & phổ pha CTFT của $Ae^{-at}u(t)$ và $Ae^{-a|t|}$
  - `add_4_3_triangle.sce` — Bài tập bổ sung 4.3: Xung tam giác và kiểm chứng $c_k = \frac{1}{T_p}X_a(k/T_p)$
  - `add_4_4_periodic_dt.sce` — Bài tập bổ sung 4.4: Tín hiệu rời rạc tuần hoàn $N=6$, DTFS và kiểm chứng Parseval
  - `add_4_5_power_spectrum.sce` — Bài tập bổ sung 4.5: Phổ mật độ công suất $|c_k|^2$ và công suất tín hiệu
  - `add_4_9_dtft_plots.sce` — Bài tập bổ sung 4.9: Kiểm chứng 8 câu DTFT (a)–(h) và vẽ phổ cho (a), (f), (g)
  - `add_4_10_4_11_idft.sce` — Bài tập bổ sung 4.10 & 4.11: Kiểm chứng IDTFT Hình P4.10 và biểu diễn tín hiệu phức $y(n)$
  - `run_all.sce` — Kịch bản chạy toàn bộ các bài mô phỏng và xuất tất cả đồ thị
- `figures/` — Toàn bộ 15 đồ thị PNG xuất trực tiếp từ Scilab
- `HK261_Report_L01_Lab6_2410053.tex` — Mã nguồn LaTeX của báo cáo theo mẫu CO2036 (HK261 - L01)
- `HK261_Report_L01_Lab6_2410053.pdf` — Báo cáo hoàn chỉnh dạng PDF

## Hướng dẫn chạy trên Scilab

Mở terminal tại thư mục gốc của repository và chạy:

```powershell
WScilex-cli.exe -nb -f scilab\run_all.sce
```

Hoặc mở trực tiếp từng tệp `.sce` trong thư mục `scilab/` bằng **Scilab** (phiên bản 2026.1.0) và nhấn **Execute**.
