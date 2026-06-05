# TQSG Game Server - Hướng Dẫn Cài Đặt

> **Game:** TQSG Online (Thiên Quan Thánh Giới / 天官圣界 MMORPG)  
> **Stack:** Lua 5.1 + C/C++ Engine + MongoDB  
> **OS hỗ trợ:** Windows (chính), Linux (có thể qua Wine)

---

## Yêu Cầu Hệ Thống

| Thành phần | Yêu cầu tối thiểu |
|------------|-------------------|
| OS | Windows 10/11 (64-bit) hoặc Windows Server 2016+ |
| RAM | 4 GB (khuyến nghị 8 GB+) |
| CPU | Dual-core 2.0 GHz+ |
| Disk | 2 GB trống (SSD khuyến nghị) |
| Network | Port **8192** (game client), **10002** (admin), **27017** (MongoDB) |

---

## Cấu Trúc Thư Mục

```
TQSG/
├── MongoDB/              # MongoDB binaries
│   ├── mongod.exe
│   ├── mongo.exe
│   ├── mongodump.exe
│   ├── mongorestore.exe
│   └── start.bat
├── Server/
│   ├── bin/
│   │   ├── engine.exe    # Game engine chính
│   │   ├── lua51.dll     # Lua runtime
│   │   ├── script/       # Toàn bộ Lua scripts
│   │   │   ├── Config.lua          # CẤU HÌNH CHÍNH
│   │   │   ├── WorldMain.lua       # World thread
│   │   │   ├── LogicMain.lua       # Logic thread
│   │   │   ├── common/             # Utilities (DB, Log, ...)
│   │   │   ├── core/               # Game objects
│   │   │   ├── excel/              # Data tables
│   │   │   └── module/             # Các module game
│   │   ├── log/                    # Log files
│   │   └── map/                    # Map data
│   └── mongodb/          # MongoDB data instance (Server riêng)
├── ThietKy_S1/           # Server thứ 2 (bản thiết kế)
├── [2]MongoDB.bat         # Khởi động MongoDB
├── [3]Server.bat          # Khởi động Server
└── 77-Stop All.bat        # Tắt tất cả
```

---

## Bước 1: Cài Đặt MongoDB

### 1.1 Khởi Động MongoDB

Chạy file `[2]MongoDB.bat` (double-click) hoặc mở CMD trong thư mục `MongoDB/` rồi chạy:

```bat
del mongod.lock
mongod.exe --bind_ip 0.0.0.0 --dbpath .
```

> **Lưu ý:** Nếu server tắt đột ngột, file `mongod.lock` có thể còn lại → phải xóa trước khi restart.

### 1.2 Tạo Database và User

Mở `mongo.exe` (shell), kết nối vào MongoDB và tạo user:

```js
use d1

db.createUser({
  user: "d1_debug",
  pwd: "d1_debug",       // Đổi password này trước khi deploy!
  roles: [{ role: "readWrite", db: "d1" }]
})
```

### 1.3 Kiểm Tra Kết Nối

```bat
mongo.exe --host 127.0.0.1 --port 27017 -u d1_debug -p d1_debug --authenticationDatabase d1
```

Nếu vào được shell MongoDB là thành công.

---

## Bước 2: Cấu Hình Server

### 2.1 Mở File Config Chính

```
Server/bin/script/Config.lua
```

### 2.2 Các Tham Số Cần Chỉnh

```lua
-- ===== DATABASE =====
DB_IP   = "127.0.0.1"       -- IP MongoDB (thường localhost)
DB_NAME = "d1"               -- Tên database
DB_USER = "d1_debug"         -- Username MongoDB
DB_PASS = "d1_debug"         -- Password MongoDB  ← ĐỔI TRƯỚC KHI DEPLOY

-- ===== NETWORK PORTS =====
PORT_CLIENT = 8192           -- Port cho game client kết nối
PORT_ADMIN  = 10002          -- Port cho admin backend

-- ===== SERVER ID =====
SVR_INDEX = 100021           -- ID server (dạng: agentID + serverNum)
                             -- Ví dụ: agent 1, server 1 → 100001

-- ===== AUTHENTICATION =====
CHECK_AUTH  = false          -- true = bật xác thực đăng nhập (nên bật khi live)
CHECK_AUTH2 = false          -- true = bật xác thực client

ADMIN_KEY = "ez1ozlZw2zqo7s6O2s0l7K8wpZ919Ues"   -- ← ĐỔI KEY NÀY
AUTH_KEY  = "bx32017616e8396cbfae965ba2162f32"    -- ← ĐỔI KEY NÀY

-- ===== GM COMMANDS =====
IS_USE_GM_CMD = false        -- true = cho phép mọi người dùng GM command (chỉ dev!)

-- ===== MEMORY MODE =====
IS_LITTLE_MEM = true         -- true = tiết kiệm RAM (máy yếu), false = hiệu năng cao
```

### 2.3 Cấu Hình Cross-Server (Tùy Chọn)

```lua
IS_MIDDLE   = nil            -- Bật/tắt cross-server
MIDDLE_IP   = "127.0.0.1"   -- IP cross-server
MIDDLE_PORT = 20000          -- Port cross-server
```

---

## Bước 3: Khởi Động Server

### 3.1 Thứ Tự Khởi Động (Bắt Buộc)

```
1. Khởi động MongoDB trước
2. Sau đó mới khởi động Game Engine
```

### 3.2 Chạy Server (Windows)

**Cách 1 - Dùng batch files có sẵn:**
```
1. Double-click [2]MongoDB.bat   → Chạy MongoDB
2. Double-click [3]Server.bat    → Chạy game server (ThietKy_S1)
```

