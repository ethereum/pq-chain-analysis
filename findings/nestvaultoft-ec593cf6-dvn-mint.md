---
id: nestvaultoft-ec593cf6-dvn-mint
format: 2
title: "Forged bridge messages mint nCREDIT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xec593cf6d9f6e03339914928a82da064956fabee"
  name: "NestVaultOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec593cf6d9f6e03339914928a82da064956fabee#code
  proxy_of: "0x815fe33c3c356d03ae3e3c0955e69b4528fc49fa"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1fd5acee1978b7592e9c92f063b7f6d2a74d91a4"
value:
  usd: 1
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
  source: "0x815fe33c3c356d03ae3e3c0955e69b4528fc49fa"
  file: "contracts/NestVaultOFT.sol"
  line: 124
  has: "SHARE.enter(address(0), ERC20(address(0)), 0, _to, _amountLD);"
  says: "a delivered transfer mints vault shares for the amount the message states, with no assets paid in"
  for: [what, evidence-1]
- id: "token"
  call: "0xec593cf6d9f6e03339914928a82da064956fabee"
  fn: "token()(address)"
  is: "0xa5f78b2a0ab85429d2dfbf8b60abc70f4cec066c"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0xa5f78b2a0ab85429d2dfbf8b60abc70f4cec066c"
  fn: "symbol()(string)"
  is: "nCREDIT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xa5f78b2a0ab85429d2dfbf8b60abc70f4cec066c"
  fn: "totalSupply()(uint256)"
  is: 10546507787
  says: "the supply here is 10,546 nCREDIT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xec593cf6d9f6e03339914928a82da064956fabee"
  fn: "peers(uint32)(bytes32)"
  args: [30370]
  is: "0x000000000000000000000000ec593cf6d9f6e03339914928a82da064956fabee"
  says: "a sender is set for Plume, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xec593cf6d9f6e03339914928a82da064956fabee", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Plume counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ec593cf6d9f6e03339914928a82da064956fabee00000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plume counts with three required verifiers, no optional one"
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
  args: ["0xec593cf6d9f6e03339914928a82da064956fabee"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ec593cf6d9f6e03339914928a82da064956fabee000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ec593cf6d9f6e03339914928a82da064956fabee000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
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
  call: "0xec593cf6d9f6e03339914928a82da064956fabee"
  fn: "owner()(address)"
  is: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getOwners()(address[])"
  is: ["0xe57f85ddf8923ebf787d09e4d20968d266731199", "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3", "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4", "0x8583383122c98985d50a49ddb8dd1e550ac49631", "0x635123a42549896177612eaa6f8218f752b03783", "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0xe57f85ddf8923ebf787d09e4d20968d266731199"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0x8583383122c98985d50a49ddb8dd1e550ac49631"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0x635123a42549896177612eaa6f8218f752b03783"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-6"
  code: "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "redeem-open"
  call: "0xa0d1a1462b76dcabfe1b1df49a6e29a5315f90db"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0xec593cf6d9f6e03339914928a82da064956fabee", "0x77a84317"]
  is: true
  says: "anyone may redeem nCREDIT here at once"
  for: [notes]
- id: "redeem-pot"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa5f78b2a0ab85429d2dfbf8b60abc70f4cec066c"]
  is: 351077
  says: "the vault had 0.35 USDC to pay with at the block"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8853f2d842c7bbb8f53feb86e68f061dbede18a2/minter-homes-3/README.md"
  says: "where forged nCREDIT can go: redeemed here for USDC, and the other end mints too"
  for: [notes]
- id: "owner-delay"
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "the owner is a timelock of two days; the delegate does not have to wait for it"
  for: [notes]
- id: "fees-1"
  call: "0xec593cf6d9f6e03339914928a82da064956fabee"
  fn: "claimableFees(uint8)(uint256)"
  args: [0]
  is: 0
  says: "none of the USDC in this contract is the team's fees"
  for: [whose, notes]
- id: "fees-2"
  call: "0xec593cf6d9f6e03339914928a82da064956fabee"
  fn: "claimableFees(uint8)(uint256)"
  args: [1]
  is: 0
  says: "none of the USDC in this contract is the team's fees"
  for: [whose, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: nCREDIT: three verifiers, five keys; the contract's own _credit mints shares; a 3-of-6 Safe can switch them without the owner's timelock; redeems for USDC while the vault has some"
  claims: "70ab2c337b8ace2becba383dff99ee62cb2ee2172ef88dd00624c54d71517a7e"
related: []
---

## What happens

This contract is the LayerZero bridge of nCREDIT: it mints nCREDIT when a message from Plume says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers five keys mints nCREDIT at will.

## Evidence

- [Its code](https://etherscan.io/address/0x815fe33c3c356d03ae3e3c0955e69b4528fc49fa#code) mints vault shares for whatever amount a delivered message states, with no assets paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Plume through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt), test keys in the verifiers' place mint 10,546 nCREDIT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain, and its own `_credit` (NestVaultOFT.sol line 124, which replaces the library's) has the vault mint shares with no assets paid in.

A sender is set for one chain; the run uses Plume. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x815fe33c3c356d03ae3e3c0955e69b4528fc49fa
- EIP-1967 admin slot at block 26,740,000: 0x1fd5acee1978b7592e9c92f063b7f6d2a74d91a4
- Sourcify and Etherscan (a Similar Match only) for 0xec593cf6d9f6e03339914928a82da064956fabee: not verified; Etherscan shows only a Similar Match of 0x0342ee795e7864319fb8d48651b47febf1163c34, a lead
- Etherscan for 0x815fe33c3c356d03ae3e3c0955e69b4528fc49fa: verified, name NestVaultOFT
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the five keys the verifiers need.
- Where forged nCREDIT can go: anyone may redeem it here for USDC at once (redeem-open), but the vault had 0.35 USDC at the block (redeem-pot). A larger redemption has to be requested and waits for the team. The other end, on Plume, holds none locked (home).
- The owner, which sets the senders and the delegate, is a timelock of two days. The delegate switches the verifiers without that wait.
- Whose money: the $1 here is USDC that redemptions left. None of it is the team's fees (fees-1, fees-2), so it is read as the redeemers'.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added where the forged tokens can go and another way in (#7391).
