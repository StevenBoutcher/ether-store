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
 * @title CallCounter
 * @dev Simple contract to demonstrate a flawed counter mechanism.
 */
contract CallCounter {
    // State variable to track the count
    uint256 public counter = 0;

    // The address that deployed the contract
    address public deployer;

    // Event to log when the counter is updated
    event CounterUpdated(uint256 newCount, address caller);

    // Constructor sets the deployer address
    constructor() {
        deployer = msg.sender;
    }

    /**
     * @notice Increments the counter and logs the transaction.
     */
    function incrementCounter() public returns (uint256) {
        counter++;
        emit CounterUpdated(counter, msg.sender);
        return counter;
    }

    /**
     * @notice Attempts to reset the counter to zero.
     * @dev Only the contract deployer should be able to call this function.
     */
    function resetCounter publc {
        if (msg.sender != deployer) {
            revert("Only the deployer can reset the counter");
        }
        counter = 0;
        emit CounterUpdated(0, msg.sender);
    }
}
