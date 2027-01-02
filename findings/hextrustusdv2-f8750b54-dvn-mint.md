---
id: hextrustusdv2-f8750b54-dvn-mint
format: 2
title: "Forged bridge messages mint USDX without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xf8750b54d86be7ae9e32b4a0c826811198d63313"
  name: "HexTrustUSDV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf8750b54d86be7ae9e32b4a0c826811198d63313#code
  proxy_of: "0xce2d107b6046e61a651484b4ee65023d89a42d7b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb8ce31ad8bad26e88db17e68f695c64f67ad31eb"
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
  source: "0xce2d107b6046e61a651484b4ee65023d89a42d7b"
  file: "contracts/HexTrustUSDV2.sol"
  line: 114
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xf8750b54d86be7ae9e32b4a0c826811198d63313"
  fn: "token()(address)"
  is: "0xf8750b54d86be7ae9e32b4a0c826811198d63313"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xf8750b54d86be7ae9e32b4a0c826811198d63313"
  fn: "symbol()(string)"
  is: "USDX"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xf8750b54d86be7ae9e32b4a0c826811198d63313"
  fn: "totalSupply()(uint256)"
  is: 666255778994079065439219
  says: "the supply here is 666,255 USDX"
  for: [evidence-3, notes]
- id: peer
  call: "0xf8750b54d86be7ae9e32b4a0c826811198d63313"
  fn: "peers(uint32)(bytes32)"
  args: [30295]
  is: "0x0000000000000000000000004a771cc1a39fdd8aa08b8ea51f7fd412e73b3d2b"
  says: "a sender is set for Flare, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf8750b54d86be7ae9e32b4a0c826811198d63313", 30295]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Flare counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f8750b54d86be7ae9e32b4a0c826811198d633130000000000000000000000000000000000000000000000000000000000007657"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Flare counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xf8750b54d86be7ae9e32b4a0c826811198d63313"]
  is: "0xb8ce31ad8bad26e88db17e68f695c64f67ad31eb"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f8750b54d86be7ae9e32b4a0c826811198d63313000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000765700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb8ce31ad8bad26e88db17e68f695c64f67ad31eb"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f8750b54d86be7ae9e32b4a0c826811198d63313000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000765700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0xb8ce31ad8bad26e88db17e68f695c64f67ad31eb"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0xb8ce31ad8bad26e88db17e68f695c64f67ad31eb"
  min: 25
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/MintersBelow.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: app-owner
  call: "0xf8750b54d86be7ae9e32b4a0c826811198d63313"
  fn: "owner()(address)"
  is: "0xb8ce31ad8bad26e88db17e68f695c64f67ad31eb"
  says: "that account owns this contract too"
  for: [what, notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: USDX mints at HexTrustUSDV2.sol:114; our rerun minted the 666,255 supply again on one verifier, two test keys, and refused the message with no verifier; the delegate is a plain key."
  claims: "917ea6258f06a4e22bc7c0d70f66cb8b1f5cbbfd66d90efefc1d2567d32dfb54"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1 route re-read: one verifier with quorum 2, so 2 keys, as the front says; delegate = owner 0xb8ce31ad is a plain key (nonce 25, checked), switch works, stranger reverts; run-one-key mints."
  claims: "6dc26f603afefaf5331b8a1a1865a8b56bdcbe3ba0091d411f50e6f3a69f4e22"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

USDX is a LayerZero token: it mints USDX when a message from Flare says so. The message counts once one verifier has signed it with ECDSA keys. With two keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker doubles the supply, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0xf8750b54d86be7ae9e32b4a0c826811198d63313#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Flare through once one verifier has signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt), test keys in the verifiers' place mint 666,255 USDX. Before, the supply was 666,255.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at HexTrustUSDV2.sol line 114. On the route run, Flare, that takes one required verifier, no optional one: 0x589dedbd. Together they need two keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xb8ce31ad, a plain account, sets the verifiers. It has sent 25 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 163 bytes
- EIP-1967 implementation slot at block 26,738,500: 0xce2d107b6046e61a651484b4ee65023d89a42d7b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,738,500: 0xb8ce31ad8bad26e88db17e68f695c64f67ad31eb
- the verified source of 0xce2d107b6046e61a651484b4ee65023d89a42d7b can upgrade: _authorizeUpgrade in HexTrustUSDV2 does not always revert
- Sourcify for 0xf8750b54d86be7ae9e32b4a0c826811198d63313: verified, name ERC1967Proxy
- Sourcify for 0xce2d107b6046e61a651484b4ee65023d89a42d7b: verified, name HexTrustUSDV2
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 666,255 USDX; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0xb8ce31ad owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: confirmed for #6671 by a second reader, who reran the test on another node session: the supply minted again, one verifier short refused.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
