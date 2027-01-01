---
id: contract-b5ebd94b-snark-verifier
format: 2
title: A pool's Groth16 withdraw verifier trusts a setup a quantum computer could break
status: confirmed
severity: MEDIUM
justification: 'Forged proofs take the pool''s tokens. A withdraw maximum of 0 locks users out too, so the fix is an upgrade.'
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5ebd94b3c69c3449a64e67b055298e588f2434a'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5ebd94b3c69c3449a64e67b055298e588f2434a#code
  copies: 2
  family: '0xfb2195b940de41a3c8047730049df17089c39855e4c711614407668771a4daef'
  upgradeable: 'no'
value:
  usd: 157
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Set each pool's withdraw maximum to 0 with 0x1d264224, then upgrade to a post-quantum verifier; Safe keys
  could raise it again.
evidence_level: bytecode
checks:
- id: ecpair
  bytecode: '0xb5ebd94b3c69c3449a64e67b055298e588f2434a'
  has: 60085afa
  says: the code calls the BN254 pairing precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecmul
  bytecode: '0xb5ebd94b3c69c3449a64e67b055298e588f2434a'
  has: 60075afa
  says: the code calls BN254 ecmul
  for:
  - evidence-1
  - what
- id: gnark
  selector: '0xb5ebd94b3c69c3449a64e67b055298e588f2434a'
  fn: compressProof(uint256[8])
  says: gnark Groth16 export selector
  for:
  - what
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
- id: impl-self
  bytecode: '0xf176dd06697aca8210172caee63d6ce3ba264d9e'
  has: b5ebd94b3c69c3449a64e67b055298e588f2434a
  says: the implementation embeds this withdraw verifier
  for:
  - evidence-2
  - what
- id: impl-other
  bytecode: '0xf176dd06697aca8210172caee63d6ce3ba264d9e'
  has: fd5d3ea58cce8da4b1606db610c8129eca278ac7
  says: and the transfer verifier
  for:
  - notes
- id: pool-admin
  storage: '0x428c850be686e933dd641ee43574ba35f550c94c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b5161775ded280eb0e8e07ed2eadf7f1d324f142'
  says: proxy admin 0xb5161775
  for:
  - action
- id: pa-upg
  selector: '0xb5161775ded280eb0e8e07ed2eadf7f1d324f142'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin is a ProxyAdmin
  for:
  - action
- id: pa-owner
  call: '0xb5161775ded280eb0e8e07ed2eadf7f1d324f142'
  fn: owner()(address)
  is: '0xf31620437c3b2aec737d12b325d56c546d0c6646'
  says: owned by the Safe
  for:
  - action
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
- id: wv-const
  call: '0x428c850be686e933dd641ee43574ba35f550c94c'
  fn: WITHDRAW_VERIFIER()(address)
  is: '0xb5ebd94b3c69c3449a64e67b055298e588f2434a'
  says: the pool's WITHDRAW_VERIFIER constant is this verifier
  for:
  - notes
- id: pool-owner
  call: '0x428c850be686e933dd641ee43574ba35f550c94c'
  fn: owner()(address)
  is: '0xf31620437c3b2aec737d12b325d56c546d0c6646'
  says: the pool's owner is the same Safe
  for:
  - action
  - justification
- id: max-wd
  bytecode: '0xf176dd06697aca8210172caee63d6ce3ba264d9e'
  has: 600683015460801c6fffffffffffffffffffffffffffffffff821681811161176d57
  says: withdraw reverts when the amount exceeds the pool's withdraw maximum, before its verifier call
  for:
  - justification
- id: max-wd-revert
  bytecode: '0xf176dd06697aca8210172caee63d6ce3ba264d9e'
  has: 5b7fd2728317
  says: 0x176d is a JUMPDEST that reverts with error 0xd2728317
  for:
  - justification
