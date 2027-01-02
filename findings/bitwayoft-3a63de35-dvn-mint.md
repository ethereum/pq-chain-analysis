---
id: bitwayoft-3a63de35-dvn-mint
format: 2
title: "Forged bridge messages mint BTW without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  name: "BitwayOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a63de3572c69a1307ff08394f3ee7702c16d25d#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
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
- id: mint
  source: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  fn: "token()(address)"
  is: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  fn: "symbol()(string)"
  is: "BTW"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  fn: "totalSupply()(uint256)"
  is: 7291863941502932000000000000
  says: "the supply here is 7,291,863,942 BTW"
  for: [evidence-3, notes]
- id: peer
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000076d77531258b4dddfa4087e97a6c89bc0f0f1e50"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3a63de3572c69a1307ff08394f3ee7702c16d25d", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003a63de3572c69a1307ff08394f3ee7702c16d25d0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x3a63de3572c69a1307ff08394f3ee7702c16d25d"]
  is: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003a63de3572c69a1307ff08394f3ee7702c16d25d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003a63de3572c69a1307ff08394f3ee7702c16d25d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs two of its owners"
  for: [what, notes]
- id: safe-owners
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  fn: "getOwners()(address[])"
  is: ["0x87dc0e03e7ac509cd4500b18a3d104be1c9b1383", "0x7c86f7fe5843c226b7c7878656ea70d34ba8e37c", "0x7d455713a6e14967fa145c7f5204122aebfd9256"]
  says: "the Safe's 3 owners"
  for: [what, notes]
- id: safe-used
  call: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  fn: "nonce()(uint256)"
  is: 5
  says: "transactions the Safe has sent"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: home-lock
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b6a6c92faf061e5c8959f110eb22309222d81196/minter-homes-lock/README.md"
  says: "the contract on BNB Chain locks 7.29 billion BTW and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: route-owner
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  fn: "owner()(address)"
  is: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000000"
  from: "0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f"
  is: "0x"
  says: "called by that account, it clears the route to BNB Chain"
  for: [action, notes]
- id: route-close-other
  call: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0x3a63de3572c69a1307ff08394f3ee7702c16d25d"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
- id: delegate-owner-1
  code: "0x87dc0e03e7ac509cd4500b18a3d104be1c9b1383"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0x7c86f7fe5843c226b7c7878656ea70d34ba8e37c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint line, the route's required verifiers and quorums, the setter that switches them (and refuses others), and the pinned fork run, which mints and refuses one verifier short, all re-read"
  claims: "68f608568e4dfd890150c770cfea3372e88d3743c91445c040132ade875b54aa"
- who: "skylenet:T-01a2d4b2-f5fe-76cb-8faa-c5b343e9113e, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint line, BNB route's four verifiers (six keys), Safe that switches them and clears the route; BNB Chain lock of 7.29B BTW pays out on a delivered message (re-read at BSC block 142882597)"
  claims: "ea8f990a45a7ca3377186320b44749a01fff23856d51b32ce4b264228ee80b03"
- who: "skylenet:T-01a2d512-8a78-7778-81d7-e575aa0addb4, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass: four BNB verifiers (six keys) and the 2-of-3 Safe that switches them (refused from another account); 7.29B BTW locked on BNB Chain pays on a genuine message; one route home."
  claims: "e3fc99ee02af52bd1ef424b189029ca455d8980994de733f1673f40a62a2e5a7"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

BTW is a LayerZero token, minted on messages from BNB Chain. One counts once four verifiers sign it with ECDSA keys. With six keys, or two of the Safe that can first switch the verifiers, a quantum attacker mints BTW at will, sends it home to BNB Chain, and takes the 7.29 billion locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x3a63de3572c69a1307ff08394f3ee7702c16d25d#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 7,291,863,942 BTW. Before, the supply was 7,291,863,942.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, BNB Chain, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x89ab9241, a Safe that needs two of three owners, sets the verifiers. The Safe has sent 5 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,213 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,738,500: 0x89ab9241aab22a86b4b5fd05628f3e3c34f9777f
- Sourcify for 0x3a63de3572c69a1307ff08394f3ee7702c16d25d: verified, name BitwayOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 7,291,863,942 BTW; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Where forged BTW can go: the contract on BNB Chain locks 7.29 billion BTW and pays them out when BTW is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- What it is worth: about $2.0 billion at a market price that no feed here checks, and nobody could sell it at that price: the liquidity found on that chain was about $89,000. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the route: 0x89ab9241 can clear it in one call (route-owner, route-close). Honest BTW can't go home either until it is reopened.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: names the BTW locked on BNB Chain that forged BTW takes, and the route its team can close (#7391).
- 2027-01-02: the front counts the fewest forged keys by either path, the verifiers' or those that can switch them (#7194).
