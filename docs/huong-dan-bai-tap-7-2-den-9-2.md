# Hướng dẫn chi tiết bài tập 7-2, 7-3, 8-1, 9-1 và 9-2

Tài liệu này giải thích phần đã tích hợp vào ứng dụng `ch789`, cách các request đi qua Servlet/JSP, mục đích của session, cookie, URL rewriting và JSTL, cùng các bước kiểm tra để có thể dùng khi học và viết báo cáo.

## 1. Chạy ứng dụng và cấu trúc chung

Ứng dụng dùng Java 17, Jakarta Servlet 6, JSP và Jakarta JSTL 3. Tomcat 11 phù hợp với các package `jakarta.*` trong mã nguồn. Trang chủ được cấu hình trong `WEB-INF/web.xml` là `/loadProducts`, vì vậy khi truy cập đường dẫn gốc, `ProductsServlet` sẽ nạp danh mục và chuyển tiếp request sang `index.jsp`.

Có thể chạy bằng Docker từ thư mục gốc dự án:

```powershell
docker build -t ch789 .
docker run --rm -p 8080:8080 ch789
```

Sau đó mở `http://localhost:8080/`. Cần cài Docker hoặc dùng Maven và Tomcat 11 riêng nếu không chạy bằng Docker. Môi trường sửa mã có JDK nhưng không có lệnh Maven hoặc Docker; vì vậy cần chạy `mvn package` trên máy có Maven để xác nhận build hoàn chỉnh.

Danh mục sản phẩm dùng chung nằm tại `src/main/webapp/WEB-INF/products.txt`. Mỗi dòng có cấu trúc:

```text
ma-san-pham|mo-ta|gia
```

Tệp nằm trong `WEB-INF` nên trình duyệt không thể truy cập trực tiếp; chỉ mã Java phía máy chủ đọc được. `ProductIO` kiểm tra cấu trúc dòng, giá hợp lệ và mã sản phẩm trùng, đồng thời báo lỗi I/O rõ ràng thay vì lặng lẽ dùng danh mục rỗng.

## 2. Bài 7-2 — Dùng thuộc tính session cho sản phẩm tải xuống

### Mục tiêu

Thay vì chỉ giữ mã sản phẩm, ứng dụng lấy toàn bộ `Product` từ danh mục và lưu đối tượng đó trong session. Trang tải xuống sau đó đọc mã và mô tả từ đối tượng trong session.

### Luồng xử lý

1. `downloads.jsp` lặp qua danh sách sản phẩm và tạo liên kết có `action=checkUser` cùng `productCode`.
2. `DownloadServlet.checkUser()` gọi `ProductIO.getProduct(productCode, getServletContext())`. `ProductIO` tìm sản phẩm trong `WEB-INF/products.txt`.
3. Nếu mã hợp lệ, Servlet lưu đối tượng `Product` dưới tên thuộc tính session `"product"` bằng `request.getSession().setAttribute(...)`.
4. Servlet forward đến `downloads.jsp`. JSP đọc `${sessionScope.product.code}` và `${sessionScope.product.description}` để hiển thị đúng album đã chọn.
5. Session là dữ liệu phía máy chủ gắn với một người dùng qua các request. Trình duyệt thường chỉ giữ cookie định danh session (`JSESSIONID`); đối tượng `Product` không bị gửi nguyên vẹn về trình duyệt.

### Kiểm tra

- Mở `Downloads`, chọn từng album: mã và mô tả hiển thị phải khớp với lựa chọn.
- Mở một URL có `action=checkUser` nhưng thiếu hoặc dùng `productCode` không có trong danh mục: trang phải báo lỗi và vẫn liệt kê album hợp lệ.
- Mở một tab khác cùng trình duyệt: session có thể dùng lại sản phẩm gần nhất đã chọn, đây là hành vi bình thường của session dùng chung giữa các tab.

**Giới hạn dữ liệu:** dự án hiện không chứa tệp nhạc MP3. Liên kết tải được tạo theo quy ước `src/main/webapp/music/<ma-san-pham>.mp3`; cần bổ sung các tệp được phép sử dụng vào thư mục đó thì nội dung MP3 mới tải được. Phần session và trang thông tin album vẫn hoạt động mà không có tệp nhạc.

## 3. Bài 7-3 — Dùng URL rewriting để xóa sản phẩm khỏi giỏ

### Mục tiêu

