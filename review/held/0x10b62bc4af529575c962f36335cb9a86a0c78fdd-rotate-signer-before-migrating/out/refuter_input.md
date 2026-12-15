# The author proposes: not-affected

The only signed function, openTradingWithPermit, compares the recovered address with owner() and on a match only sets tradingActive and swapEnabled to true. At block 26,438,999 owner() is the zero address (ownership renounced) and both flags already read true. transferOwnership and every other owner function, including updateSwapEnabled, require the caller to be the owner, so no key can be installed again and nothing can turn the flags off. No function in the code writes tradingActive except the two that set it true. The signed path therefore cannot change any state, and no key holder exists whose migration could break anything.

# The author's checks, as run

- [ok] owner-zero: the owner is the zero address at the block
    {"call": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] slot-owner: the Ownable _owner slot is empty
    {"storage": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "slot": "0x5", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] trading-on: trading is already active
    {"call": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "fn": "tradingActive()(bool)", "is": "true"}
    found: True
- [ok] swap-on: swap is already enabled
    {"call": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "fn": "swapEnabled()(bool)", "is": "true"}
    found: True
- [ok] recover: the recovered address is compared with owner()
    {"source": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "file": "CHADorMILF.sol", "lines": [644, 645], "has": "require(sender == owner(), \"Invalid signature\");"}
    found: CHADorMILF.sol lines 644-645: address sender = ecrecover(digest, v, r, s); require(sender == owner(), "Invalid signature");
- [ok] sets-flags: on a match the signed function only sets tradingActive and swapEnabled to true
    {"source": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "file": "CHADorMILF.sol", "lines": [644, 649], "has": "tradingActive = true;"}
    found: CHADorMILF.sol lines 644-649: address sender = ecrecover(digest, v, r, s); require(sender == owner(), "Invalid signature"); tradingActive = true; swap
- [ok] onlyowner: owner functions require the caller to be the owner
    {"source": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "file": "CHADorMILF.sol", "lines": [42, 45], "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: CHADorMILF.sol lines 42-45: modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _; }
- [ok] transfer-owner: only the owner can hand ownership over
    {"source": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "file": "CHADorMILF.sol", "lines": [51, 54], "has": "function transferOwnership(address newOwner) public virtual onlyOwner {"}
    found: CHADorMILF.sol lines 51-54: function transferOwnership(address newOwner) public virtual onlyOwner { require(newOwner != address(0), "Ownable: new ow
- [ok] renounce: renounceOwnership sets the owner to zero
    {"source": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "file": "CHADorMILF.sol", "lines": [47, 49], "has": "_transferOwnership(address(0));"}
    found: CHADorMILF.sol lines 47-49: function renounceOwnership() public virtual onlyOwner { _transferOwnership(address(0)); }
- [ok] swap-setter: swapEnabled can be turned off only by the owner
    {"source": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "file": "CHADorMILF.sol", "lines": [664, 666], "has": "function updateSwapEnabled(bool enabled) external onlyOwner {"}
    found: CHADorMILF.sol lines 664-666: function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }
- [ok] open-direct: the other writer of tradingActive also only sets it true, and only for the owner
    {"source": "0x10b62bc4af529575c962f36335cb9a86a0c78fdd", "file": "CHADorMILF.sol", "lines": [612, 615], "has": "function openTrading() external onlyOwner {"}
    found: CHADorMILF.sol lines 612-615: function openTrading() external onlyOwner { tradingActive = true; swapEnabled = true; }
