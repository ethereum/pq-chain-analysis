---
id: oracle-66a774d9-fixed-gas-recovery
format: 2
title: Retired TokenCard oracle would reject every signed rate if restarted
status: candidate
severity: LOW
justification: Fixed gas in code, but the oracle is retired, a live owner decides its return, admins can set rates.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  name: Oracle
  project: tokencard
  code: verified
  code_url: https://etherscan.io/address/0x66a774d9e95b7e492c838e94be59bc2867bcd915#code
  copies: 2
  family: 0d09fa87ec8dca89e131c7df8a900820
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Do not point the whitelist's oracle ENS node back at this oracle; set rates through an admin or a fixed
  oracle.
evidence_level: source
checks:
- id: gas
  source: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  file: Oracle.sol
  line: 2164
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cb
  source: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  file: Oracle.sol
  line: 3696
  has: (valid, timestamp) = _verifyProof(_result, _proof, cryptoCompareAPIPublicKey, lastUpdate);
  says: the rate callback checks the CryptoCompare proof before it writes a rate
  for:
  - evidence-1
  - what
- id: versig
  source: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  file: Oracle.sol
  line: 3870
  has: return signatureOK && signer == address(uint160(uint256(keccak256(_publicKey))));
  says: the proof counts only when the recovery succeeds and returns CryptoCompare's key
  for:
  - evidence-1
  - what
- id: revsig
  source: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  file: Oracle.sol
  line: 3831
  has: revert("invalid signature");
  says: a failed signature check reverts the callback
  for:
  - evidence-1
  - what
- id: guard
  source: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  file: Oracle.sol
  lines:
  - 3279
  - 3283
  has: require (_isAdmin(msg.sender) || msg.sender == oracleAddress, "either oracle or admin");
  says: updateTokenRate accepts only an admin or the oracle the ENS node resolves to
  for:
  - action
  - justification
  - whose
- id: oracle-node
  call: '0x723b5ef3ce4137e46027e41cc84d905dcb6a12a9'
  fn: oracleNode()(bytes32)
  is: '0x3e6619339eb0a070dc69fcbd6cad36c338032c0c9750e26b8b76ab1ec06aa3d8'
  says: the whitelist names its oracle by this ENS node
  for:
  - what
- id: oracle-addr
  call: '0x226159d592e2b063810a10ebf6dcbada94ed68b8'
  fn: addr(bytes32)(address)
  args:
  - '0x3e6619339eb0a070dc69fcbd6cad36c338032c0c9750e26b8b76ab1ec06aa3d8'
  is: '0x634Ab8f3f791a905B6e6eA72C33483401Ed56e6B'
  says: the whitelist's oracle is 0x634a…6e6b, not this address
  for:
  - justification
  - what
- id: write-reverts
  call: '0x723b5ef3ce4137e46027e41cc84d905dcb6a12a9'
  fn: updateTokenRate(address,uint256,uint256)()
  args:
  - '0x0f8c45b896784a1e408526b9300519ef8660209c'
  - '1'
  - '1'
  from: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  reverts_with: either oracle or admin
  says: a rate write from this oracle reverts today
  for:
  - evidence-2
  - what
- id: not-admin
  call: '0x5f58afc2eba06fbc2dcc0a5551f4145b82c8d7e0'
  fn: isAdmin(address)(bool)
  args:
  - '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  is: 'false'
  says: this oracle is not an admin of the controller
  for:
  - notes
- id: node-owner
  call: '0x314159265dd8dbb310642f98f50c066173c1259b'
  fn: owner(bytes32)(address)
  args:
  - '0x3e6619339eb0a070dc69fcbd6cad36c338032c0c9750e26b8b76ab1ec06aa3d8'
  is: '0x821386797fC22Ca22EC0a7a522375c1A971d4eF3'
  says: the whitelist's oracle node is owned by 0x8213…4ef3
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-live
  nonce: '0x821386797fc22ca22ec0a7a522375c1a971d4ef3'
  min: 74
  says: that owner has sent at least 74 transactions
  for:
  - notes
- id: owner-no-code
  code: '0x821386797fc22ca22ec0a7a522375c1a971d4ef3'
  is: empty
  says: that owner has no code
  for:
  - notes
- id: owner-can-repoint
  call: '0x226159d592e2b063810a10ebf6dcbada94ed68b8'
  fn: setAddr(bytes32,address)()
  args:
  - '0x3e6619339eb0a070dc69fcbd6cad36c338032c0c9750e26b8b76ab1ec06aa3d8'
  - '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  from: '0x821386797fC22Ca22EC0a7a522375c1A971d4eF3'
  is: []
  says: the node owner can point the oracle node at this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger-cannot-repoint
  call: '0x226159d592e2b063810a10ebf6dcbada94ed68b8'
  fn: setAddr(bytes32,address)()
  args:
  - '0x3e6619339eb0a070dc69fcbd6cad36c338032c0c9750e26b8b76ab1ec06aa3d8'
  - '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: another account cannot repoint the node
  for:
  - notes
- id: cb-oraclize
  source: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  file: Oracle.sol
  line: 3687
  has: require(msg.sender == oraclize_cbAddress(), "sender is not oraclize");
  says: callbacks come only from Oraclize
  for:
  - what
- id: fee-src
  source: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  file: Oracle.sol
  line: 3742
  has: oraclize_getPrice("URL") * tokenAddresses.length > address(this).balance
  says: queries need ETH for Oraclize fees
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  is: '0'
  says: it holds no ETH at the block
  for:
  - what
- id: oar1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: Oraclize's first known sender had sent 584,553 transactions by block 12,000,000
  for:
  - what
- id: oar1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and none since, at the block
  for:
  - what
- id: oar2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: Oraclize's second known sender had sent 63,426 by January 2022
  for:
  - what
- id: oar2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: and none since, at the block
  for:
  - what
- id: team
  source: '0x66a774d9e95b7e492c838e94be59bc2867bcd915'
  file: Oracle.sol
  line: 3
  has: Copyright (C) 2019 The Contract Wallet Company Limited
  says: the verified source names The Contract Wallet Company, the team behind TokenCard
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews: []
related:
- oracle-7b4f8003-fixed-gas-recovery
---

## What happens

This retired TokenCard oracle is unused: the whitelist's oracle name points at 0x634a…6e6b. Its live owner can point it back; then every rate callback fails under EIP-8151 (a fixed 3,000-gas recovery). Callbacks come only from Oraclize, silent since January 2022, and it holds no ETH for fees.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x66a774d9e95b7e492c838e94be59bc2867bcd915#code) calls the precompile with 3,000 gas; the rate callback reverts when that check fails.
- [The whitelist](https://etherscan.io/address/0x723b5ef3ce4137e46027e41cc84d905dcb6a12a9#code) refuses this oracle's rates today; its oracle name's owner can repoint it.

## Reviewer notes

### Mechanism

The same code family as 0x7b4f8003310f15bd0cd48d76cc68be4ff10bef58 (the same code), whose reviewed card (oracle-7b4f8003-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (eth-zero) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (oracle-7b4f8003-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