Thao tác xóa dùng liên kết GET có tham số trên URL; thao tác cập nhật số lượng tiếp tục dùng form POST. Hai request gọi cùng luồng xử lý để không nhân đôi logic.

### Luồng xử lý

- Trong `cart.jsp`, JSTL `<c:url>` ghép URL `/cart` cùng các tham số `action=remove` và `productCode`. `<c:url>` giúp mã hóa tham số và có thể gắn thông tin session vào URL khi cấu hình cần URL rewriting.
- `cartServlet.doGet()` chuyển tiếp sang `doPost()`. Cả hai phương thức HTTP vì thế dùng cùng `processRequest()`.
- Nhánh `remove` tìm mã sản phẩm trong danh sách mã hợp lệ của `createProduct()`, xóa dòng tương ứng khỏi `Cart`, rồi forward trở lại `cart.jsp`.
- Nút `Update` vẫn gửi POST; các tham số cập nhật không xuất hiện trong thanh địa chỉ.

### Vì sao kiểm tra mã sản phẩm ở Servlet?

Mã trong query string do trình duyệt gửi lên không được tin cậy. `createProduct()` chỉ chấp nhận các mã đã biết; một mã tùy ý không thể tạo một sản phẩm tùy ý để xóa. Đây cũng là lý do URL xóa chỉ chứa mã, không gửi giá hoặc mô tả sản phẩm cần tin.

### Kiểm tra

- Thêm ít nhất hai sản phẩm, bấm `Remove Item`: sản phẩm tương ứng biến mất và URL có `action=remove` cùng `productCode`.
- Bấm `Update` với số lượng mới: giỏ cập nhật, còn URL không có tên/giá trị các trường form.
- Thử mở URL xóa với mã lạ: không có dòng sản phẩm hợp lệ nào bị xóa.

GET phù hợp với thao tác xóa trong bài tập để minh họa URL rewriting; trong ứng dụng thực tế, thao tác làm thay đổi dữ liệu thường nên dùng POST/DELETE và có bảo vệ CSRF.

## 4. Bài 8-1 — Email List, JavaBean và EL

### Các thành phần mới

- `User` là JavaBean có constructor rỗng, thuộc tính `firstName`, `lastName`, `email` cùng getter/setter để EL truy cập như `${user.firstName}`.
- `EmailListServlet` được ánh xạ tại `/emailList`. GET hiển thị form; POST kiểm tra dữ liệu, tạo `User`, thêm vào một `ArrayList<User>` trong session và forward đến trang cảm ơn.
- `email/index.jsp` là form đăng ký; `email/thanks.jsp` hiển thị dữ liệu của request hiện tại, hai người đầu trong danh sách session và địa chỉ hỗ trợ.
- `web.xml` khai báo `custServEmail` dưới dạng context initialization parameter. JSP đọc giá trị bằng `${initParam.custServEmail}`.

### Ba phạm vi dữ liệu cần phân biệt

| Dữ liệu | Phạm vi | Lý do |
|---|---|---|
| `user`, `currentDate` | request | Chỉ cần trong lần xử lý/form-forward hiện tại |
| `users` | session | Danh sách tích lũy riêng cho phiên của người dùng |
| `custServEmail` | application initialization parameter (`initParam`) | Giá trị cấu hình dùng chung toàn ứng dụng |

`forward()` giữ nguyên request hiện tại, vì vậy trang cảm ơn vẫn đọc được `requestScope.user` và `requestScope.currentDate`. Danh sách `sessionScope.users` còn tồn tại giữa nhiều request trong cùng phiên. Context parameter là cấu hình ứng dụng, không phải thuộc tính request hoặc session.

### Kiểm tra

1. Mở `/emailList`, đăng ký một người và xác nhận trang cảm ơn hiện dữ liệu.
2. Đăng ký người thứ hai; danh sách phiên hiển thị cả hai. Đăng ký người thứ ba; danh sách yêu cầu chỉ hiện hai người đầu.
3. Gửi thiếu trường hoặc email sai: form hiển thị lỗi, không thêm người không hợp lệ vào session.
4. Mở một session mới (cửa sổ riêng tư hoặc xóa cookie session): danh sách người bắt đầu lại, vì dữ liệu gắn với session.

Địa chỉ `customer.service@example.com` trong `web.xml` là giá trị mẫu; thay bằng địa chỉ hỗ trợ thực tế trước khi trình diễn hoặc triển khai.

