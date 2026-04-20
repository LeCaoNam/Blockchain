// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract ServiceHistory {

    struct ServiceRecord {
        uint256 id;
        uint256 vehicleId;
        address garage;
        string serviceType;
        string description;
        string ipfsHash;      // ⭐ Lưu hash IPFS của hóa đơn/ảnh
        uint256 cost;
        uint256 timestamp;
        bool completed;
    }

    mapping(uint256 => ServiceRecord[]) public vehicleServiceHistory;
    mapping(uint256 => uint256) public serviceRecordCount;

    event ServiceAdded(uint256 indexed vehicleId, address indexed garage, string serviceType);
    event ServiceCompleted(uint256 indexed vehicleId, uint256 recordIndex);

    // Garage thêm lịch sử sửa chữa
    function addServiceRecord(
        uint256 _vehicleId,
        string memory _serviceType,
        string memory _description,
        string memory _ipfsHash,
        uint256 _cost
    ) public {
        ServiceRecord memory newRecord = ServiceRecord({
            id: serviceRecordCount[_vehicleId],
            vehicleId: _vehicleId,
            garage: msg.sender,
            serviceType: _serviceType,
            description: _description,
            ipfsHash: _ipfsHash,
            cost: _cost,
            timestamp: block.timestamp,
            completed: false
        });

        vehicleServiceHistory[_vehicleId].push(newRecord);
        serviceRecordCount[_vehicleId]++;

        emit ServiceAdded(_vehicleId, msg.sender, _serviceType);
    }

    // Lấy toàn bộ lịch sử xe
    function getServiceHistory(uint256 _vehicleId) 
        public view returns (ServiceRecord[] memory) 
    {
        return vehicleServiceHistory[_vehicleId];
    }

    // Đánh dấu hoàn thành dịch vụ
    function markCompleted(uint256 _vehicleId, uint256 _recordIndex) public {
        vehicleServiceHistory[_vehicleId][_recordIndex].completed = true;
        emit ServiceCompleted(_vehicleId, _recordIndex);
    }
}