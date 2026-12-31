---
id: contract-31981405-zkgarden-groth16-verifier
format: 2
title: Shielded pool checks Groth16 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: 'A forged proof drains the pool. A pause only locks it, so the fix is an upgrade to a post-quantum verifier.'
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x319814051b9520ddd58a8269362f1e283866441a'
  code: decompiled
  code_url: code/0x4d61d4e6402e60c806a8f2b0cfdabd2553953655a5debba580afd35c925cd00f.sol
  proxy_of: '0x32504034b3622d1459e9d5d55d93c2439ac17ea1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7288b0132bbfce7eaa7361330319e1ec7a859059'
value:
  usd: 30
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: 'Upgrade the pool to a post-quantum verifier; until then, a pause stops forged and honest withdrawals alike.'
evidence_level: bytecode
checks:
- id: pairing
  bytecode: '0x32504034b3622d1459e9d5d55d93c2439ac17ea1'
  has: 6008602094fa
  says: the implementation calls the BN254 pairing precompile
  for:
  - evidence-1
  - justification
  - what
- id: nullsel
  selector: '0x32504034b3622d1459e9d5d55d93c2439ac17ea1'
  fn: nullifiers(uint256,uint256)
  says: the implementation keeps nullifiers
  for:
  - what
- id: rootsel
  selector: '0x32504034b3622d1459e9d5d55d93c2439ac17ea1'
  fn: merkleRoot()
  says: the implementation keeps a Merkle root
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x319814051b9520ddd58a8269362f1e283866441a'
  is: '29133293000000000000'
  says: the pool holds 29.13 DAI
  for:
  - what
- id: proxypause
  source: '0x319814051b9520ddd58a8269362f1e283866441a'
  file: src/proxy/PausableProxy.sol
  line: 185
  has: function pause() external onlyOwner {
  says: the proxy's owner can pause it; delegate() is notPaused
  for:
  - evidence-2
  - justification
  - what
- id: adminpause
  call: '0x7288b0132bbfce7eaa7361330319e1ec7a859059'
  fn: pause(address)()
  args:
  - '0x319814051b9520ddd58a8269362f1e283866441a'
  from: '0x0105290a57f8c700a4d14ce0b4155b7bcab8789c'
  is: ''
  says: the admin contract's owner can pause the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: plainpause
  call: '0x7288b0132bbfce7eaa7361330319e1ec7a859059'
  fn: pause(address)()
  args:
  - '0x319814051b9520ddd58a8269362f1e283866441a'
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: a plain address cannot pause it
  for:
  - action
- id: adminowner
  call: '0x7288b0132bbfce7eaa7361330319e1ec7a859059'
  fn: owner()(address)
  is: '0x0105290a57f8c700a4d14ce0b4155b7bcab8789c'
  says: the admin contract's owner is EOA 0x0105290a
  for:
  - action
- id: notpaused
  call: '0x319814051b9520ddd58a8269362f1e283866441a'
  fn: treeNumber()(uint256)
  is: '0'
  says: the pool answers calls, so it is not paused
  for:
  - justification
- id: admin-upgrade
  call: "0x7288b0132bbfce7eaa7361330319e1ec7a859059"
  fn: "upgrade(address,address)()"
  args: ["0x319814051b9520ddd58a8269362f1e283866441a", "0x32504034b3622d1459e9d5d55d93c2439ac17ea1"]
  from: "0x0105290a57f8c700a4d14ce0b4155b7bcab8789c"
  is: ""
  says: "the owner of the admin contract can give the pool new code (here the code it has)"
  for: [action, justification, notes]
- id: plain-upgrade
  call: "0x7288b0132bbfce7eaa7361330319e1ec7a859059"
  fn: "upgrade(address,address)()"
  args: ["0x319814051b9520ddd58a8269362f1e283866441a", "0x32504034b3622d1459e9d5d55d93c2439ac17ea1"]
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, justification, notes]
- id: paid-in
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000cbc84c17c10d69caed32ef562f79829e84c1462d", "0x000000000000000000000000319814051b9520ddd58a8269362f1e283866441a"]
  from: 22524252
  to: 22524252
  has: "00000000000000000000000000000000000000000000000022b1c8c1227a0000"
  says: "0xcbc84c17, no owner, paid in 2.5 DAI"
  for: [whose, notes]
