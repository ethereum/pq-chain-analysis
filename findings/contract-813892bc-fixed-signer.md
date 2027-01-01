---
id: contract-813892bc-fixed-signer
format: 2
title: Pool's signed actions need one key that cannot be replaced if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool admins lose the co-signed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x813892bc85940aa8d4ff2817650d58557df8774d'
  code: bytecode
  code_url: https://etherscan.io/address/0x813892bc85940aa8d4ff2817650d58557df8774d#code
  copies: 59
  family: '55c90e0716824cdbc1d82a0a0f33a360'
value:
  usd: 5413
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the co-signing key's account free of real code (an EIP-7702 delegation still works), or finish the admin calls it must sign first."
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa1867e74b40aebfd3186bc79aab8af8394c61565'
  has: 5b6001868285856040516000815260200160405260405193845260ff9092166020808501919091526040808501929092526060840192909252608090920191516020810390808403906000865af1151561
  says: the library recovers a signature with a CALL to address 1 given all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: issigned
  bytecode: '0xa1867e74b40aebfd3186bc79aab8af8394c61565'
  has: 5b6000806127ed6127e785613684565b846136c7565b600160a060020a0395861695169490941494935050505056
  says: the check returns whether the recovered address equals the given signer
  for:
  - evidence-1
  - justification
  - what
- id: fwd-name
  bytecode: '0xa1867e74b40aebfd3186bc79aab8af8394c61565'
  has: 6040517f666f72776172645472616e73616374696f6e00
  says: the library builds a signed message named forwardTransaction
  for:
  - what
- id: fwd-gate
  bytecode: '0xa1867e74b40aebfd3186bc79aab8af8394c61565'
  has: 5050518091039020836127d8565b151561092c57600080fd5b
  says: forwardTransaction hashes its message and reverts unless it is signed by the stored key
  for:
  - what
- id: no-1271-lib
  bytecode: '0xa1867e74b40aebfd3186bc79aab8af8394c61565'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa1867e74b40aebfd3186bc79aab8af8394c61565'
  has: 20c13b0b
  absent: true
  says: the library holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0x813892bc85940aa8d4ff2817650d58557df8774d'
  has: 5b60165433600160a060020a0390811691161461089757600080fd5b73
  says: the setter 0x5295dfe6 requires msg.sender to equal slot 22, then delegate-calls the library
  for:
  - evidence-2
  - justification
  - what
  - action
- id: owner
  storage: '0x813892bc85940aa8d4ff2817650d58557df8774d'
  slot: '0x16'
  is: '0x00000000000000000000000051c4472b462320920825a08ae48a39ca4a627db3'
  says: slot 22 holds the factory 0x51c4472b
  for:
  - evidence-2
  - what
- id: signer
  storage: '0x813892bc85940aa8d4ff2817650d58557df8774d'
  slot: '0x13'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: the signer key in slot 19 is 0xaa0afc85
  for:
  - what
  - action
- id: fstart
  bytecode: '0x51c4472b462320920825a08ae48a39ca4a627db3'
  has: 6060604052600436106100275763ffffffff60e060020a600035041663e891c0cd811461002c575b600080fd
  says: the factory dispatches one function, 0xe891c0cd, and reverts on anything else
  for:
  - evidence-2
  - what
- id: fcreate
  bytecode: '0x51c4472b462320920825a08ae48a39ca4a627db3'
  has: 6000f080151561015d57600080fd5b600154909150600160a060020a0380831691635295dfe691168460405160e060020a63ffffffff8516028152600160a060020a03909216
  says: after CREATE the factory calls 0x5295dfe6 on the new pool with its slot-1 key
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the signer has no code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x813892bc85940aa8d4ff2817650d58557df8774d'
  is: '2999867152135406424'
  says: the pool holds about 3 ETH
  for:
  - what
- id: idle-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x813892bc85940aa8d4ff2817650d58557df8774d'
  is: '2999867152135406424'
  at: 14400000
  says: the pool held exactly the same ETH at block 14,400,000 as at the pinned block
  for:
  - what
- id: idle-state
  storage: '0x813892bc85940aa8d4ff2817650d58557df8774d'
  slot: '0xc'
  at: 14400000
  is: '0x00000000000000000000000000000000000000000000000558911b964d4ffca8'
  says: slot 12 is unchanged since block 14,400,000
  for:
  - what
