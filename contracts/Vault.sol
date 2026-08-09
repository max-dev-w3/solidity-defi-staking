// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract VulnerableVault is ERC20 {
    address public immutable assetToken;

    constructor(address _assetToken) ERC20("Share Token", "SHARE") {
        assetToken = _assetToken;
    }

    function deposit(uint256 amount) external {
        require(amount > 0, "Amount must be greater than 0");

        uint256 shares;
        uint256 totalAssets = IERC20(assetToken).balanceOf(address(this));
        uint256 totalShares = totalSupply();

        if (totalShares == 0) {
            shares = amount;
        } else {
            shares = (amount * totalShares) / totalAssets;
        }

        require(shares > 0, "Zero shares minted");

        IERC20(assetToken).transferFrom(msg.sender, address(this), amount);
        _mint(msg.sender, shares);
    }
}
