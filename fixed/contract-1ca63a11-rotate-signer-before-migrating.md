---
id: contract-1ca63a11-rotate-signer-before-migrating
format: 2
title: Vault operators must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until an operator moves to real code; the owner can then list a new operator key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  code: bytecode
  code_url: https://etherscan.io/address/0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09#code
  proxy_of: '0x040f0832a6a7a319399de89797014bc939c7df3e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x199eda525acfa49383197e2452beb5a44c49b6b1'
value:
  usd: 38
  whose: operator
  basis: held
activity: {}
impact: liveness
action: List a new operator key with setOperator, and remove the old one, before moving an operator's account to
  real code.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x040f0832a6a7a319399de89797014bc939c7df3e'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has the ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: slot67-sig
  bytecode: '0x040f0832a6a7a319399de89797014bc939c7df3e'
  has: 606760008273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff166108e75763ffffffff60e01b6108f0565b631626ba7e60e01b
  says: 'isValidSignature reads the slot 0x67 operator mapping for the recovered signer: 0x1626ba7e if set, else
    0xffffffff'
  for:
  - evidence-1
  - justification
  - what
- id: slot67-set
  bytecode: '0x040f0832a6a7a319399de89797014bc939c7df3e'
  has: 5b80606760008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff021916908315150217905550505056
  says: setOperator writes the flag of the same slot 0x67 operator mapping
  for:
  - action
  - evidence-2
- id: rand-sig
  call: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  is: '0xffffffff'
  says: a valid ECDSA signature of a key that is not an operator is refused
  for:
  - evidence-1
  - what
- id: zero-sig
  call: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: 'ECDSA: invalid signature'
  says: a recovery that returns no address, as under EIP-8151 for a signer with real code, makes isValidSignature
    revert
  for:
  - evidence-1
  - justification
  - what
- id: set-op-other
  call: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  fn: setOperator(address,bool)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - true
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can set an operator
  for:
  - action
  - evidence-2
- id: set-op-owner
  call: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  fn: setOperator(address,bool)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - true
  from: '0x9c1a90271f8f03392b5937cab7026be5a37b9dc7'
  is: 0x
  says: the owner can list a new operator at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  fn: owner()(address)
  is: '0x9c1a90271f8f03392b5937cab7026be5a37b9dc7'
  says: the vault's owner
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x9c1a90271f8f03392b5937cab7026be5a37b9dc7'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x9c1a90271f8f03392b5937cab7026be5a37b9dc7'
  is: 67
  says: the owner has a nonce of 67
  for:
  - evidence-2
- id: owner-op
  call: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  fn: isOperator(address)(bool)
  args:
  - '0x9c1a90271f8f03392b5937cab7026be5a37b9dc7'
  is: true
  says: the owner is itself a listed operator at the block
  for:
  - notes
- id: settler
  call: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  data: '0x8787914d'
  is: '0x0000000000000000000000002bd541ab3b704f7d4c9dff79efadeaa85ec034f1'
  says: the vault stores the settlement contract's address
  for:
  - what
- id: allow-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  - '0x2bd541ab3b704f7d4c9dff79efadeaa85ec034f1'
  is: 9999000000000000000
  says: the vault lets the settlement contract spend its WETH
  for:
  - what
- id: settler-1271
  source: '0x2bd541ab3b704f7d4c9dff79efadeaa85ec034f1'
  file: src/PmmProtocol.sol
  lines:
  - 213
  - 224
  has: '!ECDSA.isValidSignature('
  says: the settlement contract checks a maker that flags itself as a contract through ERC-1271
  for:
  - what
- id: withdraw-other
  call: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  data: '0xd9caed12000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000009c1a90271f8f03392b5937cab7026be5a37b9dc70000000000000000000000000000000000000000000000000000000001312d00'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody but the owner can withdraw the vault's tokens
  for:
  - whose
- id: withdraw-owner
  call: '0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09'
  data: '0xd9caed12000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000009c1a90271f8f03392b5937cab7026be5a37b9dc70000000000000000000000000000000000000000000000000000000001312d00'
  from: '0x9c1a90271f8f03392b5937cab7026be5a37b9dc7'
  is: 0x
  says: 'the owner can withdraw all 20 USDT the vault holds to itself: the funds are the operator''s'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1ca63a11, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PMM vault proxy: operator signatures OZ 4.x ECDSA via ERC-1271 replies, owner can setOperator;
    PQ-17 INFORMATIONAL, candidate on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. PMM vault proxy: operator signatures OZ 4.x ECDSA via ERC-1271 replies, owner can setOperator; PQ-17 INFORMATIONAL, candidate on bytecode. Refuter agreed."
  claims: "3d972bcc6d46366dde418b36e8f1d69c51f87effbc5231591608b89a8e230142"
related: []
---

## What happens

This vault approves trade orders for a settlement contract by ERC-1271, accepting an ECDSA signature of any operator its owner listed. An operator whose account takes real code no longer counts and its orders fail; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x040f0832a6a7a319399de89797014bc939c7df3e#code) recovers the signer with ECDSA and answers yes only for a listed operator.
- [setOperator](https://etherscan.io/address/0x1ca63a110ef220c17e8c2b29ae4527a8a919cf09#code) lets only the owner, an account with no code and a nonce of 67, add or remove an operator.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of unverified code. isValidSignature(bytes32,bytes) (at 0x86c-0x8f9 of the implementation) recovers the signer with an OpenZeppelin 4.x ECDSA.recover (revert strings, no custom errors), reads the mapping at slot 0x67 for that address and returns 0x1626ba7e if it is set, else 0xffffffff. A recovery that returns nothing reverts with 'ECDSA: invalid signature', which is what happens under EIP-8151 when the operator's account has real code. setOperator (0x558a7297) is onlyOwner and writes the same slot 0x67 mapping; isOperator reads it. The owner, 0x9c1a90271f8f03392b5937cab7026be5a37b9dc7, is an account with no code and is itself a listed operator. The vault has approved the settlement contract 0x2bd541ab3b704f7d4c9dff79efadeaa85ec034f1 (PMMProtocol, verified on Blockscout), whose fillOrderRFQTo asks a maker that flags itself as a contract through ERC-1271. Neither the vault nor the settlement contract has a pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for operators with code: the vault's only staticcall besides ecrecover is a token balanceOf in multiSend; operators are checked by ECDSA only.
- Ruled out: a direct path for the same act (PQ-19 step 3): the vault has no function that approves or fills an order without an operator signature; the operator functions wrap, unwrap and the send to whitelisted addresses are other acts.
- Ruled out: a dormant path: the owner is listed as an operator at the block (isOperator true), and neither the vault nor the settlement contract has a pause.
- Ruled out: copies: the dossier lists no copies or dependents; the implementation 0x040f0832a6a7a319399de89797014bc939c7df3e was removed in review as never used alone.
- Ruled out: the proxy admin 0x199eda525acfa49383197e2452beb5a44c49b6b1 (no code) can also upgrade the verification; rotating an operator needs no upgrade.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