- id: set-max-0
  call: '0x428c850be686e933dd641ee43574ba35f550c94c'
  data: '0x1d2642242fd7ebe86db10b94fdcba3468a2256b390be572508063c72abd84e9f884bdf88000000000000000000000000000000000000000000000000000000004190ab000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf31620437c3b2aec737d12b325d56c546d0c6646'
  is: 0x
  says: the Safe can set the USDT pool's withdraw maximum (high uint128) to 0
  for:
  - action
  - justification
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
- who: r-b5ebd94b-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-7): a Groth16 withdraw verifier gating pool 0x428c850b (0.0304 ETH, 80.42
    USDT, 21.46 USDC); withdraw reverts above the pool''s withdraw maximum before the verifier is called, and the
    2-of-3 Safe 0xf3162043 can set that maximum to 0 (checked), one setting that closes forged withdrawals (its
    owners'' own keys could raise it again); the lasting fix is an upgrade: LOW (candidate). Re-rated MEDIUM to
    LOW. The first refuter''s objection was applied; a second round agreed.'
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wv-const: pool 0x428c850b's WITHDRAW_VERIFIER is this address; repo valuer on the pool gives 156.62 USD, rounding to 157"
  claims: "8f28e89dbaff1ee4308959f4c84c21f72f7e7184a767d2da8be247ed29a7a5af"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: verifier is a constant in the pool implementation; ProxyAdmin owner is a live 2-of-3 Safe that can upgrade, but a post-quantum verifier must be built first; max=0 only closes the pool."
  claims: "0c7cd9122ed7980c5ab36b8b868c582ed329c1fb5a52a3d684995908c12fd6b1"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run; BN254 withdraw verifier fixed in pool code; max 0 only locks, upgrade by 2-of-3 Safe: MEDIUM; whose users from depositors' payments in and out."
  claims: "46bb1d0bf994783e6b66f65640d358cd2c6a3cd99a0e3aa217b28ae613efee49"
related: []
---

## What happens

This unverified withdraw verifier checks Groth16 proofs on the BN254 curve for pool proxy 0x428c850b, whose code holds its address. With the setup trapdoor, a quantum attacker forges proofs it accepts and can take the pool's 0.0304 ETH, 80.42 USDT and 21.46 USDC.

## Evidence

- [Verifier code](https://etherscan.io/address/0xb5ebd94b3c69c3449a64e67b055298e588f2434a#code) calls the BN254 pairing and multiplication precompiles.
- [Pool implementation](https://etherscan.io/address/0xf176dd06697aca8210172caee63d6ce3ba264d9e#code) holds this verifier's address as a constant.

## Reviewer notes

### Mechanism

Unverified. The verifier carries gnark's compressProof selector and calls precompiles 0x07 (ecmul), 0x06 (ecadd) and 0x08 (pairing): a Groth16 check on BN254. It is the withdraw verifier of pool proxy 0x428c850b (transfer verifier 0xfd5d3ea5), an EIP-1967 transparent proxy whose implementation 0xf176dd06 embeds both verifier addresses. A CRQC recovers the setup trapdoor from the public parameters, so false proofs verify and the pool's holdings can be taken. The verifier is fixed in the implementation's code, but withdraw (0xba6fa552) reverts with 0xd2728317 when the amount exceeds the pool's withdraw maximum, read before the verifier call; the owner Safe sets that maximum per pool with 0x1d264224 (setting it to 0 succeeds from the Safe). The lasting fix is an upgrade: the ProxyAdmin 0xb5161775 (upgradeAndCall) is owned by a 2-of-3 Safe 0xf3162043. Setting the maximum to 0 also stops honest withdrawals, so it closes the pool and isn't a fix.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setting that swaps the verifier: its address is a constant in the implementation's code (a withdraw maximum of 0 closes the path instead).
- Ruled out: nobody able to fix it: the ProxyAdmin owner is a live 2-of-3 Safe.
- Ruled out: the transfer verifier 0xfd5d3ea5 is the same kind and has its own card (contract-fd5d3ea5-snark-verifier).
- Whose money: the depositors'. By Etherscan's lists 38 accounts paid ETH, USDT or USDC into the pool, and 15 of them took some out again; the largest paid 450 USDT and took 437 back (checks paid-in, taken-back). None is an owner of the Safe or the deployer.
- Escrow: the pool proxy 0x428c850b's 0.0304 ETH, 80.42 USDT and 21.46 USDC (pool-eth, pool-usdt, pool-usdc), 157 USD; the transfer verifier's card carries the same pool, not additive.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the pool's escrow (was 0, held).
- 2026-12-26: LOW to MEDIUM: the setting closes the pool with users' funds inside, which AGENTS.md doesn't count as a fix.
- 2026-12-31: whose set to users, from who paid into the pool (#7059).
