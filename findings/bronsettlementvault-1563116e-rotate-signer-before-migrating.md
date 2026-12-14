---
id: bronsettlementvault-1563116e-rotate-signer-before-migrating
format: 2
title: Bron settlement payments stop if the operator's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Payments need the operator's signature; they fail if that account takes real code, and the owner
  can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  name: BronSettlementVault
  project: bron
  code: bytecode
  code_url: https://etherscan.io/address/0x1563116e93c568e39708d7a16c133ff0360a5ece#code
  proxy_of: '0xfa2db3cc4ab06211779add370d45260d52adf1f4'
  copies: 2
  family: 7e835c07d8732444f6dcc92b678cc5cb
  upgradeable: 'yes'
  admin: '0x4f77780141b0770a33d270ee255beb25c9568c7b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 55
impact: liveness
action: Set a new operator with setOperator before the current operator's account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fa2db3cc4ab06211779add370d45260d52adf1f4'
  says: the proxy runs the logic at 0xfa2db3cc
  for:
  - notes
- id: pay-sel
  selector: '0xfa2db3cc4ab06211779add370d45260d52adf1f4'
  fn: pay(bytes32,address,address,uint256,uint256,bytes)
  says: the logic has a pay function taking a payment id, token, payee, amount, deadline and signature
  for:
  - what
- id: transfer
  bytecode: '0xfa2db3cc4ab06211779add370d45260d52adf1f4'
  has: a9059cbb
  says: the logic pays tokens out with an ERC-20 transfer
  for:
  - what
- id: no-transferfrom
  bytecode: '0xfa2db3cc4ab06211779add370d45260d52adf1f4'
  has: 23b872dd
  absent: true
  says: the logic never calls transferFrom, so the tokens come from the vault's own balance
  for:
  - what
- id: op-now
  call: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  fn: operator()(address)
  is: '0x55e870dba909b7d62eaa7bbc4139a0f96dbacdaa'
  says: the operator stored now is 0x55e870dba909b7d62eaa7bbc4139a0f96dbacdaa
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: op-then
  storage: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  slot: '0x0'
  is: '0x0000000000000000000000008cfec555c3999689b88e478d40d7e748fed05100'
  at: 26134479
  says: at block 26134479, the block of that payment, the operator stored was 0x8cfec555c3999689b88e478d40d7e748fed05100
  for:
  - evidence-2
- id: pay-tx
  tx: '0xa49de36ad40b9c9d0c7fbd01a70e736f8481d7387cd51cdb33bb87a1e2132448'
  to: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  ok: true
  says: a payment order was redeemed successfully at block 26134479
  for:
  - evidence-2
- id: set-tx
  tx: '0x17ca9757cd54acce2e8e8cc200b276419ca9d2e91b59a9074926e72cd34da056'
  to: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  ok: true
  says: the owner's setOperator call at block 26278456 succeeded
  for:
  - evidence-2
  - evidence-3
- id: owner
  call: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  fn: owner()(address)
  is: '0x4f77780141b0770a33d270ee255beb25c9568c7b'
  says: the owner is 0x4f77780141b0770a33d270ee255beb25c9568c7b
  for:
  - action
  - what
