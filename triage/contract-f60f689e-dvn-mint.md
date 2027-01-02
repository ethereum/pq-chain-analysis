---
id: contract-f60f689e-dvn-mint
format: 2
title: "Forged bridge messages mint Dinari's tokenized stocks without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint dShares at will; one key can switch verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf60f689ec22fc2d485b3c734efe58538ccc28766#code
  proxy_of:
  copies: 1
  family:
  upgradeable: yes
  admin:
value:
  usd: 4716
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
  source: "0x7f026dbf0613014b36c7b0780e0fc923d9226fa2"
  file: "src/tokens/shares/retail/DShare.sol"
  line: 218
  has: "function mint(address to, uint256 value) external onlyRole(TOKEN_OPERATOR_ROLE) {"
  says: "a dShare mints for holders of TOKEN_OPERATOR_ROLE"
  for: [what, evidence-1]
- id: "operator-role"
  call: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  fn: "hasRole(address,uint8)(bool)"
  args: ["0xf60f689ec22fc2d485b3c734efe58538ccc28766", 2]
  is: true
  says: "the diamond, which keeps the dShares' roles, gives itself TOKEN_OPERATOR_ROLE (role 2)"
  for: [what, evidence-1, notes]
- id: "ac-nvda"
  call: "0x62ec03c917face0e6841afdafc166bf571e55e4f"
  fn: "accessControl()(address)"
  is: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  says: "NVDA takes its roles from this diamond"
  for: [what, evidence-1, notes]
- id: "ac-aapl"
  call: "0x68e670d2f9b792f034a1826cf4a8f180c9952cb6"
  fn: "accessControl()(address)"
  is: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  says: "so does AAPL"
  for: [what, notes]
- id: "ac-spcx"
  call: "0x9b4db2271eb1fa0aee1aba7ed55e51c38ce514a3"
  fn: "accessControl()(address)"
  is: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  says: "so does SPCX"
  for: [what, notes]
- id: "ac-amc"
  call: "0x800ee7b69dce0f6649bb0c879b468a665b1a44ce"
  fn: "accessControl()(address)"
  is: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  says: "so does AMC"
  for: [what, notes]
- id: "ac-nvd"
  call: "0x77eb61b64c333b11bfa69ac38cec99a0c38fa9d7"
  fn: "accessControl()(address)"
  is: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  says: "so does NVD"
  for: [what, notes]
- id: "dshare-beacon"
  storage: "0x62ec03c917face0e6841afdafc166bf571e55e4f"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000004062d9cbf85da2913880a3a5641cf05e85774f27"
  says: "NVDA is a beacon proxy of this beacon"
  for: [evidence-1, notes]
- id: "dshare-impl"
  call: "0x4062d9cbf85da2913880a3a5641cf05e85774f27"
  fn: "implementation()(address)"
  is: "0x7f026dbf0613014b36c7b0780e0fc923d9226fa2"
  says: "which runs the DShare code cited above"
  for: [what, evidence-1, notes]
- id: "receive-facet"
  call: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x13137d65"]
  is: "0x981e269a26fe253e0a418f6f40abac1ffab7c3cd"
  says: "lzReceive runs in this facet, whose code is unverified"
  for: [notes]
- id: "real-delivery"
  tx: "0x7048d5f8d11677f9bb2afd1c9e9e00ee7a153b4cce371ab941922c3bbe1d9e4f"
  to: "0x173272739bd7aa6e4e214714048a9fe699453059"
  ok: true
  says: "the delivery the message format was read from, which minted NVDA"
  for: [notes]
- id: "roles-admin"
  call: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  fn: "hasRole(address,uint8)(bool)"
  args: ["0x06b09f6008780771980bfe7d4bb821f5f1aa60a3", 0]
  is: true
  says: "the key 0x06b09f60 is the default admin of the dShares' roles"
  for: [notes]
- id: "beacon-owner"
  call: "0x4062d9cbf85da2913880a3a5641cf05e85774f27"
  fn: "owner()(address)"
  is: "0x06b09f6008780771980bfe7d4bb821f5f1aa60a3"
  says: "and the beacon's owner"
  for: [notes]
- id: "cut-facet"
  call: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x1f931c1c"]
  is: "0x5bf12a6e329a4e757af37cd6adc8e1ac4ed163eb"
  says: "the diamond has diamondCut, so its facets can be replaced"
  for: [upgradeable, notes]
