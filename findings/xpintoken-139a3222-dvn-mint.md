---
id: xpintoken-139a3222-dvn-mint
format: 2
title: "Forged bridge messages mint XPIN without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x139a3222df78494c9a9bcb732f9161d1bf890993"
  name: "XPINToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x139a3222df78494c9a9bcb732f9161d1bf890993#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x008a28809ddf6cf12edef360f9ab20f58c3c5ff7"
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
  source: "0x139a3222df78494c9a9bcb732f9161d1bf890993"
  file: "XPINToken.sol"
  line: 3334
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x139a3222df78494c9a9bcb732f9161d1bf890993"
  fn: "symbol()(string)"
  is: "XPIN"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x139a3222df78494c9a9bcb732f9161d1bf890993"
  fn: "totalSupply()(uint256)"
  is: 10000000000000000000000
  says: "the supply here is 10,000 XPIN"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x139a3222df78494c9a9bcb732f9161d1bf890993"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000031ad5113527b25de31a4c95355d1d49e312be911"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x139a3222df78494c9a9bcb732f9161d1bf890993", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000139a3222df78494c9a9bcb732f9161d1bf8909930000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  says: "a message from BNB Chain counts with one required verifier, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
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
  args: ["0x139a3222df78494c9a9bcb732f9161d1bf890993"]
  is: "0x008a28809ddf6cf12edef360f9ab20f58c3c5ff7"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000139a3222df78494c9a9bcb732f9161d1bf890993000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  from: "0x008a28809ddf6cf12edef360f9ab20f58c3c5ff7"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000139a3222df78494c9a9bcb732f9161d1bf890993000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0x008a28809ddf6cf12edef360f9ab20f58c3c5ff7"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x008a28809ddf6cf12edef360f9ab20f58c3c5ff7"
  min: 10
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x139a3222df78494c9a9bcb732f9161d1bf890993"
  fn: "owner()(address)"
  is: "0x008a28809ddf6cf12edef360f9ab20f58c3c5ff7"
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
- id: "credit-fn"
  source: "0x139a3222df78494c9a9bcb732f9161d1bf890993"
  file: "XPINToken.sol"
  line: 3327
  has: "function _credit("
  says: "the token's own credit function mints directly; no cap, pause or rate limit"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on BNB Chain the lockbox holds 10,000 XPIN and pays them to whoever sends XPIN home"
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
  note: "tools/verify_card.py, another model, from --prepare: BNB Chain needs three verifier keys (two verifiers), or one forged key of the delegate 0x008a2880, a plain key, which can switch the verifiers first; mint has no cap or pause."
  claims: "04d24e15dfd91edac108c9cbcdeab9124cf69532e468f58a03c1fca42036fd68"
related: []
---

## What happens

This LayerZero bridge mints XPIN when a message from BNB Chain says so. Three forged verifier keys on the route are enough, or one forged key of the delegate 0x008a2880, a plain key, which can switch the verifiers first. Sent home to BNB Chain, they release the 10,000 XPIN locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x139a3222df78494c9a9bcb732f9161d1bf890993#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x008a28809ddf6cf12edef360f9ab20f58c3c5ff7) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 10,000 XPIN, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at XPINToken.sol line 3334.

A sender is set for one chain, BNB Chain. Who can change it: 0x008a2880, a plain account that has sent 10 transactions, sets the verifiers and is also the owner.

A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the three keys the verifiers need.

The bridge mint is the token's own `_credit` (XPINToken.sol line 3334); no cap, pause or rate limit.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,860 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x008a28809ddf6cf12edef360f9ab20f58c3c5ff7
- Sourcify for 0x139a3222df78494c9a9bcb732f9161d1bf890993: verified, name XPINToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: BNB Chain is the only chain with a sender; its two verifiers need three keys.
- Fewest keys: three, through BNB Chain (verifiers, quorum-589dedbd, quorum-06559ee3); the delegate 0x008a2880 needs one key, fewer than that (delegate, switch).
- Guards: no cap, pause or rate limit on the bridge mint (credit-fn).
- Where forged XPIN can go: its lockbox on BNB Chain holds 10,000 XPIN and pays them to whoever sends XPIN home (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the mint guards and where forged XPIN can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
