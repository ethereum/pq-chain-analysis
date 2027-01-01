---
id: oftburnselfmint-07104f96-dvn-mint
format: 2
title: "A forged message could mint CADC once its bridge has a sender again"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x07104f969780d32cb0a4be3dd973c6f5e8274409"
  name: "OFTBurnSelfMint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x07104f969780d32cb0a4be3dd973c6f5e8274409#code
  proxy_of: "0xf67c8314056c1a124ebee1ec798d4b9824e99b97"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x20ff449979b4d1d5f18b2dec5c82e2a01a74e991"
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
  source: "0xf67c8314056c1a124ebee1ec798d4b9824e99b97"
  file: "node_modules/@layerzerolabs/oft-upgradeable-evm-contracts/contracts/extended/OFTBurnMintExtendedRBACUpgradeable.sol"
  line: 127
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: token
  call: "0x07104f969780d32cb0a4be3dd973c6f5e8274409"
  fn: "token()(address)"
  is: "0xcadc0acd4b445166f12d2c07eac6e2544fbe2eef"
  says: "the token this adapter mints"
  for: [what]
- id: symbol
  call: "0xcadc0acd4b445166f12d2c07eac6e2544fbe2eef"
  fn: "symbol()(string)"
  is: "CADC (Deprecated)"
  says: "the token's symbol marks it deprecated"
  for: [what, notes]
- id: supply
  call: "0xcadc0acd4b445166f12d2c07eac6e2544fbe2eef"
  fn: "totalSupply()(uint256)"
  is: 798488249884842320175002
  says: "the supply of CADC is 798,488"
  for: [evidence-3, notes]
- id: peer
  call: "0x07104f969780d32cb0a4be3dd973c6f5e8274409"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x07104f969780d32cb0a4be3dd973c6f5e8274409", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000007104f969780d32cb0a4be3dd973c6f5e827440900000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Base counts with two required verifiers and one of three optional ones"
  for: [what, evidence-2, justification]
- id: admin-role
  call: "0x07104f969780d32cb0a4be3dd973c6f5e8274409"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x3f09aa24004082a1fa799517a6cb32233cb387fe"]
  is: true
  says: "0x3f09aa24 holds the default admin role, which setPeer requires"
  for: [what, action, notes]
- id: admin-key
  code: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  is: "empty"
  says: "that admin is a plain key"
  for: [what, notes]
- id: reopen
  call: "0x07104f969780d32cb0a4be3dd973c6f5e8274409"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075e800000000000000000000000007104f969780d32cb0a4be3dd973c6f5e8274409"
  from: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  is: "0x"
  says: "called by that admin, the contract takes a sender for Base again"
  for: [what, notes]
- id: reopen-other
  call: "0x07104f969780d32cb0a4be3dd973c6f5e8274409"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075e800000000000000000000000007104f969780d32cb0a4be3dd973c6f5e8274409"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: is-minter
  call: "0xcadc0acd4b445166f12d2c07eac6e2544fbe2eef"
  fn: "isMinter(address)(bool)"
  args: ["0x07104f969780d32cb0a4be3dd973c6f5e8274409"]
  is: true
  says: "CADC lets the adapter mint"
  for: [what, notes]
- id: allowance
  call: "0xcadc0acd4b445166f12d2c07eac6e2544fbe2eef"
  fn: "minterAllowance(address)(uint256)"
  args: ["0x07104f969780d32cb0a4be3dd973c6f5e8274409"]
  is: 74983244000000000000
  says: "up to 74.98 CADC more"
  for: [what, evidence-3, notes]
- id: master-minter
  call: "0xcadc0acd4b445166f12d2c07eac6e2544fbe2eef"
  fn: "masterMinter()(address)"
  is: "0x3e30d340c83d068d632e11b5a30507ce973d7700"
  says: "the account that sets minters and their allowances"
  for: [evidence-3, notes]
- id: master-threshold
  call: "0x3e30d340c83d068d632e11b5a30507ce973d7700"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 signatures"
  for: [evidence-3, notes]
