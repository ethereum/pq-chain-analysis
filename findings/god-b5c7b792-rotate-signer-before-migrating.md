---
id: god-b5c7b792-rotate-signer-before-migrating
format: 2
title: Paused token swap would drop price signers that move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a price signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5c7b792d1b572a119a6ea1a0d7c2e52b299f68c'
  name: God
  code: verified
  code_url: https://etherscan.io/address/0x2fe0215ccc971db46735da63f3da46c8686b024c#code
  proxy_of: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2994b8cbde65f9f9b4439ee9c52646f578fef567'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any price signer with add_authorization and remove_authorization before that signer moves its account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  file: contracts/God.sol
  line: 93
  has: address addr = hash.recover(s[i]);
  says: each price signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  file: contracts/God.sol
  lines:
  - 94
  - 95
  has: require(authorization[addr], "invalid Signature");
  says: each recovered address must be in the authorization mapping, in ascending order
  for:
  - evidence-1
  - justification
  - what
- id: num
  source: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  file: contracts/God.sol
  line: 89
  has: require(s.length == SIGNATURENUM, "signature num error");
  says: the number of signatures must equal SIGNATURENUM
  for:
  - evidence-1
  - what
- id: signum
  call: '0xb5c7b792d1b572a119a6ea1a0d7c2e52b299f68c'
  fn: SIGNATURENUM()(uint256)
  is: 3
  says: 3 signatures are required at the block
  for:
  - evidence-1
  - what
- id: swap
  source: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  file: contracts/God.sol
  lines:
  - 73
  - 81
  has: I(y.token).mint(msg.sender, ns[1]);
  says: swap checks two signed price ops, burns token x from the caller and mints token y to it
  for:
  - what
- id: add
  source: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  file: contracts/God.sol
  lines:
  - 57
  - 59
  has: function add_authorization(address addr) public onlyOwner {
  says: the owner can authorize a new signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  file: contracts/God.sol
  lines:
  - 61
  - 63
  has: function remove_authorization(address addr) public onlyOwner {
  says: the owner can remove a signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xb5c7b792d1b572a119a6ea1a0d7c2e52b299f68c'
  fn: owner()(address)
  is: '0xe7c9ff69fd51e3246ed7ac295f9101db0341e448'
  says: the owner of this proxy's state
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  nonce: '0xe7c9ff69fd51e3246ed7ac295f9101db0341e448'
  is: 50
  says: the owner is an account that has sent 50 transactions, a live key
  for:
  - evidence-2
  - justification
  - what
- id: atan
  call: '0xb5c7b792d1b572a119a6ea1a0d7c2e52b299f68c'
  fn: ATAN()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the arctan contract is unset
  for:
  - what
- id: arctan
  source: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  file: contracts/God.sol
  line: 119
  has: n = (I(ATAN).arctan(n) * amt_burn[src][dst]) / ONE;
  says: the swap's tax step calls ATAN
  for:
  - what
- id: zeronocode
  code: '0x0000000000000000000000000000000000000000'
  is: empty
  says: the unset arctan address has no code
  for:
  - what
- id: solc
  bytecode: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  has: 64736f6c63430008030033
  says: the implementation was compiled with solc 0.8.3
  for:
  - what
- id: extcode
  bytecode: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  has: 63ab86eee99060240160206040518083038186803b15801561067257600080fd
  says: the call to arctan(uint256) first reads EXTCODESIZE of the target and reverts when it is zero
  for:
  - what
- id: setatan
  source: '0x2fe0215ccc971db46735da63f3da46c8686b024c'
  file: contracts/God.sol
  lines:
  - 49
  - 51
  has: function set_atan(address v) public onlyOwner {
  says: the owner can set the arctan contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b5c7b792, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/what-3: the swap already reverts at the block (ATAN unset, solc 0.8.3 call to a codeless
    address reverts); the card should say the swap is dormant until the owner sets ATAN, not that it stops only
    if a signer migrates (the card was edited after this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (authorised signers not established): God proxy swap needs 3 ECDSA
    price signatures from the owner''s list. Corrected after a refuter: the card says the swap reverts until the
    owner sets ATAN. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "b48d2b71b04d8a72578fc3c2f0fc76b868bec844ea40a9d73cc9c0dbbc47eac3"
related: []
---

## What happens

Its swap burns one token and mints another at prices 3 authorized signers sign with ECDSA. The swap reverts at the block: its arctan contract is unset until the owner, a live key, sets it with set_atan. Then a signer whose account takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [decode_op](https://etherscan.io/address/0x2fe0215ccc971db46735da63f3da46c8686b024c#code) recovers each price signature with ECDSA and requires an authorized signer, 3 at the block.
- The [owner](https://etherscan.io/address/0xE7c9fF69FD51e3246Ed7ac295F9101dB0341e448) can add and remove authorized signers.

## Reviewer notes

### Mechanism

The proxy runs God (EIP-1967 implementation 0x2fe0215c). swap (lines 73-84) decodes two signed price ops with decode_op, burns token x from the caller, mints token y to the caller and mints the tax to GOV. decode_op (lines 86-101) requires exactly SIGNATURENUM signatures (3 at the block), recovers each with ECDSAUpgradeable.recover, requires strictly ascending addresses, each in the authorization mapping, and an op younger than EXPIRY (120 s). add_authorization and remove_authorization (lines 57-63) are onlyOwner; the owner is an EOA with nonce 50. tax (lines 103-122) divides by tax_base and calls ATAN.arctan (line 119). ATAN is zero at the block; the code is solc 0.8.3 and checks EXTCODESIZE before the arctan call, reverting with empty data, so every swap that gets past decode_op reverts. GOV is also zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: decode_op only recovers and checks the authorization mapping (lines 86-101).
- Ruled out: the owner as a signer: authorization(owner) is false at the block.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover through ECDSAUpgradeable, with all gas forwarded.
- Ruled out: path closed for good: ATAN is unset, but the owner is a live EOA (nonce 50) with set_atan (lines 49-51), so it can reopen the swap.
- Ruled out: a call check of the revert itself: a swap call needs 3 valid authorized signatures to reach the arctan call, so an eth_call fails earlier in decode_op; the revert rests on ATAN being zero, the zero address having no code, and the EXTCODESIZE guard in the bytecode. calculate_tax reverts on a division by zero for an unset tax_base pair before reaching arctan, so it does not isolate the cause either.

### Questions

- Which addresses are authorized signers at the block, and are there at least 3? add_authorization emits no event, so this needs the owner's transaction history.
- Did swap ever succeed, and which tokens does it burn and mint? This needs the address's transaction history.
- GOV is zero at the block: is tax_base set for any pair, and does a token's mint to the zero address revert? The owner may need set_gov and set_tax_base as well as set_atan before a swap can run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
