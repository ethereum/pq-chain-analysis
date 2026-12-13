---
id: rootchainproxy-86e4dc95-sender-gas-limits
format: 2
title: Polygon checkpoints sent with today's gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real checkpoint fails at its sender's gas limit under the change, and succeeds once the limit is
  raised enough.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  name: RootChainProxy
  project: polygon
  code: verified
  code_url: https://etherscan.io/address/0x86e4dc95c7fbdbf52e33d563bbdb00823894c287#code
  copies: 1
  admin: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Raise checkpoint transactions' gas limits by up to 1,000,000 under EIP-8151; 300,000 more is not enough.
evidence_level: executed
checks:
- id: tx
  tx: '0x285400da0f70a9132fc34506972a8e2755d98479725ebe85531a1a566086a52f'
  to: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  ok: true
  says: a real checkpoint sent to this address succeeded
  for:
  - evidence-1
  - what
- id: r-today
  replay: '0x285400da0f70a9132fc34506972a8e2755d98479725ebe85531a1a566086a52f'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-1
  - what
- id: r-8151
  replay: '0x285400da0f70a9132fc34506972a8e2755d98479725ebe85531a1a566086a52f'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0x285400da0f70a9132fc34506972a8e2755d98479725ebe85531a1a566086a52f'
  run: eip8151_more_gas
  ok: false
  says: with 300,000 more gas it still reverts
  for:
  - action
  - evidence-1
  - what
- id: r-more-1m
  replay: '0x285400da0f70a9132fc34506972a8e2755d98479725ebe85531a1a566086a52f'
  run: eip8151_more_gas_1m
  ok: true
  says: with 1,000,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/common/lib/ECVerify.sol
  line: 29
  has: address result = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover, forwarding all gas
  for:
  - evidence-2
  - justification
  - what
- id: loop
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 546
  has: address signer = ECVerify.ecrecovery(voteHash, sigs[i]);
  says: checkSignatures recovers each validator signature
  for:
  - evidence-2
  - justification
  - what
- id: impl
  call: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  fn: implementation()(address)
  is: '0x536c55cfe4892e581806e10b38dfe8083551bd03'
  says: the proxy runs RootChain at this implementation
  for:
  - notes
- id: sub
  source: '0x536c55cfe4892e581806e10b38dfe8083551bd03'
  file: RootChain.sol
  line: 861
  has: function submitCheckpoint(bytes calldata data, uint[3][] calldata sigs) external {
  says: submitCheckpoint is the entry point of the transaction
  for:
  - notes
- id: call
  source: '0x536c55cfe4892e581806e10b38dfe8083551bd03'
  file: RootChain.sol
  line: 870
  has: uint256 _reward = stakeManager.checkSignatures(
  says: submitCheckpoint has the StakeManager check the validator signatures
  for:
  - evidence-2
  - whose
- id: team
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: 'contracts/common/misc/UpgradableProxy.sol'
  line: 9
  has: 'keccak256("matic.network.proxy.implementation")'
  says: 'the proxy''s storage slot is named for matic.network, Polygon''s earlier name'
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-86e4dc95-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''600,000 more (98 recoveries at the new price)'' uses the recoveries'' total cost (98
    x 6,100) as the increase; the increase is about 301k (runs: 2,143,784 to 2,444,684), +300k still fails for inner-call
    headroom, and no run tested +600k; say ''raise checkpoint gas limits by up to 1,000,000 (the replayed amount
    that passed), or re-estimate under EIP-8151'' (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Polygon PoS RootChain (proxy): a real checkpoint (tx 0x285400da, 98 validator signatures recovered
    with ecrecover, all gas forwarded) passes today, reverts under EIP-8151 at its sender''s limit, still reverts
    with 300,000 more gas (an inner call then gets too little gas), and passes with 1,000,000 more (the reader''s
    run with the study''s engine, 2026-12-02; 3,000,000 more in the study''s readings). The sender''s gas limit,
    which the sender raises: LOW PQ-18 (the study lead asked for CRITICAL or HIGH only if more gas could not fix it). The
    reader changed the action per the refuter''s objection (raise by up to 1,000,000, the amount replayed, not 600,000).'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team polygon: UpgradableProxy.sol line 9 of the verified source reads \"keccak256(\"matic.network.proxy.implementation\")\"; the card's other checks still hold on the node."
  claims: "28e28c78dff950292ab65fea6d287a1bf780ba051bef0d4ed407eda6f7a04731"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: Polygon's improvement proposal PIP-54 lists this address as RootChainProxy (0xPolygon/Polygon-Improvement-Prop"
  claims: "8ebbae89e1479384d078a08a5b943d1a618a7d37dcebbc940f5e9a3dccf50928"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: polygon: UpgradableProxy.sol:9 reads \"keccak256(\"matic.network.proxy.implementation\")\"; 7 checks and the header facts hold on the node, 4 replays or refs not re-run here"
  claims: "c2f0cbe191eda6e8963761fc4bdb1cc86f86dbb625cd7eec7915e5cc42fc1ba3"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: submitCheckpoint has the StakeManager check the validator signatures, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "90938aacfb3d2251be6cc04d0c688a3cfdfddd96d5d97ab5e3e8b6e58cfb841d"
related: []
---

## What happens

Polygon's RootChain accepts a checkpoint after the StakeManager recovers each validator signature with ecrecover, forwarding all gas. Replayed under EIP-8151, a real checkpoint that succeeded today reverts at its sender's limit and with 300,000 more gas, but succeeds with 1,000,000 more.

## Evidence

- [This checkpoint](https://etherscan.io/tx/0x285400da0f70a9132fc34506972a8e2755d98479725ebe85531a1a566086a52f) succeeded; it reverts under EIP-8151 and with 300,000 more gas, but succeeds with 1,000,000 more.
- [checkSignatures](https://etherscan.io/address/0x1d9ee26f794676acf56bac9a479f766403d0f5cc#code) recovers every validator signature with Solidity's ecrecover, which forwards all remaining gas.

## Reviewer notes

### Mechanism

submitCheckpoint on RootChain (implementation 0x536c55cf, line 861) calls StakeManager.checkSignatures (0x1d9ee26f, StakeManager.sol lines 524-546), which loops over the validator signatures and recovers each with ECVerify.ecrecovery, built on Solidity's ecrecover (ECVerify.sol line 29); no gas amount is fixed. Transaction 0x285400da from 0xbd1a2b29 (gas limit 2,231,244) used 2,143,784 gas today with 98 recoveries. Under EIP-8151 it reverts at that limit. With 300,000 more gas it still reverts: the extra allowance is not enough for an inner call after the 63/64 forwarding rule, which then runs out partway through the loop. With 1,000,000 more gas it succeeds, using 2,444,684. 98 recoveries at up to 3,100 more each is about 304,000; the sender needs that plus enough headroom for the inner call to clear 63/64 forwarding, roughly 600,000 more in total.

### Checks

- Team: line 9 of contracts/common/misc/UpgradableProxy.sol in the verified source reads "keccak256("matic.network.proxy.implementation")".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: ecrecover is Solidity's builtin, which forwards all gas (ECVerify.sol line 29); the failure at 300,000 more is the 63/64 rule starving an inner call, not a fixed amount.
- Team: Polygon's improvement proposal PIP-54 lists this address as RootChainProxy (0xPolygon/Polygon-Improvement-Proposals, PIPs/PIP-54.md line 93 at 82764b3d).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
- 2026-12-13: whose: users (task #2283).
