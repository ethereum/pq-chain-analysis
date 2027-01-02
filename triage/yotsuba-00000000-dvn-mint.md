---
id: yotsuba-00000000-dvn-mint
format: 2
title: "Forged bridge messages mint YOTSUBA without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  name: "YOTSUBA"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00000000f52d11a5f2a51f6641d7f06dcb710404#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd2039026bb442835a2af9ca5bd557da6739adab7"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close the route to Solana before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  fn: "symbol()(string)"
  is: "YOTSUBA"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  fn: "totalSupply()(uint256)"
  is: 42650412977673000000000000
  says: "the supply here is 42,650,412 YOTSUBA"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x6bae316e653f8cecef5bdacdf82c1e4230e1e4a4cf1a203a550f74c0b0b18bd8"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x00000000f52d11a5f2a51f6641d7f06dcb710404", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000000000000f52d11a5f2a51f6641d7f06dcb71040400000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Solana counts with one required verifier, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-3b0531eb"
  call: "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2"
  fn: "quorum()(uint64)"
  is: 1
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
  args: ["0x00000000f52d11a5f2a51f6641d7f06dcb710404"]
  is: "0xd2039026bb442835a2af9ca5bd557da6739adab7"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000000000000f52d11a5f2a51f6641d7f06dcb710404000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0xd2039026bb442835a2af9ca5bd557da6739adab7"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000000000000f52d11a5f2a51f6641d7f06dcb710404000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0xd2039026bb442835a2af9ca5bd557da6739adab7"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0xd2039026bb442835a2af9ca5bd557da6739adab7"
  min: 19
  says: "transactions it has sent"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  fn: "owner()(address)"
  is: "0xd2039026bb442835a2af9ca5bd557da6739adab7"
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
  call: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x6bae316e653f8cecef5bdacdf82c1e4230e1e4a4cf1a203a550f74c0b0b18bd8"
  says: "the Solana store that this one sends YOTSUBA to"
  for: [what, notes]
- id: "home-lock"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "the Solana store locks 42,650,412.977673 YOTSUBA and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: "route-owner"
  call: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  fn: "owner()(address)"
  is: "0xd2039026bb442835a2af9ca5bd557da6739adab7"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: "route-close"
  call: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd2039026bb442835a2af9ca5bd557da6739adab7"
  is: "0x"
  says: "called by that account, it clears the route to Solana"
  for: [action, notes]
- id: "route-close-other"
  call: "0x00000000f52d11a5f2a51f6641d7f06dcb710404"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000000"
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

This LayerZero bridge mints YOTSUBA on a message from Solana. Three forged verifier keys are enough, or one forged key of the delegate 0xd2039026, a plain key, which can switch the verifiers first. Forged YOTSUBA sent home takes the 42.65 million locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x00000000f52d11a5f2a51f6641d7f06dcb710404#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0xd2039026bb442835a2af9ca5bd557da6739adab7) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt), test keys in the verifiers' place mint 42,650,412 YOTSUBA, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, Solana. One required verifier (589dedbd quorum 2) and one of two optional (3b0531eb quorum 1, d56e4eab quorum 2): three keys. Who can change it: 0xd2039026, a plain account that has sent 19 transactions, is both the owner and the delegate and sets the verifiers.

A shorter way in: one forged key of that account switches the verifiers first (switch).

Where forged YOTSUBA can go: the Solana store locks 42,650,412.977673 YOTSUBA in its escrow and pays it out on a genuine message from here (home-lock); its admin, a plain Solana account, can clear its peer.

Guards: no pause, cap or rate limit on the bridge mint; the team can clear the route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,516 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xd2039026bb442835a2af9ca5bd557da6739adab7
- Etherscan for 0x00000000f52d11a5f2a51f6641d7f06dcb710404: verified, name YOTSUBA
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Solana needs three keys (peer, verifiers, quorum-589dedbd, quorum-3b0531eb); the delegate 0xd2039026 needs one key (delegate, switch).
- Not run: a pause by the team, and a payout on Solana (read and not run).
- Where forged YOTSUBA can go: the Solana store locks 42,650,412.977673 YOTSUBA in its escrow and pays it out when YOTSUBA is sent home (home-lock, read on 2 January 2027). That message is genuine, so it needs no further key.
- Closing the route: 0xd2039026 can clear it in one call (route-owner, route-close).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected: three forged verifier keys on the route from Solana, or one forged key of the delegate 0xd2039026, which can switch the verifiers first; names the 42.65 million YOTSUBA locked on Solana (#7194, #7302, #7528).
