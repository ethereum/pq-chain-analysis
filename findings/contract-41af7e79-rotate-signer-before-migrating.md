---
id: contract-41af7e79-rotate-signer-before-migrating
format: 2
title: QuantSweep's fee signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed fee works only while the fee signer's account has no real code; the owner can set a replacement
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  label: 'QuantSweep: swap router'
  code: bytecode
  code_url: https://etherscan.io/address/0x41af7e794dee45eefab49b6c387eac9368d69c4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xefd3921a17b2f612142db52336eb41aaf3e935f3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Set a fresh fee signer with setFeeSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  is: contract
  bytes: 6512
  says: the router's runtime code, 6,512 bytes
  for:
  - notes
- id: ecrec
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers a signature by calling the ECDSA precompile, forwarding all its remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: 6004546001600160a01b03838116911614
  says: after the recovery the code loads slot 4 and requires the recovered address to equal that stored address
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: 7f3df2729ca775a2095c0959480d33d0e095a0fea1ad08deb5b01e5f38e9fd5a14
  says: the fee message is hashed under a fixed type hash, an EIP-712 typed message
  for:
  - notes
- id: domain
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: 7fecd4a1f3814943eb1793204fcf01fe4ca77a07e3661134b730cbe474bf237953
  says: the code carries a precomputed EIP-712 domain separator for this address on chain 1
  for:
  - notes
- id: domainname
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: 7f140c4005f663f34ca5053fbed822a975d383672629a282141dac8034c1ddaecc
  says: the domain's name hashes to keccak256('QuantSweep')
  for:
  - notes
- id: signer
  call: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  fn: feeSigner()(address)
  is: '0x369299e6ca50dd8cf4b5d02dfacb59384579ed80'
  says: the stored fee signer at the block
  for:
  - evidence-2
  - what
- id: signereoa
  code: '0x369299e6ca50dd8cf4b5d02dfacb59384579ed80'
  is: empty
  says: the fee signer's account has no code
  for:
  - evidence-2
- id: signernonce
  nonce: '0x369299e6ca50dd8cf4b5d02dfacb59384579ed80'
  is: 0
  says: the fee signer has never sent a transaction
  for:
  - evidence-2
- id: owner
  call: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  fn: owner()(address)
  is: '0xefd3921a17b2f612142db52336eb41aaf3e935f3'
  says: the contract's owner at the block
  for:
  - notes
- id: setfeesigner
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: 637e1aa17814
  says: the code dispatches a function with the selector of setFeeSigner(address)
  for:
  - action
- id: setguard
  call: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  data: '0x7e1aa178000000000000000000000000000000000000000000000000000000000000d5a1'
  from: '0x000000000000000000000000000000000000d5a1'
  reverts: true
  says: an account other than the owner calling setFeeSigner reverts
  for:
  - action
- id: setownerok
  call: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  data: '0x7e1aa178000000000000000000000000000000000000000000000000000000000000d5a1'
  from: '0xefd3921a17b2f612142db52336eb41aaf3e935f3'
  is: ''
  says: the owner calling setFeeSigner succeeds in simulation, so a live owner can set a replacement signer
  for:
  - action
  - justification
  - what
- id: feedefault
  call: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  data: '0xff2aee6f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000064'
  says: the owner's default fee setting is 100
  for:
  - evidence-3
  - what
- id: feebound
  call: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  data: '0x65fe45b4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000032'
  says: the owner's other fee setting is 50
  for:
  - notes
- id: feediv
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: '612710'
  says: the fee amount is a share of 10,000; that constant appears once, in the fee computation
  for:
  - what
- id: bounds
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: 5b60065461ffff6201000090910481169086161080610ae5575060065461ffff90811690861610155b
  says: the fee decision compares the signed fee against both halves of the fee settings
  for:
  - notes
- id: pull
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: 6323b872dd
  says: the code calls transferFrom, which is how the swap entry pulls the caller's input tokens
  for:
  - what
  - whose
- id: swap1
  tx: '0x39516d7877373e0c8b18a604993276417072498e6bccc5d56d026631e7483919'
  to: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  ok: true
  says: a real swap reached the router and succeeded
  for:
  - evidence-3
  - what
  - whose
- id: feelog
  logs: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  topic: '0x294ee9071cdc3d9f5d70fb66b332852f3537eac245e6bb083c46666e567a2b8c'
  from: 26395950
  to: 26395950
  min: 1
  has: '0x0000000000000000000000000000000000000000000000000000000000000064'
  says: the router's fee event in the block of that swap carries the fee 100, the owner's default setting
  for:
  - evidence-3
