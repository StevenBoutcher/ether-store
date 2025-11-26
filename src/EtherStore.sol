// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract EtherStore {
    mapping(address => uint256) public balances;

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw() public {
        uint256 bal = balances[msg.sender];
        require(bal >= 0);

        (bool sent,) = msg.sender.call{value: bal}("");
        require(sent, "Failed to send Ether");

        balances[msg.sender] = 0;
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title SimpleStorage
 * @dev Stores a simple unsigned integer value and allows retrieval and updating.
 */
contract SimpleStorage {
    // State variable to store the value
    uint256 private storedData;

    // Event to be emitted when the stored data is updated
    event DataStored(uint256 newValue, address indexed updater);

    /**
     * @dev Initializes the contract with an initial value of 0.
     */
    constructor() {
        storedData = 0;
    }

    /**
     * @notice Retrieves the current stored value.
     * @return The current value of storedData.
     */
    // !!! ERROR INTENTIONALLY INTRODUCED HERE !!!
    // The keyword 'public' has been misspelled as 'publci'
    function retrieve() publci view returns (uint256) {
        return storedData;
    }

    /**
     * @notice Updates the stored value to the new provided number.
     * @param newValue The new number to store.
     */
    function store(uint256 newValue) public {
        storedData = newValue;
        // Emit the event to log the transaction
        emit DataStored(newValue, msg.sender);
    }
}
