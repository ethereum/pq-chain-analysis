# The author proposes: not-affected

This address is the RooStaking implementation behind the proxy 0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1 and is not used on its own: it was never initialized (initializer flag 0), its owner, authorizedSigner and roolahToken are all zero and it has no enabled tokens, so claimRewards can only revert here ('Invalid signer' or 'Roolah token is not set'). The code is in use at the proxy 0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1, which is initialized with its own owner 0x2749aaa7f3a91fa64ef57dd2a32055757f4dec21 and signer 0xe70c9b6097828280b84cd0109cf4757d437d5137 (set by setSigner, onlyOwner): that proxy is the address to file under this issue.

# The author's checks, as run

- [ok] impl-slot: the proxy's EIP-1967 implementation slot points at this address
    {"storage": "0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000022454b56bc58f8d3d68ae143a9f5ba4209d455db"}
    found: 0x00000000000000000000000022454b56bc58f8d3d68ae143a9f5ba4209d455db
- [ok] init-flag: the Initializable flag of this address is 0: initialize() was never called here
    {"storage": "0x22454b56bc58f8d3d68ae143a9f5ba4209d455db", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner-zero: this address has no owner
    {"call": "0x22454b56bc58f8d3d68ae143a9f5ba4209d455db", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-zero: no signer is set at this address
    {"call": "0x22454b56bc58f8d3d68ae143a9f5ba4209d455db", "fn": "authorizedSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] roolah-zero: no reward token is set at this address
    {"call": "0x22454b56bc58f8d3d68ae143a9f5ba4209d455db", "fn": "roolahToken()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] tokens-empty: no NFT collection is enabled for staking at this address
    {"call": "0x22454b56bc58f8d3d68ae143a9f5ba4209d455db", "data": "0x37099065", "is": "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000
- [ok] recover-line: a claim must be signed by the stored authorizedSigner; with it unset (and a zero recovery refused) no claim passes
    {"source": "0x22454b56bc58f8d3d68ae143a9f5ba4209d455db", "file": "contracts/RooStaking.sol", "lines": [182, 184], "has": "require(signer == authorizedSigner, \"Invalid signer\");"}
    found: /contracts/RooStaking.sol lines 182-184: address signer = keccak256(callData).toEthSignedMessageHash().recover(signature); require(signer != address(0), "Invalid
- [ok] roolah-require: a claim also needs the reward token set
    {"source": "0x22454b56bc58f8d3d68ae143a9f5ba4209d455db", "file": "contracts/RooStaking.sol", "line": 195, "has": "require(address(roolahToken) != address(0), \"Roolah token is not set\");"}
    found: /contracts/RooStaking.sol lines 195-195: require(address(roolahToken) != address(0), "Roolah token is not set");
- [ok] proxy-init: the proxy was initialized
    {"storage": "0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-owner: the proxy has its own owner
    {"call": "0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1", "fn": "owner()(address)", "is": "0x2749aAA7f3A91Fa64eF57Dd2a32055757f4Dec21"}
    found: 0x2749aaa7f3a91fa64ef57dd2a32055757f4dec21
- [ok] proxy-signer: the proxy has its own claim signer set
    {"call": "0xcb6e4b9b7403ec4f2f6abd20beec457ae22eccf1", "fn": "authorizedSigner()(address)", "is": "0xE70c9B6097828280B84cd0109cF4757d437D5137"}
    found: 0xe70c9b6097828280b84cd0109cf4757d437d5137
- [ok] setter: the owner replaces the signer with setSigner
    {"source": "0x22454b56bc58f8d3d68ae143a9f5ba4209d455db", "file": "contracts/RooStaking.sol", "lines": [93, 95], "has": "function setSigner(address newSigner) external onlyOwner {"}
    found: /contracts/RooStaking.sol lines 93-95: function setSigner(address newSigner) external onlyOwner { authorizedSigner = newSigner; }