## 5. Bài 9-1 — JSTL trong ứng dụng Download

### Mục tiêu và cách làm

Các trang JSP dùng taglib lõi Jakarta JSTL (`jakarta.tags.core`) đã có trong `pom.xml`. `c:if`, `c:choose`, `c:forEach` và `c:out` thay cho scriptlet Java hoặc biểu thức in trực tiếp.

- `register.jsp`, `view-cookies.jsp` và `downloads.jsp` dùng `c:out` để hiển thị giá trị; `view-cookies.jsp` dùng `c:forEach` để hiển thị cookie.
- Đăng ký lưu `userFirstName` và `userEmail` thành cookie bền vững có thời hạn một năm.
- `index.jsp` dùng EL implicit object `cookie` và `c:if` để chỉ hiện lời chào khi cookie tên `userFirstName` có giá trị. Email cũng được đọc bằng EL.
- JSP dùng `c:out` (mặc định escape XML) khi đưa dữ liệu vào nội dung HTML hoặc giá trị hiển thị, giảm nguy cơ dữ liệu như `<script>` bị diễn giải thành markup.
- Nút xóa cookie đặt `Max-Age=0` và cùng `Path=/` như lúc tạo cookie. `JSESSIONID` được giữ lại vì đó là cookie phiên, không phải cookie đăng ký bền vững của ứng dụng.

### Kiểm tra

- Truy cập lần đầu: không có lời chào; đăng ký tên và email rồi quay lại trang chủ: lời chào và email xuất hiện.
- Mở `View All Cookies`: có thể quan sát cookie đăng ký; bấm xóa cookie rồi tải lại trang: lời chào và email không còn.
- Nhập chuỗi có ký tự HTML trong trường tên (nếu trình duyệt cho phép) và kiểm tra nó hiển thị như văn bản, không được trình duyệt thực thi như HTML.

## 6. Bài 9-2 — JSTL lặp danh sách sản phẩm và escape đầu ra

`ProductsServlet` tại `/loadProducts` gọi `ProductIO.getProducts()`, lưu danh sách `Product` vào `sessionScope.products`, sau đó forward đến `index.jsp`. Đây là servlet được dùng làm welcome file trong `web.xml`, vì vậy luồng nạp sản phẩm xảy ra ngay khi mở ứng dụng.

`index.jsp` dùng `<c:forEach items="${sessionScope.products}">` để tạo một hàng cho mỗi sản phẩm thay vì giữ bốn hàng HTML tĩnh. EL đọc mô tả, giá đã định dạng và mã sản phẩm; `c:out` escape nội dung hiển thị, còn `<c:url>`/`<c:param>` tạo URL hoặc query parameter. Khi nhận mã từ form, `cartServlet` cũng tra cứu cùng tệp bằng `ProductIO`, tránh việc danh sách sản phẩm hiển thị và danh sách sản phẩm được phép thêm vào giỏ bị lệch nhau.

### Kiểm tra

- Mở trang gốc: số hàng trong bảng phải bằng số dòng sản phẩm hợp lệ trong `WEB-INF/products.txt`.
- Thêm sản phẩm từ mỗi hàng: đúng mã sản phẩm được đưa vào giỏ.
- Sửa mô tả trong danh mục thành chuỗi có dấu `<` hoặc `&` (chỉ để kiểm tra cục bộ), đóng gói và nạp lại ứng dụng: ký tự phải được hiển thị an toàn, không làm hỏng cấu trúc trang.

## 7. Danh sách tệp theo chức năng

| Tệp | Vai trò |
|---|---|
| `controller/DownloadServlet.java` | Chọn album, lưu `Product` trong session, đăng ký cookie và hiển thị/xóa cookie |
| `model/data/ProductIO.java`, `WEB-INF/products.txt` | Đọc và kiểm tra danh mục dùng chung |
| `controller/cartServlet.java`, `cart.jsp` | GET xóa hàng bằng URL; POST cập nhật số lượng |
| `controller/EmailListServlet.java`, `model/business/User.java` | Xử lý đăng ký email và lưu danh sách User trong session |
| `email/index.jsp`, `email/thanks.jsp` | Form và trang kết quả dùng EL/JSTL với request/session/init parameter scope |
| `controller/ProductsServlet.java`, `index.jsp` | Nạp, lưu và lặp danh mục sản phẩm bằng JSTL |
| `WEB-INF/web.xml` | Cấu hình welcome servlet và context initialization parameter |
