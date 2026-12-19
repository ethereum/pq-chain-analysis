---
id: atomicharvestvoting-ea7844ce-rotate-signer-before-migrating
format: 2
title: Rotate the swap-authorization key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the role-0 key takes real code; its swap authorisations then fail until the key is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  name: AtomicHarvestVoting
  code: bytecode
  code_url: https://etherscan.io/address/0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 73
impact: liveness
action: Replace the key holding role 0 with resetMember before that account takes real code, or give the new account
  ERC-1271.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the runtime code carries the secp256k1 half-order constant its signature check compares s against
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  bytecode: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  has: 1626ba7e
  says: the runtime code carries the ERC-1271 selector it calls when recovery does not give the signer
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  has: 0246605a2d436ff790e2ec09cf01ddfa4589448f440520e9fdc17f0a20707041
  says: the runtime code carries the EIP-712 type hash of the swap authorisation
  for:
  - evidence-3
- id: expired
  bytecode: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  has: 5377617020617574686f72697a6174696f6e2065787069726564
  says: the authorisation has a deadline, whose message the code holds
  for:
  - notes
- id: invalid
  bytecode: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  has: 496e76616c6964207377617020617574686f72697a6174696f6e
  says: a failed signature check reverts with this message
  for:
  - notes
- id: reset-sel
  bytecode: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  has: d97c05be
  says: the runtime code has the resetMember(uint256,address) entry point
  for:
  - notes
- id: role0-state
  storage: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb6'
  is: 1
  says: role 0 is initialised
  for:
  - notes
- id: role0-member
  storage: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb7'
  is: '0x191cd194235e87bc9a8bb9c03300ca129d3c4eb9'
  says: the member of role 0 is 0x191c…4eb9
  for:
  - action
  - evidence-2
  - what
- id: holds0
  call: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  fn: holdsRole(uint256,address)(bool)
  args:
  - 0
  - '0x191cd194235e87bc9a8bb9c03300ca129d3c4eb9'
  is: true
  says: that address holds role 0
  for:
  - what
- id: role1
  call: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  fn: holdsRole(uint256,address)(bool)
  args:
  - 1
  - '0x3c60f74237ed3b5a54463c60a3da319d07172cba'
  is: true
  says: role 1, whose holder may call the swap function, is held by 0x3c60…2cba
  for:
  - notes
- id: signer-code
  code: '0x191cd194235e87bc9a8bb9c03300ca129d3c4eb9'
  is: empty
  says: the role-0 account has no code at the block, so it signs with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: reset-ok
  call: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  fn: resetMember(uint256,address)()
  args:
  - 0
  - '0x1111111111111111111111111111111111111111'
  from: '0x191cd194235e87bc9a8bb9c03300ca129d3c4eb9'
  is: 0x
  says: the role-0 account can replace itself with resetMember
  for:
  - action
  - evidence-2
  - justification
- id: reset-no
  call: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  fn: resetMember(uint256,address)()
  args:
  - 0
  - '0x1111111111111111111111111111111111111111'
  from: '0x3c60f74237ed3b5a54463c60a3da319d07172cba'
  reverts_with: Can only be called by a role manager
  says: another account cannot replace the role-0 member
  for:
  - action
  - evidence-2
- id: nonce
  call: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  fn: swapNonce()(uint256)
  is: 0
  says: no swap authorisation has been used yet
  for:
  - evidence-3
- id: domain
  call: '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - AtomicHarvestVoting
  - '1'
  - 1
  - '0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract signs the authorisation under its own domain, named AtomicHarvestVoting
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea7844ce, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-69, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AtomicHarvestVoting 0xea7844ce, unverified code read at the block: the swap function checks the
    authorisation against the member of role 0 (roles[0].member, read at the block = 0x191cd194235e87bc9a8bb9c03300ca129d3c4eb9,
    an account with no code), recovering with ECDSA and falling back to that account''s ERC-1271 answer only; resetMember
    lets role 0''s member replace itself and another account''s call reverts. An account with real code is never
    returned by the precompile, so its authorisations then need an ERC-1271 answer; without one they fail until
    the key is replaced. PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW: nothing is locked (the
    swap nonce is 0 and the contract holds nothing), only the signed path stops. The refuter agreed and raised no
    objection; the reader corrected one overstatement (the card now says the ERC-1271 answer is what counts after
    migration, not that every authorisation fails). Card checked with tools/verify_card.py; unverified code, so
    it is a candidate.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: role 0's member signs the swap authorisation, the code falls back to that account's ERC-1271 only, and resetMember lets the member replace itself."
  claims: "92b4b6f646f90e4026f37ba876d362b46e37581727686573ed525d325e26e589"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: role 0's no-code member signs the swap authorisation with an ERC-1271 fallback only, resetMember lets it replace itself, and the swap nonce is zero."
  claims: "92b4b6f646f90e4026f37ba876d362b46e37581727686573ed525d325e26e589"
related: []
---

## What happens

The swap function acts on an authorisation signed by the account holding role 0. It recovers the signature with ECDSA, then asks that account through ERC-1271. Once the account takes real code, recovery returns nothing, so its authorisations then need its ERC-1271 answer; without one they fail.

## Evidence

- The runtime code carries the secp256k1 half-order constant and the ERC-1271 selector: it recovers ECDSA signatures itself and only then asks the account ([code](https://etherscan.io/address/0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00#code)).
- Role 0 is held by [0x191c…4eb9](https://etherscan.io/address/0x191cd194235e87bc9a8bb9c03300ca129d3c4eb9), an account with no code; resetMember lets it replace itself, and another account's call reverts.
- The authorisation is EIP-712 typed data with a stored nonce, and no authorisation has been used yet ([swap nonce](https://etherscan.io/address/0xea7844cef5b9fbb9ddcf80db5f554ab70767ed00#readContract)).

## Reviewer notes

### Mechanism

The swap function (selector 0xd0897b67) first requires the caller to hold role 1, then checks the authorisation's token, spender, router, minOut and deadline, builds the EIP-712 digest of the authorisation (type hash 0x0246605a..., with the stored swap nonce) and verifies the signature against the member of role 0, read from roles[0].member (keccak256(0 . 0) + 2). The check runs ECDSA.tryRecover (the secp256k1 half-order test, then the ecrecover precompile); when that does not return the signer it staticcalls the same address with isValidSignature(bytes32,bytes) (0x1626ba7e) and requires the magic value. An account with real code is never returned by the precompile, so from then on only the ERC-1271 answer counts; an account without it fails and the swap reverts with "Invalid swap authorization". resetMember(0, new) is callable only by role 0's member and writes the member slot. At the block role 0 holds 0x191cd1...4eb9 (no code), role 1 holds 0x3c60f7...2cba, and the swap nonce is zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No fixed gas on the recovery: the precompile is called with all gas, so the higher price alone does not break it.
- Ruled out: Not a signature another party relies on across calls: the authorisation is checked in the call that uses it.
- Ruled out: The second address of the auto-swap configuration (0xA4cc...) is a contract with code and is not the signer of this authorisation; at the block the signer is an account with no code.
- Ruled out: The contract holds nothing at the block (0 ETH, no priced tokens) and its swap nonce is zero, so the card says the signed path is unused, not that funds are at stake.
- Ruled out: The role-0 account can still move the contract's funds through execute; that does not keep the signed authorisation working, which is what stops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