- id: master-owners
  call: "0x3e30d340c83d068d632e11b5a30507ce973d7700"
  fn: "getOwners()(address[])"
  is: ["0x16662303fc0ea5c4b12fccf493aeb22c884ad062", "0x568b35d8c100d07293cc59c8d9dd9a7ebdc22ed5", "0xb8149afcce866f62c310a289a93e8442faab51e9"]
  says: "of these 3 owners"
  for: [evidence-3, notes]
- id: raise
  call: "0xcadc0acd4b445166f12d2c07eac6e2544fbe2eef"
  data: "0x4e44d95600000000000000000000000007104f969780d32cb0a4be3dd973c6f5e827440900000000000000000000000000000000000000000000d3c21bcecceda1000000"
  from: "0x3e30d340c83d068d632e11b5a30507ce973d7700"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "called by that Safe, CADC raises the adapter's allowance"
  for: [evidence-3, notes]
- id: raise-other
  call: "0xcadc0acd4b445166f12d2c07eac6e2544fbe2eef"
  data: "0x4e44d95600000000000000000000000007104f969780d32cb0a4be3dd973c6f5e827440900000000000000000000000000000000000000000000d3c21bcecceda1000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-373a6e5c
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x07104f969780d32cb0a4be3dd973c6f5e8274409"]
  is: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000007104f969780d32cb0a4be3dd973c6f5e8274409000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000007104f969780d32cb0a4be3dd973c6f5e8274409000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: delegate-sent
  nonce: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  min: 14
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/ca10cedb4d5b35d131ef138ccf6a25b2aa0b011e/message-minters-below/run-5.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/ca10cedb4d5b35d131ef138ccf6a25b2aa0b011e/message-minters-below/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Base route: 2 required (589dedbd, a59ba433) plus 1 of 3 optional DVNs = 4 ECDSA keys; plain-key admin reopens the peer and delegate switches verifiers; 74.98 CADC allowance matches run-5."
  claims: "15272809f48a6fa16c663c8623bb1c7be3198c29ddbc2f85879b4e4d62a48987"
related: [dvn-373a6e5c-dvn-ecdsa-signers, dvn-373a6e5c-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This contract is the LayerZero bridge of CADC: it mints CADC on a message from Base. Its sender for Base is the zero value today, but its admin, a plain key, can set one in one call. Then four keys recovered by a quantum attacker mint what the token still lets it mint.

## Evidence

- [Its code](https://etherscan.io/address/0x07104f969780d32cb0a4be3dd973c6f5e8274409#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once three verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/ca10cedb4d5b35d131ef138ccf6a25b2aa0b011e/message-minters-below/run-5.txt), the admin sets a sender again and test keys in the verifiers' place mint 74.98 CADC, all of its minter allowance left; a 2-of-3 Safe can raise that allowance.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at OFTBurnMintExtendedRBACUpgradeable.sol line 127. On the route run, Base, that takes two required verifiers and one of three optional ones: 0x589dedbd, 0xa59ba433, 0x373a6e5c. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA. The sender for Base is the zero value, so a delivery is refused today. Its admin 0x3f09aa24, a plain key, holds the default admin role and can set one again. CADC is a FiatToken: the adapter may mint 74.98 CADC more, and the master minter 0x3e30d340, a Safe that needs 2 of 3 owners, can raise that.

Who can change it: 0x3f09aa24, a plain account, sets the verifiers. It has sent 14 transactions.

Rating: the route is shut today, but its admin can reopen it with one call, so it is rated as open: one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 880 bytes
- EIP-1967 implementation slot at block 26,738,500: 0xf67c8314056c1a124ebee1ec798d4b9824e99b97
- EIP-1967 admin slot at block 26,738,500: 0x20ff449979b4d1d5f18b2dec5c82e2a01a74e991
- Sourcify for 0x07104f969780d32cb0a4be3dd973c6f5e8274409: verified, name TransparentUpgradeableProxy
- Sourcify for 0xf67c8314056c1a124ebee1ec798d4b9824e99b97: verified, name OFTBurnSelfMint
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 74.98 CADC, the adapter's minter allowance left; what they would sell for was not measured. The token's supply is 798,488, and its name reads "CAD Coin (Deprecated)".
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611), fifth batch; judgment, checks and run written.
