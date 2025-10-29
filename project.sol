// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title Car Chain - Vehicle Ownership Transfer
 * @dev A blockchain-based system to register vehicles and transfer ownership securely.
 */

contract CarChain {
    // Struct to store vehicle details
    struct Vehicle {
        string vin; // Vehicle Identification Number
        string model;
        uint256 year;
        address owner;
        bool isRegistered;
    }

    // Mapping of VIN to Vehicle
    mapping(string => Vehicle) private vehicles;

    // Events
    event VehicleRegistered(string vin, address indexed owner);
    event OwnershipTransferred(string vin, address indexed oldOwner, address indexed newOwner);

    // Modifier to check vehicle registration
    modifier onlyRegistered(string memory vin) {
        require(vehicles[vin].isRegistered, "Vehicle not registered.");
        _;
    }

    // Modifier to check vehicle ownership
    modifier onlyOwner(string memory vin) {
        require(vehicles[vin].owner == msg.sender, "Not the vehicle owner.");
        _;
    }

    /**
     * @dev Register a new vehicle on the blockchain.
     * @param vin Vehicle Identification Number
     * @param model Car model
     * @param year Year of manufacture
     */
    function registerVehicle(
        string memory vin,
        string memory model,
        uint256 year
    ) public {
        require(!vehicles[vin].isRegistered, "Vehicle already registered.");

        vehicles[vin] = Vehicle({
            vin: vin,
            model: model,
            year: year,
            owner: msg.sender,
            isRegistered: true
        });

        emit VehicleRegistered(vin, msg.sender);
    }

    /**
     * @dev Transfer ownership of a vehicle to another user.
     * @param vin Vehicle Identification Number
     * @param newOwner Address of the new owner
     */
    function transferOwnership(string memory vin, address newOwner)
        public
        onlyRegistered(vin)
        onlyOwner(vin)
    {
        require(newOwner != address(0), "Invalid new owner address.");

        address oldOwner = vehicles[vin].owner;
        vehicles[vin].owner = newOwner;

        emit OwnershipTransferred(vin, oldOwner, newOwner);
    }

    /**
     * @dev View vehicle details by VIN.
     * @param vin Vehicle Identification Number
     * @return model, year, and current owner
     */
    function getVehicleDetails(string memory vin)
        public
        view
        onlyRegistered(vin)
        returns (string memory, uint256, address)
    {
        Vehicle memory v = vehicles[vin];
        return (v.model, v.year, v.owner);
    }
}
