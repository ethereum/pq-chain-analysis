---
id: solvbtcbbnadapter-94dabd84-dvn-mint
format: 2
title: "A forged message could mint xSolvBTC once its route reopens"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"
  name: "SolvBTCBBNAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6#code
  proxy_of: "0x18d61b52a94799b4dac4d584af1f13576bf716bf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x63b91d6de0aa081f11499126f1dc3234b1f64c5d"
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
  source: "0x18d61b52a94799b4dac4d584af1f13576bf716bf"
  file: "contracts/oft-evm-upgradeable-with-fee/MintAndBurnOFTAdapterWithFeeAndRateLimitUpgradeable.sol"
  line: 166
  has: 'IMintableAndSelfBurnable(address(innerToken)).mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: token
  call: "0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"
  fn: "token()(address)"
  is: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  says: "the token this adapter mints"
  for: [what]
- id: symbol
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  fn: "symbol()(string)"
  is: "xSolvBTC"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  fn: "totalSupply()(uint256)"
  is: 15506312048677867081
  says: "the supply here is 15.50 xSolvBTC"
  for: [evidence-3, notes]
- id: peer
  call: "0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"
  fn: "peers(uint32)(bytes32)"
  args: [30377]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no sender is set for TAC today, so its messages are refused"
  for: [what, notes]
- id: owner
  call: "0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"
  fn: "owner()(address)"
  is: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  says: "the owner, who may set a sender again"
  for: [what, action, notes]
- id: reopen
  call: "0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076a900000000000000000000000094dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"
  from: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  is: "0x"
  says: "called by the owner, the contract takes a sender for TAC again"
  for: [what, notes]
- id: reopen-other
  call: "0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076a900000000000000000000000094dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6", 30377]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from TAC counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000094dabd84cd36c4d364fcdd5cdabf41e73dbc99e600000000000000000000000000000000000000000000000000000000000076a9"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from TAC counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: may-mint
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  data: "0x40c10f1900000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"
  from: "0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"
  is: "0x"
  says: "xSolvBTC still lets this adapter mint"
  for: [what, notes]
- id: may-mint-other
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  data: "0x40c10f1900000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "and refuses another account"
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
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6"]
  is: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000094dabd84cd36c4d364fcdd5cdabf41e73dbc99e6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a900000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000094dabd84cd36c4d364fcdd5cdabf41e73dbc99e6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a900000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs this many signatures"
  for: [notes]
- id: delegate-owners
  call: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  fn: "getOwners()(address[])"
  is: ["0x6f8d3549eaa993755a99536566a4849b78517969", "0x9a8542e1ccdc64a83356528c9739593c14b4e1ab", "0x81a3cb4fcaf11d55bd098175399df09fb7970501", "0x69638e337cdf22d68caf227a0ee72b6ed1d89caa", "0x7a11e44842f4a371d35b78f928e7a0dbd775ab76"]
  says: "the Safe's owners"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/run-2.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: As open, MEDIUM fits: peer unset for TAC but the owner Safe (3 of 5) can set one (run ok, stranger refused), the adapter can still mint (may-mint), and no inbound limit or pause is on its credit path."
  claims: "7803cf8eb54c9e22eaccb096492fc66341da5eacc077dec5b0d7292a666ff9c5"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This LayerZero bridge of xSolvBTC mints xSolvBTC when a message from TAC says so. It has no sender for TAC today, but its owner can set one in one call. Then a message counts once two verifiers sign it with ECDSA keys, and a quantum attacker who recovers three keys can double the supply.

## Evidence

- [Its code](https://etherscan.io/address/0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from TAC through once two verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/run-2.txt), the owner sets a sender again and test keys in the verifiers' place mint 15.50 xSolvBTC. Before, the supply was 15.50.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at MintAndBurnOFTAdapterWithFeeAndRateLimitUpgradeable.sol line 166. On the route run, TAC, that takes two required verifiers, no optional one: 0x589dedbd, 0xa59ba433. Together they need three keys. Each verifier is a contract that recovers its own signers with ECDSA. No sender is set for TAC, the chain of its last delivery, so a message from there is refused today. Its owner can set one, and the adapter still holds its right to mint xSolvBTC.

Who can change it: 0x0c2bc4d2, a Safe that needs 3 of its 5 owners, sets the verifiers.

Rating: the route is shut today, but its owner can reopen it, and no check here shows that keeping it shut strands nobody on another chain, so it is rated as open: one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 2,739 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x18d61b52a94799b4dac4d584af1f13576bf716bf
- EIP-1967 admin slot at block 26,738,500: 0x63b91d6de0aa081f11499126f1dc3234b1f64c5d
- Sourcify for 0x94dabd84cd36c4d364fcdd5cdabf41e73dbc99e6: verified, name TransparentUpgradeableProxy
- Sourcify for 0x18d61b52a94799b4dac4d584af1f13576bf716bf: verified, name SolvBTCBBNAdapter
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 15.50 xSolvBTC; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
