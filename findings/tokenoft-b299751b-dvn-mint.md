---
id: tokenoft-b299751b-dvn-mint
format: 2
title: "Forged LayerZero messages mint STAR without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint STAR at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb299751b088336e165da313c33e3195b8c6663a6"
  name: "TokenOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb299751b088336e165da313c33e3195b8c6663a6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x52b8d50b50a7eb198cec50b126ff9d741b394c1c"
value:
  usd: 196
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
  source: "0xb299751b088336e165da313c33e3195b8c6663a6"
  file: "@layerzerolabs/solidity-examples/contracts/token/oft/OFT.sol"
  line: 34
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0xb299751b088336e165da313c33e3195b8c6663a6"
  fn: "token()(address)"
  is: "0xb299751b088336e165da313c33e3195b8c6663a6"
  says: "it is the token itself, STAR"
  for: [what]
- id: "supply"
  call: "0xb299751b088336e165da313c33e3195b8c6663a6"
  fn: "totalSupply()(uint256)"
  is: 6611874458312032351289056
  says: "the supply here is 6,611,874 STAR"
  for: [evidence-3, notes]
- id: "remote"
  call: "0xb299751b088336e165da313c33e3195b8c6663a6"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [110]
  is: "0xc14a29474dec256935d070d5c7194893b9ef2088b299751b088336e165da313c33e3195b8c6663a6"
  says: "a sender is trusted on Arbitrum"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0xb299751b088336e165da313c33e3195b8c6663a6"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0xb299751b088336e165da313c33e3195b8c6663a6"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000b299751b088336e165da313c33e3195b8c6663a6000000000000000000000000000000000000000000000000000000000000006e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts once four verifiers confirm it"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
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
- id: "owner"
  call: "0xb299751b088336e165da313c33e3195b8c6663a6"
  fn: "owner()(address)"
  is: "0x52b8d50b50a7eb198cec50b126ff9d741b394c1c"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0x52b8d50b50a7eb198cec50b126ff9d741b394c1c"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0x52b8d50b50a7eb198cec50b126ff9d741b394c1c"
  min: 3
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0xb299751b088336e165da313c33e3195b8c6663a6"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x52b8d50b50a7eb198cec50b126ff9d741b394c1c"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0xb299751b088336e165da313c33e3195b8c6663a6"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt"
  says: "the run on a fork: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/Lz1Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/routes.txt"
  says: "every chain with a trusted sender, the verifiers each needs and their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/lz1routes.py"
  says: "the script that read them"
  for: [notes]
- id: "usdt-held"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb299751b088336e165da313c33e3195b8c6663a6"]
  is: 195728700
  says: "it holds 195.7287 USDT, the three payments below together"
  for: [whose, notes]
- id: "usdt-in-1"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000068841a1806ff291314946eebd0cda8b348e73d6d", "0x000000000000000000000000b299751b088336e165da313c33e3195b8c6663a6"]
  from: 19399009
  to: 19399009
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000009b55a0"
  says: "10.18 USDT paid in by 0x68841a18, not the owner"
  for: [whose, notes]
- id: "usdt-in-2"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000082103413ba3f48b955d4b10ef60e3fb4ce506ff8", "0x000000000000000000000000b299751b088336e165da313c33e3195b8c6663a6"]
  from: 19418335
  to: 19418335
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000005f5e100"
  says: "100 USDT paid in by 0x82103413, not the owner"
  for: [whose, notes]
- id: "usdt-in-3"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000f89d7b9c864f589bbf53a82105107622b35eaa40", "0x000000000000000000000000b299751b088336e165da313c33e3195b8c6663a6"]
  from: 19640199
  to: 19640199
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000005195e9c"
  says: "85.55 USDT paid in by 0xf89d7b9c, not the owner"
  for: [whose, notes]
- id: "lz-endpoint-owner"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the endpoint, which sets the default library version"
  for: [notes]
- id: "lz-threshold"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "threshold()(uint256)"
  is: 5
  says: "it acts on five of its signers' signatures"
  for: [notes]
- id: "lz-signers"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "totalSigners()(uint256)"
  is: 9
  says: "it has nine signers"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Arbitrum route needs DVNs of quorum 2+2+1+1 (verifiers, quorum checks), run-1 minted 6,611,874 STAR and refused one short; owner plain key passes setConfig, others refused"
  claims: "10417933c92a8abad976b6687ea9b3c8f4f25460e8e82d9253ee1c0e85e46dba"
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Arbitrum route needs DVNs of quorum 2+2+1+1 (verifiers, quorum checks), run-1 minted 6,611,874 STAR and refused one short; owner plain key passes setConfig, others refused"
  claims: "881bcf628227ca4eab923a4f2008af0b0923c7dcf7696cc494cd8fb05500670f"
related: []
---

## What happens

This LayerZero v1 bridge mints STAR when a message from Arbitrum says so. Six forged verifier keys on that route are enough, or one forged key of the owner, which can switch the verifiers first. Either way a quantum attacker mints STAR at will.

## Evidence

- [Its code](https://etherscan.io/address/0xb299751b088336e165da313c33e3195b8c6663a6#code) mints whatever amount a delivered transfer states.
- [One plain key](https://etherscan.io/address/0x52b8d50b50a7eb198cec50b126ff9d741b394c1c) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Arbitrum through once four have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt), test keys in the verifiers' place mint 6,611,874 STAR, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f, which takes a packet once the app's DVNs verify it; the executor then calls commitVerification, which delivers it through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (OFT.sol line 34). The route from Arbitrum needs four verifiers: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; together they need six keys. A trusted sender is set for one chain only, Arbitrum (110). A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: the owner, a plain key that has sent 3 transactions, sets the verifiers through the app's setConfig. That is one key, fewer than the route's six (switch, refused from another account). The app pins no library of its own (routes), so it follows the endpoint's default, which LayerZero's OneSig 0xbe010a7e, five of nine, sets (lz-endpoint-owner, lz-threshold): more keys than the owner's.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 13,526 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x52b8d50b50a7eb198cec50b126ff9d741b394c1c
- Sourcify for 0xb299751b088336e165da313c33e3195b8c6663a6: verified, name TokenOFT
- value at block 26,740,000: 0.00 ETH + 1 priced token = $196
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Whose: the $196 is 195.7287 USDT (usdt-held), exactly three payments in blocks 19,399,009, 19,418,335 and 19,640,199 from 0x68841a18, 0x82103413 and 0xf89d7b9c (usdt-in-1 to 3). None is the owner, 0x52b8d50b, and nothing shows the team paid it in, so it is read as users'.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 110. Runs: Arbitrum (run). Not run: the other routes, which need as many keys or more, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293 (#7467): every open route read; the front names the owner's one key, which can switch the verifiers first (#7194).
