// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./tokenBank.sol";

contract TokenBankV2 is TokenBank, ITokenReceiver {

    constructor(address _token) TokenBank(_token) {}

    function tokensReceived(address from, uint256 amount) external override returns (bool) {
        require(msg.sender == address(token), "TokenBankV2: only token contract can call");
        depositBalances[from] += amount;
        emit Deposit(from, amount);
        return true;
    }
}
