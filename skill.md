# TQSG Dev Skill Notes

> File này ghi lại các kỹ năng, pattern, và kiến thức tích lũy trong quá trình phát triển server TQSG.  
> Cập nhật liên tục khi dev.

---

## Kiến Trúc Server

### Thread Model
- **World Thread** (`WorldMain.lua`): Xử lý global state - scene, chat, cross-server, rank
- **Logic Thread** (`LogicMain.lua`): Xử lý từng nhân vật - bag, skill, task, combat  
- Thread count cấu hình qua `LOGIC_THREAD_CNT` trong Config.lua (default: 4)
- Giao tiếp giữa World ↔ Logic qua message queue (`Q_CAP_MSG_INNER`)

### Message Flow
```
Client → Port 8192 → Engine → World/Logic Thread → Lua Handler → Response → Client
Admin  → Port 10002 → AdminLogic.lua → DB Operation → JSON Response
```

### Hot Reload
```lua
-- Lua files tự reload khi file thay đổi (dev mode)
-- File: WorldMain.lua / LogicMain.lua function hot()
-- Prod: tắt hot reload để tránh security risk
```

---

## Lua Patterns Hay Dùng

### Gọi DB An Toàn với pcall
```lua
local ok, err = pcall(function()
    LuaMongo.insert(db_char, data)
end)
if not ok then
    Log.write(Log.LOGID_ERR_PCALL, "insert failed", err)
end
```

### Tạo ObjectID MongoDB
```lua
local oid = _G.gen_oid()  -- Tạo MongoDB ObjectID mới
```

### Đọc/Ghi DB (Pattern chuẩn)
```lua
-- Query 1 document
local data = {}
LuaMongo.findOne(db_char, {account = account}, data)

-- Query nhiều document
local results = {}
LuaMongo.find(db_char, {lv = {["$gte"] = 10}}, function(row)
    table.insert(results, row)
end)

-- Insert
LuaMongo.insert(db_char, newData)

-- Update
LuaMongo.update(db_char, {_id = id}, {["$set"] = {lv = newLv}})

-- Delete
LuaMongo.remove(db_char, {_id = id})
```

### Encode/Decode JSON (Admin API)
```lua
local Json = require("common/Json")
local input = Json.Decode(rawString)   -- string → table
local output = Json.Encode(tableData)  -- table → string
```

### Send Message tới Client
```lua
-- Từ Logic thread
msg_ex.send(human.sid, protoID, data)

-- Broadcast toàn server
Human.broadcastAll(protoID, data)

-- Gửi cho 1 nhân vật
human:send(protoID, data)
```

### Lên Lịch (Timer/Scheduler)
```lua
-- Gọi sau delay (ms)
global.setTimeout(delayMs, callbackFunc)

-- Gọi theo interval
global.setInterval(intervalMs, callbackFunc)
```

---

## Hệ Thống GM Command

### Đăng Ký GM Command Mới
Mở `Gm.lua`, thêm vào bảng `d3`:

```lua
d3["mycommand"] = function(human, arg)
    -- human: đối tượng nhân vật gọi lệnh
    -- arg: string hoặc number (tùy parse)
    local value = tonumber(arg) or 0
    -- ... xử lý logic
    send(human, "done: " .. tostring(value))
end
```

Thêm vào `GmControl` nếu muốn GM cấp 1 (gm=1) được dùng:
```lua
GmControl["mycommand"] = true
```

### GM Levels
- `human.db.gm == 0`: Người chơi thường (không dùng GM)
- `human.db.gm == 1`: GM hạn chế (chỉ dùng lệnh trong GmControl)
- `human.db.gm == 100`: Novice guide (bypass một số check — cẩn thận!)
- `IS_USE_GM_CMD = true`: Mọi người đều dùng được (chỉ dev)

---

## Hệ Thống Module

### Tạo Module Mới
1. Tạo thư mục trong `Server/bin/script/module/tenmodule/`
2. Tạo file entry point `TenModule.lua`:

```lua
local TenModule = {}
local DB = require("common/DB")
local Log = require("common/Log")

function TenModule.init(human)
    -- gọi khi nhân vật login
end

function TenModule.onSave(human)
    -- gọi khi save DB
end

return TenModule
```

3. Require trong `LogicMain.lua` hoặc `WorldMain.lua`

### Pattern Handler (Protocol Message)
```lua
-- Đăng ký handler nhận message từ client
local ProtoID = require("common/ProtoID")

local handlers = {}

handlers[ProtoID.CG_MY_ACTION] = function(human, msg)
    -- msg: decoded message data
    -- human: player object
    local result = doSomething(human, msg.param1)
    human:send(ProtoID.GC_MY_ACTION_RESULT, {result = result})
end

return handlers
```

