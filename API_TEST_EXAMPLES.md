# Ví dụ Test API

## 1. Test với cURL

### Lấy tất cả danh mục
```bash
curl http://localhost:8080/api/categories
```

### Lấy sản phẩm theo danh mục (ID = 1)
```bash
curl http://localhost:8080/api/products/category/1
```

### Lấy top 10 sản phẩm bán chạy
```bash
curl http://localhost:8080/api/products/top-selling
```

### Lấy 10 sản phẩm mới nhất
```bash
curl http://localhost:8080/api/products/recent
```

### Đăng ký user
```bash
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d "{\"username\":\"testuser\",\"password\":\"test123\",\"email\":\"test@example.com\"}"
```

### Đăng nhập
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d "{\"username\":\"testuser\",\"password\":\"test123\"}"
```

## 2. Test với Postman

### Collection JSON (Import vào Postman)

```json
{
  "info": {
    "name": "BaiTap API",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "item": [
    {
      "name": "Get All Categories",
      "request": {
        "method": "GET",
        "header": [],
        "url": {
          "raw": "http://localhost:8080/api/categories",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "categories"]
        }
      }
    },
    {
      "name": "Get Products by Category",
      "request": {
        "method": "GET",
        "header": [],
        "url": {
          "raw": "http://localhost:8080/api/products/category/1",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "products", "category", "1"]
        }
      }
    },
    {
      "name": "Get Top Selling Products",
      "request": {
        "method": "GET",
        "header": [],
        "url": {
          "raw": "http://localhost:8080/api/products/top-selling",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "products", "top-selling"]
        }
      }
    },
    {
      "name": "Get Recent Products",
      "request": {
        "method": "GET",
        "header": [],
        "url": {
          "raw": "http://localhost:8080/api/products/recent",
          "protocol": "http",
          "host": ["localhost"],
          "port": "8080",
          "path": ["api", "products", "recent"]
        }
      }
    }
  ]
}
```

## 3. Test với JavaScript (Fetch API)

```javascript
// Lấy tất cả danh mục
fetch('http://localhost:8080/api/categories')
  .then(response => response.json())
  .then(data => console.log(data));

// Lấy sản phẩm theo danh mục
fetch('http://localhost:8080/api/products/category/1')
  .then(response => response.json())
  .then(data => console.log(data));

// Lấy top 10 sản phẩm bán chạy
fetch('http://localhost:8080/api/products/top-selling')
  .then(response => response.json())
  .then(data => console.log(data));

// Lấy 10 sản phẩm mới nhất
fetch('http://localhost:8080/api/products/recent')
  .then(response => response.json())
  .then(data => console.log(data));

// Đăng nhập
fetch('http://localhost:8080/api/auth/login', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    username: 'testuser',
    password: 'test123'
  })
})
  .then(response => response.json())
  .then(data => {
    console.log('Token:', data.token);
    // Lưu token để sử dụng cho các request sau
    localStorage.setItem('token', data.token);
  });
```

## 4. Test GraphQL với GraphiQL

Truy cập: http://localhost:8080/graphiql

### Query: Lấy tất cả danh mục
```graphql
query {
  categories {
    id
    name
    description
    products {
      id
      name
      price
    }
  }
}
```

### Query: Lấy sản phẩm theo danh mục
```graphql
query {
  productsByCategory(categoryId: "1") {
    id
    name
    description
    price
    soldQuantity
    category {
      name
    }
  }
}
```

### Query: Top 10 sản phẩm bán chạy
```graphql
query {
  topSellingProducts {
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

### Query: 10 sản phẩm mới nhất
```graphql
query {
  recentProducts {
    id
    name
    price
    createdAt
    category {
      name
    }
  }
}
```

## 5. Test với Python (requests)

```python
import requests

BASE_URL = "http://localhost:8080"

# Lấy tất cả danh mục
response = requests.get(f"{BASE_URL}/api/categories")
print("Categories:", response.json())

# Lấy sản phẩm theo danh mục
response = requests.get(f"{BASE_URL}/api/products/category/1")
print("Products by category:", response.json())

# Lấy top 10 sản phẩm bán chạy
response = requests.get(f"{BASE_URL}/api/products/top-selling")
print("Top selling:", response.json())

# Lấy 10 sản phẩm mới nhất
response = requests.get(f"{BASE_URL}/api/products/recent")
print("Recent products:", response.json())

# Đăng nhập
login_data = {
    "username": "testuser",
    "password": "test123"
}
response = requests.post(f"{BASE_URL}/api/auth/login", json=login_data)
token = response.json()["token"]
print("Token:", token)

# Sử dụng token
headers = {"Authorization": f"Bearer {token}"}
response = requests.get(f"{BASE_URL}/api/products", headers=headers)
print("Products with auth:", response.json())
```

