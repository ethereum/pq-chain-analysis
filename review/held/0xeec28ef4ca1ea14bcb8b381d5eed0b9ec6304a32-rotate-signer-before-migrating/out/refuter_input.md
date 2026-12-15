# The author proposes: not-affected

This address is an upgrade implementation that was never initialized: its initializer is commented out, owner() and mintSigWallet() are zero and mintSale() is false. Only the owner can set mintSale, and the zero owner cannot call, so the signed mint here reverts before any recovery, for good. No proxy pointing here was found.

Questions:
- Which proxy, if any, runs this implementation? The EIP-1967 implementation slots of the nine other MekaApesGame addresses in the registry are empty at block 26,438,999, and no row names a proxy of this address; finding one needs logs (an Upgraded event naming this address). If a proxy runs it, that proxy needs its own row.

# The author's checks, as run

- [ok] init-commented: the initialize function, the only place that sets the owner and mintSigWallet, is inside a comment block
    {"source": "0xeec28ef4ca1ea14bcb8b381d5eed0b9ec6304a32", "file": "contracts/MekaApesGame.sol", "line": 237, "has": "/*"}
    found: contracts/MekaApesGame.sol lines 237-237: /*
- [ok] init-end: the comment block around initialize, initialize_v2 and initialize_v3 ends here
    {"source": "0xeec28ef4ca1ea14bcb8b381d5eed0b9ec6304a32", "file": "contracts/MekaApesGame.sol", "line": 326, "has": "*/"}
    found: contracts/MekaApesGame.sol lines 326-326: */
- [ok] owner-zero: nobody owns this address at the block
    {"call": "0xeec28ef4ca1ea14bcb8b381d5eed0b9ec6304a32", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-zero: the mint signer is unset at this address
    {"call": "0xeec28ef4ca1ea14bcb8b381d5eed0b9ec6304a32", "fn": "mintSigWallet()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] sale-off: the mint sale is closed at this address
    {"call": "0xeec28ef4ca1ea14bcb8b381d5eed0b9ec6304a32", "fn": "mintSale()(bool)", "is": false}
    found: False
- [ok] sale-guard: mint reverts before it checks the signature when mintSale is false
    {"source": "0xeec28ef4ca1ea14bcb8b381d5eed0b9ec6304a32", "file": "contracts/MekaApesGame.sol", "lines": [733, 734], "has": "require(mintSale, \"E00\");"}
    found: contracts/MekaApesGame.sol lines 733-734: function mint(uint256 amount, bool toStake, MintSignature memory sig) external payable { require(mintSale, "E00");
- [ok] sale-setter: only the owner can open the sale
    {"source": "0xeec28ef4ca1ea14bcb8b381d5eed0b9ec6304a32", "file": "contracts/MekaApesGame.sol", "line": 348, "has": "function changeMintSale(bool mintSale_) external onlyOwner {"}
    found: contracts/MekaApesGame.sol lines 348-348: function changeMintSale(bool mintSale_) external onlyOwner {
- [ok] only-owner: owner-only functions need the caller to be the owner, which a zero owner never is
    {"source": "0xeec28ef4ca1ea14bcb8b381d5eed0b9ec6304a32", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "line": 49, "has": "require(owner() == _msgSender()"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 49-49: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] init-slot: the Initializable flags and the owner slot area are zero: this address was never initialized
    {"storage": "0xeec28ef4ca1ea14bcb8b381d5eed0b9ec6304a32", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