---

## Database Collections - Field Quan Trọng

### char (Nhân vật)
```
_id          - MongoDB ObjectID
account      - Tên tài khoản
name         - Tên nhân vật
lv           - Cấp độ
exp          - Kinh nghiệm
gm           - GM level (0/1/100)
sex          - Giới tính (0=Nam, 1=Nữ)
zhandouli    - Chiến đấu lực
yinliang     - Bạc
yuanbao      - Nguyên bảo (nạp)
bindyuanbao  - Nguyên bảo (bind, không nạp)
familyUuid   - ID quân đoàn
offlinePkRank - Thứ hạng offline PK
```

### pay (Nạp tiền)
```
account      - Tên tài khoản
amount       - Số tiền nạp
timestamp    - Thời gian
orderId      - Mã đơn hàng
```

---

## Admin API - Cách Tạo Endpoint Mới

Mở `Server/bin/script/module/admin/AdminLogic.lua`, thêm function vào `adminFunction`:

```lua
adminFunction.myEndpoint = function(oJsonInput)
    local param = oJsonInput.param   -- nhận tham số từ JSON
    
    -- validate
    if not param then
        return Json.Encode({result = 1, errorMsg = "missing param"})
    end
    
    -- xử lý logic
    local data = doWork(param)
    
    -- trả về
    return Json.Encode({result = 0, data = data})
end
```

**Result codes chuẩn:**
- `0` = thành công
- `1` = lỗi tham số
- `100` = auth failed
- `200` = không tìm thấy

---

## Log System

### Log Levels / IDs Quan Trọng
```lua
Log.LOGID_ERR_PCALL      -- Lỗi pcall
Log.LOGID_OSS_GM_CODE    -- GM command executed
Log.LOGID_OSS_ITEM_GET   -- Nhận vật phẩm
Log.LOGID_OSS_ITEM_USE   -- Dùng vật phẩm
Log.LOGID_OSS_MONEY      -- Thay đổi tiền tệ
```

### Ghi Log
```lua
Log.write(Log.LOGID_ERR_PCALL, "context info", errorMsg)
Log.write(Log.LOGID_OSS_GM_CODE, human._id, human.account, human.name, cmd, arg)
```

Log file ở: `Server/bin/log/`

---

## Checklist Khi Thêm Feature Mới

- [ ] Thêm ProtoID mới vào `common/ProtoID.lua`
- [ ] Tạo handler trong module tương ứng
- [ ] Đăng ký handler vào World hoặc Logic main
- [ ] Thêm field DB nếu cần (và cập nhật index nếu cần query)
- [ ] Cập nhật merge logic nếu field cần merge khi gộp server
- [ ] Ghi log cho các thao tác quan trọng (tiền, vật phẩm, GM)
- [ ] Kiểm tra có pcall bao quanh DB operation chưa

---

## Security Checklist Khi Code

- [ ] Validate input từ client trước khi dùng
- [ ] Không tin tưởng `human.db.gm` mà không kiểm tra `CHECK_AUTH`
- [ ] Dùng pcall cho mọi DB call
- [ ] Log mọi thao tác nhạy cảm (tiền, vật phẩm, quyền truy cập)
- [ ] Không hardcode password/key trong code — để trong Config.lua
- [ ] Rate limit các hành động có thể bị spam (chat, attack, request)

---

## Bugs & Quirks Đã Biết

| Vấn đề | Nguyên nhân | Fix |
|--------|-------------|-----|
| `mongod.lock` lỗi khi restart | MongoDB tắt không sạch | Xóa file lock trước khi start |
| GM level 100 bypass | Logic check ngược | Xem `Gm.lua:checkGm()` — cần sửa logic |
| Timestamp auth disabled | `if false` hardcode | Xóa `if false` trong `AuthCheck.lua:17` |
| Auth disabled theo mặc định | `CHECK_AUTH = false` | Bật lên khi deploy |
| Hot reload không tắt được | Logic trong WorldMain | Cần flag riêng trong Config |

---

## Lệnh Dev Hữu Ích

```bat
:: Xem log realtime (Windows)
type Server\bin\log\*.log

:: Kiểm tra port đang listen
netstat -an | find "8192"
netstat -an | find "10002"

:: Kiểm tra process
tasklist | find "engine"
tasklist | find "mongod"

:: Backup nhanh DB
MongoDB\mongodump.exe --db d1 --out backup_%date%
```

---

## Tài Nguyên Tham Khảo

- Lua 5.1 Reference: https://www.lua.org/manual/5.1/
- MongoDB 3.x Docs: https://docs.mongodb.com/v3.6/
- OWASP Game Security: https://owasp.org/www-project-game-security-framework/

---

*Cập nhật lần cuối: 2026-06-05*
