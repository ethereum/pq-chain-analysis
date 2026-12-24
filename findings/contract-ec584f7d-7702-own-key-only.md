---
id: contract-ec584f7d-7702-own-key-only
format: 2
title: Account's EIP-7702 delegate refuses its own signature once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes real code; keeping its EIP-7702 delegation avoids it.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec584f7d5de088ebda69d894066adfad3e31f233'
  code: bytecode
  code_url: https://etherscan.io/address/0xec584f7d5de088ebda69d894066adfad3e31f233#code
  copies: 2
  family: '0x0e132d2fcd521dd1972eb121cb8dbb00ba5e19d9a79af53681bc1ef7f6021415'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xec584f7d5de088ebda69d894066adfad3e31f233'
  is: delegation
  target: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  says: the account's code is an EIP-7702 delegation to the delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rec
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 5f526020604060805f60015afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: exe
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 610c9b565b306001600160a01b039091160361063657
  says: execute requires the recovered address to equal address(this), else reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deact
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 610c9b565b306001600160a01b039091160361093557
  says: deactivate requires the recovered address to equal address(this), else reverts
  for:
  - evidence-1
  - what
- id: ivs
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 610c9b565b6001600160a01b03163003610a8357
  says: isValidSignature returns the magic value only when the recovered address is address(this)
  for:
  - action
  - evidence-1
  - what
- id: gw
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 7f000000000000000000000000e25248607f3da5dc018ba14c07a21fea743e89406001600160a01b0316330361075a57
  says: execute takes calls only from the constant gateway 0xe25248607f3da5dc018ba14c07a21fea743e8940
  for:
  - what
- id: ivs-other
  call: '0xec584f7d5de088ebda69d894066adfad3e31f233'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041b9f0bb08640d3c1c00761cdd0121209268f6fd3816bc98b9e6f3cc77bf82b69812ac7a61788a0fdc0e19180f14c945a8e1088a27d92a74dce81c0981fb6447441b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a valid signature by another key gets no ERC-1271 approval from the account
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec584f7d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-172, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegating to unverified logic 0x827af3ab whose new instructions, cancels and isValidSignature
    pass only when the signature recovers to the account itself; execute and deactivate answer only a fixed gateway;
    the logic never vouches. PQ-20 INFORMATIONAL liveness (holds 0 ETH). Bytecode evidence, candidate. Refuter agreed
    on all 13 attempts; no correction by the reader.'
- who: "reader-172"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Account is a 7702 delegation to 0x827af3ab, whose execute, deactivate and isValidSignature fail unless ecrecover returns address(this) (bytecode 0x636/0x935/0xa83); no stored key."
  claims: "881ace4bb5d3329e1bb0be06413119fb9e560d76397b1953162902443c0a1dc8"
related: []
---

## What happens

This account delegates to code that runs instructions sent by one fixed gateway. A new instruction, a cancel and its ERC-1271 answers need the account's own signature. With real code that signature stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The delegate's [bytecode](https://etherscan.io/address/0x827af3ab938563e962816f7ad200bfa751a8800a#code) recovers a signature and requires the signer to be the account itself.
- The account's [code](https://etherscan.io/address/0xec584f7d5de088ebda69d894066adfad3e31f233#code) is an EIP-7702 delegation to that delegate.

## Reviewer notes

### Mechanism

The delegate 0x827af3ab (unverified, read from its disassembly with a decompiler as a lead) has execute (0xcb1ba796), deactivate (0xa867903d) and isValidSignature (0x1626ba7e). Execute and deactivate first require the caller to be the constant gateway 0xe2524860. Execute checks the chain id and an action manager, reads the instruction's state from the registry 0xff5a9078; when its execution counter is zero (a new instruction) it builds an EIP-712 hash, recovers it with an inline ecrecover that forwards all gas, and requires the result to equal address(this); an instruction already executed skips the signature. It then delegatecalls the action. Deactivate recovers and requires address(this) the same way, then tells the registry. isValidSignature returns the magic value only when the recovered address is address(this). No stored key and no other signer path exists in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature itself only compares the recovered address with address(this); a signature of another key gets zero (call ivs-other).
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL to 0x01).
- Ruled out: a direct path inside the delegate: execute and deactivate take calls only from the gateway, never from the account itself; while the account has no real code its key can still send transactions directly.
- Ruled out: already executed instructions: they skip the signature and keep running through the gateway after a move to real code; only new ones and cancels need the signature.
- Ruled out: the other account said to run this delegate (0x85249f1c...) is its own row; this card covers this address only.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 2, every account on the delegate at block 26,438,999 (#3670).
