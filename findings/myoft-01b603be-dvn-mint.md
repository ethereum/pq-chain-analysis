---
id: myoft-01b603be-dvn-mint
format: 2
title: "Forged bridge messages mint RIF without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x01b603be3d545f096015741e6503440282bf45fb"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x01b603be3d545f096015741e6503440282bf45fb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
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
  source: "0x01b603be3d545f096015741e6503440282bf45fb"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x01b603be3d545f096015741e6503440282bf45fb"
  fn: "symbol()(string)"
  is: "RIF"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x01b603be3d545f096015741e6503440282bf45fb"
  fn: "totalSupply()(uint256)"
  is: 8739530115000000000000
  says: "the supply here is 8,739 RIF"
  for: [evidence-3, notes]
- id: "peer-solana"
  call: "0x01b603be3d545f096015741e6503440282bf45fb"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0xdd7ee74ef7a712ab6e61d59644eaa5448f460da409aaaffcfa9894417e51af1e"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "peer-base"
  call: "0x01b603be3d545f096015741e6503440282bf45fb"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000e5e851b01dd3eda24fde709a407db44555b6d1e0"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "peer-rootstock"
  call: "0x01b603be3d545f096015741e6503440282bf45fb"
  fn: "peers(uint32)(bytes32)"
  args: [30333]
  is: "0x0000000000000000000000009156935cd0c26ea9f50bef255f62bc88f94765a2"
  says: "a sender is set for Rootstock, so its messages are accepted"
  for: [what, notes]
- id: "peer"
  call: "0x01b603be3d545f096015741e6503440282bf45fb"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000e5e851b01dd3eda24fde709a407db44555b6d1e0"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [notes]
- id: "library-solana"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x01b603be3d545f096015741e6503440282bf45fb", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "library-base"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x01b603be3d545f096015741e6503440282bf45fb", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "library-rootstock"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x01b603be3d545f096015741e6503440282bf45fb", 30333]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Rootstock counts"
  for: [evidence-2, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x01b603be3d545f096015741e6503440282bf45fb", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [notes]
- id: "verifiers-solana"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000001b603be3d545f096015741e6503440282bf45fb00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with 2 required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "verifiers-base"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000001b603be3d545f096015741e6503440282bf45fb00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with 2 required verifiers, no optional one"
  for: [what, notes]
- id: "verifiers-rootstock"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000001b603be3d545f096015741e6503440282bf45fb000000000000000000000000000000000000000000000000000000000000767d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Rootstock counts with 2 required verifiers, no optional one"
  for: [what, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000001b603be3d545f096015741e6503440282bf45fb000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with 2 required verifiers, no optional one"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x01b603be3d545f096015741e6503440282bf45fb"]
  is: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000001b603be3d545f096015741e6503440282bf45fb000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000001b603be3d545f096015741e6503440282bf45fb000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-code"
  code: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, notes]
- id: "delegate-threshold"
  call: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x01b603be3d545f096015741e6503440282bf45fb"
  fn: "owner()(address)"
  is: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork for Arbitrum: minted with test keys, and refused with one verifier missing"
  for: [evidence-3, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
  fn: "getOwners()(address[])"
  is: ["0x9f5cc2fdd076abd7cfb62f06d1bfdbbc79ac8096", "0xa78c937844b27bec024f042dcbe5b85d2b7344f6", "0x31f4f9db93781d7027c798fb25e20accc5ff66ef"]
  says: "the owners of that Safe"
  for: [what, evidence-2, notes]
- id: "delegate-owner-1"
  code: "0x9f5cc2fdd076abd7cfb62f06d1bfdbbc79ac8096"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0xa78c937844b27bec024f042dcbe5b85d2b7344f6"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0x31f4f9db93781d7027c798fb25e20accc5ff66ef"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "only-oft"
  source: "0x01b603be3d545f096015741e6503440282bf45fb"
  file: "contracts/MyOFT.sol"
  line: 7
  has: "contract MyOFT is OFT {"
  says: "the token only extends OFT"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Rootstock the lockbox holds 9,603.08 RIF and pays them to whoever sends RIF home; Arbitrum, Base and Solana mint"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-df43-7447-9ae5-19ef0bb62391, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solana, Base and Rootstock need three verifier keys, or two keys of the delegate Safe 0x3ddce918, which can switch the verifiers first; Arbitrum needs four; sending RIF home releases 9,603.08 RIF."
  claims: "5bc641c3b5dd04820361cc967b5f8795999abaeb708960b675d98a7123a177a5"
related: []
---

## What happens

This LayerZero bridge mints RIF when a message from Solana, Base or Rootstock says so. Three forged verifier keys on the route from any are enough, or two keys of the delegate Safe 0x3ddce918, which can switch the verifiers first. Sent home to Rootstock, they release the 9,603 RIF locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x01b603be3d545f096015741e6503440282bf45fb#code) mints whatever amount a delivered message states.
- [Two keys of the Safe](https://etherscan.io/address/0x3ddce9188192516ec62f7ace14644a64b87330cb) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana, Base or Rootstock through once two have signed it; from Arbitrum four.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt) on the Arbitrum route, test keys in the verifiers' place mint 8,739 RIF, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 4 chains; the run uses Arbitrum. From Solana, Base or Rootstock two verifiers must sign, three keys in all; from Arbitrum two must sign, four keys. Who can change it: 0x3ddce918, a Safe that needs 2 of 3 owners, sets the verifiers; its three owners are plain keys (delegate-owners, delegate-owner-1 to 3).

A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the three keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol line 85); the token only extends OFT (line 7) and adds no cap, pause or rate limit.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,492 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x3ddce9188192516ec62f7ace14644a64b87330cb
- Sourcify for 0x01b603be3d545f096015741e6503440282bf45fb: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Solana, Base and Rootstock need two verifiers (three keys); Arbitrum two (four).
- Fewest keys: three, through Solana, Base or Rootstock (verifiers-solana, quorum-589dedbd, quorum-a59ba433); the delegate Safe 0x3ddce918 needs two keys, fewer than that (delegate, switch).
- Guards: no cap, pause or rate limit on the bridge mint (only-oft).
- Where forged RIF can go: its lockbox on Rootstock locks 9,603.08 RIF and pays them to whoever sends RIF home (home). Arbitrum, Base and Solana mint.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the Safe's owners, the mint guards and where forged RIF can go (#7428).
- 2027-01-02: every open route read; the card now names Solana, Base and Rootstock, whose two verifiers need three keys, the fewest (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
