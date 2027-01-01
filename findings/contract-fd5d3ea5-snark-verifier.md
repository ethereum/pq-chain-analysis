---
id: contract-fd5d3ea5-snark-verifier
format: 2
title: A pool's Groth16 verifier trusts a setup a quantum computer could break
status: confirmed
severity: MEDIUM
justification: Proofs on BN254 are forgeable with the setup trapdoor; the fix is an upgrade of the pool that a 2-of-3
  Safe can make.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd5d3ea58cce8da4b1606db610c8129eca278ac7'
  code: bytecode
  code_url: https://etherscan.io/address/0xfd5d3ea58cce8da4b1606db610c8129eca278ac7#code
  copies: 2
  family: '0x3e5c45ef37c3d86f86365d85416ffeeca5baef2a34f00bca53ac03353aaed697'
  upgradeable: 'no'
value:
  usd: 157
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Have the Safe's owners upgrade the pool through the ProxyAdmin's upgradeAndCall to an implementation with
  a post-quantum proof verifier.
evidence_level: bytecode
checks:
- id: ecpair
  bytecode: '0xfd5d3ea58cce8da4b1606db610c8129eca278ac7'
  has: 60085afa
  says: the code calls the BN254 pairing precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecmul
  bytecode: '0xfd5d3ea58cce8da4b1606db610c8129eca278ac7'
  has: 60075afa
  says: the code calls BN254 ecmul
  for:
  - evidence-1
  - what
- id: gnark
  selector: '0xfd5d3ea58cce8da4b1606db610c8129eca278ac7'
  fn: compressProof(uint256[8])
  says: gnark Groth16 export selector
  for:
  - what
- id: dep-nonce
  nonce: '0x3c72eb2c7d1758ed019ab450d02711f7334ffccc'
  min: 28
  says: the deployer had used nonce 27, which makes 0x428c850b
  for:
  - notes
- id: pool-code
  code: '0x428c850be686e933dd641ee43574ba35f550c94c'
  is: contract
  bytes: 1142
  says: the pool proxy
  for:
  - what
- id: pool-impl
  storage: '0x428c850be686e933dd641ee43574ba35f550c94c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f176dd06697aca8210172caee63d6ce3ba264d9e'
  says: the pool runs implementation 0xf176dd06
  for:
  - evidence-2
  - what
- id: impl-fd5
  bytecode: '0xf176dd06697aca8210172caee63d6ce3ba264d9e'
  has: fd5d3ea58cce8da4b1606db610c8129eca278ac7
  says: the implementation embeds this verifier
  for:
  - evidence-2
  - justification
  - what
- id: impl-b5e
  bytecode: '0xf176dd06697aca8210172caee63d6ce3ba264d9e'
  has: b5ebd94b3c69c3449a64e67b055298e588f2434a
  says: and the withdraw verifier
  for:
  - notes
- id: pool-admin
  storage: '0x428c850be686e933dd641ee43574ba35f550c94c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b5161775ded280eb0e8e07ed2eadf7f1d324f142'
  says: proxy admin 0xb5161775
  for:
  - action
  - justification
- id: pa-upg
  selector: '0xb5161775ded280eb0e8e07ed2eadf7f1d324f142'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin is a ProxyAdmin
  for:
  - action
  - justification
- id: pa-owner
  call: '0xb5161775ded280eb0e8e07ed2eadf7f1d324f142'
  fn: owner()(address)
  is: '0xf31620437c3b2aec737d12b325d56c546d0c6646'
  says: owned by the Safe
  for:
  - action
  - justification
- id: safe-thr
  call: '0xf31620437c3b2aec737d12b325d56c546d0c6646'
  fn: getThreshold()(uint256)
  is: 2
  says: threshold 2
  for:
  - action
  - justification
- id: safe-owners
  call: '0xf31620437c3b2aec737d12b325d56c546d0c6646'
  fn: getOwners()(address[])
  is:
  - '0x4d2f86b064657caf88c6e8c6a77152f4fef53c6e'
  - '0x557b10c07cd34acbe377c065a59ae9b17b5cd623'
  - '0x8c231736a8bf9fa61e3898ebb0c0ff040f35dbe7'
  says: 3 owners
  for:
  - action
  - justification
- id: pool-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x428c850be686e933dd641ee43574ba35f550c94c'
  is: '30384616097698755'
  says: 0.0304 ETH in the pool
  for:
  - what
- id: pool-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x428c850be686e933dd641ee43574ba35f550c94c'
  is: 80415763
  says: 80.42 USDT
  for:
  - what
- id: pool-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x428c850be686e933dd641ee43574ba35f550c94c'
  is: 21456475
  says: 21.46 USDC
  for:
  - what
