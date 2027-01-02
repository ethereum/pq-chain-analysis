---
id: xdcoft-11a72d2a-dvn-mint
format: 2
title: "Forged bridge messages mint XDC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  name: "XDCOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x11a72d2a88468c09f1bb63fc729d8649e84275a9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0a3036a69a78f819fe811f4dbf500db7e7b749d4"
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
  source: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  fn: "symbol()(string)"
  is: "XDC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  fn: "totalSupply()(uint256)"
  is: 5875172790000000000000
  says: "the supply here is 5,875 XDC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x00000000000000000000000011a72d2a88468c09f1bb63fc729d8649e84275a9"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x11a72d2a88468c09f1bb63fc729d8649e84275a9", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000011a72d2a88468c09f1bb63fc729d8649e84275a9000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "peer-solana"
  call: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0xec064cc1027164b839a398f68c6e1838d07fa874d323df7f84b9c6da56eba77d"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [notes]
- id: "library-solana"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x11a72d2a88468c09f1bb63fc729d8649e84275a9", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [notes]
- id: "verifiers-solana"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000011a72d2a88468c09f1bb63fc729d8649e84275a900000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with 2 required verifiers, no optional one"
  for: [notes]
- id: "peer-base"
  call: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x00000000000000000000000011a72d2a88468c09f1bb63fc729d8649e84275a9"
  says: "a sender is set for Base, so its messages are accepted"
  for: [notes]
- id: "library-base"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x11a72d2a88468c09f1bb63fc729d8649e84275a9", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [notes]
- id: "verifiers-base"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000011a72d2a88468c09f1bb63fc729d8649e84275a900000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with 2 required verifiers, no optional one"
  for: [notes]
- id: "peer-xdc"
  call: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  fn: "peers(uint32)(bytes32)"
  args: [30365]
  is: "0x000000000000000000000000147bffe7074a1b70080e6698542d0d41500a87c3"
  says: "a sender is set for XDC, so its messages are accepted"
  for: [notes]
- id: "library-xdc"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x11a72d2a88468c09f1bb63fc729d8649e84275a9", 30365]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from XDC counts"
  for: [notes]
- id: "verifiers-xdc"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000011a72d2a88468c09f1bb63fc729d8649e84275a9000000000000000000000000000000000000000000000000000000000000769d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from XDC counts with 2 required verifiers, no optional one"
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
  args: ["0x11a72d2a88468c09f1bb63fc729d8649e84275a9"]
  is: "0x0a3036a69a78f819fe811f4dbf500db7e7b749d4"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000011a72d2a88468c09f1bb63fc729d8649e84275a9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0a3036a69a78f819fe811f4dbf500db7e7b749d4"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000011a72d2a88468c09f1bb63fc729d8649e84275a9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-code"
  code: "0x0a3036a69a78f819fe811f4dbf500db7e7b749d4"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, notes]
- id: "delegate-threshold"
  call: "0x0a3036a69a78f819fe811f4dbf500db7e7b749d4"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 2 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  fn: "owner()(address)"
  is: "0x0a3036a69a78f819fe811f4dbf500db7e7b749d4"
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
  call: "0x0a3036a69a78f819fe811f4dbf500db7e7b749d4"
  fn: "getOwners()(address[])"
  is: ["0x85a6d3e50f7a2ceb05aabfd69b6faa4b94526360", "0xc863a62fec96ab6879947b41ca5fff4de1f72228"]
  says: "the owners of that Safe"
  for: [what, evidence-2, notes]
- id: "delegate-owner-1"
  code: "0x85a6d3e50f7a2ceb05aabfd69b6faa4b94526360"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0xc863a62fec96ab6879947b41ca5fff4de1f72228"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "rate-setter"
  source: "0x11a72d2a88468c09f1bb63fc729d8649e84275a9"
  file: "contracts/XDCOFT.sol"
  line: 16
  has: "function setRateLimits(RateLimitConfig[] memory _rateLimitConfigs) external onlyOwner {"
  says: "it adds only a rate-limit setter; the bridge credit is the library's, with no limit"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on XDC the lockbox holds 17,851.70 XDC (native) and pays it to whoever sends XDC home; Arbitrum, Base and Solana mint"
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
  note: "tools/verify_card.py, another model, from --prepare: All four routes need three verifier keys (two verifiers), or two keys of the delegate Safe 0x0a3036a6, which can switch the verifiers first; no cap or pause on the mint."
  claims: "2cdc65b7b68024b7e96c04e74bce7aa41fb9bdc65c534eb4676f15dd1e7535ab"
related: []
---

## What happens

This LayerZero bridge mints XDC when a message from Arbitrum says so. Three forged verifier keys on the route from Arbitrum are enough, or two keys of the delegate Safe 0x0a3036a6, which can switch the verifiers first. Sent home to XDC, they release the 17,851 XDC locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x11a72d2a88468c09f1bb63fc729d8649e84275a9#code) mints whatever amount a delivered message states.
- [Two keys of the Safe](https://etherscan.io/address/0x0a3036a69a78f819fe811f4dbf500db7e7b749d4) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 5,875 XDC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 4 chains; the run uses Arbitrum. Who can change it: 0x0a3036a6, a Safe that needs 2 of 2 owners, sets the verifiers; its two owners are plain keys (delegate-owners, delegate-owner-1 to 2).

A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the three keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol line 85); XDCOFT inherits a rate limiter but only adds its setter (rate-setter), and the bridge path calls no limit. No cap or pause.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 13,651 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x0a3036a69a78f819fe811f4dbf500db7e7b749d4
- Sourcify for 0x11a72d2a88468c09f1bb63fc729d8649e84275a9: verified, name XDCOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Arbitrum, Solana, Base and XDC each need two verifiers (three keys).
- Fewest keys: three, through Arbitrum (verifiers, quorum-589dedbd, quorum-a59ba433); the delegate Safe 0x0a3036a6 needs two keys, fewer than that (delegate, switch).
- Guards: no cap, pause or rate limit on the bridge mint (rate-setter).
- Where forged XDC can go: its lockbox on XDC locks 17,851.70 XDC (native) and pays it to whoever sends XDC home (home). Arbitrum, Base and Solana mint.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the Safe's owners, the mint guards and where forged XDC can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
