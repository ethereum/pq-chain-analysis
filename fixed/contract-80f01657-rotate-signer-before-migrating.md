---
id: contract-80f01657-rotate-signer-before-migrating
format: 2
title: Bridge signers must be replaced before their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  code: bytecode
  code_url: https://etherscan.io/address/0x80f016574ccc725c27782f3f528558a9df4ae2e5#code
  proxy_of: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9b351d06e1bf6ab11cdc72ab661d02d6fc269f21'
value:
  usd: 1047
  basis: held
activity: {}
impact: liveness
action: Replace any signer key with addSigner and removeSigner before moving that signer's account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) on a 65-byte signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  bytecode: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds OpenZeppelin's ECDSA upper-half s limit, the library that wraps ecrecover
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: is-signer-fn
  selector: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  fn: isSigner(address)
  says: the code has isSigner, the signer set lookup
  for:
  - what
- id: add-fn
  selector: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  fn: addSigner(address)
  says: the code has addSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-fn
  selector: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  fn: removeSigner(address)
  says: the code has removeSigner
  for:
  - action
  - evidence-2
- id: add-owner-only
  call: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  fn: addSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: addSigner refuses a caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
- id: remove-owner-only
  call: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  fn: removeSigner(address)
  args:
  - '0xa998f18Fb5FE798a8f85574362Eb9cAd9204b43E'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: removeSigner refuses a caller that is not the owner
  for:
  - action
  - evidence-2
- id: owner
  call: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  fn: owner()(address)
  is: '0xa804873d76C0F449D5689cE275a986418E14a36d'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-code
  code: '0xa804873d76c0f449d5689ce275a986418e14a36d'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
- id: len
  call: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  fn: getSignerLength()(uint256)
  is: '3'
  says: the signer set has three members at the block
  for:
  - what
- id: signer-1
  call: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  fn: isSigner(address)(bool)
  args:
  - '0x9e19b52caA8c86568b2d2B43E981CAF4bE1dD67E'
  is: 'true'
  says: signer 1 is in the set at the block
  for:
  - what
- id: signer-1-code
  code: '0x9e19b52caa8c86568b2d2b43e981caf4be1dd67e'
  is: empty
  says: 'signer 1''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: signer-2
  call: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  fn: isSigner(address)(bool)
  args:
  - '0xb87f548Fe0CfD057605E6c59283c8BD436554006'
  is: 'true'
  says: signer 2 is in the set at the block
  for:
  - what
- id: signer-2-code
  code: '0xb87f548fe0cfd057605e6c59283c8bd436554006'
  is: empty
  says: 'signer 2''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: signer-3
  call: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  fn: isSigner(address)(bool)
  args:
  - '0xa998f18Fb5FE798a8f85574362Eb9cAd9204b43E'
  is: 'true'
  says: signer 3 is in the set at the block
  for:
  - what
- id: signer-3-code
  code: '0xa998f18fb5fe798a8f85574362eb9cad9204b43e'
  is: empty
  says: 'signer 3''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: bridge-fee-fn
  selector: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  fn: withdrawBridgeFee(address)
  says: the code has withdrawBridgeFee, the bridge fee payout
  for:
  - notes
- id: bridge-fee-total
  selector: '0x60da404dfc80fc8e405ca3302b116afafe397718'
  fn: getTotalBridgeFee()
  says: the code has getTotalBridgeFee
  for:
  - notes
- id: fee-total-now
  call: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  fn: getTotalBridgeFee()(uint256)
  is: '580000000000000000'
  says: the bridge fee total at the block is 0.58 ETH
  for:
  - what
- id: fee-total-then
  call: '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  fn: getTotalBridgeFee()(uint256)
  at: 22000000
  is: '580000000000000000'
  says: 'the same fee total at block 22,000,000: nothing was added since'
  for:
  - what
- id: balance-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80f016574ccc725c27782f3f528558a9df4ae2e5'
  is: '580000000000000000'
  says: the proxy holds exactly the fee total in ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-80f01657, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity/idleness: the card says activity not established but the fee total and ETH balance (0.58)
    are unchanged from block 22,000,000 to the block; it should say the bridge looks idle, with those two checks;
    children and breaks-by-itself could not be checked: implementation unverified, no replay in the dossier (the
    card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge signers must be replaced before their account takes real code. This bridge recovers each signature
    with ECDSA and looks the signer up in a set its owner manages. It never asks a signer''s code: one that takes
    real code stops counting; a 7702 delegation works. Its three signers are plain accounts; its fee total and ETH
    (0.58) are unchanged since block 22M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness,
    whose None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, no-1271 and no-1271-legacy checks pass; owner-only addSigner/removeSigner revert for others; three codeless signers; no other card."
  claims: "849d299e70beef5f0d86eb96c113ff8dee7d09cbcf9d3aa5c2a9bebd7fce15fb"
related: []
---

## What happens

This bridge recovers each signature with ECDSA and looks the signer up in a set its owner manages. It never asks a signer's code: one that takes real code stops counting; a 7702 delegation works. Its three signers are plain accounts; its fee total and ETH (0.58) are unchanged since block 22M.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x60da404dfc80fc8e405ca3302b116afafe397718#code) recovers signatures with ECDSA and never calls a signer's code (no ERC-1271).
- [addSigner and removeSigner](https://etherscan.io/address/0x80f016574ccc725c27782f3f528558a9df4ae2e5#readProxyContract) change the signer set and refuse every caller but the owner.

## Reviewer notes

### Mechanism

Unverified implementation 0x60da…7718 behind a TransparentUpgradeableProxy. Read from the bytecode: a function takes a message struct and a list of signatures; for each it calls ECDSA.recover (OpenZeppelin 4.x: 65-byte signature, high-s check, ecrecover staticcall with all gas), requires the result to be in the signer set (the set read by isSigner, slot 0xfd length and slot 0xfe index map), and rejects a repeat. No ERC-1271 selector appears, so an account with code is never asked. addSigner/removeSigner are onlyOwner (Ownable, owner() read at the block); removeSigner needs more than one signer left. Owner functions use msg.sender, so the owner moving to real code does not stop them. Bridge identity is read from selectors only (getBridgeFee, withdrawBridgeFee, isMintableToken, MESSAGE_TYPEHASH).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for ecrecover: the staticcall forwards GAS (PQ-14 does not apply).
- Ruled out: an ERC-1271 path for signers with code: no isValidSignature selector in the code.
- Ruled out: the implementation address itself: not in use alone; this row is the proxy in use.

### Questions

- The implementation has no verified source. That the recovered address is looked up in the signer set, and how many signatures an execution needs, are read from its bytecode, not stated in source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
