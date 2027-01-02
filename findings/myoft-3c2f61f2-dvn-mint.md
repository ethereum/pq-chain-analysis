---
id: myoft-3c2f61f2-dvn-mint
format: 2
title: "Forged bridge messages mint TMX without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0768bdb7ede89edc198b80bfbaa6fcf387a08a6f"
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
- id: mint
  source: "0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  fn: "token()(address)"
  is: "0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  fn: "symbol()(string)"
  is: "TMX"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  fn: "totalSupply()(uint256)"
  is: 230844801070608000000000000
  says: "the supply here is 230,844,801 TMX"
  for: [evidence-3, notes]
- id: peer
  call: "0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000003c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003c2f61f2e27c865981d2e7aaf6b2cdf8230300390000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000007e65bdd15c8db8995f80abf0d6593b57dc8be437"
  says: "a message from BNB Chain counts with two required verifiers and two of three optional ones"
  for: [what, evidence-2, justification]
- id: quorum-373a6e5c
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-58249a2e
  call: "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039"]
  is: "0x8409a9c1a911ced491892c5694e43994c9d47e8f"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003c2f61f2e27c865981d2e7aaf6b2cdf823030039000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000007e65bdd15c8db8995f80abf0d6593b57dc8be437"
  from: "0x8409a9c1a911ced491892c5694e43994c9d47e8f"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003c2f61f2e27c865981d2e7aaf6b2cdf823030039000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000007e65bdd15c8db8995f80abf0d6593b57dc8be437"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0x8409a9c1a911ced491892c5694e43994c9d47e8f"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that account is a Safe that needs this many signatures"
  for: [what, notes]
- id: delegate-owners
  call: "0x8409a9c1a911ced491892c5694e43994c9d47e8f"
  fn: "getOwners()(address[])"
  is: ["0x0d9c7a7fbf987fc93ff777053ccd7b64bf324a25", "0xa6a8f4ba16db6dccf97b92391387a675e84bc5dc", "0x321efe8473b6e571858cf5817ae3b2661957a5b5", "0xa44ab130243df5b9d66982aa21bb6bbbe9b0cccd", "0xe82a5471d8ce38e5e8ef7759d00934dd2ebf564e", "0xcb64868981af71c7abe2054b7f0163ee82daa20e", "0xbddee276ac975c213dfae5ed92f7d011cce646cd"]
  says: "the Safe's owners"
  for: [what, notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peer-arbitrum
  call: "0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000003c2f61f2e27c865981d2e7aaf6b2cdf823030039"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: verifiers-arbitrum
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003c2f61f2e27c865981d2e7aaf6b2cdf823030039000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000007e65bdd15c8db8995f80abf0d6593b57dc8be437"
  says: "a message from Arbitrum counts with two required verifiers and two of three others"
  for: [what, justification, notes]
- id: quorum-7e65bdd1
  call: "0x7e65bdd15c8db8995f80abf0d6593b57dc8be437"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: run-cheapest
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/keys.txt"
  says: "the run on a fork with the fewest keys: five mint, and one verifier short is refused"
  for: [what, justification, notes]
- id: run-cheapest-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/Cheapest.t.sol"
  says: "the test that made it"
  for: [notes]
- id: routes
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/routes.txt"
  says: "every LayerZero route into it at the block, with its verifiers and the keys each needs"
  for: [what, notes]
- id: delegate-owner-1
  code: "0x0d9c7a7fbf987fc93ff777053ccd7b64bf324a25"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0xa6a8f4ba16db6dccf97b92391387a675e84bc5dc"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-3
  code: "0x321efe8473b6e571858cf5817ae3b2661957a5b5"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-4
  code: "0xa44ab130243df5b9d66982aa21bb6bbbe9b0cccd"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Plain OFT: _credit only mints, so peer, library and the four verifier quorums are all the guards; the delegate Safe (threshold 4) switches verifiers and a stranger is refused; MEDIUM fits."
  claims: "617a7a7c747b79c0185506d44aab78bbe9f86a26885b29aa3d334d7f02a4eeea"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 3 routes (BNB, Arbitrum, Bera) need 5 keys: 373a6e5c 1 + 589dedbd 2 + 58249a2e 1 + 7e65bdd1 1; the delegate Safe needs 4 of 7 plain keys; run: 5 mint, 1 short refused."
  claims: "c6ec6b91b49f59dcf37fd62e8ee4142048ff0ca9e14e1d20115f43222c961c07"
related: [dvn-373a6e5c-dvn-ecdsa-signers, dvn-373a6e5c-rotate-signer-before-migrating, dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-58249a2e-dvn-ecdsa-signers, dvn-58249a2e-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

TMX is minted on LayerZero messages from other chains. One from Arbitrum counts once four verifiers sign it with ECDSA keys; no other route needs fewer. With five of those keys, or four of the Safe that can first switch the verifiers, a quantum attacker mints TMX at will, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt), test keys in the verifiers' place mint 230,844,801 TMX. Before, the supply was 230,844,801.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, BNB Chain, that takes two required verifiers and two of three optional ones: 0x373a6e5c, 0x589dedbd, 0x38027580, 0x58249a2e. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x8409a9c1, a Safe that needs 4 of its 7 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x0768bdb7ede89edc198b80bfbaa6fcf387a08a6f
- Sourcify for 0x3c2f61f2e27c865981d2e7aaf6b2cdf823030039: verified, name MyOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 230,844,801 TMX; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- Fewest keys: five, through Arbitrum, with 0x373a6e5c, 0x589dedbd, 0x58249a2e, 0x7e65bdd1 (run-cheapest). The account that can switch the verifiers needs four, fewer than that (switch).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