- id: tv-const
  call: '0x428c850be686e933dd641ee43574ba35f550c94c'
  fn: TRANSFER_VERIFIER()(address)
  is: '0xfd5d3ea58cce8da4b1606db610c8129eca278ac7'
  says: the pool's TRANSFER_VERIFIER constant is this verifier
  for:
  - notes
- id: paid-in
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000047c2162aa3abceb10442d6b51f25bf846a23a920", "0x000000000000000000000000428c850be686e933dd641ee43574ba35f550c94c"]
  from: 24081327
  to: 24081327
  has: "0000000000000000000000000000000000000000000000000000000011e1a300"
  says: "0x47c2162a, no owner of the Safe, paid 300 USDT into the pool"
  for: [whose, notes]
- id: taken-back
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000428c850be686e933dd641ee43574ba35f550c94c", "0x00000000000000000000000047c2162aa3abceb10442d6b51f25bf846a23a920"]
  from: 24189007
  to: 24189007
  has: "000000000000000000000000000000000000000000000000000000001a0de668"
  says: "and took 437.12 USDT out later"
  for: [whose, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review10 (bytecode and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-fd5d3ea5-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1 wording (minor): the pool''s implementation 0xf176dd06, not the proxy''s own code, holds
    the verifier''s address'
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Quantum exposure (PQ-7): this Groth16 verifier on BN254 gates the pool proxy 0x428c850b (0.0304 ETH,
    80.42 USDT, 21.46 USDC); the verifier''s address is a constant in the pool''s implementation 0xf176dd06, so
    the fix is an upgrade by the pool''s 2-of-3 Safe: MEDIUM kept. The question was answered by the first refuter
    from the chain; a second refuter agreed (a wording note: the address sits in the implementation''s code, not
    the proxy''s).'
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tv-const: pool 0x428c850b's TRANSFER_VERIFIER is this address; repo valuer on the pool gives 156.62 USD, rounding to 157"
  claims: "f14ecf25dc02540fbd81e971c8e4b090593fbeb0d5a7eb5980bb828d4cb598d4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the pool's code holds this verifier's address and nothing sets another; its owner Safe upgrades it through the ProxyAdmin; outside depositors paid in and took money out."
  claims: "e0bfe0f5da27095ea810240f9fc44a7ca36a547acc4cb81b032ae3eef602999c"
related: []
---

## What happens

This unverified verifier checks Groth16 proofs on the BN254 curve for pool proxy 0x428c850b, whose code holds its address. With the setup trapdoor, a quantum attacker forges proofs it accepts and can take the pool's 0.0304 ETH, 80.42 USDT and 21.46 USDC.

## Evidence

- [Verifier code](https://etherscan.io/address/0xfd5d3ea58cce8da4b1606db610c8129eca278ac7#code) calls the BN254 pairing and multiplication precompiles.
- [Pool implementation](https://etherscan.io/address/0xf176dd06697aca8210172caee63d6ce3ba264d9e#code) holds this verifier's address as a constant.

## Reviewer notes

### Mechanism

Unverified. The verifier carries gnark's compressProof selector and calls precompiles 0x07 (ecmul), 0x06 (ecadd) and 0x08 (pairing): a Groth16 check on BN254. It was deployed by 0x3c72eb2c (tx 0x2b1cf7e8) beside withdraw verifier 0xb5ebd94b and pool proxy 0x428c850b, an EIP-1967 transparent proxy whose implementation 0xf176dd06 embeds both verifier addresses. A CRQC recovers the setup trapdoor from the public parameters, so false proofs verify and the pool's holdings can be taken. The verifier is fixed in the implementation's code, so no setting removes it; the fix is an upgrade: the ProxyAdmin 0xb5161775 (upgradeAndCall) is owned by a 2-of-3 Safe 0xf3162043. Rated MEDIUM by the quantum-exposure rubric (fix is a contract upgrade).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setting that swaps the verifier: its address is a constant in the implementation's code.
- Ruled out: nobody able to fix it: the ProxyAdmin owner is a live 2-of-3 Safe.
- Ruled out: the withdraw verifier 0xb5ebd94b is the same kind and has its own card (contract-b5ebd94b-snark-verifier).
- Whose money: the depositors'. By Etherscan's lists 38 accounts paid ETH, USDT or USDC into the pool, and 15 of them took some out again; the largest paid 450 USDT and took 437 back (checks paid-in, taken-back). None is an owner of the Safe or the deployer.
- Escrow: the pool proxy 0x428c850b names this verifier (tv-const) and holds 0.0304 ETH, 80.42 USDT and 21.46 USDC (pool-eth, pool-usdt, pool-usdc), 157 USD; the withdraw verifier's card carries the same pool, not additive.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the pool's escrow (was 0, held).
- 2026-12-31: whose set to users, from who paid into the pool (#7059).
