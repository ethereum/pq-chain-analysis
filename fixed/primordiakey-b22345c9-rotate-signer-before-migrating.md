---
id: primordiakey-b22345c9-rotate-signer-before-migrating
format: 2
title: PrimordiaKey never initialized; signer must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code after setup; an admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  name: PrimordiaKey
  code: verified
  code_url: https://etherscan.io/address/0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Initialize with a signer that can be replaced, and set a new signer with setSigner before the signer account
  takes real code.
evidence_level: source
checks:
- id: code
  code: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  is: contract
  bytes: 14373
  says: the address holds 14,373 bytes of contract code
  for:
  - notes
- id: init-slot
  storage: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  slot: '0x0'
  is: 0
  says: 'the initializer version slot reads 0: initialize was never called'
  for:
  - what
- id: init-source
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: contracts/PrimordiaKey.sol
  line: 60
  has: external initializer
  says: initialize has no guard beyond the initializer modifier
  for:
  - evidence-1
  - what
- id: init-open
  call: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  data: '0xa71b15c400000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000dd00000000000000000000000000000000000000000000000000000000000000ee0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: initialize with valid arguments from an arbitrary caller succeeds at the block
  for:
  - action
  - evidence-1
  - what
- id: init-sets-signer
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: contracts/PrimordiaKey.sol
  line: 69
  has: signer = signer_;
  says: initialize writes its signer_ argument into the signer slot
  for:
  - action
  - what
- id: init-admin
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: contracts/PrimordiaKey.sol
  line: 66
  has: __AdminManager_init_unchained();
  says: initialize calls the admin manager initializer
  for:
  - evidence-1
  - what
- id: admin-write
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: '@chocolate-factory/contracts/admin-manager/AdminManagerUpgradable.sol'
  lines:
  - 13
  - 15
  has: _admins[msg.sender] = true;
  says: the initializer hook makes the caller an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-admin
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: '@chocolate-factory/contracts/admin-manager/AdminManagerUpgradable.sol'
  lines:
  - 28
  - 30
  has: require(isAdmin(msg.sender), "Not an admin");
  says: onlyAdmin requires a stored admin for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: contracts/PrimordiaKey.sol
  lines:
  - 140
  - 142
  has: function setSigner(address signer_) external onlyAdmin
  says: setSigner replaces the signer and requires an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: contracts/PrimordiaKey.sol
  line: 268
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, signature_);
  says: the mint request modifier recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: compare-mint
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: contracts/PrimordiaKey.sol
  line: 269
  has: require(recoveredSigner == signer, "Unauthorized mint request");
  says: a mint request requires the recovered signer to equal the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: compare-whitelist
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: contracts/PrimordiaKey.sol
  line: 281
  has: recoveredSigner == signer,
  says: a whitelist mint request requires the recovered signer to equal the stored signer
  for:
  - evidence-2
  - what
- id: ecdsa-recover-fn
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 88
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address)
  says: recover returns the address ecrecover gives and reverts on error
  for:
  - what
- id: ecdsa-zero
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: ecrecover returning nothing is treated as an invalid signature
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa-revert
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: the ECDSA library reverts when recovery returns nothing
  for:
  - justification
  - what
- id: signer-zero
  call: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the stored signer is the zero address: no signing key is set'
  for:
  - evidence-3
  - what
- id: owner-zero
  call: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'owner() is zero: ownership was never initialized'
  for:
  - notes
- id: max-supply
  call: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  fn: maxSupply()(uint256)
  is: 0
  says: 'maxSupply() is 0: no supply was configured'
  for:
  - evidence-3
  - what
- id: total-supply
  call: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 0
  says: 'totalSupply(1) is 0: no token has been minted'
  for:
  - evidence-3
  - what
- id: paused
  call: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  fn: paused()(bool)
  is: false
  says: paused() is false, not the paused state initialize sets
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  is: 0
  says: the address holds no ETH at the block
  for:
  - evidence-3
  - what
