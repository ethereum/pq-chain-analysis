---
id: bitcornoft-386e7a3a-dvn-mint
format: 2
title: "Forged bridge messages mint BTCN without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6"
  name: "BitcornOFT"
  project: bitcorn
  label:
  code: verified
  code_url: https://etherscan.io/address/0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6#code
  proxy_of: "0xd67c6b5f5a75807478efa05472c8dfd3f64d0bc7"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xd67c6b5f5a75807478efa05472c8dfd3f64d0bc7"
  file: "contracts/bitcorn/BitcornOFT.sol"
  line: 171
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6"
  fn: "symbol()(string)"
  is: "BTCN"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6"
  fn: "totalSupply()(uint256)"
  is: 21000001135934634633144067
  says: "the supply here is 21,000,001 BTCN"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6"
  fn: "peers(uint32)(bytes32)"
  args: [30331]
  is: "0x000000000000000000000000386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6"
  says: "a sender is set for Mp1, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6", 30331]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Mp1 counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6000000000000000000000000000000000000000000000000000000000000767b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Mp1 counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6"]
  is: "0xcff1ad9f09b32252171207e8525c90b18d4e2c7d"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcff1ad9f09b32252171207e8525c90b18d4e2c7d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-code"
  code: "0xcff1ad9f09b32252171207e8525c90b18d4e2c7d"
  is: "contract"
  says: "that account is a contract"
  for: [what, notes]
- id: "delegate-threshold"
  call: "0xcff1ad9f09b32252171207e8525c90b18d4e2c7d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 4 owners"
  for: [what, notes]
- id: "owner"
  call: "0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "owner() is the zero address: no owner can set senders or the delegate"
  for: [what, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/MintersBelow28.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xcff1ad9f09b32252171207e8525c90b18d4e2c7d"
  fn: "getOwners()(address[])"
  is: ["0x5d2af120aed72585fd24e4176dbb4b484b84e0be", "0xc827b8bd8082e46ea66897e486c4b14a22be24db", "0x629eaae0627d2138aa324a5155bae29f99da07df", "0x02fd8f217beda435dc043a2e351321fffd6a4aac"]
  says: "the four owners of that Safe"
  for: [what, notes]
- id: "project"
  source: "0xd67c6b5f5a75807478efa05472c8dfd3f64d0bc7"
  file: "contracts/bitcorn/BitcornOFT.sol"
  line: 41
  has: '__ERC20_init("Bitcorn", "BTCN");'
  says: "the verified source names Bitcorn as the token's project"
  for: [project]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5e2-622a-77ab-a89e-00083917df3d, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: the Mp1 route needs three keys and the delegate Safe two; the switch passes from the Safe and is refused from another; the source mints on delivery."
  claims: "fab24bcea5458c9f6daf35a1a0a5b75dba4e132f88124a6487b74d74b0c78d86"
related: ["bitcornoft-386e7a3a-signed-shortcut-lost"]
---

## What happens

This contract is the LayerZero bridge of BTCN: it mints BTCN on a message from Mp1. Two verifiers sign it with ECDSA keys. A quantum attacker who recovers three verifier keys on that route, or two keys of the delegate Safe, which can switch the verifiers first, mints BTCN at will.

## Evidence

- [Its code](https://etherscan.io/address/0xd67c6b5f5a75807478efa05472c8dfd3f64d0bc7#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Mp1 through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt), test keys in the verifiers' place mint 21,000,001 BTCN, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at BitcornOFT.sol line 171.

A sender is set for one chain, Mp1; the route counts two verifiers with quorums of 2 and 1, three keys. Who can change it: 0xcff1ad9f, a Safe that needs 2 of 4 owners, sets the verifiers; two keys of it are fewer than the three the route needs.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 177 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xd67c6b5f5a75807478efa05472c8dfd3f64d0bc7
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: the zero address (no owner)
- the verified source of 0xd67c6b5f5a75807478efa05472c8dfd3f64d0bc7 can upgrade: _authorizeUpgrade in BitcornOFT does not always revert
- Sourcify for 0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6: verified, name ERC1967Proxy
- Sourcify for 0xd67c6b5f5a75807478efa05472c8dfd3f64d0bc7: verified, name BitcornOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: two. 0xcff1ad9f, the delegate Safe (2 of 4 owners), can name other verifiers at once (switch); that is fewer than the three keys the Mp1 route needs.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader; the front names the fewest keys and who can switch the verifiers first (#7535).