- id: "symbol"
  call: "0x62ec03c917face0e6841afdafc166bf571e55e4f"
  fn: "symbol()(string)"
  is: "NVDA"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x62ec03c917face0e6841afdafc166bf571e55e4f"
  fn: "totalSupply()(uint256)"
  is: 21861328795000000000
  says: "the supply here is 21.86 NVDA"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xf60f689ec22fc2d485b3c734efe58538ccc28766"
  fn: "peers(uint32)(bytes32)"
  args: [30385]
  is: "0x000000000000000000000000f60f689ec22fc2d485b3c734efe58538ccc28766"
  says: "a sender is set for Dinari, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf60f689ec22fc2d485b3c734efe58538ccc28766", 30385]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Dinari counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f60f689ec22fc2d485b3c734efe58538ccc2876600000000000000000000000000000000000000000000000000000000000076b1"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000fc8080867e3f91d616d800bb63acc5a5cb32290e0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Dinari counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-fc808086"
  call: "0xfc8080867e3f91d616d800bb63acc5a5cb32290e"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xf60f689ec22fc2d485b3c734efe58538ccc28766"]
  is: "0x06b09f6008780771980bfe7d4bb821f5f1aa60a3"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f60f689ec22fc2d485b3c734efe58538ccc28766000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b10000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000fc8080867e3f91d616d800bb63acc5a5cb32290e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x06b09f6008780771980bfe7d4bb821f5f1aa60a3"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f60f689ec22fc2d485b3c734efe58538ccc28766000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b10000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000fc8080867e3f91d616d800bb63acc5a5cb32290e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x06b09f6008780771980bfe7d4bb821f5f1aa60a3"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x06b09f6008780771980bfe7d4bb821f5f1aa60a3"
  min: 1217
  says: "transactions it has sent"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/82daada9280b65ed080c83519476fd6d9b8970fb/message-minters-below-17/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/82daada9280b65ed080c83519476fd6d9b8970fb/message-minters-below-17/MintersBelow15.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Dinari diamond is the LayerZero bridge of its dShares, tokenized stocks such as NVDA, AAPL, SPCX, AMC and NVD: it mints them when a message from Dinari's chain says so. The message counts once two verifiers sign it with ECDSA keys. A quantum attacker who recovers three keys mints them at will.

## Evidence

- The diamond's code is unverified, but it holds the role that [mints dShares](https://etherscan.io/address/0x7f026dbf0613014b36c7b0780e0fc923d9226fa2#code), and the simulation below shows a delivered message minting.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Dinari through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/82daada9280b65ed080c83519476fd6d9b8970fb/message-minters-below-17/run-1.txt), test keys in the verifiers' place mint 21.86 NVDA, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The diamond's lzReceive runs in the unverified facet 0x981e269a; the message, read from a real delivery (tx 0x7048d5f8, block 25,823,609), is an asset id, a receiver and an amount in 9 decimals. The diamond then has the dShare mint: DShare mints for TOKEN_OPERATOR_ROLE (DShare.sol line 218), each dShare takes its roles from this diamond (accessControl), and the diamond gives itself that role. The five dShares checked here are NVDA, AAPL, SPCX, AMC and NVD; parithosh's list has this diamond minting 13 dShares in all.

This is the queue's review/ row 115, filed under #6611 on the census's ruling; that row's PQ-17 reading stays in the pool. The five tokens' own rows are not affected: their code has had no lzReceive since block 25,576,772, and their LayerZero mints run here.

Peers are set for 11 chains; the run uses Dinari. Who can change it: 0x06b09f60, a plain account that has sent 1,217 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 172 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan for 0xf60f689ec22fc2d485b3c734efe58538ccc28766: not verified
- value at block 26,740,000: 0.00 ETH + 1 priced token = $4,716
- `value.usd` is what the contract itself holds. The run minted NVDA's supply again; what dShares redeem for was not measured, and no pool they redeem from was read.
- The default admin of the dShares' roles, and the beacon's owner, is the plain key 0x06b09f60, also the endpoint delegate.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, the other dShares, and a pause by the team.

### Questions

- Whose is the priced token the diamond holds ($4,716): the operator's or users'?

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
