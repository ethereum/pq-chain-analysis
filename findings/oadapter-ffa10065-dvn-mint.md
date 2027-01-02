---
id: oadapter-ffa10065-dvn-mint
format: 2
title: "Forged bridge messages mint USDai without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5"
  name: "OAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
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
  source: "0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5"
  file: "src/omnichain/OAdapter.sol"
  line: 80
  has: "_token.mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5"
  fn: "token()(address)"
  is: "0x0a1a1a107e45b7ced86833863f482bc5f4ed82ef"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x0a1a1a107e45b7ced86833863f482bc5f4ed82ef"
  fn: "symbol()(string)"
  is: "USDai"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x0a1a1a107e45b7ced86833863f482bc5f4ed82ef"
  fn: "totalSupply()(uint256)"
  is: 5569437557000000000000
  says: "the supply here is 5,569 USDai"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000ffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5"]
  is: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 3 owners"
  for: [notes]
- id: "owner"
  call: "0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5"
  fn: "owner()(address)"
  is: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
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
  call: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  fn: "getOwners()(address[])"
  is: ["0xe982b3f68981efea221f5b4f843757ded2c0a69c", "0x986868c921075f31514015e6ecdbb4a6526579b2", "0xd1affe275f09cd11bfdf38f3c9b85c016f47b75e"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0xe982b3f68981efea221f5b4f843757ded2c0a69c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x986868c921075f31514015e6ecdbb4a6526579b2"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0xd1affe275f09cd11bfdf38f3c9b85c016f47b75e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-module"
  call: "0x5f0bc72fb5952b2f3f2e11404398ed507b25841f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [["0x719fb18e31287ab36771ab3038575253502e41ab"], "0x0000000000000000000000000000000000000001"]
  says: "the Safe has one module, a Delay module"
  for: [notes]
- id: "module-member"
  call: "0x719fb18e31287ab36771ab3038575253502e41ab"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [["0xd12d9635c57c92d32ae389db4dc143bcbe57a6a4"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue orders for the Safe there"
  for: [notes]
- id: "module-wait"
  call: "0x719fb18e31287ab36771ab3038575253502e41ab"
  fn: "txCooldown()(uint256)"
  is: 604800
  says: "a queued order waits seven days"
  for: [notes]
- id: "module-member-need"
  call: "0xd12d9635c57c92d32ae389db4dc143bcbe57a6a4"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs three signatures"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0d19c22cfabd35ff675bb13fdc56f8d733adbfb/minter-homes-2/README.md"
  says: "on Arbitrum 630,547 USDai can come back, and the token there pays PYUSD for it one for one"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: USDai: three verifiers, four keys; a 3-of-3 Safe can switch them; its own _credit mints; on Arbitrum 630,547 can come back and be changed for PYUSD"
  claims: "30db443fbbe89f7eb6e57eedb11cd027890bfa34071ceedf956318bcb485d604"
related: []
---

## What happens

This contract is the LayerZero bridge of USDai: it mints USDai when a message from Arbitrum says so. It counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints USDai at will. Sent home to Arbitrum, they buy up to 630,547 PYUSD from the token.

## Evidence

- [Its code](https://etherscan.io/address/0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 5,569 USDai, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at OAdapter.sol line 80.

A sender is set for one chain; the run uses Arbitrum. Who can change it: 0x5f0bc72f, a Safe that needs 3 of 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 10,195 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x5f0bc72fb5952b2f3f2e11404398ed507b25841f
- Sourcify for 0xffa10065ce1d1c42fabc46e06b84ed8ffeb4bae5: verified, name OAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The adapter's rate limits apply to what is sent, not to what is minted: ten times today's supply is minted as well (home).
- A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the four keys the verifiers need. Another Safe, 0xd12d9635 (3 of 5), can queue an order for it, which runs after seven days.
- Where forged USDai can go: the token on Arbitrum gives PYUSD one for one to anyone. It accepts back no more than left for other chains, 630,547 USDai, and held 64.9 million PYUSD. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
