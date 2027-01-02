---
id: asptoken-ad8c7879-dvn-mint
format: 2
title: "Forged bridge messages mint ASP without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xad8c787992428cd158e451aab109f724b6bc36de"
  name: "AspToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad8c787992428cd158e451aab109f724b6bc36de#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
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
  source: "0xad8c787992428cd158e451aab109f724b6bc36de"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xad8c787992428cd158e451aab109f724b6bc36de"
  fn: "symbol()(string)"
  is: "ASP"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xad8c787992428cd158e451aab109f724b6bc36de"
  fn: "totalSupply()(uint256)"
  is: 514137721000000000000
  says: "the supply here is 514 ASP"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xad8c787992428cd158e451aab109f724b6bc36de"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000ad8c787992428cd158e451aab109f724b6bc36de"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xad8c787992428cd158e451aab109f724b6bc36de", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ad8c787992428cd158e451aab109f724b6bc36de0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xad8c787992428cd158e451aab109f724b6bc36de"]
  is: "0x0000000000000000000000000000000000000000"
  says: "no delegate is set at the endpoint"
  for: [justification, action, notes]
- id: "owner"
  call: "0xad8c787992428cd158e451aab109f724b6bc36de"
  fn: "owner()(address)"
  is: "0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  says: "the owner, who sets the senders and can name a delegate"
  for: [justification, action, notes]
- id: "name-delegate"
  call: "0xad8c787992428cd158e451aab109f724b6bc36de"
  data: "0xca5eb5e100000000000000000000000038799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  from: "0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  is: "0x"
  says: "called by the owner, the app names a delegate, who then sets the verifiers"
  for: [justification, action]
- id: "name-delegate-other"
  call: "0xad8c787992428cd158e451aab109f724b6bc36de"
  data: "0xca5eb5e100000000000000000000000038799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "owner-code"
  code: "0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "owner-threshold"
  call: "0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/MintersBelow25.t.sol"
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

This contract is the LayerZero bridge of ASP: it mints ASP when a message from BNB Chain says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints ASP at will.

## Evidence

- [Its code](https://etherscan.io/address/0xad8c787992428cd158e451aab109f724b6bc36de#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt), test keys in the verifiers' place mint 514 ASP, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 3 chains; the run uses BNB Chain. Who can change it: no delegate is set; the owner, 0x38799ce3, a Safe that needs 2 of 3 owners, can name one (simulated), who then sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,493 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4
- Sourcify for 0xad8c787992428cd158e451aab109f724b6bc36de: verified, name AspToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
