---
id: contract-250c2d14-dvn-mint
format: 2
title: "Forged bridge messages mint nTBILL without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12#code
  proxy_of: "0xec4a9220f3bec8a60e9dc7d9cdc41351f954083a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xcec84cac23a659217f10ee2a9476d6c4a8901067"
value:
  usd: 6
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
  source: "0xec4a9220f3bec8a60e9dc7d9cdc41351f954083a"
  file: "contracts/NestVaultOFT.sol"
  line: 124
  has: "SHARE.enter(address(0), ERC20(address(0)), 0, _to, _amountLD);"
  says: "a delivered transfer mints vault shares for the amount the message states, with no assets paid in"
  for: [what, evidence-1]
- id: "token"
  call: "0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12"
  fn: "token()(address)"
  is: "0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9"
  fn: "symbol()(string)"
  is: "nTBILL"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xe72fe64840f4ef80e3ec73a1c749491b5c938cb9"
  fn: "totalSupply()(uint256)"
  is: 63990500395
  says: "the supply here is 63,990 nTBILL"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x3dffc47c3faf5e4b049e2ac17f7884ec3a3fadd86faecaaf71f1bd88a0dc81b5"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000250c2d14ed6376fb392fba1edd2cfd11d2bf7f1200000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with three required verifiers, no optional one"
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000250c2d14ed6376fb392fba1edd2cfd11d2bf7f12000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000250c2d14ed6376fb392fba1edd2cfd11d2bf7f12000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 6 owners"
  for: [notes]
- id: "owner"
  call: "0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12"
  fn: "owner()(address)"
  is: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of nTBILL: it mints nTBILL when a message from Solana says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers five keys mints nTBILL at will.

## Evidence

- [Its code](https://etherscan.io/address/0xec4a9220f3bec8a60e9dc7d9cdc41351f954083a#code) mints vault shares for whatever amount a delivered message states, with no assets paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 63,990 nTBILL, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain, and its own `_credit` (NestVaultOFT.sol line 124, which replaces the library's) has the vault mint shares with no assets paid in.

Peers are set for 2 chains; the run uses Solana. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xec4a9220f3bec8a60e9dc7d9cdc41351f954083a
- EIP-1967 admin slot at block 26,740,000: 0xcec84cac23a659217f10ee2a9476d6c4a8901067
- Sourcify for 0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan (a Similar Match only) for 0xec4a9220f3bec8a60e9dc7d9cdc41351f954083a: not verified; Etherscan shows only a Similar Match of 0x815fe33c3c356d03ae3e3c0955e69b4528fc49fa, a lead
- value at block 26,740,000: 0.00 ETH + 1 priced token = $6
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: the mint check moved from the library's `_credit` to the contract's own, which replaces it.
