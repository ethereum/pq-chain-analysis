---
id: contract-6f26a9da-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks its ETH if two owners take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  code: decompiled
  code_url: code/0x25f39d522c2fb7369c116c3e3ff1d72ac655973b3c8d5c9d04b08d21b0baa286.sol
  copies: 3
  family: da435b1734de475646334afa4e3660a3
  upgradeable: 'no'
value:
  usd: 577
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a transfer of the funds to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  has: 6080604052600436106100705760003560e01c8063aa5df9e21161004e578063aa5df9e2146103c6578063c3142f4a1461040c578063c683a2db14610436578063ca7541ee1461046257610070565b80630d8e6e2c146100a8578063163947e51461013257806342cde4e81461039f
  says: the dispatcher lists seven functions; none sets owners or threshold
  for:
  - action
  - what
- id: executor
  bytecode: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  has: 5b6001600160a01b03821633148061054a57506001600160a01b038216155b61058a57
  says: execute compares msg.sender only with the executor argument (or accepts a zero executor)
  for:
  - what
- id: loop
  bytecode: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  has: 5b60015481101561086657
  says: the signature loop runs threshold (slot 1) times
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  has: 602081039080840390855afa1580156107dc573d6000803e3d6000fd
  says: each signature is recovered by a call to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: order
  bytecode: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  has: 826001600160a01b0316816001600160a01b031611801561082157506001600160a01b03811660009081526002602052604090205460ff165b61085c57
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2), else
    bad_sig
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: thr
  call: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nown
  storage: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the owners array holds three entries
  for:
  - action
  - what
- id: s3
  call: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  is: '320000000000000000'
  says: the wallet holds 0.32 ETH
  for:
  - what
- id: payout
  tx: '0x331ef0c1d674ea3c662d3dcb60d1a529cf1fa37bb53d8930558d3aa47b38c771'
  to: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  ok: true
  says: a signed execute on this wallet succeeded
  for:
  - evidence-2
  - justification
- id: s0
  call: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x1ab13e18c2f1e9eb2e2005afd569d14f53f8a306'
  says: owner 0 at the block
  for:
  - action
  - what
- id: f0
  storage: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  slot: '0x5cd69b12abbf352130a67a1430c8559cd242334b974bd82b5815cd81f97af2c5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0 is flagged in the isOwner mapping
  for:
  - action
  - what
- id: c0
  code: '0x1ab13e18c2f1e9eb2e2005afd569d14f53f8a306'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - evidence-2
  - justification
- id: s1
  call: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0xea922439112147b1e9661361ac96725fad822f0a'
  says: owner 1 at the block
  for:
  - action
  - what
- id: f1
  storage: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  slot: '0x8ecbd66bdca86ee8cba4c15a774951c8143152ce1a049f8dae3ec0b142ab94b8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 1 is flagged in the isOwner mapping
  for:
  - action
  - what
- id: c1
  code: '0xea922439112147b1e9661361ac96725fad822f0a'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: s2
  call: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0xf7e657d8f7f1ed9177cef8dae1bba5d82a8145f7'
  says: owner 2 at the block
  for:
  - action
  - what
- id: f2
  storage: '0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0'
  slot: '0x36e78dc992f1544360dd8301e65eb24d6e8ad4cff79afc069cd547bcc92d390e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 2 is flagged in the isOwner mapping
  for:
  - action
  - what
- id: c2
  code: '0xf7e657d8f7f1ed9177cef8dae1bba5d82a8145f7'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-6f26a9da, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig 1.0.1 (0.32 ETH): three stored owners, two signatures needed, the caller
    never counts (the executor only limits the relayer); the code writes only its nonce counters. Locks once two
    owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed owners lose; anyone (or the executor they sign in) sends 0x163947e5 (code/0x25f39d522c2fb7369c116c3e3ff1d72ac655973b3c8d5c9d04b08d21b0baa286.sol:40, executor check :56, card check executor), so a migrated owner sends it itself and its wallet vouches first (ecrecover :70, card check order); the payout (:64, printed as .transfer) is CALL 0x8b7 with gas, value and destination from the signed arguments, and the code has no 0x08fc stipend."
related: []
---

## What happens

This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.32 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.
- [A signed payout](https://etherscan.io/tx/0x331ef0c1d674ea3c662d3dcb60d1a529cf1fa37bb53d8930558d3aa47b38c771) succeeded; the three owners hold no code at the block.

## Reviewer notes

### Mechanism

Unverified code: a SimpleMultiSig variant (version string 1.0.1) with per-bucket nonces and a deadline; read from the disassembly, the decompiler's output used as a lead. Storage: bucket nonce array slot 0, threshold slot 1, isOwner mapping slot 2, owners array slot 3, domain separator slot 4. The only state-changing function, 0x163947e5, checks the signature array lengths, requires the executor argument to be msg.sender or zero (a restriction on who sends, not an approval), requires the deadline not passed and the bucket in range, then loops threshold times (0x073a): each signature is recovered by a STATICCALL to the precompile with all remaining gas (0x07cb) and the recovered address must exceed the previous one and be flagged in isOwner (0x07e9-0x0825), else bad_sig. It then increments the bucket nonce (the only SSTORE) and makes the call with the signed destination, value, data and gas. No function writes owners or threshold, and the code has no DELEGATECALL.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the only caller check compares msg.sender with the executor argument; it never replaces a signature.
- Ruled out: a way to replace owners or upgrade: the dispatcher has seven functions and the only storage write is the bucket nonce increment; no DELEGATECALL; not a proxy.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: breaks by itself: the recovery forwards all remaining gas, no fixed amount; the dossier lists no replays for this code.
- Ruled out: the other addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
