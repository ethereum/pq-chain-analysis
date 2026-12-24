---
id: contract-a7cd3cb8-rotate-signer-before-migrating
format: 2
title: Smart account stops if its owner key takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7cd3cb84057f95b02d032afbf33c1778656f3ca'
  code: decompiled
  code_url: code/0x9f20e519377be224bb6fa88dd87f65d63c7ea7d4c9e13dbeb26094e037eb833e.sol
  proxy_of: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  copies: 5
  family: d3736c65fe975a5697f3d45bd448fed8
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Before moving 0x39ace7e3 to real code, call transferOwnership to a new key, or do so afterwards from that
  account.
evidence_level: bytecode
checks:
- id: ep
  bytecode: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  has: 71727de22e5e9d8baf0edac6f37da032
  says: the code holds the EntryPoint v0.7 address
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7cd3cb84057f95b02d032afbf33c1778656f3ca'
  is: 0
  says: the account holds no ETH
  for:
  - what
- id: exec-owner
  call: '0xa7cd3cb84057f95b02d032afbf33c1778656f3ca'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x39ace7e33c2d8c720ac7b843fb3444188e88311e'
  reverts_with: '0x8e4a23d600000000000000000000000039ace7e33c2d8c720ac7b843fb3444188e88311e'
  says: the owner cannot execute directly; execution goes through the EntryPoint
  for:
  - what
- id: impl
  storage: '0xa7cd3cb84057f95b02d032afbf33c1778656f3ca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008e351774b73248e98adc053bf30a5e7d5c2105c7'
  says: the account runs implementation 0x8e351774
  for:
  - evidence-1
  - what
- id: ocode
  code: '0x39ace7e33c2d8c720ac7b843fb3444188e88311e'
  is: empty
  says: the owner has no code
  for:
  - what
  - whose
- id: onon
  nonce: '0x39ace7e33c2d8c720ac7b843fb3444188e88311e'
  is: 807
  says: the owner is a live account (807 transactions)
  for:
  - what
- id: owner
  call: '0xa7cd3cb84057f95b02d032afbf33c1778656f3ca'
  fn: owner()(address)
  is: '0x39ace7e33c2d8c720ac7b843fb3444188e88311e'
  says: the account's owner is 0x39ace7e3
  for:
  - action
  - justification
  - what
  - whose
- id: rec
  bytecode: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  has: 039060015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: vuo
  selector: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the account validates EntryPoint user operations
  for:
  - what
- id: xfer
  call: '0xa7cd3cb84057f95b02d032afbf33c1778656f3ca'
  data: '0xf2fde38b00000000000000000000000039ace7e33c2d8c720ac7b843fb3444188e88311e'
  from: '0x39ace7e33c2d8c720ac7b843fb3444188e88311e'
  is: 0x
  says: the owner can call transferOwnership directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: xfer-other
  call: '0xa7cd3cb84057f95b02d032afbf33c1778656f3ca'
  data: '0xf2fde38b00000000000000000000000039ace7e33c2d8c720ac7b843fb3444188e88311e'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8e4a23d6000000000000000000000000000000000000000000000000000000000000dead'
  says: anyone else is refused
  for:
  - evidence-1
  - justification
  - what
- id: validate-sel
  bytecode: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xa7cd3cb84057f95b02d032afbf33c1778656f3ca'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "the account trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Smart account stops if its owner key takes real code. This account runs operations from the EntryPoint
    after recovering the owner''s ECDSA signature; the owner cannot execute directly. If owner 0x39ace7e3 takes
    real code, operations stop until it calls transferOwnership, which it can still do directly. It holds no ETH.
    Before moving 0x39ace7e3 to real code, call transferOwnership to a new key, or do so afterwards from that INFORMATIONAL
    PQ-17 (candidate), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the owner's direct call is transferOwnership, which the card states."
  claims: "87fb4040512ad97f4f511ab24d393a02f14d274f315352bdb43ed4848208152b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "dff7bb88ada1ce4ec5c013cf9b38dc9ec29d34e4f520a6c697992314cc1836bd"
related: []
---

## What happens

This account runs operations from the EntryPoint after recovering owner 0x39ace7e3's ECDSA signature; the owner cannot execute directly. If its account takes real code, it can send its own operation to EntryPoint v0.7, so its wallet vouches first, or call transferOwnership directly.

## Evidence

- [The account](https://etherscan.io/address/0xa7cd3cb84057f95b02d032afbf33c1778656f3ca#code) runs code that calls ecrecover; transferOwnership succeeds from its owner and reverts for others.

## Reviewer notes

### Mechanism

ERC-1967 proxy over unverified 0x8e351774 (decompiled). validateUserOp is callable only by EntryPoint v0.7 and recovers a signature with the ecrecover precompile; execute is EntryPoint-only (a call from the owner reverts 0x8e4a23d6). transferOwnership succeeds when called by the owner and reverts for others, so the owner can rotate without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a direct execute path for the owner: it reverts 0x8e4a23d6.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
