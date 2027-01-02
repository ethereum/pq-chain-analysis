---
id: glvtoken-oft-3c218941-dvn-mint
format: 2
title: "Forged bridge messages mint GLV [WBTC-USDC] without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3c21894169d669c5f0767c1289e71ec8d6132c0f"
  name: "GlvToken_OFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3c21894169d669c5f0767c1289e71ec8d6132c0f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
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
  source: "0x3c21894169d669c5f0767c1289e71ec8d6132c0f"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x3c21894169d669c5f0767c1289e71ec8d6132c0f"
  fn: "symbol()(string)"
  is: "GLV [WBTC-USDC]"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x3c21894169d669c5f0767c1289e71ec8d6132c0f"
  fn: "totalSupply()(uint256)"
  is: 1286536033000000000000
  says: "the supply here is 1,286 GLV [WBTC-USDC]"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x3c21894169d669c5f0767c1289e71ec8d6132c0f"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000003c21894169d669c5f0767c1289e71ec8d6132c0f"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3c21894169d669c5f0767c1289e71ec8d6132c0f", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003c21894169d669c5f0767c1289e71ec8d6132c0f0000000000000000000000000000000000000000000000000000000000007596"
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
  args: ["0x3c21894169d669c5f0767c1289e71ec8d6132c0f"]
  is: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003c21894169d669c5f0767c1289e71ec8d6132c0f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  from: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003c21894169d669c5f0767c1289e71ec8d6132c0f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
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
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x3c21894169d669c5f0767c1289e71ec8d6132c0f"
  fn: "owner()(address)"
  is: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/MintersBelow31.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/routes.txt"
  says: "every chain with a peer at the block, the verifiers each route needs and the fewest of their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/rt.py"
  says: "the script that read them"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/README.md"
  says: "where forged GLV can go: the originals locked at the other end, paid to whoever sends the token home"
  for: [what, notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/peers.txt"
  says: "what the other chains answered"
  for: [notes]
- id: "home-release"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/release.txt"
  says: "the lockbox pays what it locks on a message from this token, and refuses more"
  for: [notes]
- id: "send-home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/sendout.txt"
  says: "what is locked there can be sent from here"
  for: [notes]
- id: "safe-owners"
  call: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  fn: "getOwners()(address[])"
  is: ["0x936c5affec6628b1f6594f6373526f1fcaea2a4e", "0x32660e5fe1c5d10330c019df4eb522a78c1ec896", "0x25b889f14b9e5bb65f97b456dcd1ce8a5ab0d855", "0xc22add51c031516079cdb355b3676cef202fb590", "0x25f9a5aae463059df4462f5b4dfcc4078cfa7f85", "0x9fca624e05efa27205e905a40f9cee9cb455d890", "0x6091646d0354b03dd1e9697d33a7341d8c93a6f5", "0xfbf5dc7c8911bf3434e855374ec81414e44e2b12"]
  says: "the Safe's owners, whose sent transactions the routes file counts"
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
  note: "tools/verify_card.py, another model, from --prepare: 4 routes each need 4 keys (589dedbd q2 + a4fe5a5b q1 + one q1 optional); Safe threshold 5 of 8 read on node, only 4 owners with nonces; release.txt pays the 538,390 GLV Arbitrum lockbox"
  claims: "dd4fa37984ae5eb5bf4ef7468422d9a560781f69305959db602c966e5424d4f8"
related: []
---

## What happens

This LayerZero bridge mints GLV when a message from BNB Chain or 3 other chains says so. Four forged verifier keys on each route are enough; the Safe that can switch the verifiers needs more, five of its eight owners. Sent home to Arbitrum, forged GLV releases the 538,390 GLV locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x3c21894169d669c5f0767c1289e71ec8d6132c0f#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d) that needs 5 of its 8 owners may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 1,286 GLV [WBTC-USDC], the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): BNB Chain, Arbitrum, Base and Bera: four keys. Who can change it: 0x8d1d2e24, a Safe that needs 5 of its 8 owners, sets the verifiers (switch; refused from another account). Only four of its owners have sent a transaction (safe-owners, routes); whether the others' signatures are public elsewhere was not read. Either way the Safe needs five keys, more than the route.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,543 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d
- Sourcify for 0x3c21894169d669c5f0767c1289e71ec8d6132c0f: verified, name GlvToken_OFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes).
- Fewest keys: 4, through BNB Chain, Arbitrum, Base and Bera; the switch: five keys of the Safe's owners, more than the route.
- Runs: BNB Chain (run). Not run: a pause by the team.
- Where forged GLV can go: its lockbox on Arbitrum, 0x27ef981e, locks 538,390.05 GLV [WBTC-USDC] and pays them to whoever sends GLV home (home); a message for one unit more, from another sender or another caller is refused. Sending the whole supply here to Arbitrum passed (send-home). That message home is genuine, so no further key is needed.
- What it is worth: about $665,000 at a market price that no feed here checks, under $1 million, so `value.basis` stays `held`. `value.usd` leaves it out, because our price list has no feed for it.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7552): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194), and where forged tokens can go.
