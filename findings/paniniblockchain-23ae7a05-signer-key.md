---
id: paniniblockchain-23ae7a05-signer-key
format: 2
title: "Panini NFT bridge unlocks NFTs on one operator's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key takes the NFTs held here; the owner's 3-of-4 Safe can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x23ae7a05f598fc234ee9dbef04033080dea8ab19"
  name: "PaniniBlockchain"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x23ae7a05f598fc234ee9dbef04033080dea8ab19#code
  proxy_of: "0x290ae0178314705d95e504ea94ce052fb550b613"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbee6dfd7d5fbe5ba81c437d409ea824b53050be6"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check a post-quantum signature on each request."
evidence_level: source
checks:
- id: "recover"
  source: "0x290ae0178314705d95e504ea94ce052fb550b613"
  file: "project/contracts/PaniniNfts/PaniniNFTs.sol"
  line: 450
  has: "address signer = ECDSA.recover(digest, signature);"
  says: "the signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "role"
  source: "0x290ae0178314705d95e504ea94ce052fb550b613"
  file: "project/contracts/PaniniNfts/PaniniNFTs.sol"
  line: 451
  has: "return hasRole(PANINI_NFT_OPERATOR, signer);"
  says: "the recovered address must hold the operator role"
  for:
  - evidence-1
  - what
- id: "grant"
  source: "0x290ae0178314705d95e504ea94ce052fb550b613"
  file: "project/contracts/PaniniNfts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol"
  line: 143
  has: "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"
  says: "grantRole adds a role holder; the role's admin role may call it"
  for:
  - evidence-2
- id: "role-admin"
  call: "0x23ae7a05f598fc234ee9dbef04033080dea8ab19"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the operator role's admin is DEFAULT_ADMIN_ROLE"
  for:
  - evidence-2
- id: "admin-safe"
  call: "0x23ae7a05f598fc234ee9dbef04033080dea8ab19"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x37658b240700197026c17db1af31a078c43f276f"]
  is: "true"
  says: "the owner Safe 0x37658b24 holds DEFAULT_ADMIN_ROLE"
  for:
  - evidence-2
- id: "safe-threshold"
  call: "0x37658b240700197026c17db1af31a078c43f276f"
  fn: "getThreshold()(uint256)"
  is: "3"
  says: "the Safe needs 3 owner signatures"
  for:
  - evidence-2
- id: "unlock-sig"
  source: "0x290ae0178314705d95e504ea94ce052fb550b613"
  file: "project/contracts/PaniniNfts/PaniniNFTs.sol"
  line: 371
  has: "require(_verifySignature(message, signature), \"Invalid signature\");"
  says: "batchMintOrUnlock requires an operator signature"
  for:
  - what
- id: "unlock-moves"
  source: "0x290ae0178314705d95e504ea94ce052fb550b613"
  file: "project/contracts/PaniniNfts/PaniniNFTs.sol"
  line: 388
  has: "_safeTransfer(address(this), _msgSender(), tokenIds[i]);"
  says: "batchMintOrUnlock releases tokens the contract escrows"
  for:
  - what
- id: "operator"
  call: "0x23ae7a05f598fc234ee9dbef04033080dea8ab19"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197", "0xbc2c81b4045dcd209a3c3304097be2dfd0262394"]
  is: "true"
  says: "0xbc2c81b4 holds PANINI_NFT_OPERATOR at the block"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x23ae7a05f598fc234ee9dbef04033080dea8ab19"
  fn: "owner()(address)"
  is: "0x37658b240700197026c17db1af31a078c43f276f"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
- id: "op-code"
  code: "0xbc2c81b4045dcd209a3c3304097be2dfd0262394"
  is: "empty"
  says: "the operator's account has no code: an ECDSA key controls it"
  for:
  - notes
- id: "signed-tx"
  tx: "0x9a5742a744d6c3e7d6880d4e45628bc22227edcf97a8df0af5d71c8f33cf62ed"
  to: "0x23ae7a05f598fc234ee9dbef04033080dea8ab19"
  ok: true
  says: "a batchMintOrUnlock request to this proxy succeeded at block 26,373,243 (2026-11-09)"
  for:
  - notes
