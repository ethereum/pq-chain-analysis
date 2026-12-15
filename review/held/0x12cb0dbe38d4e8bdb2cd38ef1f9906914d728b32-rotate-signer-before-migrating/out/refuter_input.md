# The author proposes: not-affected

CozyBears' only signed path, allowlistMint, is closed for good. It first requires total minted plus amount to be at most MAX_SUPPLY. At block 26,438,999, 444 tokens exist against a MAX_SUPPLY of 444, and a call of allowlistMint for one token reverts with 'max supply' before any signature is read. The only setter of MAX_SUPPLY, burnSupply, can only lower it, below its current value and above the minted count, so it can no longer be called successfully at all. The minted count never decreases, and a zero amount reverts in _mint (MintZeroQuantity). No function and no key can reopen the path, so the stored allowlist signer (0x5c0a…7790) no longer gates anything, and a move of that key to real code breaks nothing.

# The author's checks, as run

- [ok] sold-out-call: an allowlist mint of one token reverts on the supply cap at the block, before the signature is checked
    {"call": "0x12cb0dbe38d4e8bdb2cd38ef1f9906914d728b32", "fn": "allowlistMint(uint64,bytes)()", "args": [1, "0x"], "reverts_with": "max supply"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a6d)
- [ok] supply: 444 tokens exist at the block
    {"call": "0x12cb0dbe38d4e8bdb2cd38ef1f9906914d728b32", "fn": "totalSupply()(uint256)", "is": "444"}
    found: 444
- [ok] cap: the supply cap is 444 at the block
    {"call": "0x12cb0dbe38d4e8bdb2cd38ef1f9906914d728b32", "fn": "MAX_SUPPLY()(uint256)", "is": "444"}
    found: 444
- [ok] compliance: every mint through mintCompliance must stay within MAX_SUPPLY
    {"source": "0x12cb0dbe38d4e8bdb2cd38ef1f9906914d728b32", "file": "CozyBears.sol", "line": 1618, "has": "require(_totalMinted() + amount <= MAX_SUPPLY, \"max supply\");"}
    found: CozyBears.sol lines 1618-1618: require(_totalMinted() + amount <= MAX_SUPPLY, "max supply");
- [ok] modifier-first: allowlistMint, the function that recovers the allowlist signer, runs the supply cap check
    {"source": "0x12cb0dbe38d4e8bdb2cd38ef1f9906914d728b32", "file": "CozyBears.sol", "line": 1631, "has": "function allowlistMint(uint64 amount, bytes calldata _signature) external payable mintCompliance(amount) {"}
    found: CozyBears.sol lines 1631-1631: function allowlistMint(uint64 amount, bytes calldata _signature) external payable mintCompliance(amount) {
- [ok] burnsupply: burnSupply, the only setter of MAX_SUPPLY, only lowers it and must stay above the minted count
    {"source": "0x12cb0dbe38d4e8bdb2cd38ef1f9906914d728b32", "file": "CozyBears.sol", "lines": [1677, 1681], "has": "require(newSupply < MAX_SUPPLY, \"newSupply too high\");"}
    found: CozyBears.sol lines 1677-1681: function burnSupply(uint256 newSupply) external onlyOwner { require(newSupply < MAX_SUPPLY, "newSupply too high"); requi
- [ok] zero-qty: a mint of zero tokens reverts
    {"source": "0x12cb0dbe38d4e8bdb2cd38ef1f9906914d728b32", "file": "CozyBears.sol", "line": 1310, "has": "if (quantity == 0) revert MintZeroQuantity();"}
    found: CozyBears.sol lines 1310-1310: if (quantity == 0) revert MintZeroQuantity();
- [ok] minted-monotonic: the minted count is the token index, which burns do not lower
    {"source": "0x12cb0dbe38d4e8bdb2cd38ef1f9906914d728b32", "file": "CozyBears.sol", "lines": [1051, 1056], "has": "return _currentIndex - _startTokenId();"}
    found: CozyBears.sol lines 1051-1056: function _totalMinted() internal view returns (uint256) { // Counter underflow is impossible as _currentIndex does not d
