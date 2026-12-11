
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol";

contract UsaidToken is ERC20, Ownable, ERC20Burnable, ERC20Pausable {

    mapping(address => bool) private frozen;

    constructor()
        ERC20("Usaid Token", "USAI")
        Ownable(msg.sender)
    {
        // Initial supply: 10,000 tokens
        _mint(msg.sender, 10000 * 10 ** decimals());
    }

    // Only owner can create new tokens
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount * 10 ** decimals());
    }

    // Pause all token transfers, minting and burning
    function pause() external onlyOwner {
        _pause();
    }

    // Resume token operations
    function unpause() external onlyOwner {
        _unpause();
    }

    // Freeze a wallet
    function freeze(address account) external onlyOwner {
        require(account != address(0), "Invalid address");
        frozen[account] = true;
    }

    // Unfreeze a wallet
    function unfreeze(address account) external onlyOwner {
        require(account != address(0), "Invalid address");
        frozen[account] = false;
    }

    // Check frozen status
    function isFrozen(address account) external view returns (bool) {
        return frozen[account];
    }

    // Enforce pause and freeze restrictions
    function _update(address from, address to, uint256 value)
        internal
        override(ERC20, ERC20Pausable)
    {
        require(from == address(0) || !frozen[from], "Sender is frozen");
        require(to == address(0) || !frozen[to], "Recipient is frozen");

        super._update(from, to, value);
    }
}
