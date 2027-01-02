---
id: myoft-4a66e9a4-dvn-mint
format: 2
title: "Forged bridge messages mint CDEG without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4a66e9a448bcbc34f9c646416be348dd5a054b2f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbd96ce810533583090b27afe327de711b401840e"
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
  source: "0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"
  fn: "symbol()(string)"
  is: "CDEG"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"
  fn: "totalSupply()(uint256)"
  is: 996883148216000000000000
  says: "the supply here is 996,883 CDEG"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000bd5e670e7c696ce264bb74f82d98ddbe7ec82caf"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x4a66e9a448bcbc34f9c646416be348dd5a054b2f", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004a66e9a448bcbc34f9c646416be348dd5a054b2f0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"]
  is: "0xbd96ce810533583090b27afe327de711b401840e"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004a66e9a448bcbc34f9c646416be348dd5a054b2f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbd96ce810533583090b27afe327de711b401840e"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004a66e9a448bcbc34f9c646416be348dd5a054b2f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xbd96ce810533583090b27afe327de711b401840e"
  is: "empty"
  says: "that account is a plain key"
  for: [notes, what, evidence-2]
- id: "delegate-sent"
  nonce: "0xbd96ce810533583090b27afe327de711b401840e"
  min: 440
  says: "transactions it has sent"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"
  fn: "owner()(address)"
  is: "0xbd96ce810533583090b27afe327de711b401840e"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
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
  says: "the other end of every open route mints and burns; none locks CDEG"
  for: [notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/home.txt"
  says: "what the other chains answered"
  for: [notes]
- id: "owner-mint"
  source: "0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"
  file: "contracts/MyOFT.sol"
  lines: [17, 19]
  has: "function mintTo(address to, uint256 amount) external  onlyOwner"
  says: "the owner mints any amount to anyone, with no message at all"
  for: [what, evidence-2, notes]
- id: "owner-mint-call"
  call: "0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"
  data: "0x449a52f800000000000000000000000000000000000000000000000000000000c0ffee7700000000000000000000000000000000000000000000d3c21bcecceda1000000"
  from: "0xbd96ce810533583090b27afe327de711b401840e"
  is: "0x"
  says: "from the owner, minting 1,000,000 CDEG to a stranger passes"
  for: [what, evidence-2, notes]
- id: "owner-mint-other"
  call: "0x4a66e9a448bcbc34f9c646416be348dd5a054b2f"
  data: "0x449a52f800000000000000000000000000000000000000000000000000000000c0ffee7700000000000000000000000000000000000000000000d3c21bcecceda1000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it is refused"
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
  note: "tools/verify_card.py, another model, from --prepare: BNB Chain route has one verifier 589dedbd, quorum 2; owner/delegate 0xbd96ce81 is a plain key with nonce 440 whose switch passes; home.txt shows the BNB end is the token itself"
  claims: "fc83c2e27aa5e0a0e470dab8c7b9ebe6e7981f9b19181dd98e35287adb39df27"
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-mint reads mintTo onlyOwner at MyOFT.sol:17-19; mintTo of 1,000,000 CDEG passes from owner 0xbd96ce81 (plain key, nonce 440) and reverts 0x118cdaa7 from another; route is 1 verifier, quorum 2"
  claims: "fcef8f0f02c0eea1abf687daee8f64c8c699cb5ef1a79709f2eda4fd280ae734"
related: []
---

## What happens

This LayerZero bridge mints CDEG when a message from BNB Chain says so. Two forged verifier keys are enough, or one forged key of its owner 0xbd96ce81, a plain key that can mint directly or switch the verifiers. Either way a quantum attacker mints CDEG at will.

## Evidence

- [Its code](https://etherscan.io/address/0x4a66e9a448bcbc34f9c646416be348dd5a054b2f#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0xbd96ce810533583090b27afe327de711b401840e) may [mint at will](https://etherscan.io/address/0x4a66e9a448bcbc34f9c646416be348dd5a054b2f#code) or replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt), test keys in the verifiers' place mint 996,883 CDEG, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): BNB Chain: two keys. Who can change it: 0xbd96ce81, a plain key that has sent 440 transactions, sets the verifiers (switch; refused from another account) and is the owner.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,600 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xbd96ce810533583090b27afe327de711b401840e
- Sourcify for 0x4a66e9a448bcbc34f9c646416be348dd5a054b2f: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes); a second reading gave the same peers and keys.
- Fewest keys: 2, through BNB Chain; the switch: one key, fewer than any route needs.
- The owner also mints directly through its own mintTo (MyOFT.sol lines 17 to 19): it passes from the owner and is refused from another account (owner-mint, owner-mint-call, owner-mint-other). One key again.
- Runs: BNB Chain (run). Not run: a pause by the team.
- The other end of every open route is the token itself or a contract that mints and burns; none locks CDEG (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7526): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194).
- 2027-01-02: the front names the owner's direct mint through mintTo, one key (#7526, census 8305462774).
