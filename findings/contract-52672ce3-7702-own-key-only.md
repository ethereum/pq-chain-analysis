---
id: contract-52672ce3-7702-own-key-only
format: 2
title: Account's own-key signatures stop counting if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account moves to real code; as an EIP-7702 delegation its signatures still count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52672ce307970086cdcc2bf0ae6e155788b6d2b2'
  code: bytecode
  code_url: https://etherscan.io/address/0x52672ce307970086cdcc2bf0ae6e155788b6d2b2#code
  copies: 1
value:
  usd: 1185
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds out and change to logic with another key, before this account
  takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x52672ce307970086cdcc2bf0ae6e155788b6d2b2'
  is: delegation
  target: '0x3d7958a141aeb13d44118e0017019ab162c91f8b'
  says: the account's code is an EIP-7702 delegation to 0x3d7958a1
  for:
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x52672ce307970086cdcc2bf0ae6e155788b6d2b2'
  is: 2959
  says: the account's nonce is 2,959
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x52672ce307970086cdcc2bf0ae6e155788b6d2b2'
  is: '656339179065608550'
  says: the account holds 0.66 ETH
  for:
  - evidence-2
  - what
- id: sel
  selector: '0x3d7958a141aeb13d44118e0017019ab162c91f8b'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate answers ERC-1271 isValidSignature
  for:
  - evidence-1
- id: ecrec
  bytecode: '0x3d7958a141aeb13d44118e0017019ab162c91f8b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the delegate recovers a signature with the precompile at address 1, giving it all remaining gas
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x3d7958a141aeb13d44118e0017019ab162c91f8b'
  has: 73ffffffffffffffffffffffffffffffffffffffff821630145b1561046a57507f1626ba7e
  says: it returns the ERC-1271 magic value only when the recovered address equals its own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x3d7958a141aeb13d44118e0017019ab162c91f8b'
  has: 5b6101c661021e3660046119d0565b610735565b
  says: the batch entry 0xcff9e241 goes first to a gate
  for:
  - action
  - evidence-2
  - what
- id: gate2
  bytecode: '0x3d7958a141aeb13d44118e0017019ab162c91f8b'
  has: 333014610770576040517f8e4a23d6
  says: that gate reverts unless the caller is the account itself
  for:
  - action
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-52672ce3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Account''s own-key signatures stop counting if it moves to real code. This account runs unverified
    code through an EIP-7702 delegation, which keeps working. The code accepts only a signature by the account''s
    own key, and runs batches only when the account is the caller. As real code the account could not sign or send,
    so its 0.66 ETH would be locked. Filed INFORMATIONAL PQ-20 (7702-own-key-only), impact funds-locked, whose None.
    Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation, own-address ecrecover check (own) and msg.sender==address(this) batch gate (gate2) settled by the brief; no duplicate card."
  claims: "389af76bf421675df6465e161d9f64a5f47acf3fcd56405ac3f7d8029dc79648"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's code recovers a signature with ecrecover and answers ERC-1271 yes only if it recovers the account itself. All 10 checks re-ran ok on the node at block 26,438,999."
  claims: "dad974c0e2d4605e7a0ada96635a6d1edf22a2b142b8215de600ab52c204884b"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. The code accepts only a signature by the account's own key, and runs batches only when the account is the caller. As real code the account could not sign or send, so its 0.66 ETH would be locked.

## Evidence

- [The delegate's code](https://etherscan.io/address/0x3d7958a141aeb13d44118e0017019ab162c91f8b#code) recovers a signature with ecrecover and answers ERC-1271 yes only if it recovers the account itself.
- Its batch call runs only when the [account](https://etherscan.io/address/0x52672ce307970086cdcc2bf0ae6e155788b6d2b2) is the caller; it has nonce 2,959 and holds 0.66 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x3d7958a141aeb13d44118e0017019ab162c91f8b (8,132 bytes, not verified, not a proxy, no storage use found). Read from the disassembly. isValidSignature (0x1626ba7e) takes a 65-byte signature, calls the precompile at address 1 with all remaining gas (OpenZeppelin ECDSA.tryRecover shape) and returns the magic value only when there is no error and the recovered address equals address(this); otherwise 0xffffffff. No ERC-1271 call on another signer stands beside it. The only CALL opcode sits in the batch entry (selector 0xcff9e241), which first requires msg.sender == address(this) and a deadline. The other entry points are ERC-721/1155 receivers, supportsInterface, two static-call checks (0x81353aae, 0xdff28199) and a function that always reverts (0x3277459f). Under EIP-8151 a delegation still recovers; as real code the account's own key recovers nothing and EIP-3607 stops its transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for other signers: the validation compares the recovered address with address(this) and has no other branch.
- Ruled out: a direct or unsigned path that moves funds: the only CALL is behind the caller == self gate; the static-call entry points cannot change state.
- Ruled out: a fixed gas amount (PQ-14): the precompile gets all remaining gas.
- Ruled out: an unused implementation: this is an account that holds ETH and runs the delegation, not the delegate itself.
- Ruled out: the account's activity and tokens: the dossier has no use data; the card states only the ETH read by check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
