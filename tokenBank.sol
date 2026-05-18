//编写一个 TokenBank 合约，可以将自己的 Token存入到 TokenBank， 和从 TokenBank 取出。 TokenBank 有两个方法：

//1. deposit() : 需要记录每个地址的存入数量。

//2. withdraw（）: 用户可以提取自己的之前存入的 token。

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./BaseERC20.sol";


contract TokenBank {
    //记录每个用户的token
    mapping(address => uint256) depositBalances;
    //创建BaseERC20合约的实例
    BaseERC20 public token;

    constructor(address _BaseERC20Address) {
        token = BaseERC20(_BaseERC20Address);

    }
    event Deposit(address indexed user, uint256 amount);
    event Withdraw(address indexed user, uint256 amount);
    //存入代币到银行
    function deposit(uint256 amount) external {
        require(token.balanceOf(msg.sender) >= amount, "TokenBank: insufficient token balance");
        require(amount > 0, "TokenBank: deposit amount must be > 0");
        require(token.transferFrom(msg.sender, address(this), amount), "TokenBank: token transfer failed");
        depositBalances[msg.sender] += amount;
        emit Deposit(msg.sender,amount);
    }
    //用户提取之前的存款
    function withdraw(uint256 amount) external {
        require(amount > 0, "TokenBank: withdraw amount must be > 0");
        require(depositBalances[msg.sender] >= amount, "TokenBank: insufficient deposit balance");
        depositBalances[msg.sender] -= amount;
        require(token.transfer(msg.sender, amount), "TokenBank: withdraw transfer failed");
        emit Withdraw(msg.sender , amount);
    }

    //查看银行合约的总存款
    function getTotalDeposits() external view returns (uint256) {
        return token.balanceOf(address(this));
    }
    //查看用户的银行代币余额
    function getDepositBalance(address user) external view returns (uint256){
        return depositBalances[user];
    }

    //获取代币合约信息
    function getTokenInfo() external view returns (string memory,string memory,uint8) {
        return (token.name(),token.symbol(),token.decimals());
    }




}