- id: "who-sends"
  tx: "0x2fab2dc2b7b26c547f10683cbf8c58f02db51bb3a252c50a6be05bf5a30665d3"
  to: "0x813892bc85940aa8d4ff2817650d58557df8774d"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "exit"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000813892bc85940aa8d4ff2817650d58557df8774d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064fffe58a200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000752b802da3fcee82d6b24aef6359929d213f373a00000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000813892bc85940aa8d4ff2817650d58557df8774d00000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000008"
  says: "anyone pays the contributors back with no signature: 0xfffe58a2 with 1 of them named leaves the pool holding no ETH"
  for:
  - notes
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-813892bc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card omits that the pool is dormant (balance and slot 12 identical at block 14.4M
    and the pinned block; last signed forward at block 6,457,066): an idle pool must say so with a re-runnable check
    (idle-balance, idle-state); what-3/impact: the stopped actions include the participants'' withdraw (fe55892d,
    signature required with slot 21 = 1) and the 3 ETH are still in the pool, yet impact is liveness; show an unsigned
    exit for the ETH or say funds-locked; action: left empty although the (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified pool (clone + library, bytecode): signed actions run only when ECDSA recovery returns
    the stored key; only the factory can set it, once at creation, so no live key can replace it: fixed-signer (PQ-17)
    rather than rotate-signer-before-migrating. The refuter objected to the missing idleness: I added its two checks
    (balance and slot 12 unchanged since block 14.4M). It also argued impact should be funds-locked unless an unsigned
    exit is shown; it found none in the unverified library, and neither did the author, so impact stays liveness
    as a call for the lead. Candidate INFORMATIONAL.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: library ecrecover compared with slot-19 signer, no 1271, setter gated to factory slot 22, factory calls setter once at CREATE, signer has no code, ~3 ETH held."
  claims: "27a6e91c060e59d74bc8d2f5a23a3f6b62a4f15e615533fd4f180ef654d6ba3f"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: library isSigned recovers ecrecover and compares slot-19 key (bytecode), no 1271; factory is the only setter and sets the same key; stage 3, 3 ETH exits via unsigned 0xfffe58a2; key no code; admins lose, unfixed third-party"
  claims: "fabcbd18bd229db871c59f30ad900cef2576ba17775fc116f472268a001e2c96"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: library isSigned recovers ecrecover and compares slot-19 key (bytecode), no 1271; factory is the only setter and sets the same key; stage 3, 3 ETH exits via unsigned 0xfffe58a2; key no code; admins lose, unfixed third-party"
  claims: "440a062ea4522eb125d54f767a1fa610af58a96a3f063ee6d2234522d72938c8"
related: []
---

## What happens

This pool forwards a call only on an ECDSA signature from one stored key that nobody can replace. If that key's account takes real code, such calls stop and pool admins can't make it vouch; a 7702 delegation still works. Anyone can pay its 3 ETH back to contributors.

## Evidence

- [The pool's library](https://etherscan.io/address/0xa1867e74b40aebfd3186bc79aab8af8394c61565#code) recovers each signature with ECDSA and compares it with the stored key; it has no ERC-1271 path.
- [The pool](https://etherscan.io/address/0x813892bc85940aa8d4ff2817650d58557df8774d#code) lets only its factory set the key; the factory calls that setter on the pool it creates.

## Reviewer notes

### Mechanism

The pool is a thin wrapper that delegate-calls a constant library (0xa1867e74...). The library's isSigned recovers a signature over the hash with ecrecover (CALL to address 1 with all gas) and compares the result with the signer in storage slot 19, with no ERC-1271 fallback. The signed paths are deposit, payToPresale, withdraw (the last three need stage 0) and forwardTransaction, which has no stage check and needs a caller flagged in the participants mapping. The pool is at stage 3 (slot 0 low byte), which no code path leaves; the 59 pools of this family differ only in state. Slot 21 (the signature-required flag) is 1. The setter 0x5295dfe6(address,bool) writes slots 19 and 21 and requires msg.sender == slot 22, the factory 0x51c4...7db3. The factory has one external function (0xe891c0cd), which CREATEs a pool and calls 0x5295dfe6 on it with the factory's slot-1 key (the same 0xaa0a...8777). So the key is fixed at creation. Signer 0xaa0a...8777 has no code and nonce 223. The refuter objected that the impact should be funds-locked unless an unsigned exit is shown (it found none in the unverified library's bytecode; direct-path stays could-not-check); the card keeps liveness because the author's reads do not exclude an unsigned exit either way: for the lead. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 59 addresses run this code.
- Ruled out: ERC-1271: neither the library nor the wrapper holds 0x1626ba7e or 0x20c13b0b, so a signer with real code is never asked.
- Ruled out: Fixed gas: the recovery CALL passes all remaining gas (GAS opcode), so it is not a fixed-gas recovery.
- Ruled out: Rotation by a live key: the setter needs msg.sender == the factory, whose only external function creates a new pool; no other account can call it.
- Ruled out: Copies: 58 other addresses run the same wrapper with their own state; this card is for this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
