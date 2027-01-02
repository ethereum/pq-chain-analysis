---
id: myoft-1e44f98c-dvn-mint
format: 2
title: "Forged bridge messages mint RBTC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e44f98cc78d505a61f63b26d13b116cf51dbb87#code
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
  source: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  fn: "symbol()(string)"
  is: "RBTC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  fn: "totalSupply()(uint256)"
  is: 5897000000000000
  says: "the supply here is 0.005897 RBTC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000441fcb23dfe8289cf572126fedcf450974adc891"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x1e44f98cc78d505a61f63b26d13b116cf51dbb87", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001e44f98cc78d505a61f63b26d13b116cf51dbb87000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "peer-solana"
  call: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x81f990563428345cbf2463569ab3cf0838a4a93d483ea059bf88583859a2e03f"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [notes]
- id: "library-solana"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x1e44f98cc78d505a61f63b26d13b116cf51dbb87", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [notes]
- id: "verifiers-solana"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001e44f98cc78d505a61f63b26d13b116cf51dbb8700000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with 2 required verifiers, no optional one"
  for: [notes]
- id: "peer-base"
  call: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000441fcb23dfe8289cf572126fedcf450974adc891"
  says: "a sender is set for Base, so its messages are accepted"
  for: [notes]
- id: "library-base"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x1e44f98cc78d505a61f63b26d13b116cf51dbb87", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [notes]
- id: "verifiers-base"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001e44f98cc78d505a61f63b26d13b116cf51dbb8700000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with 2 required verifiers, no optional one"
  for: [notes]
- id: "peer-rootstock"
  call: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  fn: "peers(uint32)(bytes32)"
  args: [30333]
  is: "0x0000000000000000000000005ca9fa3e15f0d6841a64e83722898b9a80df7a1e"
  says: "a sender is set for Rootstock, so its messages are accepted"
  for: [notes]
- id: "library-rootstock"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x1e44f98cc78d505a61f63b26d13b116cf51dbb87", 30333]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Rootstock counts"
  for: [notes]
- id: "verifiers-rootstock"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001e44f98cc78d505a61f63b26d13b116cf51dbb87000000000000000000000000000000000000000000000000000000000000767d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Rootstock counts with 2 required verifiers, no optional one"
  for: [notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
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
  args: ["0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"]
  is: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001e44f98cc78d505a61f63b26d13b116cf51dbb87000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001e44f98cc78d505a61f63b26d13b116cf51dbb87000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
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
  call: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  fn: "owner()(address)"
  is: "0x3ddce9188192516ec62f7ace14644a64b87330cb"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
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
  source: "0x1e44f98cc78d505a61f63b26d13b116cf51dbb87"
  file: "contracts/MyOFT.sol"
  line: 7
  has: "contract MyOFT is OFT {"
  says: "the token only extends OFT"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Rootstock the lockbox holds 3.642877 RBTC (native) and pays it to whoever sends RBTC home; Arbitrum, Base and Solana mint"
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
  note: "tools/verify_card.py, another model, from --prepare: All four routes need three verifier keys, or two keys of the delegate Safe 0x3ddce918, which can switch the verifiers first; sending RBTC home releases 3.642877 RBTC."
  claims: "d246557c598f85a24f0de22a30eda17d35da7fee1f14d8c90a361aa28ea65f62"
related: []
---

## What happens

This LayerZero bridge mints RBTC when a message from Arbitrum says so. Three forged verifier keys on the route from Arbitrum are enough, or two keys of the delegate Safe 0x3ddce918, which can switch the verifiers first. Sent home to Rootstock, they release the 3.642877 RBTC locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x1e44f98cc78d505a61f63b26d13b116cf51dbb87#code) mints whatever amount a delivered message states.
- [Two keys of the Safe](https://etherscan.io/address/0x3ddce9188192516ec62f7ace14644a64b87330cb) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 0.005897 RBTC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 4 chains; the run uses Arbitrum. Who can change it: 0x3ddce918, a Safe that needs 2 of 3 owners, sets the verifiers; its three owners are plain keys (delegate-owners, delegate-owner-1 to 3).

A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the three keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol line 85); the token only extends OFT (line 7) and adds no cap, pause or rate limit.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,492 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x3ddce9188192516ec62f7ace14644a64b87330cb
- Sourcify for 0x1e44f98cc78d505a61f63b26d13b116cf51dbb87: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Arbitrum, Solana, Base and Rootstock each need two verifiers (three keys).
- Fewest keys: three, through Arbitrum (verifiers, quorum-589dedbd, quorum-a59ba433); the delegate Safe 0x3ddce918 needs two keys, fewer than that (delegate, switch).
- Guards: no cap, pause or rate limit on the bridge mint (only-oft).
- Where forged RBTC can go: its lockbox on Rootstock locks 3.642877 RBTC (native) and pays it to whoever sends RBTC home (home). Arbitrum, Base and Solana mint.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the Safe's owners, the mint guards and where forged RBTC can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
