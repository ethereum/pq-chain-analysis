---
id: contract-c0db9318-rotate-signer-before-migrating
format: 2
title: Kernel account's owner key stops counting if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  code: bytecode
  code_url: https://etherscan.io/address/0xc0db9318fe28bfff80e5049f28f0177e30eaf143#code
  proxy_of: '0x19f4147568d76b8a68b3755589ecd09a6b97acb7'
  copies: 1
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Before the owner's account takes real code, set a new owner or move the ETH out with an operation it signs.
evidence_level: bytecode
checks:
- id: owner
  storage: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  slot: '0xd318947a5141cb9437d15ca9eca0d0a2e487b963a10d2982fd1611a33d45d3c4'
  is: '0x000000000000000000000000f6efd02aa4ca25267d389e54e63f3a763d48e3e2'
  says: the account's own storage holds owner 0xf6efd02a... in the slot the validator code reads for this account
  for:
  - what
  - whose
- id: validator
  storage: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  slot: '0x439ffe7df606b78489639bc0b827913bd09e1246fa6802968a5b3694c53e0dd9'
  is: '0x0000417f5a41305ddc99d18b5e176521b468b2a31b8600000000000000000000'
  says: the Kernel storage names 0x417f5a41... as the account's default validator
  for:
  - notes
- id: sig-other
  call: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: isValidSignature refuses a valid ECDSA signature by a key that is not the stored owner
  for:
  - evidence-1
  - what
- id: sig-owner
  call: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xc0db9318fe28bfff80e5049f28f0177e30eaf143':
      stateDiff:
        '0xd318947a5141cb9437d15ca9eca0d0a2e487b963a10d2982fd1611a33d45d3c4': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the same signature is accepted once the signing key's address is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: op-other
  call: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0db9318fe28bfff80e5049f28f0177e30eaf1430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a451945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004500000000e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp, called by the EntryPoint, fails a user operation signed by a key that is not the stored
    owner
  for:
  - evidence-1
  - what
- id: op-owner
  call: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0db9318fe28bfff80e5049f28f0177e30eaf1430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a451945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004500000000e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  override:
    '0xc0db9318fe28bfff80e5049f28f0177e30eaf143':
      stateDiff:
        '0xd318947a5141cb9437d15ca9eca0d0a2e487b963a10d2982fd1611a33d45d3c4': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x000000000000ffffffffffff0000000000000000000000000000000000000000'
  says: the same user operation passes validation once the stored owner is the signing key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-owner
  call: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  data: '0x51945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf6efd02aa4ca25267d389e54e63f3a763d48e3e2'
  reverts_with: 'account: not from entrypoint'
  says: the owner's direct call to execute is refused
  for:
  - evidence-2
  - what
- id: direct-ep
  call: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  data: '0x51945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 0x
  says: the same execute call succeeds from the EntryPoint, so only a validated user operation runs the account
  for:
  - action
  - evidence-2
- id: rotate
  call: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  data: '0x55b14f50000000000000000000000000417f5a41305ddc99d18b5e176521b468b2a31b86000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000147e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 0x
  says: setDefaultValidator with a new owner's address succeeds when the EntryPoint runs it, that is in a user operation
    the owner signs
  for:
  - action
  - evidence-2
  - justification
- id: rotate-direct
  call: '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  data: '0x55b14f50000000000000000000000000417f5a41305ddc99d18b5e176521b468b2a31b86000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000147e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000'
  from: '0xf6efd02aa4ca25267d389e54e63f3a763d48e3e2'
  reverts_with: 'account: not from entrypoint or owner or self'
  says: the owner cannot call setDefaultValidator directly
  for:
  - evidence-2
  - what
- id: no1271-v
  selector: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the validator code never asks a signer through ERC-1271
  for:
  - notes
- id: ownernonce
  nonce: '0xf6efd02aa4ca25267d389e54e63f3a763d48e3e2'
  min: 182
  says: the owner has sent 182 transactions
  for:
  - notes
- id: ownercode
  code: '0xf6efd02aa4ca25267d389e54e63f3a763d48e3e2'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0db9318fe28bfff80e5049f28f0177e30eaf143'
  is: '1000000000000000'
  says: the account holds 0.001 ETH
  for:
  - what
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched earlier in
    the same transaction
  for:
  - what
- id: self-bundle
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c0db9318fe28bfff80e5049f28f0177e30eaf1430000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000030d4000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a451945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004500000000de389fab2635f93b2c5410b3f0d128b22bf185da4abfb29ffba5dd4e2266358840732630d16abae75882e8af82b1b9e562c2bf908c6cb51ea99c33a483c38a701b000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  override:
    '0xc0db9318fe28bfff80e5049f28f0177e30eaf143':
      stateDiff:
        '0xd318947a5141cb9437d15ca9eca0d0a2e487b963a10d2982fd1611a33d45d3c4': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: Multicall3, which has code, submits this owner-signed operation to EntryPoint v0.6 handleOps and it runs
  for:
  - notes
  - what
  - justification
  - action