- id: set-owner
  call: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  fn: setOperator(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x4f77780141b0770a33d270ee255beb25c9568c7b'
  is: []
  says: the owner's setOperator call completes
  for:
  - action
  - evidence-3
  - justification
  - what
- id: set-stranger
  call: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  fn: setOperator(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: a setOperator call from any other address is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-3
- id: sweep-gate
  call: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  fn: sweep(address,address,uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: a sweep call from any other address is refused with OwnableUnauthorizedAccount
  for:
  - notes
- id: no-1271
  selector: '0xfa2db3cc4ab06211779add370d45260d52adf1f4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 check
  for:
  - evidence-1
- id: ecdsa
  bytecode: '0xfa2db3cc4ab06211779add370d45260d52adf1f4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic recovers with the ecrecover precompile (address 0x01), forwarding all its gas
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  fn: pay(bytes32,address,address,uint256,uint256,bytes)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x73ad2ae58f0086adcb7bbcdaa56ee19fa9fe30cd'
  - 1000000
  - 1893456000
  - '0x80bfc20844decff85ff03f86628a8bb0d5448d9444a91f025103ad8098bb7a432bb3ab8f8d088e898360f3f1fdc749891f97adbcfa52b05b355fac1126d37ce31b'
  reverts_with: '0x4c2d4912'
  says: a well-formed signature from a key that is not the operator is refused with InvalidOperatorSignature
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code, and an EIP-7702 delegation still recovers
  for:
  - what
- id: domain
  call: '0x1563116e93c568e39708d7a16c133ff0360a5ece'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001563116e93c568e39708d7a16c133ff0360a5ece00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001342726f6e536574746c656d656e745661756c7400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000132000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-712 domain names the contract BronSettlementVault, version 2, chain 1
  for:
  - name
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1563116e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BronSettlementVault: a PQ-17 migration notice, kept. The address is an EIP-1967 proxy (implementation
    slot 0x3608… names 0xfa2db3cc) whose unverified logic has one ecrecover site that forwards all gas; pay(bytes32,address,address,uint256,uint256,bytes)
    rebuilds an EIP-712 digest (domain BronSettlementVault v2 chain 1) and reverts InvalidOperatorSignature unless
    the recovered address equals slot 0, the operator, which the owner-only setOperator rewrites. The operator 0x55e870
    is an EOA with no code and nonce 0; the owner 0x4f7778 is an EOA with nonce 49 that set the operator twice.
    A real payment at block 26,134,479 (tx 0xa49de3) succeeded with the operator set just before, so the path is
    in use, and the owner can replace the key, so this is a notice and not a rated break. INFORMATIONAL, PQ-17,
    liveness: payments stop only if the operator''s own account takes real code, and the owner can set a new operator
    first. The refuter agreed with no objection; no correction was needed.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the EIP-1967 proxy runs 0xfa2db3cc, whose pay() recovers an ECDSA signer through the 0x01 precompile and refuses any address but the stored operator (0x4c2d4912), the owner-only setOperator replaces it, a real payment succeeded with the operator set just before, and the logic has no ERC-1271 selector. The signed path is in use at the block and the owner can replace the key, so the migration notice stands."
  claims: "6f39a96fc4465aa0e952f0012e94ccf92d4ca7e9881417f00f364ca72b9bc7c5"
related: []
---

## What happens

This vault pays out to the payee a payment order names, once the stored operator key signs it. If that key's account takes real code, its signatures stop recovering and every payment order it signed fails until the owner sets another. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0xfa2db3cc4ab06211779add370d45260d52adf1f4#code) calls ecrecover and refuses a signature that recovers to any address but the stored operator.
- A [real payment](https://etherscan.io/tx/0xa49de36ad40b9c9d0c7fbd01a70e736f8481d7387cd51cdb33bb87a1e2132448) succeeded with the operator key the owner had set just before, so the signed path is in use.
- The [owner](https://etherscan.io/tx/0x17ca9757cd54acce2e8e8cc200b276419ca9d2e91b59a9074926e72cd34da056) replaced the operator with setOperator, and a call from any other address is refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose logic 0xfa2db3cc is unverified and has a single ecrecover site. pay(paymentId, token, to, amount, deadline, signature) requires deadline > block.timestamp, a non-zero payee and an unused payment id, rebuilds the EIP-712 digest of (paymentId, token, to, amount, deadline) with PAY_TYPEHASH 0x732e8d85...ab02 and the domain read at 0x84b0196e (BronSettlementVault, version 2, chain 1), recovers with ECDSA through a staticcall to 0x01 that forwards all gas, and reverts InvalidOperatorSignature (0x4c2d4912) unless the result equals slot 0. Slot 0 is the operator: operator() masks it and setOperator(address), after the owner check, rewrites it. On success pay marks paid[paymentId] and pays the order's payee with an ERC-20 transfer from the vault's own balance (or with ETH when the order's token is the zero address). The logic has no isValidSignature selector. The owner is 0x4f77...8c7b, an EOA with nonce 49 that called setOperator at blocks 26,133,765 and 26,278,456; the operator is 0x55e8...cdaa, an EOA with no code and no transaction sent. The vault holds 0 ETH and no priced tokens at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the logic has no isValidSignature selector, one recovery site, and a valid signature from another key reverts InvalidOperatorSignature.
- Ruled out: the key unset or held by an account with code: slot 0 is 0x55e8...cdaa, an account with no code that has never sent a transaction, so it is presumed live; the owner that replaces it is an EOA with nonce 49.
- Ruled out: a path that pays an order's payee without the operator's signature: pay is the only function that sends to a payee, and sweep is owner-gated.
- Ruled out: a signature another party already relies on, which would be a rated finding: the order is checked in the same call that pays it, the owner can replace the operator to void unused orders, and no check shows that a payee gave anything for an order.
- Ruled out: a failure with nobody migrating: the family has no replay in the study's record, so this card claims nothing about activation day.
- Ruled out: the second address running this code: its state is its own and it is not read here; this card reads this address's state alone.
- Ruled out: funds locked for good: the vault holds nothing at the block and the owner can move its balance with the owner-gated sweep, so what stops is the payment service, not money already in it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
