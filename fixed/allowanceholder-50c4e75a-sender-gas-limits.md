---
id: allowanceholder-50c4e75a-sender-gas-limits
format: 2
title: Tight-limit offramp orders through AllowanceHolder run out of gas under EIP-8151
status: candidate
severity: LOW
justification: One sender's limit leaves less spare gas than the order's recovery adds under EIP-8151; the sender
  can raise it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50c4e75a512f2a14a7b304787adf79c4531a5909'
  name: AllowanceHolder
  project:
  code: verified
  code_url: https://etherscan.io/address/0x50c4e75a512f2a14a7b304787adf79c4531a5909#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have OpenRouter's app and sender 0x84cd...5b75 re-estimate gas limits for offramp orders sent through this
  AllowanceHolder under EIP-8151.
evidence_level: onchain
checks:
- id: ah-call
  source: '0x50c4e75a512f2a14a7b304787adf79c4531a5909'
  file: src/allowanceholder/AllowanceHolderBase.sol
  line: 87
  has: let success := call(gas(), target, callvalue(), result, add(data.length, 0x14), 0x00, 0x00)
  says: 'exec calls its target with no fixed gas amount but 1/64: no amount is fixed'
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  file: src/GatewayOfframpRegistryV7.sol
  line: 247
  has: require(ECDSA.recoverCalldata(digest, solverSignature) == orderSigner, "Invalid solver signature");
  says: the registry recovers the order signer's approval with ECDSA
  for:
  - evidence-3
  - what
- id: gas-all
  bytecode: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  has: 5282805260015afa
  says: 'the registry''s call to the recovery precompile takes GAS: no fixed gas amount'
  for:
  - evidence-3
  - justification
  - what
- id: signer
  call: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  fn: orderSigner()(address)
  at: 26404218
  is: '0xf118768675322061b6168e9bba86d60d64874fd3'
  says: the order signer recovered in that order is 0xf118...4fd3
  for:
  - evidence-2
  - evidence-3
  - what
- id: signer-code
  code: '0xf118768675322061b6168e9bba86d60d64874fd3'
  is: empty
  says: the order signer has no code, so EIP-8151 still recovers it, at 3,100 more gas
  for:
  - evidence-2
  - justification
  - what
- id: tight
  tx: '0xc8cbad95956e406b9377e268038a589aa11e49f021c8fcdbd634910dacebc017'
  to: '0x50c4e75a512f2a14a7b304787adf79c4531a5909'
  ok: true
  says: 'the tight order calls AllowanceHolder: limit 392,259, least that passes 390,953 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tight-log
  logs: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  topic: '0xb1097d7e6850fa70db709f5252632fc8f90b012b3ceedd083df4b89a13f9db10'
  from: 26404219
  to: 26404219
  count: 1
  says: in that transaction's block the registry created one offramp order
  for:
  - evidence-2
  - what
- id: sender-code
  code: '0x84cd02a1009b2787c63dcf3f6b2da86bb47c5b75'
  is: empty
  says: the tight sender 0x84cd...5b75 is a plain address that sets its own limit
  for:
  - action
  - what
- id: near
  tx: '0xbbfd15b4e05c1070d52a377e3778dc312c510b048d5e06e5256d454e005acf46'
  to: '0x50c4e75a512f2a14a7b304787adf79c4531a5909'
  ok: true
  says: 'the next closest order: limit 851,585, least that passes 846,584, 5,001 above'
  for:
  - what
- id: last
  tx: '0x88a7a312155ff784d28468e1942cb8ec0eebc05da78026dd3fc3e96422b91cf9'
  to: '0x50c4e75a512f2a14a7b304787adf79c4531a5909'
  ok: true
  says: the last order found through AllowanceHolder, block 26,437,465 (2026-11-17)
  for:
  - what
- id: sender-plain
  code: '0x84cd02a1009b2787c63dcf3f6b2da86bb47c5b75'
  is: empty
  says: the tight sender is a plain account
  for:
  - notes
- id: last-order
  tx: '0x88a7a312155ff784d28468e1942cb8ec0eebc05da78026dd3fc3e96422b91cf9'
  to: '0x50c4e75a512f2a14a7b304787adf79c4531a5909'
  ok: true
  says: an order through this address succeeded in block 26,437,465
  for:
  - what
