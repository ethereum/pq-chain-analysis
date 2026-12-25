---
id: contract-62052b74-rotate-signer-before-migrating
format: 2
title: MUMUBIT node sales stop if their signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Sales work until the signer key's account takes real code; the controller can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  code: bytecode
  code_url: https://etherscan.io/address/0x62052b7457b521ca8a87ce8c8423107a71a83796#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda5fd47da11b5d20cd4f699b3c63cc1fe78267b4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the current signer key's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: name()(string)
  is: MUMUBIT Node
  says: the contract names itself MUMUBIT Node
  for:
  - what
- id: recover
  bytecode: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  has: 60015afa
  says: the code calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  has: 6014546001600160a01b03918216911614614141
  says: the recovered address is compared with the address in slot 20, then sent to the 'Invalid signature' check
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  has: 496e76616c6964207369676e6174757265
  says: the code holds the revert text 'Invalid signature'
  for:
  - notes
- id: buyer
  bytecode: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  has: 427579657220616c72656164792068617320
  says: the code holds the revert text 'Buyer already has'
  for:
  - what
- id: nonce
  selector: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: getBuyNonce(address)
  says: the code keeps a buy nonce per account
  for:
  - what
- id: slot
  storage: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  slot: '0x14'
  is: '0x00000000000000000000000057f2969f27438bc1241837405fea7822d7851e76'
  says: slot 20 holds the signer 0x57f2969f
  for:
  - notes
- id: signer
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: signerAddress()(address)
  is: '0x57f2969f27438bc1241837405fea7822d7851e76'
  says: signerAddress() is 0x57f2969f
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x57f2969f27438bc1241837405fea7822d7851e76'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
- id: active
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: isSaleActive()(bool)
  is: true
  says: the sale is active at the block
  for:
  - evidence-1
  - what
- id: paused
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: start
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: saleStartTime()(uint256)
  is: 0
  says: no sale start time is set
  for:
  - what
- id: end
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: saleEndTime()(uint256)
  is: 0
  says: no sale end time is set
  for:
  - what
- id: reach
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0xab5b8e0a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f490000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000416bcbb6aa42d63cb7e9619613a8198e48ddb771ccf1789dcb3cf3340b4f911bf82a4780db58b318de255540c0631bc5c2da089fe6728a5acd3ce22009e5a70acd1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: a purchase signed by another key passes every earlier guard and fails at the signature check
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: rotate
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x046dc1660000000000000000000000002222222222222222222222222222222222222222'
  from: '0xe1d719a0ff0ebe65029e1ea4386966f2460781cf'
  is: 0x
  says: the controller can set a new signer with setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x046dc1660000000000000000000000002222222222222222222222222222222222222222'
  from: '0xda5fd47da11b5d20cd4f699b3c63cc1fe78267b4'
  reverts_with: 'Controlled: only multisig'
  says: setSignerAddress refuses any caller but the controller, the owner included
  for:
  - evidence-2
- id: controller
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: multiSigController()(address)
  is: '0xe1d719a0ff0ebe65029e1ea4386966f2460781cf'
  says: the controller is 0xe1d719a0
  for:
  - action
  - evidence-2
- id: ctl-code
  code: '0xe1d719a0ff0ebe65029e1ea4386966f2460781cf'
  is: contract
  says: the controller is a contract
  for:
  - notes
- id: owner
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  fn: owner()(address)
  is: '0xda5fd47da11b5d20cd4f699b3c63cc1fe78267b4'
  says: the owner is 0xda5fd47d
  for:
  - evidence-2
- id: owner-live
  nonce: '0xda5fd47da11b5d20cd4f699b3c63cc1fe78267b4'
  min: 136
  says: the owner has sent at least 136 transactions
  for:
  - notes
- id: set-ctl
  call: '0x62052b7457b521ca8a87ce8c8423107a71a83796'
  data: '0x350a1882000000000000000000000000e1d719a0ff0ebe65029e1ea4386966f2460781cf'
  from: '0xda5fd47da11b5d20cd4f699b3c63cc1fe78267b4'
  is: 0x
  says: the owner can replace the controller
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-62052b74, the row's refuter
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MUMUBIT node sale: three purchase functions accept a quote only if ECDSA recovers the stored
    signer 0x57f2969f (no code). The sale is open at the block. The controller 0xe1d719a0 replaces the signer with
    setSignerAddress, a direct call, and the owner (a live EOA) can replace the controller, so the key can be swapped
    before or after its account takes real code. LOW -> INFORMATIONAL PQ-17, liveness, covered by the amended text.
    The refuter agreed and noted that the controller multisig has not yet authorized this contract as a target,
    which the owner can work around by naming another controller. Whose money is left empty: the contract holds
    nothing. A separate PQ-26 card for this address is already filed. No corrections.'
- who: "reader-60"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. MUMUBIT node sale: three purchase functions accept a quote only if ECDSA recovers the stored signer 0x57f2969f (no code). The sale is open at the block"
  claims: "88efeeec0dcd737080054d70e0a1c116bda2e060f1b4d6392789e236081875a1"
related: []
---

## What happens

MUMUBIT Node sells a node only with a quote signed by one stored signer key, checked with ECDSA. Sales are open at the block. If that key's account takes real code, every quote fails until the controller sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The purchase functions](https://etherscan.io/address/0x62052b7457b521ca8a87ce8c8423107a71a83796#code) recover the quote's signer with ECDSA and compare it with the stored signer 0x57f2969f; any other signer fails with "Invalid signature" while sales are open.
- [setSignerAddress](https://etherscan.io/address/0x62052b7457b521ca8a87ce8c8423107a71a83796#code) replaces the signer and only the controller 0xe1d719a0 can call it; the owner 0xda5fd47d can replace the controller.

## Reviewer notes

### Mechanism

Source not verified; read from the runtime code and a decompilation. Three purchase functions (0xa2b20457, 0xab5b8e0a, 0xb7a25d13) take a signature: after the no-code caller, tx.origin, pause, sale window, deadline, one-node-per-buyer and buy-nonce checks they hash the quote (EIP-712 domain present), recover it through OpenZeppelin-style ECDSA (precompile 1, all gas forwarded) and compare the result with the signer in slot 20 (0x57f2969f, an account without code and nonce 0, a signing key); a mismatch reverts 'Invalid signature'. A read-only call at the block with a valid signature from another key reaches that revert, so every earlier guard is open: not paused, no start or end time, sale active. setSignerAddress (0x046dc166) replaces the signer; only the controller 0xe1d719a0 (a contract) may call it. The owner 0xda5fd47d (live EOA) can replace the controller through setMultiSigController (0x350a1882); the controller can also pause (0x8456cb59) and set sale times.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for the signer: the code makes a single STATICCALL, to precompile 1, and has no isValidSignature selector.
- Ruled out: a gas failure under EIP-8151 alone: the recovery forwards all remaining gas (GAS before STATICCALL), so nothing breaks unless the signer key migrates.
- Ruled out: the signer already having code: 0x57f2969f has no code at the block.
- Ruled out: the separate card on this address about withdrawToken refusing callers with code is a different issue and is not repeated here.
- Ruled out: the owner-only migration batch (0xc2977c78) that records existing nodes is not a purchase path for buyers and needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-24: reviewed again and rewritten from checks that were re-run.
