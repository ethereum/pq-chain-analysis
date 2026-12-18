---
id: contract-86b3c05f-7702-own-key-only
format: 2
title: ERC-1271 account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x86b3c05f9e2b5ca3aec65e9dc611bd7584316de4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x86b3c05f9e2b5ca3aec65e9dc611bd7584316de4#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x86b3c05f9e2b5ca3aec65e9dc611bd7584316de4'
  is: delegation
  target: '0x547b9169ab3c89e0958ee3580d83cec8551e7a88'
  says: the account's code is an EIP-7702 delegation to an unverified ERC-1271 signature checker
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x86b3c05f9e2b5ca3aec65e9dc611bd7584316de4'
  is: 8
  says: 'the account''s transaction nonce is 8: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x86b3c05f9e2b5ca3aec65e9dc611bd7584316de4'
  is: '4685481233288561'
  says: the account holds 0.00469 ETH
  for:
  - evidence-3
- id: sel
  selector: '0x547b9169ab3c89e0958ee3580d83cec8551e7a88'
  fn: isValidSignature(bytes32,bytes)
  says: 'the code has the selector of isValidSignature(bytes32,bytes)'
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x547b9169ab3c89e0958ee3580d83cec8551e7a88'
  has: '6001600160a01b03811630145b1561015a5750630b135d3f60e11b'
  says: 'the code compares an address with ADDRESS (the account) and, on that branch, builds the ERC-1271 magic value 0x1626ba7e'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and sel checks plus the delegate's 629-byte runtime: one selector 0x1626ba7e, ecrecover result EQ ADDRESS at 0x13f-0x140 gives the magic value; no SLOAD or other signer"
  claims: "2735d65ded143b3080d5ec0aa6e98564e835ade1ce2d1e37e2a9486ae096c2c3"
related: []
---

## What happens

This account runs an unverified ERC-1271 checker through an EIP-7702 delegation, which keeps working. Its only function accepts a signature only when it recovers the account itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x547b9169ab3c89e0958ee3580d83cec8551e7a88#code) has one function, isValidSignature.
- [isValidSignature](https://etherscan.io/address/0x547b9169ab3c89e0958ee3580d83cec8551e7a88#code) returns the ERC-1271 magic value only when the recovered signer equals the account's own address.
- The [account](https://etherscan.io/address/0x86b3c05f9e2b5ca3aec65e9dc611bd7584316de4) delegates to this logic, has nonce 8 and holds 0.00469 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x547b9169ab3c89e0958ee3580d83cec8551e7a88 (bytecode only, 629 bytes). Read from a disassembly: the dispatcher knows one selector, 0x1626ba7e (isValidSignature); everything else reverts. It splits the signature into r, s, v, calls the ecrecover precompile (STATICCALL at pc 0x105), and returns 0x1626ba7e only when the result is non-zero and EQ ADDRESS (pc 0x13f-0x140), else 0xffffffff. The code has no execute path, no storage and no other signer. As a delegation the account keeps recovering under EIP-8151 and sends its own transactions; as real code ecrecover would return nothing for it, so every ERC-1271 check fails, and EIP-3607 would stop it sending, so what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x547b9169ab3c89e0958ee3580d83cec8551e7a88)
- the delegate 0x547b9169ab3c89e0958ee3580d83cec8551e7a88 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x86b3c05f9e2b5ca3aec65e9dc611bd7584316de4: not verified
- Sourcify/Blockscout/Routescan for 0x547b9169ab3c89e0958ee3580d83cec8551e7a88: not verified
- value at block 26,650,000: 0.00 ETH + 2 priced tokens = $8
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the code has no SLOAD and one dispatcher entry.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it.
