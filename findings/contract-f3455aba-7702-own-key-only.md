---
id: contract-f3455aba-7702-own-key-only
format: 2
title: 'Self-signing account''s funds lock if it takes its logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf3455aba72c25dda302901fed252f4c60d3a0676"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf3455aba72c25dda302901fed252f4c60d3a0676#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 60
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0xf3455aba72c25dda302901fed252f4c60d3a0676'
  is: delegation
  target: '0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x4e26092c'
  for:
  - what
  - evidence-3
  - justification
  - whose
- id: nonce
  nonce: '0xf3455aba72c25dda302901fed252f4c60d3a0676'
  is: 325
  says: 'the account''s transaction nonce is 325: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf3455aba72c25dda302901fed252f4c60d3a0676'
  is: '41725760042148685'
  says: the account holds 0.0417 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07'
  has: 309060019060a0016020604051602081039080840390855afa15801561017b573d5f803e3d5ffd5b505050602060405103516001600160a01b0316036101a65750630b135d3f60e1
  says: only an ecrecover result equal to the account's own address reaches the ERC-1271 magic value 0x1626ba7e
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07'
  fn: 'isValidSignature(bytes32,bytes)'
  says: the logic has an ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07'
  has: 3330146102b157
  says: 'CALLER ADDRESS EQ, then a jump past the revert: the function continues only when the caller is the account itself'
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks own and erc1271 show isValidSignature reaches 0x1626ba7e only when the recovery equals ADDRESS; self shows 0xc58474a4 needs CALLER == ADDRESS; deleg, nonce and bal back the 0.0417 ETH."
  claims: "f7bed8c2f306445f4c7bfce28d0d36ea0ef9dca5a7109dea7c96526442e4e025"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. It accepts signatures only from its own key; its other function runs only when it calls itself. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account's logic](https://etherscan.io/address/0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07#code) answers ERC-1271 isValidSignature only when the signature recovers the account itself.
- Its only [other function](https://etherscan.io/address/0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07#code) refuses any caller but the account itself.
- The [account](https://etherscan.io/address/0xf3455aba72c25dda302901fed252f4c60d3a0676) delegates to this logic, has nonce 325 and holds 0.0417 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07 (1,773 bytes). The dispatcher has four selectors: the ERC-721 and ERC-1155 receiver hooks (0x150b7a02, 0xf23a6e61), isValidSignature (0x1626ba7e) and 0xc58474a4. isValidSignature recovers the hash with precompile 1 for a 65-byte or a 64-byte signature (offsets 0x154-0x18f and 0x206-0x241) and returns the magic value only when the recovered address equals ADDRESS. 0xc58474a4 requires CALLER == ADDRESS (offset 0x271, revert 'SELF'); past that gate and a BASEFEE bound (offset 0x2b3) it reads the constant 0x84cfff976d10ab1aeb73af9bc41f0f6d0fe2264a and the address it returns (offsets 0x2f4-0x373), then calls that address in a loop with value 0 (selector 0x7ba0e2e7, offset 0x4a9); only the account itself reaches it. There is no stored key, owner or module. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds would lock. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07)
- the delegate 0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xf3455aba72c25dda302901fed252f4c60d3a0676: not verified
- Sourcify/Blockscout/Routescan for 0x4e26092c4849a3b5c8a7a680bb382aa5a93aea07: not verified
- value at block 26,650,000: 0.04 ETH + 0 priced tokens = $60
- Ruled out: another key or owner: both signature branches compare the recovered address with ADDRESS (offsets 0x18f, 0x241), and the code has no signer in storage.
- Ruled out: a fixed gas amount for the recovery: both STATICCALLs to precompile 1 forward GAS (offsets 0x16b, 0x21d).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: what 0xc58474a4 calls, read from the disassembly; `whose` added to the `deleg` and `nonce` checks.
