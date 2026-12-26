---
id: contract-06606faf-fixed-signer
format: 2
title: Hyperlane module stops deliveries if its one fixed validator takes real code
status: candidate
severity: "HIGH"
justification: "Deliveries fail if the validator takes real code; the route's owner and the Mailbox owner can each name another module."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06606faf4fbdc854603127a5047285228b71c493'
  code: bytecode
  code_url: https://etherscan.io/address/0x06606faf4fbdc854603127a5047285228b71c493#code
  copies: 5
  family: 8aac3ebd5e218622228e2495c91059eb
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Name a module with another validator on the Mailbox and the routes before the validator account moves to
  real code.
evidence_level: executed
checks:
- id: vt
  call: '0x06606faf4fbdc854603127a5047285228b71c493'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  - 1
  says: the module names one validator and a threshold of one
  for:
  - evidence-1
  - justification
  - what
- id: in-code
  bytecode: '0x06606faf4fbdc854603127a5047285228b71c493'
  has: 000000000000000000000000c04d2e2e09e0e5abebb4555aff21b998ddee4f57
  says: the validator is written into the module's own 214-byte runtime, after the meta-proxy prefix
  for:
  - evidence-1
  - justification
  - what
- id: clone
  bytecode: '0x06606faf4fbdc854603127a5047285228b71c493'
  has: 73541de914f186ef9eb3c1a6679e4eaa22b8867dab5af4
  says: the runtime delegatecalls this one fixed implementation
  for:
  - what
- id: recover
  bytecode: '0x541de914f186ef9eb3c1a6679e4eaa22b8867dab'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: noowner
  call: '0x06606faf4fbdc854603127a5047285228b71c493'
  fn: owner()(address)
  reverts: true
  says: the module answers no owner call
  for:
  - what
  - justification
- id: sim-ok
  call: '0x06606faf4fbdc854603127a5047285228b71c493'
  data: '0xf7e83aee000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000085aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000074480f3f37cd6ad6fe4fd7bee7e80db7373869c1a92a55c7a5f030b18321bc0d57ab9330ab6e5737689b19393f8ba92de3e9284c42250257cc6db3bc90b4a8b751b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f030000000100002105000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000001000000000000000000000000b54a497145a0521db3783b0f1c68af84bd42664f68690000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x06606faf4fbdc854603127a5047285228b71c493':
      code: '0x363d3d373d3d3d3d60368038038091363936013d73541de914f186ef9eb3c1a6679e4eaa22b8867dab5af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000080'
  says: with a test key in place of the validator, verify accepts a message that key signed
  for:
  - evidence-1
  - justification
  - what
- id: sim-no
  call: '0x06606faf4fbdc854603127a5047285228b71c493'
  data: '0xf7e83aee000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000085aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000074480f3f37cd6ad6fe4fd7bee7e80db7373869c1a92a55c7a5f030b18321bc0d57ab9330ab6e5737689b19393f8ba92de3e9284c42250257cc6db3bc90b4a8b751b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f030000000100002105000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000001000000000000000000000000b54a497145a0521db3783b0f1c68af84bd42664f68690000000000000000000000000000000000'
  reverts_with: '!threshold'
  says: the real module refuses the same signature, which does not recover its validator
  for:
  - evidence-1
  - what
  - justification
- id: process-any
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  data: '0x7c39d130000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000085aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000074480f3f37cd6ad6fe4fd7bee7e80db7373869c1a92a55c7a5f030b18321bc0d57ab9330ab6e5737689b19393f8ba92de3e9284c42250257cc6db3bc90b4a8b751b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f030000000100002105000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000001000000000000000000000000b54a497145a0521db3783b0f1c68af84bd42664f68690000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '!threshold'
  says: 'a delivery from an arbitrary account reaches the module''s check and fails only there: delivery needs no
    particular sender'
  for:
  - justification
  - what
- id: default
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  fn: defaultIsm()(address)
  is: '0x06606faf4fbdc854603127a5047285228b71c493'
  says: the Mailbox's default module is this module
  for:
  - evidence-2
  - what
  - justification
- id: rism-r1
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  fn: recipientIsm(address)(address)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '0x06606faf4fbdc854603127a5047285228b71c493'
  says: the Mailbox checks the route's messages with this module
  for:
  - evidence-3
  - what
  - justification
- id: r1-none
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  fn: interchainSecurityModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the route names no module of its own, so the Mailbox default applies
  for:
  - evidence-3
  - what
  - justification
