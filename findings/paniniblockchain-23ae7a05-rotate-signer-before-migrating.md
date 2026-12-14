---
id: paniniblockchain-23ae7a05-rotate-signer-before-migrating
format: 2
title: Panini bridge operator must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the operator's account takes real code; the admin Safe can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  name: PaniniBlockchain
  code: verified
  code_url: https://etherscan.io/address/0x290ae0178314705d95e504ea94ce052fb550b613#code
  proxy_of: '0x290ae0178314705d95e504ea94ce052fb550b613'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbee6dfd7d5fbe5ba81c437d409ea824b53050be6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Grant the operator role to a new key with grantRole before the operator's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x290ae0178314705d95e504ea94ce052fb550b613'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 450
  has: address signer = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x290ae0178314705d95e504ea94ce052fb550b613'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 451
  has: return hasRole(PANINI_NFT_OPERATOR, signer);
  says: the recovered address must hold the operator role
  for:
  - evidence-1
  - justification
  - what
- id: unlock-sig
  source: '0x290ae0178314705d95e504ea94ce052fb550b613'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 371
  has: require(_verifySignature(message, signature), "Invalid signature");
  says: batchMintOrUnlock requires an operator signature
  for:
  - what
- id: lock-sig
  source: '0x290ae0178314705d95e504ea94ce052fb550b613'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 429
  has: require(_verifySignature(message, signature), "Invalid signature");
  says: batchLockNFT requires an operator signature
  for:
  - what
- id: unlock-moves
  source: '0x290ae0178314705d95e504ea94ce052fb550b613'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 388
  has: _safeTransfer(address(this), _msgSender(), tokenIds[i]);
  says: batchMintOrUnlock releases tokens the contract escrows
  for:
  - what
- id: lock-moves
  source: '0x290ae0178314705d95e504ea94ce052fb550b613'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 433
  has: _bridgeLockTransfer(_msgSender(), address(this), tokenIds[i]);
  says: batchLockNFT moves the caller's own tokens into the contract's escrow
  for:
  - whose
- id: no-1271
  bytecode: '0x290ae0178314705d95e504ea94ce052fb550b613'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x290ae0178314705d95e504ea94ce052fb550b613'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: operator
  call: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  - '0xbc2c81b4045dcd209a3c3304097be2dfd0262394'
  is: 'true'
  says: 0xbc2c81b4 holds PANINI_NFT_OPERATOR at the block
  for:
  - action
  - evidence-2
  - what
- id: op-code
  code: '0xbc2c81b4045dcd209a3c3304097be2dfd0262394'
  is: empty
  says: 'the operator''s account has no code: an ECDSA key controls it'
  for:
  - evidence-2
  - what
- id: signed-tx
  tx: '0x9a5742a744d6c3e7d6880d4e45628bc22227edcf97a8df0af5d71c8f33cf62ed'
  to: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  ok: true
  says: a batchMintOrUnlock request to this proxy succeeded at block 26,373,243 (2026-11-09)
  for:
  - evidence-2
  - what
- id: tx-signer
  call: '0x0000000000000000000000000000000000000001'
  data: '0x2dd028bc8752e49931830cf4ff05591b088a7a20e2baf3b69f63bbbdd67c0ab8000000000000000000000000000000000000000000000000000000000000001ba1797437a94ddeee446011e5c76736f6c1eb26ae2c271f1e6cd9be0674cb318712f8f9dacbd4d9d4f7699bf155e930ad9ce664a5e085a2ae29faf2eb04172d23'
  is: '0x000000000000000000000000bc2c81b4045dcd209a3c3304097be2dfd0262394'
  says: the digest of that request (nonce 626) and its signature recover to the operator 0xbc2c81b4
  for:
  - evidence-2
  - what
- id: nonce-used
  call: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  fn: isNonceUsed(uint256)(bool)
  args:
  - '626'
  is: 'true'
  says: request nonce 626 is spent
  for:
  - notes
- id: not-paused
  call: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: escrow
  call: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  is: '175'
  says: the contract escrows 175 of its own NFTs
  for:
  - what
  - whose
- id: grant
  source: '0x290ae0178314705d95e504ea94ce052fb550b613'
  file: project/contracts/PaniniNfts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole adds a role holder; the role's admin role may call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: role-admin
  call: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: admin-safe
  call: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x37658b240700197026c17db1af31a078c43f276f'
  is: 'true'
  says: the owner Safe 0x37658b24 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: safe-threshold
  call: '0x37658b240700197026c17db1af31a078c43f276f'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 owner signatures
  for:
  - evidence-3
- id: safe-owners
  call: '0x37658b240700197026c17db1af31a078c43f276f'
  fn: getOwners()(address[])
  is:
  - '0xccef2622ded54f9bbb2932d0ff702da559218ccc'
  - '0x17122c454482a783167bfb65c0852b0d034e4da1'
  - '0xfd8e8c43ffb401fbb778d39b18e2cce1ffc9840c'
  - '0x06ae95b03469f81f7c8f3b26af18848cdc46e11a'
  says: the Safe has 4 owners
  for:
  - notes