- id: paid-in-2
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001e5bc272216b57fead6f9555b31fe7601e27e754", "0x000000000000000000000000319814051b9520ddd58a8269362f1e283866441a"]
  from: 25009701
  to: 25009701
  has: "00000000000000000000000000000000000000000000000010a741a462780000"
  says: "0x1e5bc272, no owner, paid in 1.2 DAI"
  for: [whose, notes]
- id: taken-back
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000319814051b9520ddd58a8269362f1e283866441a", "0x0000000000000000000000001e5bc272216b57fead6f9555b31fe7601e27e754"]
  from: 25009822
  to: 25009822
  has: "0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  says: "and took 1 DAI back 121 blocks later"
  for: [whose, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review23 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: RefuterB45c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-7): a pool holding 29.13 DAI checks Groth16 proofs on BN254; the EOA owning
    the proxy admin can pause the proxy, stopping every proof-gated withdrawal: one known operator closes the forgeable
    path by a setting, LOW. Re-rated MEDIUM to LOW. Refuter agreed.'
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: pool is upgradeable, admin owner is one EOA; I confirmed on node its upgrade(proxy,impl) passes from the owner and reverts from a stranger; a pause is no fix; verifier needs new code."
  claims: "edb7c068b9b1ee94b0a6814be713a6af83d2ed55808d913abdca37e9320c8e1a"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run; BN254 pairing verifier; admin owner can pause or upgrade, nobody else; a pause only locks users, so MEDIUM; whose users from depositors' payments."
  claims: "fe1b6292a109c141233b93213b68d54f8c33eed1de3d695fe449371b56d62400"
related: []
---

## What happens

This shielded pool, with nullifiers and Merkle roots, holds 29.13 DAI and checks proofs with the BN254 pairing precompile. A quantum attacker who recovers the setup trapdoor could forge proofs. The owner can pause the proxy, which stops every call.

## Evidence

- The [implementation](https://etherscan.io/address/0x32504034b3622d1459e9d5d55d93c2439ac17ea1#code) calls the BN254 pairing precompile.
- The [proxy](https://etherscan.io/address/0x319814051b9520ddd58a8269362f1e283866441a#code) refuses every delegated call while paused; its admin can pause it.

## Reviewer notes

### Mechanism

PausableUpgradableProxy 0x31981405 delegates to unverified implementation 0x32504034 (Railgun-style: nullifiers, rootHistory, treeNumber, verification keys). The implementation calls the BN254 add, mul and pairing precompiles. The proxy's admin slot holds contract 0x7288b013, whose owner() is EOA 0x0105290a (nonce 104). The admin contract's pause(address) succeeds from that owner at the block and reverts with OwnableUnauthorizedAccount from a plain address; the proxy's pause() succeeds from the admin. delegate() carries notPaused, so pausing stops every call to the implementation. The pool is not paused: treeNumber() answers. What each proof releases is read from the decompiler only; holdings are 29.13 DAI.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No transaction called the pool in the 90 days to the block.
- Whose money: the depositors'. By Etherscan's lists, five accounts paid in 87 DAI and 11 USDS, and three of them took 58 DAI and 10 USDS back (checks paid-in to taken-back). None of the five owns the proxy or its admin.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: LOW to MEDIUM: a pause closes the pool with users' funds inside, which AGENTS.md doesn't count as a fix.
- 2026-12-31: corrected after a second reading (#7059): checks added for who can upgrade; whose set.
- 2026-12-31: a check added for the Merkle root its front names (#7059).
