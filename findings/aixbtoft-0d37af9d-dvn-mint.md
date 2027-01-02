---
id: aixbtoft-0d37af9d-dvn-mint
format: 2
title: "Forged bridge messages mint AIXBT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"
  name: "AixbtOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb8d39dd8aba3cc66eda686ea6a773dc08f257c1e"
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
  source: "0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"
  fn: "symbol()(string)"
  is: "AIXBT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"
  fn: "totalSupply()(uint256)"
  is: 8297377838830000000000000
  says: "the supply here is 8,297,377 AIXBT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000000d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000d37af9d8ae74f35f3a38bd2a08fcb29890ca6d200000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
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
- id: "quorum-58249a2e"
  call: "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"]
  is: "0xb8d39dd8aba3cc66eda686ea6a773dc08f257c1e"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb8d39dd8aba3cc66eda686ea6a773dc08f257c1e"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xb8d39dd8aba3cc66eda686ea6a773dc08f257c1e"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xb8d39dd8aba3cc66eda686ea6a773dc08f257c1e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [notes]
- id: "owner"
  call: "0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"
  fn: "owner()(address)"
  is: "0xb8d39dd8aba3cc66eda686ea6a773dc08f257c1e"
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
  call: "0xb8d39dd8aba3cc66eda686ea6a773dc08f257c1e"
  fn: "getOwners()(address[])"
  is: ["0x92dc0e3420450186262d05616870d692a5001bbe", "0x0025da5b5ae1f8e0430691b540768463ee8eba33", "0x124df9091fc59aae3e77361c7f9c6d566fb7de63", "0xb74f536e98ec5b41a94a8c7d1973c0a3885d6b6c", "0xaf42fab78f548a67f000690f3d75b45a586482bc"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x92dc0e3420450186262d05616870d692a5001bbe"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x0025da5b5ae1f8e0430691b540768463ee8eba33"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x124df9091fc59aae3e77361c7f9c6d566fb7de63"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0xb74f536e98ec5b41a94a8c7d1973c0a3885d6b6c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0xaf42fab78f548a67f000690f3d75b45a586482bc"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home-peer"
  call: "0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000000d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2"
  says: "the contract on Base that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "the contract on Base locks 8.3 million AIXBT and pays all of it out on a genuine message from here"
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
  note: "tools/verify_card.py, another model, from --prepare: AIXBT: four verifiers, four keys; a 3-of-5 Safe of keys can switch them; the run mints the supply again; Base's contract pays out its locked tokens"
  claims: "d0820dd5ef59b057feeac217cf90311587ec6365c3826f72dd4822b5e5cd9815"
related: []
---

## What happens

This contract is the LayerZero bridge of AIXBT: it mints AIXBT when a message from Base says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints AIXBT at will. Sent home to Base, they release the 8.3 million AIXBT locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 8,297,377 AIXBT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain; the run uses Base. Who can change it: 0xb8d39dd8, a Safe that needs 3 of 5 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,526 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xb8d39dd8aba3cc66eda686ea6a773dc08f257c1e
- Sourcify for 0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2: verified, name AixbtOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the four keys the verifiers need.
- Where forged AIXBT can go: its home contract on Base locks 8.3 million AIXBT and pays out to whoever sends AIXBT home. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027). So a forger takes the originals too, not only new tokens.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).
