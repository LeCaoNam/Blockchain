// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract VehicleRegistry {
    
    struct Vehicle {
        uint256 id;
        string licensePlate;
        string brand;
        string model;
        uint256 year;
        address owner;
        bool isRegistered;
    }

    mapping(uint256 => Vehicle) public vehicles;
    mapping(address => uint256[]) public ownerVehicles;
    uint256 public vehicleCount;

    // ⭐ Events để logging
    event VehicleRegistered(uint256 indexed vehicleId, address indexed owner, string licensePlate);
    event VehicleTransferred(uint256 indexed vehicleId, address from, address to);

    modifier onlyVehicleOwner(uint256 _vehicleId) {
        require(vehicles[_vehicleId].owner == msg.sender, "Not vehicle owner");
        _;
    }

    // Đăng ký xe mới
    function registerVehicle(
        string memory _licensePlate,
        string memory _brand,
        string memory _model,
        uint256 _year
    ) public returns (uint256) {
        vehicleCount++;
        
        vehicles[vehicleCount] = Vehicle({
            id: vehicleCount,
            licensePlate: _licensePlate,
            brand: _brand,
            model: _model,
            year: _year,
            owner: msg.sender,
            isRegistered: true
        });

        ownerVehicles[msg.sender].push(vehicleCount);
        
        emit VehicleRegistered(vehicleCount, msg.sender, _licensePlate);
        return vehicleCount;
    }

    // Lấy thông tin xe
    function getVehicle(uint256 _vehicleId) public view returns (
        uint256, string memory, string memory, string memory, uint256, address
    ) {
        Vehicle memory v = vehicles[_vehicleId];
        require(v.isRegistered, "Vehicle not found");
        return (v.id, v.licensePlate, v.brand, v.model, v.year, v.owner);
    }

    // Lấy danh sách xe của owner
    function getOwnerVehicles(address _owner) public view returns (uint256[] memory) {
        return ownerVehicles[_owner];
    }
    // Chuyển quyền sở hữu xe
function transferVehicle(uint256 _vehicleId, address _newOwner) public onlyVehicleOwner(_vehicleId) {
    address oldOwner = vehicles[_vehicleId].owner;
    vehicles[_vehicleId].owner = _newOwner;

    // Xóa khỏi danh sách xe cũ
    uint256[] storage oldList = ownerVehicles[oldOwner];
    for (uint256 i = 0; i < oldList.length; i++) {
        if (oldList[i] == _vehicleId) {
            oldList[i] = oldList[oldList.length - 1];
            oldList.pop();
            break;
        }
    }

    // Thêm vào danh sách xe mới
    ownerVehicles[_newOwner].push(_vehicleId);

    emit VehicleTransferred(_vehicleId, oldOwner, _newOwner);
}
}