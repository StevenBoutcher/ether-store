// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;


        balances[msg.sender] = 0;
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