- id: copy-address
  source: '0x50c4e75a512f2a14a7b304787adf79c4531a5909'
  file: src/allowanceholder/AllowanceHolder.sol
  line: 10
  has: require(address(this) == 0x50c4E75a512F2A14A7b304787Adf79C4531A5909 || block.chainid == 31337);
  says: this copy pins its own address, not 0x's
  for:
  - what
- id: zerox-source
  ref: https://github.com/0xProject/0x-settler/blob/de5649a83378c912accb2d0e39b55ee557f57e4b/src/allowanceholder/AllowanceHolder.sol#L10
  says: 0x's AllowanceHolder requires address 0x0000000000001fF3684f28c67538d4D072C22734
  for:
  - notes
- id: zerox-ah-code
  code: '0x0000000000001ff3684f28c67538d4d072c22734'
  is: contract
  bytes: 1009
  says: 0x's own AllowanceHolder is a different deployment with different code
  for:
  - notes
- id: deploy-ah
  tx: '0xb5e5564505721c04830768584badbf78014573c236a8967174a7c076d6644531'
  to: '0xba5ed099633d3b313e4d5f7bdc1305d3c28ba5ed'
  ok: true
  says: this AllowanceHolder was created through CreateX in block 25,283,141 (sent by 0xB0BBff63…1836)
  for:
  - what
- id: deploy-or
  tx: '0xf5e743e0ea845eb21abbe6cadf5f36d69bf7b8e728b82aac413907281fabafa4'
  to: '0xba5ed099633d3b313e4d5f7bdc1305d3c28ba5ed'
  ok: true
  says: OpenRouter was created through CreateX in block 25,283,239 by the same sender
  for:
  - what
- id: sourcify-deployer
  ref: https://sourcify.dev/server/v2/contract/1/0x50c4e75a512f2a14a7b304787adf79c4531a5909?fields=deployment
  says: 'deployer of this AllowanceHolder: 0xB0BBff6311B7F245761A7846d3Ce7B1b100C1836, also OpenRouter''s deployer'
  for:
  - notes
- id: openrouter-ah
  source: '0x50cfe7c1938db66a1a6d2e86d36f39fbef3d5c4a'
  file: src/common/interfaces/IAllowanceHolder.sol
  line: 6
  has: IAllowanceHolder constant ALLOWANCE_HOLDER = IAllowanceHolder(0x50c4E75a512F2A14A7b304787Adf79C4531A5909);
  says: OpenRouter is built on this AllowanceHolder
  for:
  - what