- id: r1-mb
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  data: '0x462a98f2'
  is: '0x0000000000000000000000009c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  says: a getter of the route returns this Mailbox
  for:
  - notes
- id: r1-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '125348418'
  says: the route holds 125.348418 USDC
  for:
  - evidence-3
  - what
  - justification
- id: r1-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '51779007'
  says: the route holds 51.779007 USDT
  for:
  - evidence-3
  - what
  - justification
- id: r1-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '10420418121804555'
  says: the route holds 0.0104 WETH
  for:
  - notes
- id: r1-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  is: '600000000000000'
  says: the route holds 0.0006 ETH
  for:
  - notes
- id: mb-owner
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  fn: owner()(address)
  is: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  says: the Mailbox's owner is the validator's own account
  for:
  - action
  - evidence-2
  - justification
- id: mb-set
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  data: '0xf794687a00000000000000000000000006606faf4fbdc854603127a5047285228b71c493'
  from: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  is: 0x
  says: the Mailbox's owner names a default module in one call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mb-set-other
  call: '0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0'
  data: '0xf794687a00000000000000000000000006606faf4fbdc854603127a5047285228b71c493'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot
  for:
  - evidence-2
- id: r1-owner
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  fn: owner()(address)
  is: '0x0710c575643faf1789e5069d403ca1e7caa34206'
  says: the route's owner is another account
  for:
  - evidence-3
  - justification
- id: r1-set
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  data: '0x0e72cc0600000000000000000000000006606faf4fbdc854603127a5047285228b71c493'
  from: '0x0710c575643faf1789e5069d403ca1e7caa34206'
  is: 0x
  says: the route's owner names a module for the route in one call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: r1-set-other
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  data: '0x0e72cc0600000000000000000000000006606faf4fbdc854603127a5047285228b71c493'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot
  for:
  - evidence-3
- id: r1o-eoa
  code: '0x0710c575643faf1789e5069d403ca1e7caa34206'
  is: empty
  says: the route's owner has no code at the block
  for:
  - notes
  - justification
- id: r1o-nonce
  nonce: '0x0710c575643faf1789e5069d403ca1e7caa34206'
  min: 169
  says: the route's owner has sent transactions
  for:
  - notes
  - justification
- id: v-eoa
  code: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  is: empty
  says: the validator has no code at the block
  for:
  - notes
  - justification
- id: v-nonce
  nonce: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  min: 361
  says: the validator's account has sent transactions
  for:
  - notes
  - justification
- id: r2-ism
  call: '0xf5d6c2614ec2e98328f08ea989735057f0538f3e'
  fn: interchainSecurityModule()(address)
  is: '0x06606faf4fbdc854603127a5047285228b71c493'
  says: a second recipient names this module itself
  for:
  - notes
- id: r2-owner
  call: '0xf5d6c2614ec2e98328f08ea989735057f0538f3e'
  fn: owner()(address)
  is: '0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57'
  says: its owner is the validator's account
  for:
  - action
- id: r2-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf5d6c2614ec2e98328f08ea989735057f0538f3e'
  is: '0'
  says: the second recipient holds no ETH
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'amended EIP-8151: no recovery for an account with real code unless its code vouches; an EIP-7702 delegation
    still recovers'
  for:
  - justification
  - what
- id: sweep
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  fn: recoverTokens(address,address,uint256)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x0710c575643fAf1789e5069D403Ca1E7CAA34206'
  - 1
  from: '0x0710c575643fAf1789e5069D403Ca1E7CAA34206'
  is: 0x
  says: the route's owner can move a token out without a message
  for:
  - notes
  - justification
- id: sweep-other
  call: '0xb54a497145a0521db3783b0f1c68af84bd42664f'
  fn: recoverTokens(address,address,uint256)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x0710c575643fAf1789e5069D403Ca1E7CAA34206'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: the same call from another account is refused
  for:
  - notes
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-06606faf, the row's refuter
  date: 2026-12-25
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the module''s key is replaced by one owner-gated call (setDefaultIsm by the Mailbox
    owner, the validator itself; setInterchainSecurityModule by the route owner), so under PQ-17 and the 2026-12-23
    ruling the amended text covers it; the card should move to fixed/ instead of carrying unfixed: third-party'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: the row''s issue said signed-shortcut-lost, but the code shows a 214-byte MetaProxy clone
    embedding its one validator (0xc04d2e2e) and threshold in its own code, which is fixed-signer (PQ-17). INFORMATIONAL,
    impact funds-locked, unfixed third-party: a delivery transaction never runs the validator''s code, nothing replaces
    it, and the routes'' users'' deliveries stall; the route 0xb54a4971''s owner can still recover its tokens without
    a message (checked), so nobody''s funds lock for good — that rescue keeps the rating at INFORMATIONAL under
    the owner''s R3 of 2026-12-25, whose HIGH reading would need the rescue absent. The refuter read the routes''
    settings as the covered direct-call case; I kept third-party on the settled precedent for the same shape (contract-0f23d32c,
    re-checked 2026-12-24): the settings belong to other contracts and re-point away from the module rather than
    replacing its key.'