- id: owner
  call: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  fn: owner()(address)
  is: '0x37658b240700197026c17dB1AF31A078C43f276F'
  says: the contract's owner is the Safe 0x37658b24
  for:
  - notes
- id: mint-off
  call: '0x23ae7a05f598fc234ee9dbef04033080dea8ab19'
  fn: isMintingEnabled()(bool)
  is: 'false'
  says: direct operator minting is off at the block
  for:
  - notes
- id: renounce
  source: '0x290ae0178314705d95e504ea94ce052fb550b613'
  file: project/contracts/PaniniNfts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 178
  has: function renounceRole(bytes32 role, address callerConfirmation) public virtual {
  says: a role holder can give up its own role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-23ae7a05-r, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Panini NFT bridge proxy (runs PaniniBlockchain 0x290ae017): batchMintOrUnlock and batchLockNFT accept
    only an ECDSA signature from a PANINI_NFT_OPERATOR holder, with no ERC-1271 path. INFORMATIONAL PQ-17 migration
    notice: each signature expires within minutes and the operator can void pending ones by renouncing, so only
    the operator moving its own account to code breaks it; then the 175 escrowed NFTs stay locked until a new operator
    is granted. Fix: the 3-of-4 owner Safe 0x37658b24 holds DEFAULT_ADMIN_ROLE and can grantRole a new operator
    first (it also owns the ProxyAdmin). Path live at the block (not paused, operator 0xbc2c81b4 signed nonce 626
    on 2026-11-09). Refuter agreed; no corrections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (PaniniNFTs.sol:447-451) needs an ECDSA operator; hasRole, paused() false, escrow 175 and the admin Safe's grantRole read at the block back each claim"
  claims: "73587d15fed038f4f5f26f776b813b827242c598204c791a002ba56792a8fc6d"
related: []
---

## What happens

This NFT bridge locks and unlocks users' tokens against an operator's ECDSA signature. It is not paused; the operator signs requests. If the operator's account takes real code, its signatures fail and 175 escrowed NFTs stay locked until a new operator is added. An EIP-7702 delegation still works.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x290ae0178314705d95e504ea94ce052fb550b613#code) recovers the signer with ECDSA and accepts it only if it holds the operator role.
- [A request signed by the operator 0xbc2c…2394](https://etherscan.io/tx/0x9a5742a744d6c3e7d6880d4e45628bc22227edcf97a8df0af5d71c8f33cf62ed) unlocked tokens; the operator's account has no code.
- [grantRole](https://etherscan.io/address/0x23ae7a05f598fc234ee9dbef04033080dea8ab19#code) adds an operator; the admin role is held by the owner's 3-of-4 Safe.

## Reviewer notes

### Mechanism

The proxy 0x23ae7a05 runs PaniniBlockchain (0x290ae017). batchMintOrUnlock (PaniniNFTs.sol 343-393) and batchLockNFT (407-436) build a message with the caller, token ids, nonce and expiry and require _verifySignature (444-452): ECDSA.recover of the eth-signed hash, then hasRole(PANINI_NFT_OPERATOR, signer). batchMintOrUnlock mints missing ids or transfers ids the contract escrows back to the caller (388); batchLockNFT moves the caller's tokens into the contract (433). Under EIP-8151 the recovery fails for an operator whose account has real code, so both bridge paths stop until another operator is granted. The operator role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero), held by the owner Safe 0x37658b24 (Safe 1.5.0, threshold 3 of 4 owners); grantRole (AccessControlUpgradeable 143) adds a new operator. The same Safe owns the ProxyAdmin 0xbee6dfd7 and can upgrade. Guards read at the block: paused() false (a pause by a PANINI_NFT_MANAGER blocks mints and unlocks, not locks; unpause by a manager); nonce 626 used by the 2026-11-09 request; expiry per signature. isMintingEnabled is false, which gates only the operator's direct safeMint and batchMint, not the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: neither isValidSignature selector is in the implementation's code, and _verifySignature has no code branch (lines 444-452).
- Ruled out: another way to unlock escrowed tokens: only batchMintOrUnlock transfers tokens out of the contract's own balance (line 388); an operator with code can still mint directly with safeMint or batchMint, but only while the owner keeps minting enabled, which is off at the block.
- Ruled out: a rated signature-rechecked finding: an unlock signature carries a short expiry and the operator can void every pending one without migrating (renounceRole, AccessControlUpgradeable 178), as can the admin with revokeRole; so migrating adds nothing a holder relies on.
- Ruled out: the implementation 0x290ae017 alone: it was never initialized and its rows were removed; this proxy is the address in use.
- Ruled out: a separate sender-gas-limits row exists for this proxy (the 2026-11-09 request used 1,047,428 of its 1,069,234 gas limit); it is not folded into this notice.
- Ruled out: other operators: the role is not enumerable, so further holders cannot be listed without logs; 0xbc2c81b4 is the one that signed the request read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
