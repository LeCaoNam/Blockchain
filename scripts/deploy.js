const hre = require("hardhat");

async function main() {
  console.log("🚀 Bắt đầu deploy contracts...\n");

  // 1. Deploy VehicleRegistry
  const VehicleRegistry = await hre.ethers.getContractFactory("VehicleRegistry");
  const vehicleRegistry = await VehicleRegistry.deploy();
  await vehicleRegistry.waitForDeployment();
  console.log("✅ VehicleRegistry deployed:", await vehicleRegistry.getAddress());

  // 2. Deploy ServiceHistory
  const ServiceHistory = await hre.ethers.getContractFactory("ServiceHistory");
  const serviceHistory = await ServiceHistory.deploy();
  await serviceHistory.waitForDeployment();
  console.log("✅ ServiceHistory deployed:", await serviceHistory.getAddress());

  // 3. Deploy PaymentEscrow
  const PaymentEscrow = await hre.ethers.getContractFactory("PaymentEscrow");
  const paymentEscrow = await PaymentEscrow.deploy();
  await paymentEscrow.waitForDeployment();
  console.log("✅ PaymentEscrow deployed:", await paymentEscrow.getAddress());

  console.log("\n🎉 Deploy thành công toàn bộ!");
  console.log("\n=== CONTRACT ADDRESSES (lưu lại!) ===");
  console.log("VehicleRegistry:", await vehicleRegistry.getAddress());
  console.log("ServiceHistory: ", await serviceHistory.getAddress());
  console.log("PaymentEscrow:  ", await paymentEscrow.getAddress());
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error("❌ Lỗi:", error);
    process.exit(1);
  });