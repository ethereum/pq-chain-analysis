---
id: myoft-bc913060-dvn-mint
format: 2
title: "Forged bridge messages mint TU without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbc9130608e553acee30e2d0d00963de43ae3c1e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf9b6e6aebec71bc20febc39d200ddee071c008a9"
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
  source: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
  fn: "symbol()(string)"
  is: "TU"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
  fn: "totalSupply()(uint256)"
  is: 40002661605012369300000000000000
  says: "the supply here is 40,002,661,605,012 TU"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000bd6f96d1563a18d116714ddfeda8b0faa7386d29"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbc9130608e553acee30e2d0d00963de43ae3c1e0", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000bc9130608e553acee30e2d0d00963de43ae3c1e00000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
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
  args: ["0xbc9130608e553acee30e2d0d00963de43ae3c1e0"]
  is: "0xf9b6e6aebec71bc20febc39d200ddee071c008a9"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bc9130608e553acee30e2d0d00963de43ae3c1e0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf9b6e6aebec71bc20febc39d200ddee071c008a9"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bc9130608e553acee30e2d0d00963de43ae3c1e0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0xf9b6e6aebec71bc20febc39d200ddee071c008a9"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0xf9b6e6aebec71bc20febc39d200ddee071c008a9"
  min: 9
  says: "transactions it has sent"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
  fn: "owner()(address)"
  is: "0xf9b6e6aebec71bc20febc39d200ddee071c008a9"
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
  call: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000bd6f96d1563a18d116714ddfeda8b0faa7386d29"
  says: "the contract on BNB Chain that this one sends TU to"
  for: [what, notes]
- id: "home-lock"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "the contract on BNB Chain locks 120,041,699,416,504.34 TU and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: "route-owner"
  call: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
  fn: "owner()(address)"
  is: "0xf9b6e6aebec71bc20febc39d200ddee071c008a9"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: "route-close"
  call: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf9b6e6aebec71bc20febc39d200ddee071c008a9"
  is: "0x"
  says: "called by that account, it clears the route to BNB Chain"
  for: [action, notes]
- id: "route-close-other"
  call: "0xbc9130608e553acee30e2d0d00963de43ae3c1e0"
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
related: []
---

## What happens

This LayerZero bridge mints TU on a message from BNB Chain. Two forged verifier keys are enough, or one forged key of the delegate 0xf9b6e6ae, a plain key, which can switch the verifiers first. Forged TU sent home takes the 120.0 trillion TU locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xbc9130608e553acee30e2d0d00963de43ae3c1e0#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0xf9b6e6aebec71bc20febc39d200ddee071c008a9) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt), test keys in the verifiers' place mint 40,002,661,605,012 TU, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, BNB Chain. One verifier signs a message (589dedbd quorum 2): two keys. Who can change it: 0xf9b6e6ae, a plain account that has sent 9 transactions, is both the owner and the delegate and sets the verifiers.

A shorter way in: one forged key of that account switches the verifiers first (switch).

Where forged TU can go: the contract on BNB Chain locks 120,041,699,416,504.3414 TU and pays it out on a genuine message from here (home-lock).

Guards: no pause, cap or rate limit on the bridge mint; the team can clear the route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xf9b6e6aebec71bc20febc39d200ddee071c008a9
- Etherscan for 0xbc9130608e553acee30e2d0d00963de43ae3c1e0: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: BNB Chain needs two keys (peer, verifiers, quorum-589dedbd); the delegate 0xf9b6e6ae needs one key (delegate, switch).
- Not run: a pause by the team.
- Where forged TU can go: the contract on BNB Chain locks 120,041,699,416,504.3414 TU and pays it out when TU is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- Closing the route: 0xf9b6e6ae can clear it in one call (route-owner, route-close).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected: two forged verifier keys on the route from BNB Chain, or one forged key of the delegate 0xf9b6e6ae, which can switch the verifiers first; names the 120.0 trillion TU locked on BNB Chain (#7194, #7302, #7528).
