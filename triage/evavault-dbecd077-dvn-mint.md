---
id: evavault-dbecd077-dvn-mint
format: 2
title: "Forged bridge messages mint evaETH without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  name: "EvaVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c#code
  proxy_of: "0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x247aa660ca957c6c488982a0310353abbef02911"
value:
  usd: 6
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
  source: "0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29"
  file: "src/EvaOFTUpgradeable.sol"
  line: 52
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "symbol()(string)"
  is: "evaETH"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "totalSupply()(uint256)"
  is: 1026059365100082471
  says: "the figure totalSupply() reports is 1.03 evaETH, a count the vault keeps, not the tokens minted"
  for: [evidence-3, notes]
- id: "supply-override"
  source: "0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29"
  file: "EvaVault.sol"
  lines: [95, 96]
  has: "return EvaStorage.layout().virtualShares;"
  says: "totalSupply() returns a count the vault keeps, which a bridge mint does not move"
  for: [notes]
- id: "peer"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000dbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000dbecd077c1c2fefdcb75f547d1b5a73bf8207e4c000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with two required verifiers, no optional one"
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
  args: ["0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"]
  is: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000dbecd077c1c2fefdcb75f547d1b5a73bf8207e4c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000dbecd077c1c2fefdcb75f547d1b5a73bf8207e4c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes]
- id: "owner"
  call: "0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c"
  fn: "owner()(address)"
  is: "0xc672cb223c11c7db2c99ce739629a4366ecab8ff"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of evaETH: it mints evaETH when a message from Avalanche says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers three keys mints evaETH at will.

## Evidence

- [Its code](https://etherscan.io/address/0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 1.03 evaETH to a stranger, the figure totalSupply() reports. One verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at EvaOFTUpgradeable.sol line 52.

Peers are set for 6 chains; the run uses Avalanche. Who can change it: 0xc672cb22, a Safe that needs 2 of 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29
- EIP-1967 admin slot at block 26,740,000: 0x247aa660ca957c6c488982a0310353abbef02911
- Sourcify for 0xdbecd077c1c2fefdcb75f547d1b5a73bf8207e4c: verified, name TransparentUpgradeableProxy
- Sourcify for 0xb3ee025996e6d8d61ea26a6b1511d48c63f7db29: verified, name EvaVault
- value at block 26,740,000: 0.00 ETH + 1 priced token = $6
- `value.usd` is what the contract itself holds. The run minted as many as totalSupply() reports; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- The run's "supply grew" line reads the overridden totalSupply(), so it shows 0; the stranger's balance rose by 1.03 evaETH.
- Not read: how a holder turns evaETH into the vault's assets.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
