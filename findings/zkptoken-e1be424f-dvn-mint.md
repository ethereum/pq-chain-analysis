---
id: zkptoken-e1be424f-dvn-mint
format: 2
title: "Forged bridge messages mint ZKP without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe1be424f442d0687129128c6c38aace44f8c8dbc"
  name: "ZKPToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe1be424f442d0687129128c6c38aace44f8c8dbc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x06700c6cb6b3487ad2a493025fbff8653e646c21"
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
  source: "0xe1be424f442d0687129128c6c38aace44f8c8dbc"
  file: "lib/devtools/packages/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xe1be424f442d0687129128c6c38aace44f8c8dbc"
  fn: "token()(address)"
  is: "0xe1be424f442d0687129128c6c38aace44f8c8dbc"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xe1be424f442d0687129128c6c38aace44f8c8dbc"
  fn: "symbol()(string)"
  is: "ZKP"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xe1be424f442d0687129128c6c38aace44f8c8dbc"
  fn: "totalSupply()(uint256)"
  is: 926319424967581000000000000
  says: "the supply here is 926,319,425 ZKP"
  for: [evidence-3, notes]
- id: peer
  call: "0xe1be424f442d0687129128c6c38aace44f8c8dbc"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000d89b7dd376e671c124352267516bef1c2cc231a3"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe1be424f442d0687129128c6c38aace44f8c8dbc", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e1be424f442d0687129128c6c38aace44f8c8dbc0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-373a6e5c
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-58249a2e
  call: "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  fn: "quorum()(uint64)"
  is: 1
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
  args: ["0xe1be424f442d0687129128c6c38aace44f8c8dbc"]
  is: "0x06700c6cb6b3487ad2a493025fbff8653e646c21"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e1be424f442d0687129128c6c38aace44f8c8dbc000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x06700c6cb6b3487ad2a493025fbff8653e646c21"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e1be424f442d0687129128c6c38aace44f8c8dbc000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x06700c6cb6b3487ad2a493025fbff8653e646c21"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that account is a Safe that needs four of its owners"
  for: [notes]
- id: safe-owners
  call: "0x06700c6cb6b3487ad2a493025fbff8653e646c21"
  fn: "getOwners()(address[])"
  is: ["0xe373266daff59fc9e45cccf74d666799dee150d2", "0x2d5a2b3de7763c0a46f1117e935e9735e0c925d2", "0x48cabea757fd8bba8f8d68b7a0582b64647c84f1", "0x5989960d4899a12f4dc99d2ceb64e48cf679c28d", "0x186f8fd9f94ef667f0ede40bc42ca22ed459ea54"]
  says: "the Safe's 5 owners"
  for: [notes]
- id: safe-used
  call: "0x06700c6cb6b3487ad2a493025fbff8653e646c21"
  fn: "nonce()(uint256)"
  is: 3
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
  claims: "4f9cc9fe595498034ebd01c57ceb98275368fee2ebb843f99fec172bacaba67b"
related: [dvn-373a6e5c-dvn-ecdsa-signers, dvn-373a6e5c-rotate-signer-before-migrating, dvn-58249a2e-dvn-ecdsa-signers, dvn-58249a2e-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating]
---

## What happens

ZKP is a LayerZero token: it mints ZKP when a message from BNB Chain says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers three keys mints 73,680,575 ZKP with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0xe1be424f442d0687129128c6c38aace44f8c8dbc#code) mints whatever amount a delivered message states, up to its maximum supply.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 73,680,575 ZKP. Before, the supply was 926,319,425.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, BNB Chain, that takes three required verifiers, no optional one: 0x373a6e5c, 0x58249a2e, 0xa4fe5a5b. Together they need three keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x06700c6c, a Safe that needs four of five owners, sets the verifiers. The Safe has sent 3 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 16,020 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x06700c6cb6b3487ad2a493025fbff8653e646c21
- Sourcify for 0xe1be424f442d0687129128c6c38aace44f8c8dbc: verified, name ZKPToken
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 73,680,575 ZKP; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing, and one above the maximum supply.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
