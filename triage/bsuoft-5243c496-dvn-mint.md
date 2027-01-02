---
id: bsuoft-5243c496-dvn-mint
format: 2
title: "Forged bridge messages mint BSU without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  name: "BsuOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5243c4961917c33d71f1c1765f2e87e9def2f741#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4a35fcb4b5d93fec172a26b2c73573be26f639be"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close the route to BNB Chain before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  fn: "symbol()(string)"
  is: "BSU"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "the supply here is 0 BSU"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000092771d8fa26b8d019a3c13182a733e3110265a13"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5243c4961917c33d71f1c1765f2e87e9def2f741", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005243c4961917c33d71f1c1765f2e87e9def2f7410000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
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
  args: ["0x5243c4961917c33d71f1c1765f2e87e9def2f741"]
  is: "0x4a35fcb4b5d93fec172a26b2c73573be26f639be"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005243c4961917c33d71f1c1765f2e87e9def2f741000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4a35fcb4b5d93fec172a26b2c73573be26f639be"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005243c4961917c33d71f1c1765f2e87e9def2f741000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0x4a35fcb4b5d93fec172a26b2c73573be26f639be"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x4a35fcb4b5d93fec172a26b2c73573be26f639be"
  min: 121
  says: "transactions it has sent"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  fn: "owner()(address)"
  is: "0x4a35fcb4b5d93fec172a26b2c73573be26f639be"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/MintersBelow30.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "every route's verifier set and the fewest keys each app needs"
  for: [what, notes]
- id: "home-peer"
  call: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000092771d8fa26b8d019a3c13182a733e3110265a13"
  says: "the contract on BNB Chain that this one sends BSU to"
  for: [what, notes]
- id: "home-lock"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "the contract on BNB Chain locks 28.000 BSU and pays it out on a genuine message from here once its token is unpaused"
  for: [what, action, notes]
- id: "route-owner"
  call: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  fn: "owner()(address)"
  is: "0x4a35fcb4b5d93fec172a26b2c73573be26f639be"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: "route-close"
  call: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4a35fcb4b5d93fec172a26b2c73573be26f639be"
  is: "0x"
  says: "called by that account, it clears the route to BNB Chain"
  for: [action, notes]
- id: "route-close-other"
  call: "0x5243c4961917c33d71f1c1765f2e87e9def2f741"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: ["bsuoft-5243c496-signed-shortcut-lost"]
---

## What happens

This LayerZero bridge mints BSU when a message from BNB Chain says so. Two forged verifier keys are enough, or one forged key of the delegate 0x4a35fcb4, a plain key, which can switch the verifiers first. Forged BSU sent home can take the 28.000 BSU locked there once the token is unpaused.

## Evidence

- [Its code](https://etherscan.io/address/0x5243c4961917c33d71f1c1765f2e87e9def2f741#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0x4a35fcb4b5d93fec172a26b2c73573be26f639be) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt), test keys in the verifiers' place mint 1,000 BSU, with no supply here before; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 5 chains; the run uses BNB Chain. The route from BNB Chain, Klaytn, Base or Story needs two keys (one verifier, quorum 2); Sui needs six. Who can change it: 0x4a35fcb4, a plain account that has sent 121 transactions, is both the owner and the delegate and sets the verifiers.

A shorter way in: one forged key of that account switches the verifiers first (switch).

Where forged BSU can go: the contract on BNB Chain locks 28.000000388872845037 BSU and pays it out on a genuine message from here once the BSU token is unpaused (home-lock). The token is paused today; its owner Safe 0x625248f6 (3 of 4) can unpause it, and the lockbox owner Safe 0x9a7517af (3 of 4, same owners) can clear its route back.

Guards: no pause, cap or rate limit on the bridge mint; the team can clear a route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 15,354 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x4a35fcb4b5d93fec172a26b2c73573be26f639be
- Etherscan for 0x5243c4961917c33d71f1c1765f2e87e9def2f741: verified, name BsuOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 1,000 new tokens, the supply here being 0; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: BNB Chain, Klaytn, Base and Story need two keys; Sui six. The fewest is two (peer, verifiers, quorum-589dedbd); the delegate 0x4a35fcb4 needs one key (delegate, switch).
- Not run: a pause by the team.
- Where forged BSU can go: the contract on BNB Chain locks 28.000000388872845037 BSU and pays it out when BSU is sent home once the BSU token is unpaused (home-lock, run on 2 January 2027). The token is paused today; its owner Safe 0x625248f6 (3 of 4) can unpause it, and the lockbox owner Safe 0x9a7517af (3 of 4) can clear its route back.
- Closing the route: 0x4a35fcb4 can clear it in one call (route-owner, route-close).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected: two forged verifier keys on the route from BNB Chain, or one forged key of the delegate 0x4a35fcb4, which can switch the verifiers first; names the 28.000 BSU locked on BNB Chain, paused today (#7194, #7302, #7528).
