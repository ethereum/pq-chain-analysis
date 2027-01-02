---
id: mellowoft-f85932ac-dvn-mint
format: 2
title: "Forged bridge messages mint rstFRAX-OFT without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9"
  name: "MellowOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa62243c7a36e74d8280781242a3b0e019ce74e64"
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
  source: "0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9"
  file: "lib/devtools/packages/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9"
  fn: "symbol()(string)"
  is: "rstFRAX-OFT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9"
  fn: "totalSupply()(uint256)"
  is: 85563811000000000000
  says: "the supply here is 85.56 rstFRAX-OFT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9"
  fn: "peers(uint32)(bytes32)"
  args: [30255]
  is: "0x00000000000000000000000024e6d68a553ba3146e10cdb06e9db996cea2bbba"
  says: "a sender is set for Fraxtal, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9", 30255]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Fraxtal counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f85932ace734e3cf04b5c2a6cb7b10f44014ecb9000000000000000000000000000000000000000000000000000000000000762f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Fraxtal counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38654142"
  call: "0x38654142f5e672ae86a1b21523aafc765e6a1e08"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9"]
  is: "0xa62243c7a36e74d8280781242a3b0e019ce74e64"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f85932ace734e3cf04b5c2a6cb7b10f44014ecb9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000762f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa62243c7a36e74d8280781242a3b0e019ce74e64"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f85932ace734e3cf04b5c2a6cb7b10f44014ecb9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000762f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xa62243c7a36e74d8280781242a3b0e019ce74e64"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xa62243c7a36e74d8280781242a3b0e019ce74e64"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "it is a Safe that needs 5 of its 8 owners"
  for: [notes]
- id: "owner"
  call: "0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9"
  fn: "owner()(address)"
  is: "0xa62243c7a36e74d8280781242a3b0e019ce74e64"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0489e78684c364830b8bd9df3352384f7368fdd/message-minters-below-42/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0489e78684c364830b8bd9df3352384f7368fdd/message-minters-below-42/MintersBelow42.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of rstFRAX-OFT: it mints rstFRAX-OFT when a message from Fraxtal says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints rstFRAX-OFT at will.

## Evidence

- [Its code](https://etherscan.io/address/0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Fraxtal through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c0489e78684c364830b8bd9df3352384f7368fdd/message-minters-below-42/run-1.txt), test keys in the verifiers' place mint 85.56 rstFRAX-OFT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, Fraxtal. Who can change it: 0xa62243c7, a Safe that needs 5 of 8 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,244 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa62243c7a36e74d8280781242a3b0e019ce74e64
- Etherscan for 0xf85932ace734e3cf04b5c2a6cb7b10f44014ecb9: verified, name MellowOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