**Cách 2 - Thủ công:**
```bat
:: Terminal 1 - MongoDB
cd MongoDB
del mongod.lock
mongod.exe --bind_ip 0.0.0.0

:: Terminal 2 - Game Server  
cd Server\bin
engine.exe
```

### 3.3 Kiểm Tra Server Đã Lên

Xem log trong: `Server/bin/log/`

Dấu hiệu server khởi động thành công:
- File log mới được tạo/cập nhật
- Không có error trong log
- Port 8192 và 10002 đang listen (kiểm tra bằng `netstat -an | find "8192"`)

---

## Bước 4: Mở Port Firewall

### Windows Firewall

```bat
:: Mở port game client
netsh advfirewall firewall add rule name="TQSG Game Port" dir=in action=allow protocol=TCP localport=8192

:: Mở port admin
netsh advfirewall firewall add rule name="TQSG Admin Port" dir=in action=allow protocol=TCP localport=10002
```

> **Chú ý:** Port 27017 (MongoDB) **KHÔNG** nên mở ra ngoài Internet.

---

## Bước 5: Tắt Server

```bat
:: Double-click file này để tắt tất cả
77-Stop All.bat

:: Hoặc thủ công
taskkill /f /im engine.exe
taskkill /f /im mongod.exe
```

---

## Quản Lý Admin

### API Admin (Port 10002)

Gửi JSON request đến `127.0.0.1:10002`. Khi `CHECK_AUTH = true`, cần ký request:

```
sign = MD5(ADMIN_KEY + SVR_INDEX + method + unixTime)
```

**Các method hỗ trợ:**

| Method | Mô tả |
|--------|-------|
| `hasrole` | Kiểm tra account tồn tại |
| `hasroleByName` | Kiểm tra tên nhân vật |
| `createrole` | Tạo nhân vật mới |
| `deleterole` | Xóa nhân vật |
| `applygoods` | Phát vật phẩm cho người chơi |
| `mail` | Gửi mail hệ thống có đính kèm vật phẩm |
| `equipchange` | Thay đổi trang bị nhân vật |

### GM Commands (In-Game Chat)

Chỉ hoạt động khi `IS_USE_GM_CMD = true` hoặc tài khoản có `gm = 1`:

```
additem <id>        -- Thêm vật phẩm
addexp <amount>     -- Thêm kinh nghiệm
lv <level>          -- Set cấp độ
yuanbao <amount>    -- Thêm nguyên bảo
yinliang <amount>   -- Thêm bạc
pos <x> <y>         -- Teleport nhân vật
kick <name>         -- Kick người chơi
kill <name>         -- Kill nhân vật
map <mapID>         -- Chuyển bản đồ
```

---

## Cấu Hình Database Thêm Server (Merge Server)

Khi cần merge nhiều server, dùng script `Server/bin/script/merge.lua`.  
Chỉnh các biến DB1_*, DB2_*, DB3_* với thông tin từng server rồi chạy.

---

## Backup & Restore

### Backup Database

```bat
cd MongoDB
mongodump.exe --host 127.0.0.1 --db d1 --out ./backup/
```

### Restore Database

```bat
cd MongoDB
mongorestore.exe --host 127.0.0.1 --db d1 ./backup/d1/
```

---

## Cấu Trúc Collections MongoDB

| Collection | Mô tả |
|-----------|-------|
| `d1.char` | Dữ liệu nhân vật |
| `d1.mail` | Hòm thư |
| `d1.friend` | Bạn bè |
| `d1.family` | Quân đoàn (guild) |
| `d1.server` | Dữ liệu server toàn cục |
| `d1.rank` | Bảng xếp hạng |
| `d1.pay` | Lịch sử nạp tiền |
| `d1.market` | Chợ |
| `d1.worldboss` | World boss |
| `d1.wildboss` | Wild boss |
| `d1.operateact` | Sự kiện vận hành |
| `d1.taskPool` | Pool nhiệm vụ hàng ngày |

---

## Xử Lý Lỗi Thường Gặp

### MongoDB không khởi động được
```
Nguyên nhân: File mongod.lock còn lại từ lần tắt đột ngột
Cách fix: Xóa file mongod.lock rồi khởi động lại
```

### Engine.exe bị crash ngay khi mở
```
Nguyên nhân: Script Lua lỗi syntax hoặc MongoDB chưa lên
Cách fix: Kiểm tra log trong Server/bin/log/, đảm bảo MongoDB đang chạy
```

### Client không kết nối được
```
Nguyên nhân: Firewall chặn port 8192, hoặc server chưa khởi động xong
Cách fix: Kiểm tra firewall, xem log server
```

### Lỗi "DB auth failed"
```
Nguyên nhân: Sai user/pass MongoDB trong Config.lua
Cách fix: Kiểm tra lại DB_USER, DB_PASS trong Config.lua khớp với MongoDB
```

---

## Checklist Trước Khi Deploy Live

- [ ] Đổi `DB_PASS` sang password mạnh (không dùng `d1_debug`)
- [ ] Đổi `ADMIN_KEY` sang key ngẫu nhiên 32+ ký tự
- [ ] Đổi `AUTH_KEY` sang key ngẫu nhiên 32+ ký tự
- [ ] Bật `CHECK_AUTH = true` và `CHECK_AUTH2 = true`
- [ ] Tắt `IS_USE_GM_CMD = false`
- [ ] Đặt `IS_LITTLE_MEM = false` nếu máy có đủ RAM
- [ ] Mở firewall đúng port (8192, 10002), khóa port MongoDB (27017)
- [ ] Cấu hình backup tự động MongoDB
- [ ] Kiểm tra log không có lỗi khi khởi động

---

*Tài liệu cập nhật: 2026-06-05*
