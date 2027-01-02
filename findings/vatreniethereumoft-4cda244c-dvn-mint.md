---
id: vatreniethereumoft-4cda244c-dvn-mint
format: 2
title: "Forged bridge messages mint VATRENI without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  name: "VatreniEthereumOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4cda244c7e93045c88f86e6ec571c223bec2fc70#code
  proxy_of:
  copies: 5
  family: '0x9153c8a50b7ea03a381dc518889dfb697e7388dad3ebb50fa77e1227a5343f6b'
  upgradeable: "no"
  admin: "0xccd67dfcfd442b937b15afac48c40a154a211900"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close the route to Polygon before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  fn: "token()(address)"
  is: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  fn: "symbol()(string)"
  is: "VATRENI"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  fn: "totalSupply()(uint256)"
  is: 4002695836359000000000000
  says: "the supply here is 4,002,696 VATRENI"
  for: [evidence-3, notes]
- id: peer
  call: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x000000000000000000000000e6df5184caaa77907969e4c90db1c92cc79b2990"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x4cda244c7e93045c88f86e6ec571c223bec2fc70", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004cda244c7e93045c88f86e6ec571c223bec2fc70000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-06559ee3
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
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
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x4cda244c7e93045c88f86e6ec571c223bec2fc70"]
  is: "0xccd67dfcfd442b937b15afac48c40a154a211900"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004cda244c7e93045c88f86e6ec571c223bec2fc70000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xccd67dfcfd442b937b15afac48c40a154a211900"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004cda244c7e93045c88f86e6ec571c223bec2fc70000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0xccd67dfcfd442b937b15afac48c40a154a211900"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs two of its owners"
  for: [what, notes]
- id: safe-owners
  call: "0xccd67dfcfd442b937b15afac48c40a154a211900"
  fn: "getOwners()(address[])"
  is: ["0xd7ebad8602aaf0369e3d3d655fe3c5072e6ac29c", "0x13c22f9810bb01fab9417d1df5cf21ebbf11b67b", "0xbf3c0a8c6d172b3af59786de11d303aea3c7e915"]
  says: "the Safe's 3 owners"
  for: [what, notes]
- id: safe-used
  call: "0xccd67dfcfd442b937b15afac48c40a154a211900"
  fn: "nonce()(uint256)"
  is: 0
  says: "transactions the Safe has sent"
  for: [notes]
- id: owner-d7ebad86
  nonce: "0xd7ebad8602aaf0369e3d3d655fe3c5072e6ac29c"
  min: 91
  says: "this owner is live: transactions it has sent"
  for: [notes]
- id: owner-13c22f98
  nonce: "0x13c22f9810bb01fab9417d1df5cf21ebbf11b67b"
  min: 2
  says: "this owner is live: transactions it has sent"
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
  says: "the contract on Polygon locks 8.18 million VATRENI and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: route-owner
  call: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  fn: "owner()(address)"
  is: "0xccd67dfcfd442b937b15afac48c40a154a211900"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xccd67dfcfd442b937b15afac48c40a154a211900"
  is: "0x"
  says: "called by that account, it clears the route to Polygon"
  for: [action, notes]
- id: route-close-other
  call: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
- id: delegate-owner-1
  code: "0xd7ebad8602aaf0369e3d3d655fe3c5072e6ac29c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0x13c22f9810bb01fab9417d1df5cf21ebbf11b67b"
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
  claims: "bc8679bf27d4335c4f6459b431d1bfd8db2d3152ec80f5a7e70c5d0d1752d70d"
- who: "skylenet:T-01a2d4b2-f5fe-76cb-8faa-c5b343e9113e, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint line, Polygon route's three verifiers (four keys), Safe that switches them and clears the route; Polygon lock of 8.18M VATRENI pays out on a delivered message (re-read at Polygon block 100106658)"
  claims: "e1cccb22bf19ae3f0f477516e862af7650d738bcdccac8a4ee14beab8a8a9702"
- who: "skylenet:T-01a2d512-8a78-7778-81d7-e575aa0addb4, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass: Polygon route's three verifiers (four keys) and the 2-of-3 Safe that switches them (refused from another); 8.18M VATRENI locked on Polygon pays on a genuine message; one route home."
  claims: "0c4cdd7a3eacd0ee1a7705d6f2c28ec9e2888fea1ec214b027e748d8a174b1ec"
related: [dvn-06559ee3-dvn-ecdsa-signers, dvn-06559ee3-rotate-signer-before-migrating, dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating]
---

## What happens

VATRENI is a LayerZero token, minted on messages from Polygon. One counts once three verifiers sign it with ECDSA keys. With four keys, or two of the Safe that can first switch the verifiers, a quantum attacker mints VATRENI at will, sends it home to Polygon, and takes the 8.18 million locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x4cda244c7e93045c88f86e6ec571c223bec2fc70#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 4,002,696 VATRENI. Before, the supply was 4,002,696.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, Polygon, that takes three required verifiers, no optional one: 0x06559ee3, 0x38027580, 0xa4fe5a5b. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xccd67dfc, a Safe that needs two of three owners, sets the verifiers. The Safe has sent none yet; two of its owners have sent transactions themselves.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xccd67dfcfd442b937b15afac48c40a154a211900
- Etherscan for 0x4cda244c7e93045c88f86e6ec571c223bec2fc70: verified, name VatreniEthereumOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 4,002,696 VATRENI; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Where forged VATRENI can go: the contract on Polygon locks 8.18 million VATRENI and pays them out when VATRENI is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- What it is worth: about $6.6 million at a market price that no feed here checks, and nobody could sell it at that price: the liquidity found on that chain was under $200. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the route: 0xccd67dfc can clear it in one call (route-owner, route-close). Honest VATRENI can't go home either until it is reopened.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: names the VATRENI locked on Polygon that forged VATRENI takes, and the route its team can close (#7391).
- 2027-01-02: the front counts the fewest forged keys by either path, the verifiers' or those that can switch them (#7194).
