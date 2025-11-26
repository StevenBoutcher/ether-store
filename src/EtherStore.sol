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
 * @title SimpleToken
 * @dev A non-transferable token with a fixed supply, useful for scoring or tracking.
 */
contract SimpleToken {
    // State variables
    address public owner;
    uint256 public totalSupply;
    string public name = "SimpleTestCoin";
    string public symbol = "STC";
    uint8 public decimals = 0; // Tokens are non-divisible

    // Mapping to store balances: address => balance
    mapping(address => uint256) public balances;

    // Event to log when tokens are granted
    event TokensGranted(address indexed to, uint256 amount);

    /**
     * @dev Sets the contract creator as the owner and mints all tokens to them.
     * @param initialSupply The total number of tokens to create.
     */
    constructor(uint256 initialSupply) {
        owner = msg.sender;
        totalSupply = initialSupply;
        // Assign the entire supply to the contract creator (the owner)
        balances[owner] = initialSupply;
    }

    // --- Modifiers ---

    /**
     * @dev Restricts access to a function to only the contract owner.
     */
    modifier onlyOwner() {
        require(msg.sender == owner, "Caller is not the owner");
        _; // Runs the rest of the function code
    }

    // --- Functions ---

    /**
     * @notice Grants a specified amount of tokens to a receiver.
     * @dev Only the owner can call this function.
     * @param _to The address to receive the tokens.
     * @param _amount The number of tokens to grant.
     */
    function grantTokens(address _to, uint256 _amount) public onlyOwner {
        // Sanity check: Ensure the owner has enough tokens to grant (if acting as a reserve)
        require(balances[owner] >= _amount, "Owner balance insufficient");

        // Decrement from the owner's balance
        balances[owner] = balances[owner] - _amount;

        // Increment the receiver's balance
        balances[_to] = balances[_to] + _amount;

        emit TokensGranted(_to, _amount);
    }

    /**
     * @notice Returns the token balance of a specific address.
     * @param _addr The address whose balance is queried.
     * @return The balance of the given address.
     */
    function balanceOf(address _addr) public view returns (uint256) {
        return balances[_addr];
    }
}
