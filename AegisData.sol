// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";

contract AegisData is Ownable, ReentrancyGuard {
    IERC20 public stakingToken;
    uint256 public totalLiquidityPool;
    mapping(address => uint256) public userStakingBalance;

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function depositLiquidity(uint256 amount) external nonReentrant {
        require(amount > 0, "Amount must be > 0");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userStakingBalance[msg.sender] += amount;
        totalLiquidityPool += amount;
    }

    function withdrawLiquidity(uint256 amount) external nonReentrant {
        require(userStakingBalance[msg.sender] >= amount, "Insufficient funds");
        userStakingBalance[msg.sender] -= amount;
        totalLiquidityPool -= amount;
        stakingToken.transfer(msg.sender, amount);
    }
}
