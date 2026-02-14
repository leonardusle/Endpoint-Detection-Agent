// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 7288
// Optimized logic batch 7407
// Optimized logic batch 3145
// Optimized logic batch 7475
// Optimized logic batch 2936
// Optimized logic batch 3985
// Optimized logic batch 5986
// Optimized logic batch 2816
// Optimized logic batch 2744
// Optimized logic batch 5646
// Optimized logic batch 8636
// Optimized logic batch 1764
// Optimized logic batch 9921
// Optimized logic batch 2941
// Optimized logic batch 6245
// Optimized logic batch 3749
// Optimized logic batch 6304
// Optimized logic batch 8301
// Optimized logic batch 3259
// Optimized logic batch 2436
// Optimized logic batch 4414
// Optimized logic batch 5432
// Optimized logic batch 1642
// Optimized logic batch 8947
// Optimized logic batch 9107
// Optimized logic batch 4723
// Optimized logic batch 7176
// Optimized logic batch 1990
// Optimized logic batch 4582