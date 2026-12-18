---
id: contract-2b8b79b2-wallets-fixed-signers
format: 2
title: Ownbit-style 2-of-3 wallet locks once two of three owners take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once two of the three owners move to real code; until then two owners can still sign
  the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  code: decompiled
  code_url: code/0x7de35163910f5bc402ca64dcbd068439c3438a50251c9e3b332bc04bc4ef65d9.sol
  copies: 1
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner takes real code, have two owners sign the funds out to a new wallet that accepts a
  2,300-gas ETH transfer.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 6301173672146100de5780631398a5f61461021457806385b2566a1461023f578063a0e67e2b14610355578063c26e69ca146103c1578063c6a2a9f1146104f7578063d74f8edd14610522578063da1a35d5
  says: the dispatcher lists the owner/required getters and the spend selectors; none replaces an owner
  for:
  - what
- id: gate
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 611107565b151561
  says: spend paths call the signature-check routine and revert unless it passes
  for:
  - what
- id: count
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 5b60018054905087511115151561114357600080fd5b60025487511015151561115557600080fd
  says: the signature count must not exceed the owner count (slot 1) and must reach the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 600183601b89
  says: the recovery targets precompile 1 (ecrecover) with v = 27 + offset
  for:
  - what
- id: ecrec
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 206040516020810390808403906000865af115801561126257
  says: each signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 60009054906101000a900460ff16151561144457
  says: each recovered address must be flagged in the owner mapping
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 73ffffffffffffffffffffffffffffffffffffffff1614156114b857
  says: the recovered owners must be distinct
  for:
  - evidence-1
  - what
- id: send
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 6108fc859081150290604051600060405180830381858888f1
  says: the ETH payout is a transfer with a 2,300-gas stipend
  for:
  - action
- id: no1271a
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: owners
  call: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  fn: getOwners()(address[])
  is:
  - '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  - '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  - '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  says: the wallet has three stored owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b8b79b28ece0b2919b4084a20a8bffbb666e356'
  is: '775400000000000'
  says: the wallet holds 0.0007754 ETH
  for:
  - what
- id: c0
  code: '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  is: empty
  says: owner 0 has no code
  for:
  - action
- id: c1
  code: '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  is: empty
  says: owner 1 has no code
  for:
  - action
- id: c2
  code: '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  is: empty
  says: owner 2 has no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-2b8b79b2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Ownbit-style wallet (0.00078 ETH and tokens): the code never reads the caller; all
    eight spend paths need two of three stored owners (the refuter recovered both signatures of an example spend:
    stored owners). Locks once two owners take real code; ETH leaves by a 2,300-gas transfer. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend or compoundAction after calling each signing owner''s account first, whose code vouches for that signature; the 2,300-gas transfer pays a destination the owners name in what they sign, and compoundAction sends the ETH with 250,000 gas to a contract the signed call names, so nothing else locks'
related: []
---

## What happens

This wallet spends only when two distinct owners of its three stored owners sign with ECDSA; the caller need not be an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. Its 0.0007754 ETH and tokens lock once two owners have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x2b8b79b28ece0b2919b4084a20a8bffbb666e356#code) recovers each signature with ecrecover and requires distinct owners from its stored mapping.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code, read from the disassembly. Every spend path (8 call sites, including the token and Compound mint/redeem actions) calls the check routine at 0x1107 and reverts unless it returns true. That routine requires the signature arrays to match in length, the count to be at most the owner count (slot 1, 3) and at least the required count (slot 2, 2), recovers each signature through precompile 1 forwarding all remaining gas, and requires each recovered address to be flagged in the owner mapping and distinct from the others. No CALLER opcode is in the runtime, so the caller is never a signer stand-in. The only SSTOREs bump slot 3 (a counter); nothing writes owners or the threshold; the DELEGATECALL byte is inside the metadata. The ETH payout sends with the 2,300-gas stipend; the token transfer forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call path: the runtime has no CALLER opcode; every spend needs recovered signatures.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace an owner or the threshold: the only SSTOREs write the counter in slot 3; no delegatecall outside metadata.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.
- Ruled out: owners already with code: all three owner accounts are empty at the block.

### Questions

- Which two tokens does the wallet hold at block 26,438,999 (the tool counts two)? Its token transfer logs would show them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
