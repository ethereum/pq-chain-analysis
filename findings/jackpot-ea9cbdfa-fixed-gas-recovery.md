---
id: jackpot-ea9cbdfa-fixed-gas-recovery
format: 2
title: Jackpot players wait on Oraclize warming its proof signers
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
  address: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  name: Jackpot
  code: verified
  code_url: https://etherscan.io/address/0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818#code
  copies: 2
  family: f5c28441f86a048ab5477d29dfd9fb43
  upgradeable: 'no'
  admin: '0x2dc412d76a07d04fd52202f389f41231f1c60e94'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Stop taking entries and tell players not to send ETH; only Oraclize can settle a round, and this code cannot
  change.
evidence_level: source
checks:
- id: gas-src
  source: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  file: Jackpot.sol
  line: 1178
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gas-code
  bytecode: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  file: Jackpot.sol
  line: 1017
  has: return (address(sha3(pubkey)) == signer);
  says: verifySig accepts only when the recovered address matches the expected key
  for:
  - what
- id: cb-proof
  source: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  file: Jackpot.sol
  line: 1333
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: the callback does nothing when the proof check fails
  for:
  - evidence-2
  - what
- id: cb-sender
  source: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  file: Jackpot.sol
  line: 1331
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only Oraclize's callback address may deliver the random-number proof
  for:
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
- id: pay
  source: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  file: Jackpot.sol
  line: 1375
  has: if (!winner.send(balance - balance/10)) throw;
  says: the winner is paid from the contract's balance in the callback's success branch
  for:
  - action
  - evidence-2
  - what
  - whose
- id: fallback
  source: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  file: Jackpot.sol
  lines:
  - 1404
  - 1406
  has: require(weiAmount >= 1e16);
  says: players buy tickets by sending at least 0.01 ETH
  for:
  - action
  - what
  - whose
- id: no-proxy
  storage: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  is: '0'
  says: it holds no ETH at the block
  for:
  - what
- id: last-index
  call: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  fn: lastIndex()(uint256)
  is: '0'
  says: no round is in progress
  for:
  - what
- id: oraclize-1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce at block 12,000,000
  for:
  - what
- id: oraclize-1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'unchanged at the block: it has sent nothing since'
  for:
  - what
- id: oraclize-2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: Oraclize sender nonce at block 13,000,000
  for:
  - what
- id: oraclize-2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: nonce at block 14,000,000 (January 2022)
  for:
  - what
- id: oraclize-2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'unchanged at the block: nothing sent since January 2022'
  for:
  - what
- id: r-fee-src
  source: '0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818'
  file: Jackpot.sol
  line: 606
  has: return oraclize.queryN_withGasLimit.value(price)(0, datasource, args, gaslimit);
  says: the random query pays the oracle's price from the contract's balance
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: "skylenet:T-01a2bd51-1456-749d-95db-52eea9b75d1c, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,000-gas proof ecrecover; callback sender only Oraclize, failed proof reverts, only success branch pays, senders silent."
  claims: "d04db2c62265d0adb66d44db6140e642f417a15934a98ad6475cfc1e33d8c22d"
related:
- jackpot-06583160-fixed-gas-recovery
---

## What happens

Players buy tickets; the pot is paid only if Oraclize's proof verifies in its callback. The check has 3,000 gas, enough warm but not 5,900 cold, and only Oraclize's callback address sends it, so players cannot warm the signers. It holds nothing now.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818#code) calls the signature precompile with a constant 3,000 gas; the deployed code does the same.
- [__callback](https://etherscan.io/address/0xea9cbdfa7c34a5e327ce95b5412c67357ff7d818#code) pays the pot only when the proof verifies; only Oraclize's callback address may call it, and there is no refund or withdrawal.

## Reviewer notes

### Mechanism

The same code family as 0x06583160e024426d8560832f0883396726e40f29 (the same code), whose reviewed card (jackpot-06583160-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-20: Written by script from the reviewed card of the same code (jackpot-06583160-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
