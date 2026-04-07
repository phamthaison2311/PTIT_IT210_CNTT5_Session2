Báo Cáo Phân Tích: Scope & Implicit Objects trong JSP
1. Phân tích về Request Scope vs Session Scope (Thông báo lỗi)
   Câu hỏi: Tại sao thông báo lỗi đăng nhập phải lưu vào Request Scope mà không phải Session Scope? Điều gì sẽ xảy ra nếu lưu nhầm vào Session?

Lý do chọn Request Scope: * Thông báo lỗi (errorMessage) có tính chất tạm thời. Nó chỉ có giá trị ngay sau khi hành động đăng nhập thất bại xảy ra và cần hiển thị ngay cho người dùng tại thời điểm đó.

Sử dụng Request Scope giúp giải phóng bộ nhớ ngay lập tức sau khi trang JSP được render xong.

Hậu quả nếu dùng Session Scope:

Lỗi "ám": Thông báo lỗi sẽ tồn tại vĩnh viễn trong phiên làm việc của người dùng. Nếu người dùng đăng nhập sai, sau đó họ chuyển sang trang khác rồi quay lại trang Login, thông báo lỗi vẫn nằm chình ình ở đó dù họ chưa làm gì thêm.

Trải nghiệm tệ: Người dùng sẽ cảm thấy bối rối vì thông báo "Sai mật khẩu" vẫn hiện ra ngay cả khi họ vừa mới mở lại trình duyệt để thử lại. Bạn sẽ phải viết thêm code để "xóa tay" thông báo này trong Session, làm code trở nên phức tạp vô ích.

2. Phân tích về Application Scope (Bộ đếm toàn cục)
   Câu hỏi: Tại sao totalViewCount phải lưu vào Application Scope? Nếu lưu vào Session Scope, con số này sẽ khác nhau như thế nào?

Lý do chọn Application Scope:

Đây là vùng nhớ dùng chung cho toàn bộ ứng dụng (tất cả người dùng, tất cả các phiên). Mục tiêu của đề bài là đếm tổng lượt xem của hệ thống, nên dữ liệu này phải nằm ở nơi mà mọi nhân viên đều có thể đọc và ghi vào cùng một biến duy nhất.

Sự khác biệt nếu dùng Session Scope:

Nếu dùng Session, mỗi nhân viên sẽ có một "bộ đếm riêng".

3. Phân tích về Race Condition
   Câu hỏi: Race Condition là gì? Tại sao đoạn code mẫu tiềm ẩn lỗi và cách khắc phục?

Khái niệm Race Condition
Race Condition (Tình trạng đua tranh) xảy ra khi nhiều luồng (threads/requests) cùng truy cập và cố gắng thay đổi một dữ liệu dùng chung (như biến trong Application Scope) tại cùng một thời điểm. Kết quả cuối cùng phụ thuộc vào việc "ai nhanh hơn", dẫn đến dữ liệu bị sai lệch.

Phân tích đoạn code lỗi
Java
Integer count = (Integer) application.getAttribute("totalViewCount"); // (1) Đọc
if (count == null) count = 0;
count++; // (2) Tăng
application.setAttribute("totalViewCount", count); // (3) Ghi
Vấn đề: Giả sử count đang là 10.

Luồng A đọc count là 10 (Bước 1).

Ngay lập tức, Luồng B cũng đọc count là 10 (Bước 1) trước khi A kịp tăng.

Cả A và B đều tăng lên 11 (Bước 2).

Cả A và B đều ghi số 11 vào Application (Bước 3).

Kết quả: Lẽ ra phải là 12, nhưng thực tế chỉ là 11. Một lượt xem đã bị "bốc hơi".

Giải pháp khắc phục (Thread-safe)
Sử dụng khối synchronized để đảm bảo tại một thời điểm chỉ có duy nhất một luồng được thực hiện việc đọc-tăng-ghi.

Java
// Đề xuất cải thiện
ServletContext application = request.getServletContext();
synchronized (application) {
Integer count = (Integer) application.getAttribute("totalViewCount");
if (count == null) {
count = 0;
}
application.setAttribute("totalViewCount", count + 1);
}