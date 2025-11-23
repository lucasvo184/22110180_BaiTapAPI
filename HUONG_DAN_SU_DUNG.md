# Hướng dẫn sử dụng BaiTap API

## 1. Cài đặt và chạy dự án

### Yêu cầu
- Java 17 hoặc cao hơn
- Maven 3.6+

### Các bước

1. **Mở terminal/command prompt tại thư mục dự án**

2. **Build project:**
```bash
mvn clean install
```

3. **Chạy ứng dụng:**
```bash
mvn spring-boot:run
```

Hoặc chạy từ IDE:
- Mở file `BaiTapApiApplication.java`
- Click Run hoặc Debug

4. **Kiểm tra ứng dụng đã chạy:**
- Mở trình duyệt: http://localhost:8080
- Swagger UI: http://localhost:8080/swagger-ui.html

## 2. Các API yêu cầu

### 2.1. Hiển thị tất cả danh mục
**Endpoint:** `GET /api/categories`

**Ví dụ:**
```bash
curl http://localhost:8080/api/categories
```

**Response:**
```json
[
  {
    "id": 1,
    "name": "Điện thoại",
    "description": "Danh mục điện thoại di động"
  },
  {
    "id": 2,
    "name": "Laptop",
    "description": "Danh mục máy tính xách tay"
  }
]
```

### 2.2. Hiển thị tất cả sản phẩm theo từng danh mục
**Endpoint:** `GET /api/products/category/{categoryId}`

**Ví dụ:**
```bash
curl http://localhost:8080/api/products/category/1
```

**Response:**
```json
[
  {
    "id": 1,
    "name": "iPhone 15 Pro Max",
    "description": "Điện thoại Apple cao cấp",
    "price": 29990000,
    "quantity": 50,
    "soldQuantity": 120,
    "category": {
      "id": 1,
      "name": "Điện thoại"
    }
  }
]
```

### 2.3. Hiển thị 10 sản phẩm có số lượng bán nhiều nhất
**Endpoint:** `GET /api/products/top-selling`

**Ví dụ:**
```bash
curl http://localhost:8080/api/products/top-selling
```

**Response:** Danh sách 10 sản phẩm được sắp xếp theo `soldQuantity` giảm dần

### 2.4. Hiển thị 10 sản phẩm được tạo <= 7 ngày
**Endpoint:** `GET /api/products/recent`

**Ví dụ:**
```bash
curl http://localhost:8080/api/products/recent
```

**Response:** Danh sách 10 sản phẩm được tạo trong vòng 7 ngày gần nhất

## 3. Swagger Documentation

Truy cập Swagger UI để xem và test tất cả các API:
```
http://localhost:8080/swagger-ui.html
```

Tại đây bạn có thể:
- Xem tất cả các API endpoints
- Test API trực tiếp trên trình duyệt
- Xem request/response examples

## 4. GraphQL API

### GraphQL Endpoint
```
http://localhost:8080/graphql
```

### GraphiQL (GraphQL IDE)
```
http://localhost:8080/graphiql
```

### Ví dụ GraphQL Queries

**Lấy tất cả danh mục:**
```graphql
query {
  categories {
    id
    name
    description
  }
}
```

**Lấy sản phẩm theo danh mục:**
```graphql
query {
  productsByCategory(categoryId: "1") {
    id
    name
    price
    soldQuantity
    category {
      name
    }
  }
}
```

**Lấy top 10 sản phẩm bán chạy:**
```graphql
query {
  topSellingProducts {
    id
    name
    price
    soldQuantity
  }
}
```

**Lấy 10 sản phẩm mới nhất:**
```graphql
query {
  recentProducts {
    id
    name
    price
    createdAt
  }
}
```

## 5. JWT Authentication

### 5.1. Đăng ký user mới
**Endpoint:** `POST /api/auth/register`

**Request:**
```json
{
  "username": "user1",
  "password": "password123",
  "email": "user1@example.com"
}
```

**Ví dụ với cURL:**
```bash
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "user1",
    "password": "password123",
    "email": "user1@example.com"
  }'
```

### 5.2. Đăng nhập
**Endpoint:** `POST /api/auth/login`

**Request:**
```json
{
  "username": "user1",
  "password": "password123"
}
```

**Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "username": "user1"
}
```

**Ví dụ với cURL:**
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "user1",
    "password": "password123"
  }'
```

### 5.3. Sử dụng JWT Token

Sau khi đăng nhập, copy token từ response và sử dụng trong header:

```bash
curl -X GET http://localhost:8080/api/products \
  -H "Authorization: Bearer YOUR_JWT_TOKEN_HERE"
```

## 6. H2 Database Console

Truy cập H2 Console để xem và quản lý database:
```
http://localhost:8080/h2-console
```

**Thông tin đăng nhập:**
- JDBC URL: `jdbc:h2:mem:testdb`
- Username: `sa`
- Password: (để trống)

## 7. Testing với Postman

1. Import collection từ Swagger:
   - Truy cập: http://localhost:8080/api-docs
   - Copy JSON và import vào Postman

2. Hoặc tạo request thủ công:
   - Method: GET/POST/PUT/DELETE
   - URL: http://localhost:8080/api/...
   - Headers: Content-Type: application/json
   - Body (nếu cần): JSON format

## 8. Cấu trúc dự án

```
src/main/java/com/example/baitapapi/
├── BaiTapApiApplication.java       # Main class
├── config/                         # Cấu hình
│   ├── SecurityConfig.java         # Spring Security
│   └── SwaggerConfig.java          # Swagger
├── controller/                     # REST Controllers
│   ├── AuthController.java
│   ├── CategoryController.java
│   └── ProductController.java
├── filter/                         # Filters
│   └── JwtAuthenticationFilter.java
├── graphql/                        # GraphQL
│   └── ProductResolver.java
├── model/                          # Entities
│   ├── Category.java
│   ├── Product.java
│   └── User.java
├── repository/                     # Repositories
│   ├── CategoryRepository.java
│   ├── ProductRepository.java
│   └── UserRepository.java
└── service/                        # Services
    ├── CategoryService.java
    ├── ProductService.java
    ├── JwtService.java
    └── UserService.java
```

## 9. Troubleshooting

### Lỗi port đã được sử dụng
- Đổi port trong `application.properties`: `server.port=8081`

### Lỗi database connection
- Kiểm tra H2 database đã được cấu hình đúng
- Xem logs để biết chi tiết lỗi

### Lỗi JWT
- Kiểm tra secret key trong `application.properties`
- Đảm bảo secret key đủ dài (ít nhất 256 bits)

## 10. Upload lên GitHub

1. **Khởi tạo Git repository:**
```bash
git init
```

2. **Thêm các file:**
```bash
git add .
```

3. **Commit:**
```bash
git commit -m "Initial commit - BaiTap API Project"
```

4. **Tạo repository trên GitHub và push:**
```bash
git remote add origin <your-github-repo-url>
git branch -M main
git push -u origin main
```

## 11. Các tính năng đã implement

✅ Spring Framework & IOC
✅ RESTful API với CRUD operations
✅ Swagger/OpenAPI Documentation
✅ Spring Security
✅ JWT Authentication
✅ GraphQL API
✅ H2 Database với dữ liệu mẫu
✅ 4 API endpoints yêu cầu:
   - Hiển thị tất cả danh mục
   - Hiển thị sản phẩm theo danh mục
   - Top 10 sản phẩm bán chạy
   - 10 sản phẩm mới nhất (<= 7 ngày)

