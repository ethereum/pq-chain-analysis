---
id: batcher-9ebbcccc-rotate-signer-before-migrating
format: 2
title: Batcher deposits stop if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Deposits work until the authority's account takes real code; governance can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  name: Batcher
  code: verified
  code_url: https://etherscan.io/address/0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae75b29ade678372d77a8b41225654138a7e6ff1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new verification authority with setAuthority before the current key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  file: contracts/Batcher/EIP712.sol
  lines:
  - 39
  - 41
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and must equal the authority passed in
  for:
  - evidence-1
  - justification
  - what
- id: len
  source: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  file: contracts/Batcher/EIP712.sol
  line: 54
  has: require(sig.length == 65
  says: only a 65-byte signature is accepted
  for:
  - evidence-1
- id: guard
  source: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 329
  - 333
  has: verifySignatureAgainstAuthority(signature, verificationAuthority)
  says: validDeposit, on both deposit functions, requires the stored authority's signature
  for:
  - evidence-1
  - justification
  - what
- id: auth
  call: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  fn: verificationAuthority()(address)
  is: '0x687f4304df62449dbc6c95fe9a8cb1153d40d42e'
  says: the stored authority key at the block
  for:
  - what
- id: auth-code
  code: '0x687f4304df62449dbc6c95fe9a8cb1153d40d42e'
  is: empty
  says: the authority is an account with no code at the block
  for:
  - what
- id: dep-revert
  call: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  fn: depositFunds(uint256,address,bytes)()
  args:
  - 1
  - '0x945e3f8b0a2b9ac61625894816be53cadc07b22e'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x687f4304df62449dbc6c95fe9a8cb1153d40d42e'
  reverts_with: Invalid authority
  says: a deposit without the authority's signature reverts
  for:
  - notes
- id: lp-revert
  call: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  fn: depositFundsInCurveLpToken(uint256,address,bytes)()
  args:
  - 1
  - '0x945e3f8b0a2b9ac61625894816be53cadc07b22e'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x687f4304df62449dbc6c95fe9a8cb1153d40d42e'
  reverts_with: Invalid authority
  says: the Curve LP deposit without the authority's signature reverts too
  for:
  - notes
- id: vault945
  call: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  fn: vaults(address)(address,uint256,uint256)
  args:
  - '0x945e3f8b0a2b9ac61625894816be53cadc07b22e'
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1000000000000
  - 0
  says: router 0x945e3f8b takes USDC with a cap of 1,000,000 USDC, 0 used
  for:
  - what
- id: routerparams
  source: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 232
  - 245
  has: onlyOwner
  says: setRouterParams, owner only, sets a router's token and cap
  for:
  - what
- id: owner
  call: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  fn: owner()(address)
  is: '0xae75b29ade678372d77a8b41225654138a7e6ff1'
  says: the owner that sets routers and caps
  for:
  - what
- id: owner-code
  code: '0xae75b29ade678372d77a8b41225654138a7e6ff1'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation
  for:
  - notes
- id: rotate
  source: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 54
  - 56
  has: verificationAuthority = authority;
  says: setAuthority, governance only, replaces the authority key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setauth-ok
  call: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  data: '0x7a9e5e4b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  is: 0x
  says: a setAuthority call from governance succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setauth-owner
  call: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  data: '0x7a9e5e4b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xae75b29ade678372d77a8b41225654138a7e6ff1'
  reverts_with: Only governance can call this
  says: the owner cannot replace the key; only governance can
  for:
  - notes
- id: gov
  call: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  fn: governance()(address)
  is: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  says: governance at the block
  for:
  - evidence-2
  - what
- id: gov-version
  call: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  fn: VERSION()(string)
  is: 1.3.0
  says: governance is a Safe 1.3.0
  for:
  - notes
- id: threshold
  call: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  fn: getThreshold()(uint256)
  is: 5
  says: the Safe needs 5 owners to act
  for:
  - evidence-2
  - what
- id: owners
  call: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  fn: getOwners()(address[])
  is:
  - '0x6e06f15731cc3ed5fb8c754fcf0c629e9123e88c'
  - '0xa1ae28aaaec5b01eadb37d97304164a3be161d06'
  - '0x3790063aa9141ef25bf4c4ccc09d2362ec002d35'
  - '0xd4db813813750c1d1262291326caf47d6486637a'
  - '0xb74ff68ec165e221ab15ce58cf23acac39f60500'
  - '0x0f93f09c1babf58d3eb1cb22e2291bdeeeaf2827'
  - '0xf14a7f5b356c655c1f3a0c1367b8342ae184b597'
  - '0x0791050a85a0932b7825d690774736099879ee3f'
  - '0x05ea78032fdf9cbd726a39030ad999335d76208c'
  - '0x366284e43ff0110ddc9a6a7133e4dd971ea3d4c6'
  - '0x5db7cda01af82ef18b94ae87ff681f734de1d1cb'
  - '0x872c69e25571c366984da40720aa043b882f5bd0'
  - '0x46ec7f193d8ae67b9368ce3fe5d9018e82dfde37'
  says: the Safe has 13 owners
  for:
  - evidence-2
  - what
- id: gov-nonce
  call: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  fn: nonce()(uint256)
  is: 95
  says: the Safe has executed 95 transactions
  for:
  - notes
- id: withdraw
  source: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 114
  - 117
  has: function withdrawFunds(uint256 amountIn, address routerAddress)
  says: withdrawFunds takes no signature
  for:
  - notes
- id: sweep
  source: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  file: contracts/Batcher/Batcher.sol
  lines:
  - 259
  - 264
  has: function sweep(address _token) public onlyGovernance
  says: governance can move any token balance out
  for:
  - notes
- id: sweep-ok
  call: '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  data: '0x01681a620000000000000000000000001c4ceb52ab54a35f9d03fcc156a7c57f965e081e'
  from: '0x6b29610d6c6a9e47812be40f1335918bd63321bf'
  is: 0x
  says: a sweep from governance succeeds at the block
  for:
  - notes
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  is: 0
  says: the contract holds no USDC
  for:
  - notes
- id: bal-router
  call: '0x1c4ceb52ab54a35f9d03fcc156a7c57f965e081e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  is: 63
  says: the contract holds 63 base units of the router token
  for:
  - notes
- id: bal-lp
  call: '0xceaf7747579696a2f0bb206a14210e3c9e6fb269'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac'
  is: 0
  says: the contract holds none of the Curve LP token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9ebbcccc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; deposits live; 5-of-13 governance Safe''s setAuthority rewrites the key both paths
    check; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validDeposit (Batcher.sol:329-333) requires ecrecover == stored authority (EIP712.sol:39-41); setAuthority from governance succeeds, from owner reverts; router 0x945e set, cap 0 used"
  claims: "26d0a353a0fb298c0fdb94d9ddcc171af8088aa721df3a80b7303cce5164a1e6"
related: []
---

## What happens

Deposits need the stored authority's ECDSA signature; an EIP-7702 delegation still counts. The path is live: one router is set with a 1,000,000 USDC cap, none used; the owner sets routers and caps. If the key's account takes real code, deposits stop until governance, a 5-of-13 Safe, sets a new key.

## Evidence

- [verifySignatureAgainstAuthority](https://etherscan.io/address/0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac#code) recovers one 65-byte signature with ecrecover and requires the stored authority.
- [setAuthority](https://etherscan.io/address/0x9ebbccccbfe01047dab8ef07fac3e4dbad444dac#code) lets governance replace the key; governance is a Safe that needs 5 of its 13 owners.

## Reviewer notes

### Mechanism

depositFunds and depositFundsInCurveLpToken both carry validDeposit (Batcher.sol lines 329-333), which calls verifySignatureAgainstAuthority (EIP712.sol lines 39-41): ecrecover over a hash of the domain and msg.sender, compared with the stored verificationAuthority, an account with no code at the block. A deposit with a zero signature from the authority's own address reverts with Invalid authority. validDeposit also needs the router's vault token set and no pending withdrawal; depositFunds adds the cap (line 79). Router 0x945e3f8b0a2b9ac61625894816be53cadc07b22e has USDC as token, a cap of 1,000,000 USDC and 0 used. setAuthority (lines 54-56) is onlyGovernance; a simulated call from governance succeeds, and one from the owner reverts. Governance is a Safe 1.3.0 with threshold 5 and 13 owners, nonce 95. setRouterParams (lines 232-248) is onlyOwner; the owner holds an EIP-7702 delegation. withdrawFunds (lines 114-139) takes no signature. sweep (lines 259-264) lets governance move any token out; a simulated sweep from governance succeeds. At the block the contract holds 0 USDC, 63 base units of the router token 0x1c4ceb52ab54a35f9d03fcc156a7c57f965e081e and 0 of the Curve LP token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check is ecrecover only, with a 65-byte signature (EIP712.sol lines 39-41, 54).
- Ruled out: a proxy or upgrade: the scaffold reads no proxy slot and no upgrade selector; the fix is setAuthority, not an upgrade.
- Ruled out: a deposit without the signature: a zero signature from the authority's own address reverts on both deposit functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
