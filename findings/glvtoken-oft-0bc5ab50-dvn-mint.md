---
id: glvtoken-oft-0bc5ab50-dvn-mint
format: 2
title: "Forged bridge messages mint GLV [WETH-USDC] without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  name: "GlvToken_OFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0bc5ab50fd581b34681a9be180179b1ef0b238c7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close the route to Arbitrum before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  fn: "symbol()(string)"
  is: "GLV [WETH-USDC]"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  fn: "totalSupply()(uint256)"
  is: 54833262902000000000000
  says: "the supply here is 54,833 GLV [WETH-USDC]"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000000bc5ab50fd581b34681a9be180179b1ef0b238c7"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0bc5ab50fd581b34681a9be180179b1ef0b238c7", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000bc5ab50fd581b34681a9be180179b1ef0b238c70000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  says: "a message from BNB Chain counts with two required verifiers, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"]
  is: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000bc5ab50fd581b34681a9be180179b1ef0b238c7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  from: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000bc5ab50fd581b34681a9be180179b1ef0b238c7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "it is a Safe that needs 5 of its 8 owners"
  for: [notes]
- id: "owner"
  call: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  fn: "owner()(address)"
  is: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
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
- id: "delegate-owners"
  call: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  fn: "getOwners()(address[])"
  is: ["0x936c5affec6628b1f6594f6373526f1fcaea2a4e", "0x32660e5fe1c5d10330c019df4eb522a78c1ec896", "0x25b889f14b9e5bb65f97b456dcd1ce8a5ab0d855", "0xc22add51c031516079cdb355b3676cef202fb590", "0x25f9a5aae463059df4462f5b4dfcc4078cfa7f85", "0x9fca624e05efa27205e905a40f9cee9cb455d890", "0x6091646d0354b03dd1e9697d33a7341d8c93a6f5", "0xfbf5dc7c8911bf3434e855374ec81414e44e2b12"]
  says: "the Safe's eight owners"
  for: [notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "every route's verifier set and the fewest keys each app needs"
  for: [what, notes]
- id: "home-peer"
  call: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000008c92eae643040ff0fb65b423433001c176cb0bb6"
  says: "the contract on Arbitrum that this one sends GLV to"
  for: [what, notes]
- id: "home-lock"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "the contract on Arbitrum locks 106,496.159316 GLV and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: "route-owner"
  call: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  fn: "owner()(address)"
  is: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: "route-close"
  call: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  is: "0x"
  says: "called by that account, it clears the route to Arbitrum"
  for: [action, notes]
- id: "route-close-other"
  call: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "route-closed"
  source: "0x0bc5ab50fd581b34681a9be180179b1ef0b238c7"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: "if (peer == bytes32(0)) revert NoPeer(_eid);"
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5fd-af62-70d6-9e9f-158174d9f9ef, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read at block 26,740,000; all four routes need four keys, and the Arbitrum lockbox pays 106,496.159316 GLV on a message from here, pinned in minter-routes-7546."
  claims: "f8bee6cc39fa331d0230f13b6b26c7d7e88c7a54d30bcf45e9a600aa1370ef17"
related: ["glvtoken-oft-0bc5ab50-signed-shortcut-lost"]
---

## What happens

This LayerZero bridge mints GLV [WETH-USDC] on a message from BNB Chain. Three verifiers sign it with ECDSA keys; four forged keys mint at will. A quantum attacker sends the minted GLV home to Arbitrum and takes the 106,496 GLV [WETH-USDC] locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x0bc5ab50fd581b34681a9be180179b1ef0b238c7#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt), test keys in the verifiers' place mint 54,833 GLV [WETH-USDC], the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 4 chains; the run uses BNB Chain. All four open routes need four keys: two required verifiers (589dedbd quorum 2, a4fe5a5b quorum 1) and one of two optional (373a6e5c quorum 1, 38027580 quorum 2). Who can change it: 0x8d1d2e24, a Safe that needs 5 of 8 owners, is both the owner and the delegate and sets the verifiers. That is five keys, more than the four the verifiers need.

Where forged GLV can go: the contract on Arbitrum locks 106,496.159316 GLV [WETH-USDC] and pays it out on a genuine message from here (home-lock).

Guards: no pause, cap or rate limit on the bridge mint; the team can clear a route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,543 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d
- Sourcify for 0x0bc5ab50fd581b34681a9be180179b1ef0b238c7: verified, name GlvToken_OFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: bsc, arbitrum, base and bera, each four keys; the fewest is four (verifiers, quorum-589dedbd, quorum-a4fe5a5b, quorum-373a6e5c, quorum-38027580).
- Not run: a pause by the team.
- Where forged GLV can go: the contract on Arbitrum locks 106,496.159316 GLV and pays it out when GLV is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- Closing the route: 0x8d1d2e24 can clear it in one call (route-owner, route-close). Honest GLV can't go home either until it is reopened.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: names the 106,496.159316 GLV locked on Arbitrum that forged GLV takes, and the route its team can close (#7302, #7528).
