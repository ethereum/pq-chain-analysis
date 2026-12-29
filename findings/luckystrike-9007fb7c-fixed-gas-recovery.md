---
id: luckystrike-9007fb7c-fixed-gas-recovery
format: 2
title: LuckyStrike players wait on Oraclize warming its proof signers
status: confirmed
severity: CRITICAL
justification: The proof check has 3,000 gas; only Oraclize sends the callback, so players cannot warm the proof
  signers.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  name: LuckyStrike
  code: verified
  code_url: https://etherscan.io/address/0x9007fb7c101c1bad766099fc57dcb40bd071a16f#code
  copies: 7
  family: 2827ac7bf319221dc45217f819e703bb
  upgradeable: 'no'
  admin: '0xf732628f2757a880a5d73b19fb98bc61c1950d81'
value:
  usd: 45
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Tell players not to bet; a draw pays only if Oraclize answers again and warms the signer, and the code cannot
  change.
evidence_level: source
checks:
- id: pool-1
  call: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  fn: sum(uint8)(uint256)
  args: [1]
  is: '0'
  says: "the daily jackpot pool is empty at the block"
  for: [whose, notes]
- id: pool-2
  call: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  fn: sum(uint8)(uint256)
  args: [2]
  is: '0'
  says: "the weekly jackpot pool is empty at the block"
  for: [whose, notes]
- id: pool-3
  call: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  fn: sum(uint8)(uint256)
  args: [3]
  is: '0'
  says: "the monthly jackpot pool is empty at the block"
  for: [whose, notes]
- id: pool-4
  call: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  fn: sum(uint8)(uint256)
  args: [4]
  is: '0'
  says: "the yearly jackpot pool is empty at the block"
  for: [whose, notes]
- id: operator-paid
  tx: '0xa8078f362090a9e8d8ede106d79264966eeb1ea5f0240008c0886ea62e2233f2'
  to: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  ok: true
  says: "the deployer paid in those 0.025 ETH when it set the game up; nobody else ever sent it a transaction"
  for: [whose, notes]
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x9007fb7c101c1bad766099fc57dcb40bd071a16f']
  is: '25000000000000000'
  says: "the ETH the contract holds at the block"
  for: [whose, notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: gas
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 1328
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 1162
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 2019
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
  says: the oracle callback is the only path to a jackpot draw
  for:
  - what
- id: cb-sender
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 2021
  has: require(msg.sender == oraclize_cbAddress());
  says: only Oraclize's callback address may deliver the jackpot draw
  for:
  - action
  - evidence-2
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - justification
  - what
- id: revert
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  lines:
  - 2023
  - 2025
  has: revert();
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 2053
  has: winner.transfer(sum[jackpotType]);
  says: only the success branch pays a jackpot pool to its winner
  for:
  - whose
  - evidence-2
  - what
- id: nootherpay
  source: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  file: LuckyStrike.sol
  line: 2072
  has: sum[jackpotType] = 0;
  says: the pool is cleared only in that same success branch
  for:
  - what
- id: no-proxy
  storage: '0x9007fb7c101c1bad766099fc57dcb40bd071a16f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks match fixed 3,000 gas, callback gate, reverting proof and silent/unregistered senders."
  claims: "090acf5fabdd8f7e106ccb058798491340f2ca7f5e26a92111be37568727a118"
related:
- luckystrike-56c66952-fixed-gas-recovery
---

## What happens

LuckyStrike pays its jackpot pools only through an Oraclize callback whose proof check has 3,000 gas: enough warm, not 5,900 cold. Only Oraclize's callback address sends it, so players cannot warm the signers, and a failed proof reverts. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x9007fb7c101c1bad766099fc57dcb40bd071a16f#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x9007fb7c101c1bad766099fc57dcb40bd071a16f#code) reverts on a failed proof; only Oraclize's callback address may call it, and only the success branch pays a jackpot pool to its winner.

## Reviewer notes

### Mechanism

The same code family as 0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c (code hash 0x117063106fb4081e9529c9c7b13f6d6e1ae30700e7416ec60d2b1b995841846c), whose reviewed card (luckystrike-56c66952-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Whose money: the operator's. The four jackpot pools are empty and no player ever bet here; the 0.025 ETH came from the deployer at set-up (block 6,619,206). A bet would fill the pools, and they pay out only through the callback.
- Holds at the block: 0.025 ETH; no token was ever sent to it.
- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-20: first written by tools/copies.py from luckystrike-56c66952-fixed-gas-recovery.
- 2026-12-28: read at this address and kept as its own card; a check reads what it holds (#6034).