- id: openrouter-name
  source: '0x50cfe7c1938db66a1a6d2e86d36f39fbef3d5c4a'
  file: src/OpenRouter.sol
  line: 17
  has: contract OpenRouter is AllowanceHolderContext {
  says: the exec target in the tight order is OpenRouter
  for:
  - what
- id: sample-0x-ah
  tx: '0x2e7a9bcafed552e2628e523582e3ae9f0bbf355bf91676d7c76c0a9c9a52b8c5'
  to: '0x0000000000001ff3684f28c67538d4d072c22734'
  ok: true
  says: the scan's sample order is sent to 0x's own AllowanceHolder, not this one
  for:
  - notes
- id: ah-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x50c4e75a512f2a14a7b304787adf79c4531a5909'
  is: '0'
  says: this AllowanceHolder holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50c4e75a, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts/project: not 0x. This AllowanceHolder is a copy of 0x''s code (0x''s requires address 0x0000000000001fF3…2734;
    this one 0x50c4E75a…) deployed in block 25,283,141 by 0xB0BBff63…1836, which deployed OpenRouter 0x50cfe7c1
    98 blocks later; OpenRouter hard-codes it as ALLOWANCE_HOLDER. Set project to OpenRouter''s team (name from
    OpenRouter''s verified source) or leave it empty; never 0x.; what-1: replace ''calls a swap contract'' with
    ''calls OpenRouter 0x50cfe7c1 (bridge), which reaches the registry (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (an AllowanceHolder copy deployed with OpenRouter, not 0x''s own; the failing
    transaction''s contract): it calls OpenRouter 0x50cfe7c1, which reaches the Gateway registry''s one cold order-signer
    recovery; 1 of 51 measured order transactions tight (0xc8cbad95 from 0x84cd02a1, 1,306 above the least that
    passes, re-bisected by the refuter); replays copied from the registry''s dossier. LOW PQ-18, liveness, candidate.
    Refuter''s project, what-1 and action fixes applied by the reader with its checks; resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; the team field is empty, as no verified line or call names one"
  claims: "32f9fbc653579b1e9996daebf616d4fea53cf443081a9f26cf2eb76d610ba854"
related: []
---

## What happens

This AllowanceHolder calls OpenRouter 0x50cfe7c1, which reaches the Gateway registry, whose signer recovery gets no fixed gas; 53 of its calls made orders by block 26,437,465. Of the 51 measured, one, from 0x84cd...5b75, left 1,306 gas spare: less than the 3,100 that recovery adds under EIP-8151.

## Evidence

- [exec](https://etherscan.io/address/0x50c4e75a512f2a14a7b304787adf79c4531a5909#code) calls its target with all but 1/64 of the remaining gas; no amount is fixed.
- [This order](https://etherscan.io/tx/0xc8cbad95956e406b9377e268038a589aa11e49f021c8fcdbd634910dacebc017) set a 392,259 limit, 1,306 above the least that passes; its recovery adds 3,100 under EIP-8151.
- The [registry](https://etherscan.io/address/0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c#code) recovers its order signer's approval with ECDSA, giving the recovery no fixed gas amount.

## Reviewer notes

### Mechanism

exec (AllowanceHolderBase.sol lines 64-97) sets a transient allowance and CALLs the target with gas() (line 87), all but 1/64 of what remains; AllowanceHolder recovers nothing itself. GatewayOfframpRegistryV7 0xca79...3b1c createOrder checks orderSigner's EIP-712 approval with ECDSA.recoverCalldata (line 247), STATICCALL with GAS. orderSigner 0xf118...4fd3 has no code and is recovered once per order: cold, 3,100 more under EIP-8151. OrderCreated logs from deployment (block 25,823,539) to 26,438,999, read in 2,000-block ranges: 1,705 orders in 1,702 transactions; 53 are sent to this AllowanceHolder (2026-09-01 to 2026-11-17), all with exec target 0x50cf...5c4a. Each was bisected by eth_call at the block before, from its sender with the same calldata and value: 2 revert there (0xead8...5b65, 0x561b...aee0), 51 measured. One is tight: 0xc8cb...c017 from 0x84cd...5b75 (2026-11-13), limit 392,259, least passing 390,953. The next, 0xbbfd...cf46, is 5,001 above; the other 49 pass at 6,200 below their limits. The registry row's dossier has a study replay of 0xc8cb...c017: ok today, reverts under EIP-8151; this dossier has none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: AllowanceHolder calls with gas() (line 87) and the registry's recovery STATICCALL takes GAS, so this is the sender's limit, not code.
- Ruled out: the registry's own gas row (gatewayofframpregistryv7-ca79896b-sender-gas-limits): removed, since no order is sent to the registry directly; the failing transaction calls this address, so the card is here.
- Ruled out: 0xbbfd15b4...cf46 as tight (5,001 above): the registry recovers once per order, so with one cold recovery it keeps 1,901 spare; a second recovery elsewhere in its call was not traced.
- Ruled out: the two order transactions that revert at the block before (0xead8ec6d...5b65, 0x561b21df...aee0): they depend on state from earlier in their block and were not measured.
- Ruled out: the order signer's migration notice is the separate card gatewayofframpregistryv7-ca79896b-rotate-signer-before-migrating.
- Ruled out: the other front contracts of these orders (the other AllowanceHolder 0x0000000000001ff3684f28c67538d4d072c22734 with 841 order transactions, Across 0x5c7bcd6e, 0x69460570, 0x9ccc2f3e, EntryPoints and others) were not measured here beyond the registry review's 12, none tight.

### Questions

- This row's dossier lists no replay of 0xc8cb...c017: can its eip8151 and eip8151_more_gas runs be attached here? That more gas fixes it rests on AllowanceHolder and the registry fixing no gas amount; the swap contract 0x50cfe7c1 and composer 0x559b33f8 between them are not verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: project openrouter emptied: OpenRouter is a contract's title; no verified line or call names a team.
