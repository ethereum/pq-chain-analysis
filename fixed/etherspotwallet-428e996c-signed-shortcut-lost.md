---
id: etherspotwallet-428e996c-signed-shortcut-lost
format: 2
title: Owner whose account takes real code loses signed operations on this wallet
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can still call the wallet directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x428e996c3511edad29aa3d74b54ffe20b5758707'
  name: EtherspotWallet
  code: verified
  code_url: https://etherscan.io/address/0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20#code
  proxy_of: '0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20'
  copies: 11
  family: 76fc288325b8c8d68cd409a197fa98f6
  upgradeable: 'yes'
value:
  usd: 15
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner's account takes real code, act by calling execute directly, or add another owner with addOwner.
evidence_level: source
checks:
- id: validate
  source: '0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20'
  file: src/wallet/EtherspotWallet.sol
  line: 161
  has: if (!isOwner(hash.recover(userOp.signature)))
  says: a user operation is valid only when its ECDSA-recovered address is an owner
  for:
  - evidence-1
  - justification
  - what
- id: isvalid
  source: '0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20'
  file: src/wallet/EtherspotWallet.sol
  lines:
  - 86
  - 88
  has: address owner = ECDSA.recover(hash, signature);
  says: isValidSignature answers success only for an ECDSA-recovered owner
  for:
  - evidence-1
  - what
- id: exec
  source: '0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20'
  file: src/wallet/EtherspotWallet.sol
  lines:
  - 48
  - 53
  has: onlyOwnerOrEntryPoint(address(entryPoint()))
  says: execute is open to the entry point or an owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: batch
  source: '0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20'
  file: src/wallet/EtherspotWallet.sol
  lines:
  - 56
  - 60
  has: function executeBatch(
  says: executeBatch takes the same modifier
  for:
  - evidence-2
- id: modifier
  source: '0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20'
  file: src/access/AccessController.sol
  lines:
  - 48
  - 52
  has: msg.sender == _entryPoint || isOwner(msg.sender),
  says: the modifier accepts a direct call whose sender is an owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-owner
  source: '0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20'
  file: src/access/AccessController.sol
  lines:
  - 64
  - 66
  has: function addOwner(address _newOwner) external onlyOwner {
  says: an owner, or the wallet itself, can add another owner
  for:
  - action
- id: only-owner
  source: '0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20'
  file: src/access/AccessController.sol
  lines:
  - 27
  - 33
  has: isOwner(msg.sender) || msg.sender == address(this),
  says: onlyOwner accepts an owner calling directly or the wallet calling itself
  for:
  - action
- id: owner-count
  call: '0x428e996c3511edad29aa3d74b54ffe20b5758707'
  fn: ownerCount()(uint256)
  is: '1'
  says: the wallet has one owner
  for:
  - what
  - whose
- id: is-owner
  call: '0x428e996c3511edad29aa3d74b54ffe20b5758707'
  fn: isOwner(address)(bool)
  args:
  - '0x74d7680da3ae0d508358681785713221596848b3'
  is: 'true'
  says: 0x74d7...48b3 is an owner
  for:
  - what
  - whose
- id: owner-code
  code: '0x74d7680da3ae0d508358681785713221596848b3'
  is: empty
  says: the owner's account has no code today
  for:
  - what
- id: owner-nonce
  nonce: '0x74d7680da3ae0d508358681785713221596848b3'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: guardians
  call: '0x428e996c3511edad29aa3d74b54ffe20b5758707'
  fn: guardianCount()(uint256)
  is: '0'
  says: the wallet has no guardians
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x428e996c3511edad29aa3d74b54ffe20b5758707'
  is: '6402585872440858'
  says: the wallet holds about 0.0064 ETH
  for:
  - whose
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x428e996c3511edad29aa3d74b54ffe20b5758707'
  is: '3322927'
  says: the wallet holds 3.32 USDC
  for:
  - whose
- id: ep-deposit
  call: '0x428e996c3511edad29aa3d74b54ffe20b5758707'
  fn: getDeposit()(uint256)
  is: '11268263929204471'
  says: the wallet has about 0.0113 ETH deposited at its entry point
  for:
  - notes
- id: entry-point
  call: '0x428e996c3511edad29aa3d74b54ffe20b5758707'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet trusts EntryPoint v0.6
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-428e996c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Etherspot single-owner smart wallet: it loses only its ECDSA-signed user operations and ERC-1271
    checks once the owner''s account takes real code; the owner keeps every act, including adding a new owner, by
    calling execute and executeBatch directly. Moved from rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost
    (PQ-19), INFORMATIONAL, re-rated from the old LOW. The refuter agreed. 10 other addresses run this code, each
    its own wallet with its own owner; none is named in the dossier, so no rows are added.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EtherspotWallet.sol:161 and 86-88 accept only an ECDSA-recovered owner; execute (onlyOwnerOrEntryPoint, AccessController:48-52) stays open to the owner directly, as PQ-19 requires."
  claims: "42210d3ca22562b6887c6c19a53d81530964e1db0307dcfa99d204f0e3b66778"
related: []
---

## What happens

This Etherspot wallet has one owner, who acts by an ECDSA-signed user operation or by calling execute directly. If that owner's account takes real code, its signed operations and signatures stop counting; direct calls keep working, and an EIP-7702 delegation still signs.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20#code) accepts a user operation only when the ECDSA-recovered address is an owner; isValidSignature does the same.
- [execute and executeBatch](https://etherscan.io/address/0xfb32cef50cfb0a0f9f6d37a05828b2f56efdfe20#code) also accept a direct call from an owner.

## Reviewer notes

### Mechanism

The proxy runs EtherspotWallet. _validateSignature (lines 156-164) prefixes userOpHash, recovers it with OpenZeppelin ECDSA (ecrecover, all gas forwarded) and returns SIG_VALIDATION_FAILED unless isOwner(recovered). isValidSignature (lines 82-91) recovers the hash the same way and answers 0x1626ba7e only for an owner; it never asks an owner with code through ERC-1271. execute and executeBatch take onlyOwnerOrEntryPoint (AccessController lines 222-228), which accepts msg.sender == an owner, so an owner keeps every act it can do through user operations by calling directly. The same owner key gates addOwner, removeOwner, addGuardian, withdrawDepositTo and upgrades (_authorizeUpgrade, onlyOwner, plus the factory's checkImplementation); onlyOwner also accepts msg.sender == the owner, so none of these needs a signature. At the block the wallet has one owner, 0x74d7...48b3, an account with no code that has never sent a transaction itself, and no guardians, so guardian recovery (which needs three) is not available. It holds 0.0064 ETH and 3.32 USDC, and 0.0113 ETH of deposit at EntryPoint v0.6.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an owner with code: isValidSignature and _validateSignature use ECDSA only (lines 86, 161).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas (ECDSA.sol line 139); the dossier lists no replay, so no transaction is known to fail under the change by itself.
- Ruled out: an unused implementation: this address is an EIP-1967 proxy with its own initialized state and owner (isOwner true, ownerCount 1).
- Ruled out: the old placement on addGuardian/removeGuardian as the trusted key set: guardians are never recovered from a signature; they act by direct call (guardianPropose, guardianCosign), and this wallet has none.
- Ruled out: PQ-17: the owner can do the same acts by a direct call to execute or executeBatch, so the notice is the lost signed path (patterns.md, rule 3).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
