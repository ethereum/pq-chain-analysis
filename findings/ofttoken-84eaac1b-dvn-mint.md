---
id: ofttoken-84eaac1b-dvn-mint
format: 2
title: "Forged bridge messages mint CAMP without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"
  name: "OFTToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcc3eb2fff2e1ac23c1bcb253e18e2df2773e284a"
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"
  fn: "symbol()(string)"
  is: "CAMP"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"
  fn: "totalSupply()(uint256)"
  is: 5431279171739076000000000000
  says: "the supply here is 5,431,279,171 CAMP"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"
  fn: "peers(uint32)(bytes32)"
  args: [30381]
  is: "0x00000000000000000000000040368666eff4add443cef30bbad2eacae5f2cbe8"
  says: "a sender is set for Camp, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc", 30381]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Camp counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000084eaac1b2dc3f84d92ff84c3ec205b1fa74671fc00000000000000000000000000000000000000000000000000000000000076ad"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Camp counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"]
  is: "0xcc3eb2fff2e1ac23c1bcb253e18e2df2773e284a"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000084eaac1b2dc3f84d92ff84c3ec205b1fa74671fc000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076ad0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcc3eb2fff2e1ac23c1bcb253e18e2df2773e284a"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000084eaac1b2dc3f84d92ff84c3ec205b1fa74671fc000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076ad0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xcc3eb2fff2e1ac23c1bcb253e18e2df2773e284a"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xcc3eb2fff2e1ac23c1bcb253e18e2df2773e284a"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes]
- id: "owner"
  call: "0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"
  fn: "owner()(address)"
  is: "0xcc3eb2fff2e1ac23c1bcb253e18e2df2773e284a"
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
  call: "0xcc3eb2fff2e1ac23c1bcb253e18e2df2773e284a"
  fn: "getOwners()(address[])"
  is: ["0xa703218f6b271fdbb98133433b7fb27d5b71e113", "0x9f3319b10d342d2e3e9e91de3b3db117c73e4deb", "0x1964e16b5e5f3803acc9260456dcc9c6388a12a2"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0xa703218f6b271fdbb98133433b7fb27d5b71e113"
  is: delegation
  says: "this owner has only a delegation; its ECDSA key still acts"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x9f3319b10d342d2e3e9e91de3b3db117c73e4deb"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x1964e16b5e5f3803acc9260456dcc9c6388a12a2"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home-peer"
  call: "0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"
  fn: "peers(uint32)(bytes32)"
  args: [30381]
  is: "0x00000000000000000000000040368666eff4add443cef30bbad2eacae5f2cbe8"
  says: "the contract on Camp that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "the contract on Camp locks 5.4 billion CAMP and pays all of it out on a genuine message from here"
  for: [what, notes]
- id: "home-shut"
  call: "0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"
  data: "0x3b6f743b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000076ad00000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000160003010011010000000000000000000000000003d0900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xc3baa0b700000000000000000000000000000000000000000000000000000000000076ad"
  says: "a quote to send CAMP home is refused: LayerZero's executor does not serve that chain"
  for: [what, notes]
- id: "stray"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000ff8cb6e1932c614e0ea57fe0258c982ed3fe51bc", "0x00000000000000000000000084eaac1b2dc3f84d92ff84c3ec205b1fa74671fc"]
  from: 23228209
  to: 23228209
  min: 1
  has: "00000000000000000000000000000000000000000000000000000000004c4b40"
  says: "0xff8cb6e1 sent this contract 5 USDT, all it holds that has a price"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: CAMP: two verifiers, three keys; a 2-of-3 Safe of keys can switch them; the run mints the supply again; Camp's lock pays out, but the way home is shut today"
  claims: "95b88077868fe2224b51a92797f3dbfb5956ae4dce13f41e805d0351d5da9eac"
related: []
---

## What happens

This contract is the LayerZero bridge of CAMP: it mints CAMP when a message from Camp says so. It counts once two verifiers have signed it with ECDSA keys. Whoever recovers three keys mints CAMP at will. The 5.4 billion CAMP locked on Camp can be released with them once the way home reopens.

## Evidence

- [Its code](https://etherscan.io/address/0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Camp through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 5,431,279,171 CAMP, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain; the run uses Camp. Who can change it: 0xcc3eb2ff, a Safe that needs 2 of 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 13,429 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xcc3eb2fff2e1ac23c1bcb253e18e2df2773e284a
- Sourcify for 0x84eaac1b2dc3f84d92ff84c3ec205b1fa74671fc: verified, name OFTToken
- value at block 26,740,000: 0.00 ETH + 1 priced token = $5
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the three keys the verifiers need.
- Where forged CAMP can go: its home contract on Camp locks 5.4 billion CAMP and pays out to whoever sends CAMP home, with no further key (home). The way home is shut today: LayerZero's executor does not serve Camp, so the quote to send is refused (home-shut). The delegate can name another executor, and LayerZero can serve Camp again.
- Whose money: the 5 USDT here came from 0xff8cb6e1, in one payment that nothing asked for (stray). That account is not the owner, so it is read as a user's.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).