- id: no1271
  bytecode: '0x41af7e794dee45eefab49b6c387eac9368d69c4d'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the code, in both its plain form and the shifted form a recent
    OpenZeppelin compiles
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41af7e79, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QuantSweep swap router (unverified 6,512-byte runtime, bytecode evidence, so the card files as
    candidate): a swap fee below the 100/10,000 default is honored only with an ECDSA signature matching the stored
    feeSigner (slot 4, written only by the owner''s setFeeSigner), so once that signer''s account takes real code
    the recovery returns nothing and every swap falls back to the default fee until the owner installs a replacement
    key; an EIP-7702 delegation keeps verifying. PQ-17, INFORMATIONAL (the row was LOW): the migration-notice shape.
    The fee signer 0x369299e6CA50DD8cF4b5d02dFacb59384579Ed80 is a codeless EOA that never sent a transaction (presumed
    live); who controls it is unknown, so the action addresses the live owner 0xEfD3921A17B2F612142db52336eb41aaF3e935f3,
    whose sole power over the setter is proven by simulation (a non-owner call reverts, the owner''s succeeds).
    The router is in use (a real swap succeeded and its fee event carries the default in the cited block); no replay
    is published for this family, so no sender-gas-limit claim is made, and the one reverted swap in the window
    is left uncited. Corrections: the author''s OZ-5.6-shifted selector form is checked beside the plain one, and
    the failed/empty recovery''s fallback to the default fee is stated so nothing reverts. Refuter agreed with no
    objections (17 re-run checks, the full dispatcher read); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settled: all 22 checks ok at block 26,438,999; snippets decode as all-gas ecrecover + slot-4 compare; owner-only setFeeSigner simulates ok; ERC-1271 absent; no duplicate filed."
  claims: "d15cbbe3c935adce2d1b6bd607eb0ae4bbcadc130b6141ca42a6af98da4514d9"
related: []
---

## What happens

The router swaps the caller's tokens and takes a fee, 100 of 10,000 by default. A different fee needs a signature from the one stored fee signer, recovered with ECDSA. If the signer's account takes real code, the recovery returns nothing and swaps pay the default until the owner rotates it.

## Evidence

- [Its code](https://etherscan.io/address/0x41af7e794dee45eefab49b6c387eac9368d69c4d#code) recovers the fee signature with ECDSA and requires it to match the stored fee signer.
- The fee signer is [0x369299e6CA50DD8cF4b5d02dFacb59384579Ed80](https://etherscan.io/address/0x369299e6ca50dd8cf4b5d02dfacb59384579ed80), an account with no code that has never sent a transaction.
- A [swap](https://etherscan.io/tx/0x39516d7877373e0c8b18a604993276417072498e6bccc5d56d026631e7483919) through the router succeeded; its fee event shows the owner's default fee of 100.

## Reviewer notes

### Mechanism

The swap entry (selector 0xc0e06da9) is guarded by an OpenZeppelin v5 ReentrancyGuard and pulls each whitelisted input token from the caller with transferFrom. Every swap asks one fee decision: with no signature supplied, no stored fee signer, a past deadline, or a signed fee outside the two owner settings, it returns the default, the low 16 bits of slot 6, currently 100, and the router's fee event carries the share (Evidence's swap shows 100). Otherwise it hashes the fee message under a fixed type hash with the caller's address, the fee and a deadline, wraps it with a precomputed EIP-712 domain separator (name keccak256('QuantSweep'), chainId 1, verifyingContract the router; the constant equals the recomputed value) and recovers the signer by calling the ECDSA precompile with all remaining gas. It requires the recovered address to equal the address stored in slot 4 (feeSigner). Slot 4 has one writer in the code: setFeeSigner(address), guarded by OpenZeppelin Ownable (owner() = 0xEfD3921A17B2F612142db52336eb41aaF3e935f3, an EOA; a non-owner call reverts in simulation, the owner's succeeds). At the block the fee signer is 0x369299e6CA50DD8cF4b5d02dFacb59384579Ed80, an EOA with no code and transaction count 0. Under EIP-8151 the recovery of that account returns nothing once it holds real code (an EIP-7702 delegation still recovers), so the comparison fails and every signed fee falls back to the default; the owner can install a replacement without the old key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for a signer with code: the final isValidSignature selector is absent from the code, in both its plain form and the shifted form a recent OpenZeppelin compiles.
- Ruled out: No fixed gas on the recovery: the precompile call forwards all remaining gas, so this is not the fixed-gas pattern.
- Ruled out: One recovery only: the ECDSA call pattern appears once in the runtime code, in the fee path.
- Ruled out: The signed path is live, not dead: feeSigner() returns a real address at the block, and its only writer is the owner-only setter.
- Ruled out: No replay is published for this family, so no sender-gas-limit claim is made; the one failed swap in the traced window is not cited.
- Ruled out: The scanner lists no other address running this code, so the card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
