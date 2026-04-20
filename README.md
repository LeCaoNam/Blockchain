<<<<<<< HEAD
# CKBlockchain
=======
# 🚗 Vehicle DApp — Hệ thống quản lý xe Blockchain

## 📋 Giới thiệu
Ứng dụng phi tập trung (DApp) cho phép:
- Đăng ký và quản lý thông tin xe trên Blockchain
- Lưu lịch sử bảo dưỡng/sửa chữa không thể chỉnh sửa
- Thanh toán dịch vụ an toàn qua Escrow Smart Contract
- Minh bạch, chống gian lận dữ liệu sửa chữa

## 🛠️ Công nghệ sử dụng
| Tầng | Công nghệ |
|------|-----------|
| Smart Contract | Solidity ^0.8.19 |
| Blockchain test | Ganache Local |
| Framework deploy | Hardhat 2 |
| Frontend | ReactJS |
| Kết nối blockchain | Ethers.js v6 |
| Ví crypto | MetaMask |

## 📦 Cài đặt

### Yêu cầu
- Node.js >= 16
- Ganache GUI
- MetaMask (Chrome extension)

### Bước 1: Clone và cài dependencies
```bash
git clone <repo-url>
cd vehicle-dapp
npm install
cd frontend
npm install
```

### Bước 2: Chạy Ganache
- Mở Ganache → Click **Quickstart Ethereum**
- Đảm bảo chạy trên `http://127.0.0.1:7545`

### Bước 3: Deploy Smart Contracts
```bash
# Quay lại thư mục gốc
cd ..
npx hardhat compile
npx hardhat run scripts/deploy.js --network ganache
```

### Bước 4: Cập nhật địa chỉ contract
Mở `frontend/src/config.js` → cập nhật 3 địa chỉ contract vừa deploy

### Bước 5: Chạy Frontend
```bash
cd frontend
npm start
```

Mở trình duyệt: `http://localhost:3000`

## 🔧 Cấu hình MetaMask
1. Thêm mạng Ganache Local:
   - Network Name: `Ganache Local`
   - RPC URL: `http://127.0.0.1:7545`
   - Chain ID: `1337`
   - Symbol: `ETH`
2. Import tài khoản từ Ganache (dùng Private Key)

## 📌 Chức năng chính

### 🚗 Đăng ký xe
- Nhập biển số, hãng xe, dòng xe, năm sản xuất
- Dữ liệu được lưu vĩnh viễn trên Blockchain

### 🛠️ Lịch sử bảo dưỡng
- Garage thêm lịch sử sửa chữa
- Chủ xe xem toàn bộ lịch sử
- Không thể chỉnh sửa hay xóa dữ liệu

### 💰 Thanh toán Escrow
1. Chủ xe tạo đơn thanh toán
2. Nạp tiền vào Escrow (Smart Contract giữ tiền)
3. Sau khi hoàn tất dịch vụ → xác nhận → tiền tự động chuyển cho Garage
4. Nếu có vấn đề → hoàn tiền về chủ xe

## 🧱 Smart Contracts
| Contract | Địa chỉ | Chức năng |
|----------|---------|-----------|
| VehicleRegistry | `0x17Ce6c...` | Quản lý xe |
| ServiceHistory | `0x57Eddc...` | Lịch sử bảo dưỡng |
| PaymentEscrow | `0x0782ea...` | Thanh toán an toàn |

## 👥 Roles trong hệ thống
- **Chủ xe**: Đăng ký xe, xem lịch sử, thanh toán
- **Garage**: Thêm lịch sử sửa chữa, nhận thanh toán
- **Smart Contract**: Xác thực giao dịch, giữ tiền escrow

## 📁 Cấu trúc project
```
vehicle-dapp/
├── contracts/          # Smart contracts Solidity
│   ├── VehicleRegistry.sol
│   ├── ServiceHistory.sol
│   └── PaymentEscrow.sol
├── scripts/
│   └── deploy.js       # Script deploy
├── frontend/           # React app
│   └── src/
│       ├── components/ # UI components
│       ├── contracts/  # ABI files
│       ├── config.js   # Contract addresses
│       └── web3.js     # Blockchain connection
└── hardhat.config.js   # Hardhat config
```

## 📄 License
MIT
>>>>>>> e2412a3 (fix: remove nested git)
