---
id: asptoken-ad8c7879-dvn-mint
format: 2
title: "Forged bridge messages mint ASP without backing"
status: confirmed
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
  for: [justification, action, notes, what, evidence-2]
- id: "name-delegate"
  call: "0xad8c787992428cd158e451aab109f724b6bc36de"
  data: "0xca5eb5e100000000000000000000000038799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  from: "0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  is: "0x"
  says: "called by the owner, the app names a delegate, who then sets the verifiers"
  for: [justification, action, what, evidence-2]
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
  for: [notes, what, evidence-2]
- id: "owner-threshold"
  call: "0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes, what, evidence-2]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/MintersBelow25.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/routes.txt"
  says: "every chain with a peer at the block, the verifiers each route needs and the fewest of their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/rt.py"
  says: "the script that read them"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/README.md"
  says: "the other end of every open route mints and burns; none locks ASP"
  for: [notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/home.txt"
  says: "what the other chains answered"
  for: [notes]
- id: "safe-owners"
  call: "0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  fn: "getOwners()(address[])"
  is: ["0xd935561d547182a09cab682adcf70d8e86955380", "0x1900cd6327d0203675e0739771376495d3932870", "0xd582b9344e8acf9f19e898852b626e10bec62f71"]
  says: "the Safe's owners"
  for: [what, notes]
- id: "signer-1-key"
  code: "0x1900cd6327d0203675e0739771376495d3932870"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-1-sent"
  nonce: "0x1900cd6327d0203675e0739771376495d3932870"
  min: 9
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
- id: "signer-2-key"
  code: "0xd582b9344e8acf9f19e898852b626e10bec62f71"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-2-sent"
  nonce: "0xd582b9344e8acf9f19e898852b626e10bec62f71"
  min: 8
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ad8c787992428cd158e451aab109f724b6bc36de000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"
  override: {"0x1a44076050125825900e736c501f859c50fe728c": {"stateDiff": {"0x6632a4646134ccbb522773560067f9352362702276cea2e5df66c140d4826e9c": "0x00000000000000000000000038799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"}}}
  is: "0x"
  says: "with the Safe named delegate (written into the endpoint's slot), the endpoint takes its list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ad8c787992428cd158e451aab109f724b6bc36de000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0x1a44076050125825900e736c501f859c50fe728c": {"stateDiff": {"0x6632a4646134ccbb522773560067f9352362702276cea2e5df66c140d4826e9c": "0x00000000000000000000000038799ce388a9b65ec6ba7a47c1efb9cf1a7068e4"}}}
  reverts: true
  says: "from another account it refuses"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four keys per route (2 DVNs of quorum 2) match verifiers, quorums and routes.txt; 2-of-3 Safe with two sending plain-key owners switches, a stranger is refused"
  claims: "5d89e3f1db5ba2d294dba91fe671975ccf1f1c9df0d716c37a525e88ce1eb33a"
related: []
---

## What happens

This LayerZero bridge mints ASP when a message from BNB Chain, Solana or Base says so. Four forged verifier keys on each route are enough, or two forged keys of the owner's Safe, which can name a delegate that switches the verifiers first. Either way a quantum attacker mints ASP at will.

## Evidence

- [Its code](https://etherscan.io/address/0xad8c787992428cd158e451aab109f724b6bc36de#code) mints whatever amount a delivered message states.
- [The owner's Safe](https://etherscan.io/address/0x38799ce388a9b65ec6ba7a47c1efb9cf1a7068e4), two of whose owners suffice, may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt), test keys in the verifiers' place mint 514 ASP, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): BNB Chain, Solana and Base: four keys. Who can change it: 0x38799ce3, a Safe that needs 2 of its 3 owners, is the owner; no delegate is set, and the owner can name itself (name-delegate), then set the verifiers (switch, with the delegate written in; refused from another account). Two of its owners, 0x1900cd63 and 0xd582b934, are plain keys that have sent transactions (signer-1, signer-2).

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
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes); a second reading gave the same peers and keys.
- Fewest keys: 4, through BNB Chain, Solana and Base; the switch: two keys, fewer than any route needs.
- Runs: BNB Chain (run). Not run: a pause by the team.
- The other end of every open route is the token itself or a contract that mints and burns; none locks ASP (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7526): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194).