- id: no-1271-final
  bytecode: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  has: 1626ba7e
  absent: true
  says: the runtime code lacks the final ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  has: 20c13b0b
  absent: true
  says: the runtime code lacks the legacy ERC-1271 selector
  for:
  - notes
- id: mint-reverts
  call: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  data: '0xa2078cc70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a mint request with a zero signature reverts ''ECDSA: invalid signature'' at the block'
  for:
  - notes
- id: paper-mint
  source: '0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24'
  file: contracts/PrimordiaKey.sol
  lines:
  - 216
  - 221
  has: msg.sender == 0xd447B0221b29aBb7f61cD4D6Ce15909dc7E6239b
  says: paperMint's direct path accepts three fixed paper-minter addresses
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
- who: r-b22345c9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): PrimordiaKey is uninitialized at block 26,438,999:
    no admin or signer, maxSupply 0, totalSupply 0, paused false and no ETH. initialize is open from any caller
    and sets the caller as admin with a signer they choose, so the path is dormant, not closed. Mint requests need
    that signer''s ECDSA signature; an admin can set a new signer with setSigner before the signer account takes
    real code; no ERC-1271 path. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show uninitialized PrimordiaKey, open initialize, ECDSA signer check, admin-only setSigner, no ERC-1271; dormant path stated."
  claims: "c1310f0f4dbe2ac5c5cd23182d55e655a809cb8c9a048b1afc8f4ffcd0544281"
related: []
---

## What happens

This PrimordiaKey is uninitialized: no admin or signer, no supply and no ETH. Anyone can initialize it and become admin with a signer they choose. Mint requests then need that signer's ECDSA signature; an admin can set a new signer before the signer account takes real code.

## Evidence

- [initialize](https://etherscan.io/address/0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24#code) is public with its initializer guard unset, so anyone can set up the contract with an admin and signer.
- [Mint requests](https://etherscan.io/address/0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24#code) require a signature recovering with ECDSA to the stored signer; setSigner requires an admin.
- [The contract](https://etherscan.io/address/0xb22345c9f1a603fa69a4ff910c268eb2f74c4a24#readContract) reports signer() zero, maxSupply 0, totalSupply(1) 0 and no ETH at the block.

## Reviewer notes

### Mechanism

PrimordiaKey is a standalone contract with its own 14,373 bytes of code (no proxy, clone or copy in the study's inventory). initialize (PrimordiaKey.sol lines 52-74) is external initializer; slot 0 reads 0 at the block, so it can run once from any caller: __AdminManager_init_unchained makes the caller an admin (AdminManagerUpgradable.sol line 14), _pause() pauses, and signer is set to the signer_ argument (line 69). At the block signer() and owner() are zero, maxSupply() is 0, totalSupply(1) is 0, paused() is false and the address holds no ETH. onlyAuthorizedMint (lines 262-271) and onlyAuthorizedWhitelistMint (lines 273-285) recover with ECDSAUpgradeable.recover and require recoveredSigner == signer (lines 269, 281); OZ ECDSAUpgradeable reverts when ecrecover returns address(0) (lines 139-141, 27). setSigner (lines 140-142) is onlyAdmin. Under EIP-8151 ecrecover returns nothing for an account with real code, so a signer account with real code stops counting until an admin sets a new signer; a 7702 delegation still recovers. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a live signed path at the block: the initializer slot reads 0, signer() is zero, maxSupply() is 0, totalSupply(1) is 0 and a mint call reverts 'ECDSA: invalid signature'; the path is dormant because initialize is open to any caller, not closed.
- Ruled out: an implementation or proxy: the address is a standalone PrimordiaKey with its own code; no proxy slot is set and the study's inventory lists no copy running it.
- Ruled out: an ERC-1271 path for a signer with real code: both isValidSignature selectors are absent from the runtime code, and the modifiers call ECDSAUpgradeable.recover directly.
- Ruled out: a direct mint path that replaces the signed mints: paperMint (lines 132-138) mints for three fixed paper-minter addresses without a signature and does not use the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
