// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract PaymentEscrow {

    enum PaymentStatus { Pending, Deposited, Completed, Refunded }

    struct Payment {
        uint256 paymentId;
        uint256 vehicleId;
        address payable owner;
        address payable garage;
        uint256 amount;
        PaymentStatus status;
        string serviceDescription;
        uint256 createdAt;
    }

    mapping(uint256 => Payment) public payments;
    uint256 public paymentCount;

    event PaymentCreated(uint256 indexed paymentId, address owner, address garage, uint256 amount);
    event FundsDeposited(uint256 indexed paymentId, uint256 amount);
    event ServiceConfirmed(uint256 indexed paymentId);
    event PaymentReleased(uint256 indexed paymentId, address garage, uint256 amount);
    event PaymentRefunded(uint256 indexed paymentId, address owner, uint256 amount);

    modifier onlyOwner(uint256 _paymentId) {
        require(payments[_paymentId].owner == msg.sender, "Not the owner");
        _;
    }

    // Tạo đơn thanh toán
    function createPayment(
        uint256 _vehicleId,
        address payable _garage,
        uint256 _amount,
        string memory _description
    ) public returns (uint256) {
        paymentCount++;

        payments[paymentCount] = Payment({
            paymentId: paymentCount,
            vehicleId: _vehicleId,
            owner: payable(msg.sender),
            garage: _garage,
            amount: _amount,
            status: PaymentStatus.Pending,
            serviceDescription: _description,
            createdAt: block.timestamp
        });

        emit PaymentCreated(paymentCount, msg.sender, _garage, _amount);
        return paymentCount;
    }

    // Chủ xe nạp tiền vào escrow
    function depositToEscrow(uint256 _paymentId) public payable onlyOwner(_paymentId) {
        Payment storage p = payments[_paymentId];
        require(p.status == PaymentStatus.Pending, "Invalid status");
        require(msg.value == p.amount, "Incorrect ETH amount");

        p.status = PaymentStatus.Deposited;
        emit FundsDeposited(_paymentId, msg.value);
    }

    // Chủ xe xác nhận hoàn tất → tiền tự động chuyển cho garage
    function confirmAndRelease(uint256 _paymentId) public onlyOwner(_paymentId) {
        Payment storage p = payments[_paymentId];
        require(p.status == PaymentStatus.Deposited, "Funds not deposited");

        p.status = PaymentStatus.Completed;
        p.garage.transfer(p.amount);

        emit ServiceConfirmed(_paymentId);
        emit PaymentReleased(_paymentId, p.garage, p.amount);
    }

    // Hoàn tiền nếu dịch vụ không hoàn thành
    function refund(uint256 _paymentId) public onlyOwner(_paymentId) {
        Payment storage p = payments[_paymentId];
        require(p.status == PaymentStatus.Deposited, "Cannot refund");

        p.status = PaymentStatus.Refunded;
        p.owner.transfer(p.amount);

        emit PaymentRefunded(_paymentId, p.owner, p.amount);
    }

    // Xem số dư escrow
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
}