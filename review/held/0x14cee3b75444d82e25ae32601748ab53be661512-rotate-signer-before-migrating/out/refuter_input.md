# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Aspecta achievement NFT stops minting if its owner moves to real code

Contract: AspectaBuildersAchievement 0x14cee3b75444d82e25ae32601748ab53be661512 · project aspecta
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x14cee3b75444d82e25ae32601748ab53be661512#code)

Why this severity: Nothing breaks unless the owner's account takes real code, and the owner can hand ownership to a new key.

What happens: This NFT contract mints an achievement to anyone who presents a claim signed with ECDSA by the contract's owner. If the owner's account takes real code, new claims are refused until ownership moves to another key; an EIP-7702 delegation keeps working.

What the team can do: Transfer ownership to a new signing key with transferOwnership before moving the owner's account to real code.

Evidence:
- [_verifyClaiming](https://etherscan.io/address/0x14cee3b75444d82e25ae32601748ab53be661512#code) recovers the claim's signer with ECDSA and refuses any claim not signed by owner().
- [transferOwnership](https://etherscan.io/address/0x14cee3b75444d82e25ae32601748ab53be661512#code) lets the owner name a new owner, whose key then signs claims.

# Sentences of What happens

- what-1: This NFT contract mints an achievement to anyone who presents a claim signed with ECDSA by the contract's owner.  (checks: claim, mint, recover)
- what-2: If the owner's account takes real code, new claims are refused until ownership moves to another key; an EIP-7702 delegation keeps working.  (checks: recover, transfer)

# Other parts and their checks

- evidence-1: checks recover
- evidence-2: checks transfer, checkowner
- justification: checks recover, transfer, owner, owner-eoa
- action: checks transfer, checkowner, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "aspecta"}

# The author's checks, as run

- [ok] claim: claim verifies the signed claiming request first
    {"source": "0x14cee3b75444d82e25ae32601748ab53be661512", "file": "AspectaBuildersAchievement.sol", "lines": [2535, 2539], "has": "_verifyClaiming(request);"}
    found: AspectaBuildersAchievement.sol lines 2535-2539: function claim(ClaimingRequest calldata request) public returns (uint256) { _verifyClaiming(request);
- [ok] mint: claim then mints the next token to the recipient
    {"source": "0x14cee3b75444d82e25ae32601748ab53be661512", "file": "AspectaBuildersAchievement.sol", "line": 2542, "has": "_mint(request.data.recipient, newItemId);"}
    found: AspectaBuildersAchievement.sol lines 2542-2542: _mint(request.data.recipient, newItemId);
- [ok] recover: the claim's signer is recovered with ECDSA and must equal the owner
    {"source": "0x14cee3b75444d82e25ae32601748ab53be661512", "file": "AspectaBuildersAchievement.sol", "line": 2585, "has": "if (ECDSA.recover(digest, signature.v, signature.r, signature.s) != owner()) {"}
    found: AspectaBuildersAchievement.sol lines 2585-2585: if (ECDSA.recover(digest, signature.v, signature.r, signature.s) != owner()) {
- [ok] transfer: the owner can name a new owner
    {"source": "0x14cee3b75444d82e25ae32601748ab53be661512", "file": "AspectaBuildersAchievement.sol", "line": 2427, "has": "function transferOwnership(address newOwner) public virtual onlyOwner {"}
    found: AspectaBuildersAchievement.sol lines 2427-2427: function transferOwnership(address newOwner) public virtual onlyOwner {
- [ok] checkowner: onlyOwner compares the caller with the owner, without a signature
    {"source": "0x14cee3b75444d82e25ae32601748ab53be661512", "file": "AspectaBuildersAchievement.sol", "line": 2407, "has": "if (owner() != _msgSender()) {"}
    found: AspectaBuildersAchievement.sol lines 2407-2407: if (owner() != _msgSender()) {
- [ok] owner: the owner at the block
    {"call": "0x14cee3b75444d82e25ae32601748ab53be661512", "fn": "owner()(address)", "is": "0xd70ced3de8aafe99b5202ed4f6ba24c4029b39d8"}
    found: 0xd70ced3de8aafe99b5202ed4f6ba24c4029b39d8
- [ok] owner-eoa: the owner's account has no code at the block
    {"code": "0xd70ced3de8aafe99b5202ed4f6ba24c4029b39d8", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent 38 transactions
    {"nonce": "0xd70ced3de8aafe99b5202ed4f6ba24c4029b39d8", "is": 38}
    found: 38
- [ok] minted: token 16 exists
    {"call": "0x14cee3b75444d82e25ae32601748ab53be661512", "fn": "ownerOf(uint256)(address)", "args": [16], "is": "0xe9d93b62f6cd0ad8a55be1cbf199c90fb8da182c"}
    found: 0xe9d93b62f6cd0ad8a55be1cbf199c90fb8da182c
- [ok] not-minted: token 17 does not exist
    {"call": "0x14cee3b75444d82e25ae32601748ab53be661512", "fn": "ownerOf(uint256)(address)", "args": [17], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x7e273289000000)
- [ok] team: the verified source names the collection after Aspecta
    {"source": "0x14cee3b75444d82e25ae32601748ab53be661512", "file": "AspectaBuildersAchievement.sol", "line": 2500, "has": "ERC721(\"Aspecta Builders Achievement\", \"ASP\")"}
    found: AspectaBuildersAchievement.sol lines 2500-2500: constructor(string memory initialBaseURI, address trustedForwarder, address initialOwner) ERC721("Aspecta Builders Achie
