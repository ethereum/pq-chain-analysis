---
id: topupgateway-9d10c192-bls-validator-format
format: 2
title: Lido top-up gateway cannot prove validators once keys turn post-quantum
status: candidate
severity: LOW
justification: Top-ups of Lido validators stop at the fork; the gateway is an upgradeable proxy Lido's Agent controls.
category: breaks-at-activation
pattern: PQ-25
study: null
as_of: 2026-12-08
block: 26588000
contract:
  address: '0x9d10c192fb0595d98365b1c35e343f7e56b8429b'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x9d10c192fb0595d98365b1c35e343f7e56b8429b#code
  proxy_of: '0xe7db98e60b907be785171447620c42f7d151f4d5'
  copies: 2
  family: '0x2b9cce4868b60e874f60387f61ebbaceaf20f074dc78bec5564c8477319aa6e4'
  upgradeable: 'yes'
  admin: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Upgrade the gateway to rebuild the nine-field validator record with its 32-byte XMSS key before the fork.
evidence_level: bytecode
checks:
- id: eight-leaves
  source: "0xb08dbc68c521cd7a4318dc4c807a42beb20f1106"
  file: contracts/0.8.25/CLValidatorVerifier.sol
  line: 65
  has: bytes32[8] memory leaves;
  says: the validator record is rebuilt from eight leaves
  for:
  - what
  - evidence-1
- id: bls-root
  source: "0xb08dbc68c521cd7a4318dc4c807a42beb20f1106"
  file: contracts/0.8.25/CLValidatorVerifier.sol
  line: 66
  has: leaves[0] = BLS12_381.pubkeyRoot(_w.pubkey);
  says: the first leaf is the root of a 48-byte BLS key
  for:
  - what
  - evidence-1
- id: wc-second
  source: "0xb08dbc68c521cd7a4318dc4c807a42beb20f1106"
  file: contracts/0.8.25/CLValidatorVerifier.sol
  line: 67
  has: leaves[1] = _expectedWithdrawalCredentials;
  says: the withdrawal credentials are taken as the second field
  for:
  - what
  - evidence-2
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key,
    vrf_root and nine fields
  for:
  - evidence-3
- id: proxy-admin
  storage: '0x9d10c192fb0595d98365b1c35e343f7e56b8429b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000003e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: Lido's Agent is the gateway proxy's admin and can upgrade it
  for:
  - justification
  - action
- id: proxy-impl
  storage: '0x9d10c192fb0595d98365b1c35e343f7e56b8429b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e7db98e60b907be785171447620c42f7d151f4d5'
  says: the proxy runs the gateway implementation that rebuilds the eight-field record
  for:
  - justification
  - action
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000e7db98e60b907be785171447620c42f7d151f4d5"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x2b9cce4868b60e874f60387f61ebbaceaf20f074dc78bec5564c8477319aa6e4"
  says: "this contract's code hashes to this"
  for: [evidence-1, evidence-2, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000b08dbc68c521cd7a4318dc4c807a42beb20f1106"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x2b9cce4868b60e874f60387f61ebbaceaf20f074dc78bec5564c8477319aa6e4"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [evidence-1, evidence-2, what]
sources:
- who: parithosh:01a257b2-5f1e
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews: []
related:
- topupgateway-3fc2c715-bls-validator-format
---

## What happens

This gateway tops up Lido validators after proving each validator's record against a beacon block root. It rebuilds the record as eight fields, a 48-byte BLS key first and the withdrawal credentials second. EIP-8530 makes it nine fields with an XMSS key and a new second field, so no proof verifies.

## Evidence

- The [gateway](https://etherscan.io/address/0xb08dbc68c521cd7a4318dc4c807a42beb20f1106#code) rebuilds a validator from eight leaves, the first the root of a BLS key.
- The [gateway](https://etherscan.io/address/0xb08dbc68c521cd7a4318dc4c807a42beb20f1106#code) puts the expected withdrawal credentials in the second leaf.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) the record holds a 32-byte XMSS key, then vrf_root, then the withdrawal credentials.

## Reviewer notes

### Mechanism

The gateway proves each validator by rebuilding its record as eight leaves (`eight-leaves`): the first the root of the 48-byte BLS key (`bls-root`), the second the expected withdrawal credentials (`wc-second`). Under EIP-8530 the record has nine fields and every validator takes a new key at the fork, so the rebuilt root never matches. The proxy's admin can install a new implementation (`proxy-admin`, `proxy-impl`). The card topupgateway-3fc2c715-bls-validator-format, a gateway that runs the same code, gives the full path and the same judgment.

### Checks

- Etherscan shows source for 0xe7db98e60b907be785171447620c42f7d151f4d5 only as a Similar Match of 0xb08dbc68c521cd7a4318dc4c807a42beb20f1106, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Every other check of the card topupgateway-3fc2c715-bls-validator-format was asked here at block 26,588,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (proxy-admin, proxy-impl) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check locator and what rests on it (notes), because it gives FAIL: 0x3fc2c71579d80790aaa3fc7be8b66ac39dc57374.
- Left out with those parts: check key-length.
- Left out with those parts: check key-length-check.
- Left out with those parts: check module-checks-keys.

### History

- 2026-12-20: first written by tools/copies.py from topupgateway-3fc2c715-bls-validator-format.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
- 2026-12-27: a card of its own (#5760): topupgateway-3fc2c715-bls-validator-format is verified at its own address and this one isn't, so it can't repeat that card's facts. Still to be confirmed by a reader.
- 2026-12-31: `whose` emptied: the contract holds nothing (#209).
