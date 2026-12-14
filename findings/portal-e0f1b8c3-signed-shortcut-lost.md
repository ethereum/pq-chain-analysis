---
id: portal-e0f1b8c3-signed-shortcut-lost
format: 2
title: Portal users whose accounts take real code lose gasless openFor, keep open
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; that user can still open the same intent directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  name: Portal
  code: verified
  code_url: https://etherscan.io/address/0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0#code
  copies: 2
  family: 0510093277757e683c009202e62a427d
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users whose accounts will take real code to use open or publishAndFund, not signed orders.
evidence_level: source
checks:
- id: openfor
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 99
  - 101
  has: if (!_validateOrderSig(order, signature)) {
  says: openFor reverts unless the order's signature checks out
  for:
  - evidence-1
  - what
- id: no-caller-check
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 78
  - 82
  has: ) external payable {
  says: 'openFor is external with no caller check: anyone holding the signed order can send it'
  for:
  - what
- id: funder
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 109
  - 115
  has: order.user
  says: openFor publishes and funds the intent from the user named in the order
  for:
  - what
- id: validate
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 171
  - 174
  has: return signer == order.user;
  says: the recovered signer must equal the user named in the order
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - what
- id: open
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 48
  - 62
  has: msg.sender
  says: open publishes and funds an intent from the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: publish
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/IntentSource.sol
  lines:
  - 296
  - 310
  has: msg.sender
  says: publishAndFund publishes and funds an intent from the caller with no signature
  for:
  - action
  - evidence-2
  - justification
- id: sel-openfor
  selector: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  fn: openFor((address,address,uint256,uint256,uint32,uint32,bytes32,bytes),bytes,bytes)
  says: openFor is in the deployed code
  for:
  - what
- id: no-1271
  bytecode: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: deployed
  code: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  is: empty
  at: 23392176
  says: no code before block 23,392,177
  for:
  - what
- id: nonce-deploy
  nonce: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  is: 3
  at: 23392177
  says: the Portal's nonce is 3 at its deployment block, after the constructor deployed the vault implementation
    and the Executor
  for:
  - what
- id: nonce-now
  nonce: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  is: 3
  says: 'the nonce is still 3 at the block: the Portal has deployed no vault since'
  for:
  - what
- id: ctor-deploys
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/IntentSource.sol
  line: 58
  has: VAULT_IMPLEMENTATION = address(new Vault());
  says: the constructor deploys the vault implementation
  for:
  - notes
- id: withdraw-deploys
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/IntentSource.sol
  lines:
  - 456
  - 460
  has: IVault vault = IVault(_getOrDeployVault(intentHash));
  says: a completed withdraw deploys the intent's vault when it has none
  for:
  - what
- id: refund-deploys
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/IntentSource.sol
  lines:
  - 504
  - 508
  has: IVault vault = IVault(_getOrDeployVault(intentHash));
  says: a refund deploys the intent's vault when it has none
  for:
  - what
- id: clone
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/IntentSource.sol
  lines:
  - 844
  - 851
  has: VAULT_IMPLEMENTATION.clone(intentHash)
  says: a vault with no code is deployed by the Portal as a clone
  for:
  - notes
- id: version
  call: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  fn: version()(string)
  is: '3.0'
  says: this Portal reports version 3.0
  for:
  - notes
- id: version-other
  call: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  fn: version()(string)
  is: '2.6'
  says: the other Portal reports version 2.6
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  is: '0'
  says: the Portal holds no ETH
  for:
  - notes
- id: openfor-deadline-only
  source: '0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 83
  - 85
  has: if (block.timestamp > order.openDeadline) {
  says: openFor's only time gate is each order's own deadline
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-e0f1b8c3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Portal 0xe0f1b8c3 (Eco intents, version 3.0). openFor recovers the order''s signer with OZ ECDSA.recover,
    which reverts on a zero recovery, and requires it to equal order.user. It then funds the intent from that user''s
    allowance. There is no ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code. open and publishAndFund
    do the same act from msg.sender with no signature. There is no owner and no pause, and each order''s deadline
    is its only time gate, so the path is live. The Portal holds no ETH at block 26,438,999. Its nonce is 3 at its
    deployment block 23,392,177 and still 3 at block 26,438,999, so it has deployed no vault: no intent has been
    withdrawn or refunded here. Rated INFORMATIONAL PQ-19 migration notice, liveness. 0xec000064 runs a different
    Portal (version 2.6) with its own card. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms live ECDSA-only openFor and equivalent direct open; pinned nonce checks support no withdrawals or refunds, and no duplicate is listed."
  claims: "0462fa77ac04db972f62beeef6cf9178dccf9b048b7a5bc23a2244de3c08aceb"
related: []
---

## What happens

Anyone holding a user's ECDSA-signed order can open and fund its intent here (openFor); the user can do the same itself with open. A user whose account takes real code loses openFor and keeps open; an EIP-7702 delegation keeps openFor. No intent has ever been withdrawn or refunded here.

## Evidence

- [openFor](https://etherscan.io/address/0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0#code) recovers the order's signer with ECDSA and reverts unless it equals the user named in the order.
- [open and publishAndFund](https://etherscan.io/address/0xe0f1b8c31ba2a3d10a1b38237e812acac1e733a0#code) publish and fund the same intent from the caller, with no signature.

## Reviewer notes

### Mechanism

Portal inherits IntentSource and Inbox; IntentSource implements OriginSettler. openFor (OriginSettler.sol lines 78-118) is external with no caller check. It checks the order's open deadline, settler address, chain and order type, then _validateOrderSig (lines 154-175) builds the EIP-712 hash of the gasless order, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, ECDSA.sol line 142, no fixed gas amount; a zero recovery reverts) and returns signer == order.user; on false openFor reverts (lines 99-101). It then calls _publishAndFund with order.user as the funder (lines 109-115), which pulls the reward tokens from that user's allowance to the Portal (IntentSource.sol lines 665-685). open (OriginSettler.sol lines 48-66) and publishAndFund (IntentSource.sol lines 296-310) run the same _publishAndFund with msg.sender as the funder and no signature. The contract has no owner and no pause, so openFor is open at the block. Vaults are CREATE2 clones deployed by the Portal on withdraw, refund, recoverToken and fundFor; the constructor deploys the vault implementation and the Executor, which leaves the nonce at 3.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount.
- Ruled out: another signed path in this code: fundFor and publishAndFundFor use a Permit2-like contract's allowance and recover nothing here; Inbox, Executor and the vaults recover nothing.
- Ruled out: a locked balance: a user with real code keeps open, publishAndFund and fund by direct calls; the Portal holds no ETH at the block.
- Ruled out: the old LOW rating: a user must move its own account to real code first, so this is a migration notice.
- Ruled out: a closed path: no owner, pause or global switch guards openFor; its only time gate is each order's own deadline.
- Ruled out: another copy: 0xec000064576f9c95a8623bc0eff3db6d296ea6df runs a different Portal (version 2.6, its own card); this address reports version 3.0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
