---
id: myoft-c20d9413-dvn-mint
format: 2
title: "Forged bridge messages mint TAC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc20d9413bb7c03cb147a5590960ddaf389afaaa4"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc20d9413bb7c03cb147a5590960ddaf389afaaa4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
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
  source: "0xc20d9413bb7c03cb147a5590960ddaf389afaaa4"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xc20d9413bb7c03cb147a5590960ddaf389afaaa4"
  fn: "symbol()(string)"
  is: "TAC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xc20d9413bb7c03cb147a5590960ddaf389afaaa4"
  fn: "totalSupply()(uint256)"
  is: 5163608967601000000000000
  says: "the supply here is 5,163,608 TAC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xc20d9413bb7c03cb147a5590960ddaf389afaaa4"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000000e7aeef4d4524bc5bcb1ccb4f38715a3c8d8944f"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc20d9413bb7c03cb147a5590960ddaf389afaaa4", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c20d9413bb7c03cb147a5590960ddaf389afaaa40000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with three required verifiers, no optional one"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xc20d9413bb7c03cb147a5590960ddaf389afaaa4"]
  is: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c20d9413bb7c03cb147a5590960ddaf389afaaa4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000000000000000000000000000000000000000000000"
  from: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c20d9413bb7c03cb147a5590960ddaf389afaaa4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "it is a Safe that needs 4 of its 6 owners"
  for: [notes]
- id: "owner"
  call: "0xc20d9413bb7c03cb147a5590960ddaf389afaaa4"
  fn: "owner()(address)"
  is: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
  fn: "getOwners()(address[])"
  is: ["0x97df5af9a70f1420e74c11531e8603683c291e59", "0xebb45142b73656824b3cf61b653f737fd758154d", "0x8bb484e9a49b12586fe3243f8bb364e9f61b3c2f", "0x13b76c2be8f7d750c7713160ac606bf810e2a59a", "0x0e25544ce588b125bf45634a734ce161fa6d12b5", "0x6ece2bdb904bcfcb46a3c41b760062e551039101"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x97df5af9a70f1420e74c11531e8603683c291e59"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0xebb45142b73656824b3cf61b653f737fd758154d"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x8bb484e9a49b12586fe3243f8bb364e9f61b3c2f"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0x13b76c2be8f7d750c7713160ac606bf810e2a59a"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0x0e25544ce588b125bf45634a734ce161fa6d12b5"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-6"
  code: "0x6ece2bdb904bcfcb46a3c41b760062e551039101"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0d19c22cfabd35ff675bb13fdc56f8d733adbfb/minter-homes-2/README.md"
  says: "TAC's chain locks 3.1 billion TAC, reached over BNB Chain; the second step is refused today"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TAC: three verifiers, three keys; a 4-of-6 Safe can switch them; TAC's chain locks 3.1B, and the last step there is refused today"
  claims: "5167fea2ad2dc791f499120bac3760898c88aee2b51f212be8dc478dc827485e"
related: []
---

## What happens

This LayerZero bridge mints TAC when a message from BNB Chain says so. It counts once three verifiers have signed it with ECDSA keys. Whoever recovers three keys mints TAC at will. The 3.1 billion TAC locked on TAC's chain can be released with them once the way home reopens.

## Evidence

- [Its code](https://etherscan.io/address/0xc20d9413bb7c03cb147a5590960ddaf389afaaa4#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 5,163,608 TAC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain; the run uses BNB Chain. Who can change it: 0x592e0d5f, a Safe that needs 4 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,493 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x592e0d5f382e83406eadc6532a559a457aae7d3b
- Sourcify for 0xc20d9413bb7c03cb147a5590960ddaf389afaaa4: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The token's own code adds nothing to the library's mint: no cap and no limit.
- Another way in: four keys of that Safe can name other verifiers at once (switch), and are ECDSA too. The verifiers need three keys, so this is no shorter.
- Where forged TAC can go: TAC's own chain locks 3.1 billion TAC. The way there goes over BNB Chain, and needs no further key. Its second step is shut today: LayerZero's executor does not serve TAC's chain, so the quote is refused. No payout was run there (home). Another executor can be named, and LayerZero can serve the chain again.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
