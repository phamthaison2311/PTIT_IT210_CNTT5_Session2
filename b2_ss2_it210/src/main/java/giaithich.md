Phân tích lỗi trang report.jsp
Lỗi Race Condition (<%! %>): Khai báo biến toàn cục trong Servlet khiến dữ liệu bị sai lệch khi nhiều người truy cập cùng lúc (không an toàn đa luồng).

Lỗi bảo mật Comment (``): Sử dụng chú thích HTML làm lộ logic nghiệp vụ khi người dùng "View Source"; cần thay bằng chú thích JSP <%-- --%>.

Lỗ hổng XSS (<%= %>): In trực tiếp dữ liệu người dùng mà không qua kiểm soát, tạo điều kiện cho kẻ xấu chèn mã độc thực thi trên trình duyệt.

Lỗi cú pháp (Dấu ;): Đặt dấu chấm phẩy trong thẻ Expression <%= %> gây lỗi biên dịch nghiêm trọng, khiến trang không thể hiển thị.

Vi phạm thiết kế (Fat View): Chèn quá nhiều logic Java (if-else) vào trang hiển thị, làm code lộn xộn, khó bảo trì và vi phạm mô hình MVC.