- who: "reader-60"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone embeds its one validator in its own code with no setter; deliveries fail for the route that names it alone; the route owner's rescue keeps the escrow reachable, so the notice stands"
  claims: "033c73b81a5bde696ccad9209ebfbeaabd878eece929f889b563a7d8c498ef22"
- who: "skylenet:T-01a2acae-43ea-7059-92f3-8db447154a84, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone embeds its one validator in its own code with no setter; deliveries fail for the route that names it alone; the route owner's rescue keeps the escrow reachable, so the notice stands"
  claims: "033c73b81a5bde696ccad9209ebfbeaabd878eece929f889b563a7d8c498ef22"
related: []
---

## What happens

This Hyperlane module passes a message only with an ECDSA signature of its one validator, set in itself. If that account takes real code, deliveries fail: relayers and recipients can't make it vouch. Routes on it wait; the route's owner and the Mailbox owner can each name another module.

## Evidence

- [The module](https://etherscan.io/address/0x06606faf4fbdc854603127a5047285228b71c493#code) carries its one validator in its own bytecode and refuses a signature that does not recover it.
- [The Mailbox](https://etherscan.io/address/0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0) names it as default; its owner is the validator's own account.
- [A route](https://etherscan.io/address/0xb54a497145a0521db3783b0f1c68af84bd42664f) holding 125.35 USDC and 51.78 USDT is checked by it; its own owner can name another module.

## Reviewer notes

### Mechanism

The address is a 214-byte EIP-3448 meta-proxy: it delegatecalls 0x541de914 (unverified) and appends abi.encode([0xc04d2e2e], 1) to its runtime, which validatorsAndThreshold returns. moduleType is 5 (message-id multisig). verify recovers each signature with the ecrecover precompile over the checkpoint digest (domain hash of origin and merkle hook, root, index, message id) and needs threshold matches; a simulation with a test key in place of the validator returns true, the real module reverts !threshold. The implementation's functions are all view or pure and the module answers no owner call, so nothing replaces the validator. Mailbox 0x9c8242c1 (proxy, admin 0xd4d6f2a6 owned by 0xc04d2e2e) uses it as defaultIsm; process from an arbitrary account reaches verify. Route 0xb54a4971 (proxy of 0x53bd28a7, owner EOA 0x0710c575) names no module, so recipientIsm gives this one; 0xf5d6c261 (a test recipient, owner 0xc04d2e2e, no ETH) names it itself. Under the amended text the validator would have to vouch from its own code inside the relayer's delivery; the relayer and the recipient cannot, so unfixed third-party. If the validator migrates unprepared, the Mailbox owner is that same account: it can still re-point the default only through its new real code, while the route's owner 0x0710c575 can re-point that route alone. Undelivered messages are not consumed by a failed verify, so they can pass once a new module is named.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a setter or owner for the validator: owner() reverts, the selectors of 0x541de914 are view or pure (validatorsAndThreshold, verify, moduleType, two more), and the set is in the runtime bytes.
- Ruled out: a sender gate on delivery: process from 0x2222... fails at the module's !threshold, not earlier.
- Ruled out: a rated issue: the module gives ecrecover all remaining gas, so no fixed-gas fault.
- Who loses (R4, the owner, 2026-12-26): routes' users and recipients; the route's owner (live, nonce 169) can name another module in one call and move the tokens out, and the Mailbox owner (the validator's own account, nonce 361) can re-point the default, so a live owner's setting prevents the loss: HIGH.

### Questions

- What does route 0xb54a4971 (implementation 0x53bd28a7, unverified) do on a message from this Mailbox, and can its USDC, USDT and WETH leave without one? If inbound messages alone release them, recipients' funds stall when the module stops, and the R3 rows would rate the card HIGH with funds-locked.
- Which other recipients use this Mailbox's default (the triage entry counted three routes); they need logs to list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-25: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: INFORMATIONAL to HIGH (R4; the owner, 2026-12-26): the route's owner and the Mailbox owner can each name another module.
