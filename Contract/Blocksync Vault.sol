// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title BlockSync Vault
 * @dev A minimal vault-style smart contract that allows users to deposit,
 * withdraw, and check balances. Demonstrates core Solidity functionality.
 */
contract Project {
    
    mapping(address => uint256) private balances;

    /// @notice Emitted when a user deposits ETH.
    event Deposited(address indexed user, uint256 amount);

    /// @notice Emitted when a user withdraws ETH.
    event Withdrawn(address indexed user, uint256 amount);

    /**
     * @dev Deposit ETH into the vault.
     */
    function deposit() external payable {
        require(msg.value > 0, "Deposit amount must be greater than zero");
        balances[msg.sender] += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    /**
     * @dev Withdraw ETH from the vault.
     * @param amount The amount to withdraw.
     */
    function withdraw(uint256 amount) external {
        require(amount > 0, "Amount must be greater than zero");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);

        emit Withdrawn(msg.sender, amount);
    }

    /**
     * @dev View function to check a user's balance.
     * @param user The address whose balance is being checked.
     */
    function getBalance(address user) external view returns (uint256) {
        return balances[user];
    }
}
___
