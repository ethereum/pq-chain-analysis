---
id: contract-21b1493f-fixed-signer
format: 2
title: Grab signer written into the code must keep its account free of real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, grabbers lose the grab and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97'
  code: bytecode
  code_url: https://etherscan.io/address/0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5defa9c83085c7f606ceb3b5f75fc107945ed7de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the grab signer's account free of real code, or deploy a new contract with another signer before it
  moves.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97'
  has: 7f0000000000000000000000008a4dc3aacabe67fc6d1231b884ccb283f54a112a16610bd73385858561107f56
  says: the signer constant is pushed and the recovery helper is called with the caller and the call's arguments,
    then compared
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97'
  has: '6001926101848084'
  says: the helper calls precompile 1 (ecrecover)
  for:
  - what
- id: grab
  selector: '0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97'
  fn: grab(uint256,uint256,bytes)
  says: the code has the grab function
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: no-proxy
  storage: '0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: "who-sends"
  call: "0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97"
  data: "0xa007964e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Grab: Not eligible for grab"
  says: "any account can send grab: a plain one is stopped by the signature check, not by who it is"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-21b1493f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: grab() accepts only a signature that recovers to a signer written into the
    code as a constant (0x8a4d...112a, plain, nonce 0), recovered with all gas, no ERC-1271 path, no setter or upgrade;
    creators can withdraw after a deadline. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds 0 ETH. Stays a candidate
    (bytecode only, with its question). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode pushes constant signer 0x8a4d...112a, recovers via precompile 1 in grab (0xa007964e) and compares; no proxy or upgrade, signer has no code, holds 0 ETH."
  claims: "3d0342c04eea899c923f49ad34b010d5d174ae76253858cae0682a6ee05bdf1d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: grabbers hold the key's signature and lose the grab; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "774ca2d38f04cfe1bad7fedb64c9c4d2b5df47f12717b26c6b7efe1305cea2f9"
related: []
---

## What happens

Its grab function accepts a call only with an ECDSA signature that recovers to one signer address written into the code. If that signer's account takes real code, every grab is refused. Grabbers cannot make it vouch; a 7702 delegation still works. It holds no ETH or priced tokens at this block.

## Evidence

- [The code](https://etherscan.io/address/0x21b1493fcf71b200d5f2ede6ea01b9a57ee00e97#code) compares the recovered address in grab with the constant 0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a.

## Reviewer notes

### Mechanism

Selector 0xa007964e (grab(uint256,uint256,bytes)) jumps to 0x0b3d: a reentrancy flag, a check that the caller has no code and is tx.origin, then PUSH32 of the constant 0x8a4dc3...112a, a call to the helper at 0x107f with the caller and the three arguments, and EQ of its result with the constant; the helper hashes them and calls precompile 1 with all remaining gas (GAS STATICCALL at 0x11c0), so the gas is not fixed. The constant is an immutable in the runtime code; no storage slot holds it. Amended text: grabbers send the key's signature and lose the grab when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for the recovery: the STATICCALL to precompile 1 forwards GAS (0x11c0), not a constant.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector and makes no other call in grab before the compare.
- Ruled out: a way to replace the signer: it is a PUSH32 constant in the runtime code; the address is not a proxy and has no upgrade function.

### Questions

- Who holds the signer key 0x8a4dc3aacabe67fc6d1231b884ccb283f54a112a (nonce 0, no code at the block), and does the payer path (selector 0x77a6c25a, payer set by the owner with setPayer) let grabbers be paid without that signature?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
