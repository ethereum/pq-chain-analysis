---
id: somniaoft-1b0f6590-dvn-mint
format: 2
title: "Forged bridge messages mint SOMI without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9"
  name: "SomniaOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4da3f7bcb159480c9ce6357a35cc220459c2ca69"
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
  source: "0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9"
  fn: "symbol()(string)"
  is: "SOMI"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9"
  fn: "totalSupply()(uint256)"
  is: 809467268073000000000000
  says: "the supply here is 809,467 SOMI"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000a9616e5e23ec1582c2828b025becf3ef610e266f"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001b0f6590d21dc02b92ad3a7d00f8884dc4f1aed90000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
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
- id: "quorum-58249a2e"
  call: "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9"]
  is: "0x4da3f7bcb159480c9ce6357a35cc220459c2ca69"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4da3f7bcb159480c9ce6357a35cc220459c2ca69"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x4da3f7bcb159480c9ce6357a35cc220459c2ca69"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x4da3f7bcb159480c9ce6357a35cc220459c2ca69"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [notes]
- id: "owner"
  call: "0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9"
  fn: "owner()(address)"
  is: "0x4da3f7bcb159480c9ce6357a35cc220459c2ca69"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0x4da3f7bcb159480c9ce6357a35cc220459c2ca69"
  fn: "getOwners()(address[])"
  is: ["0x9aff9b13794bb30697f164b2d148a0540d7a9897", "0x70d74856fecffed5a5bcbb3cc7bbaf506201fb54", "0x3b7881cb95cc2233402a772e8128e9c63863defd", "0x617b53ed3c9ff182dccab630ac6b52a7268240a2", "0xeebb584cfd58fc6f3955190fe558c01be0b75641"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x9aff9b13794bb30697f164b2d148a0540d7a9897"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x70d74856fecffed5a5bcbb3cc7bbaf506201fb54"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x3b7881cb95cc2233402a772e8128e9c63863defd"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0x617b53ed3c9ff182dccab630ac6b52a7268240a2"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0xeebb584cfd58fc6f3955190fe558c01be0b75641"
  is: delegation
  says: "this owner has only a delegation; its ECDSA key still acts"
  for: [notes]
- id: "home-peer"
  call: "0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9"
  fn: "peers(uint32)(bytes32)"
  args: [30380]
  is: "0x000000000000000000000000c3d4e9ac47d7f37bb07c2f8355bb4940dea3bbc3"
  says: "the contract on Somnia that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "the contract on Somnia locks 31.2 million SOMI and pays all of it out on a genuine message from here"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SOMI: three verifiers, four keys; a 3-of-5 Safe of keys can switch them; the run mints the supply again; Somnia's contract pays out its locked coins"
  claims: "d6eb186c456e1bb422c82d7e532881cbbcf7073fbe92d122a34b1c218924cb46"
related: []
---

## What happens

This contract is the LayerZero bridge of SOMI: it mints SOMI when a message from BNB Chain says so. It counts once three verifiers have signed it with ECDSA keys. Whoever recovers four keys mints SOMI at will. Sent home to Somnia, they release the 31.2 million SOMI locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 809,467 SOMI, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 3 chains; the run uses BNB Chain. Who can change it: 0x4da3f7bc, a Safe that needs 3 of 5 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x4da3f7bcb159480c9ce6357a35cc220459c2ca69
- Sourcify for 0x1b0f6590d21dc02b92ad3a7d00f8884dc4f1aed9: verified, name SomniaOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the four keys the verifiers need.
- Where forged SOMI can go: its home contract on Somnia locks 31.2 million SOMI and pays out to whoever sends SOMI home. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027). So a forger takes the originals too, not only new tokens.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).