- id: "tx-signer"
  call: "0x0000000000000000000000000000000000000001"
  data: "0x2dd028bc8752e49931830cf4ff05591b088a7a20e2baf3b69f63bbbdd67c0ab8000000000000000000000000000000000000000000000000000000000000001ba1797437a94ddeee446011e5c76736f6c1eb26ae2c271f1e6cd9be0674cb318712f8f9dacbd4d9d4f7699bf155e930ad9ce664a5e085a2ae29faf2eb04172d23"
  is: "0x000000000000000000000000bc2c81b4045dcd209a3c3304097be2dfd0262394"
  says: "the digest of that request (nonce 626) and its signature recover to the operator 0xbc2c81b4"
  for:
  - notes
- id: "nonce-used"
  call: "0x23ae7a05f598fc234ee9dbef04033080dea8ab19"
  fn: "isNonceUsed(uint256)(bool)"
  args: ["626"]
  is: "true"
  says: "request nonce 626 is spent"
  for:
  - notes
- id: "not-paused"
  call: "0x23ae7a05f598fc234ee9dbef04033080dea8ab19"
  fn: "paused()(bool)"
  is: "false"
  says: "the contract is not paused at the block"
  for:
  - notes
- id: "safe-owners"
  call: "0x37658b240700197026c17db1af31a078c43f276f"
  fn: "getOwners()(address[])"
  is: ["0xccef2622ded54f9bbb2932d0ff702da559218ccc", "0x17122c454482a783167bfb65c0852b0d034e4da1", "0xfd8e8c43ffb401fbb778d39b18e2cce1ffc9840c", "0x06ae95b03469f81f7c8f3b26af18848cdc46e11a"]
  says: "the Safe has 4 owners"
  for:
  - notes
- id: "escrow"
  call: "0x23ae7a05f598fc234ee9dbef04033080dea8ab19"
  fn: "balanceOf(address)(uint256)"
  args: ["0x23ae7a05f598fc234ee9dbef04033080dea8ab19"]
  is: "203"
  says: "the contract escrows 203 of its own NFTs at the block"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Operator key, no pause, recent signed unlock, 203 NFTs escrowed, upgrade by 3-of-4 Safe: all read at the block; MEDIUM per step 3."
  claims: "d83361f94fb64652dd5204662e066cc83068d3fa7f3dbb190e4a0eb77811e17e"
related:
- paniniblockchain-23ae7a05-rotate-signer-before-migrating
---

## What happens

This bridge holds Panini NFTs that users locked, and unlocks them when an operator key has signed the request with ECDSA. A quantum attacker who derives that key can take the locked NFTs.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x290ae0178314705d95e504ea94ce052fb550b613#code) recovers the signer with ECDSA and accepts it only if it holds the operator role.
- [grantRole](https://etherscan.io/address/0x23ae7a05f598fc234ee9dbef04033080dea8ab19#code) adds an operator; the admin role is held by the owner's 3-of-4 Safe.

## Reviewer notes

### Mechanism

The proxy 0x23ae7a05 runs PaniniBlockchain (0x290ae017). batchMintOrUnlock (PaniniNFTs.sol 343-393) and batchLockNFT (407-436) build a message with the caller, token ids, nonce and expiry and require _verifySignature (444-452): ECDSA.recover of the eth-signed hash, then hasRole(PANINI_NFT_OPERATOR, signer). batchMintOrUnlock mints missing ids or transfers ids the contract escrows back to the caller (388); batchLockNFT moves the caller's tokens into the contract (433). The operator role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero), held by the owner Safe 0x37658b24 (Safe 1.5.0, threshold 3 of 4 owners); grantRole (AccessControlUpgradeable 143) adds a new operator. The same Safe owns the ProxyAdmin 0xbee6dfd7 and can upgrade. isMintingEnabled is false, which gates only the operator's direct safeMint and batchMint, not the signed path. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner's Safe. At the block the path is live: the contract is not paused, the operator is a key account without code, a signed unlock of November 2026 went through, and the contract escrows 203 of its own NFTs.

### Checks

- eth_getCode at block 26,700,000: 1,114 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x290ae0178314705d95e504ea94ce052fb550b613
- EIP-1967 admin slot at block 26,700,000: 0xbee6dfd7d5fbe5ba81c437d409ea824b53050be6
- Etherscan for 0x23ae7a05f598fc234ee9dbef04033080dea8ab19: verified, name TransparentUpgradeableProxy
- Sourcify for 0x290ae0178314705d95e504ea94ce052fb550b613: verified, name PaniniBlockchain
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the pause flag, the operator, a recent signed request, the NFTs escrowed and the owner Safe read at the block; MEDIUM kept (exposure rubric, step 3: an upgrade by the 3-of-4 Safe).