- id: handleops-v06
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: contracts/core/EntryPoint.sol
  line: 92
  has: function handleOps(UserOperation[] calldata ops, address payable beneficiary) public nonReentrant {
  says: EntryPoint v0.6 handleOps is public, so a caller with code can send a bundle
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0db9318, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch fails; the owner loses its own funds and its code can vouch then call EntryPoint.handleOps
    itself (no caller gate), so the amended text covers it and the card belongs in fixed/; what-2: a third-party
    bundler is not forced; the owner can bundle its own operation after vouching; what-3/impact: the ETH does not
    stay in; funds-locked is not shown; title: ''must replace its key'' overstates; replacing is one way, a vouching
    wallet is another (the card was edited after this answer)'
- who: reader-178, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified ZeroDev Kernel 0.0.2 account accepting operations and signatures only when ECDSA recovers
    its stored owner 0xf6efd02a; a new owner is set only by an owner-signed user operation. PQ-17 INFORMATIONAL,
    covered by the amended text, so no unfixed. Correction by the reader on the refuter''s objection: the author''s
    unfixed no-vouch is dropped, because EntryPoint v0.6 handleOps has no caller gate and a contract with code submits
    this owner-signed operation and it runs (check self-bundle, from the refuter), so a migrated owner vouches and
    submits itself; title, justification, What happens and action reworded accordingly. Impact stays funds-locked
    for an owner that migrates to code that never vouches (direct calls are refused).'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Override calls show validation and isValidSignature pass only for the stored owner (sig-other/owner, op-other/owner); direct execute and setDefaultValidator are refused; Multicall3 can submit to EntryPoint v0.6 handleOps (self-bundle)."
  claims: "7838724e13f96eb281fa78b7d967198f6470eb9d820a3739cb3ad1e4dd24a51b"
- who: "CPerezz:lead-01a252b1.Fix4253, Claude Opus 5.5"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner/validator/sig/op checks confirm only the stored owner's ECDSA passes, direct-owner and rotate-direct revert, self-bundle shows Multicall3 can submit the owner-signed op; unfixed: no-vouch matches #3673's open ruling."
  claims: "e3e44674f08140dd25188b8b523ab5fe9467db7ec484d289c927f27b8453a418"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.6 handleOps itself (checks self-bundle, handleops-v06), so its coded wallet runs first and vouches for the signature; the owner is its sender."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner sends its own operation to EntryPoint v0.6 handleOps (check self-bundle); a coded owner account runs first and its wallet vouches; self-bundling is covered under the owner's 12-23 ruling"
  claims: "c82bcbe379f62e871c3cad333a94730bbb8d21a4030e7ddc76bab476c7057f46"

related: []
---

## What happens

This Kernel account holds 0.001 ETH and accepts its stored owner's ECDSA signature only in validation by EntryPoint v0.6; the owner's direct calls are refused. If the owner's account takes real code, the owner can bundle its own operation, so its wallet runs first and vouches.

## Evidence

- The [account](https://etherscan.io/address/0xc0db9318fe28bfff80e5049f28f0177e30eaf143#code) accepts a signature only when ECDSA recovers its stored owner; with another stored owner the same signature passes.
- The [account](https://etherscan.io/address/0xc0db9318fe28bfff80e5049f28f0177e30eaf143#code) refuses its owner's direct calls to execute and setDefaultValidator, which run only from the EntryPoint.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation 0x19f41475... (unverified; name Kernel, version 0.0.2) is the account's initial code: validateUserOp (EntryPoint only) and isValidSignature run the default validator 0x417f5a41... by CALLCODE in the account's own context, and that code recovers the signer with ECDSA (raw hash, then eth-signed hash) and compares it with the owner stored in the account's slot keccak(account, 0), 0xf6efd02a..., an EOA with 182 transactions. Any other selector reaches the fallback, which writes the final Kernel 0.0.2 implementation 0x7939a966... (kept in slot address(this) and returned by getTempStorage) into the implementation slot, calls validator.enable with the stored owner, and delegates the call. There, execute runs only from the EntryPoint, and setDefaultValidator from the EntryPoint (or a caller the validator approves) installs a validator with new enable data, i.e. a new owner. eth_call with a state override of the owner slot shows the exact comparison: the same test signature is refused with the real owner and accepted with the test key stored. The owner can send EntryPoint v0.6 handleOps itself (checks self-bundle, handleops-v06), so its coded wallet runs first and vouches for the signature: covered by the amended text.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: the validator code has no isValidSignature selector and only one STATICCALL (the recovery).
- Ruled out: A direct path for the owner: execute and setDefaultValidator from 0xf6efd02a... revert at the block.
- Covered by the amended text: the owner's key is recovered in validateUserOp, and an owner with code can send handleOps itself, as Multicall3 does (checks self-bundle, handleops-v06); its coded wallet runs first and vouches for the signature.
- Ruled out: A plugin path (mode 1): getExecution for execute, setDefaultValidator and upgradeTo is empty and getDisabledMode is 0x00000000; enabling a plugin (mode 2) needs the default validator's ECDSA signature too.
- Ruled out: A break with nobody migrating: the owner's account has no code at the block, and validation forwards all gas to the validator; no fixed gas amount was seen.
- Ruled out: Unpriced tokens: not read; the card speaks only of the 0.001 ETH it holds.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: corrected after casparschwa's second reading on #4253
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the owner can bundle its own ERC-4337 operation on EntryPoint v0.6, so its wallet vouches; covered by the amended text, moves to fixed/.
