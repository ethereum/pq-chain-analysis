---
id: contract-6330a14f-dvn-mint
format: 2
title: "Forged bridge messages mint nWISDOM without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6330a14fc1520cfdf0834ccf23b15fd47a89a651"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6330a14fc1520cfdf0834ccf23b15fd47a89a651#code
  proxy_of: "0x426c2a520503b602ee484663097feb8f460c1dfd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc74385e727fe3340d09982646eb6605e9e310704"
value:
  usd: 8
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
  source: "0x426c2a520503b602ee484663097feb8f460c1dfd"
  file: "contracts/NestVaultOFT.sol"
  line: 124
  has: "SHARE.enter(address(0), ERC20(address(0)), 0, _to, _amountLD);"
  says: "a delivered transfer mints vault shares for the amount the message states, with no assets paid in"
  for: [what, evidence-1]
- id: "token"
  call: "0x6330a14fc1520cfdf0834ccf23b15fd47a89a651"
  fn: "token()(address)"
  is: "0x29bf22381a5811dec89dc7b46a5ce57ad02c0240"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x29bf22381a5811dec89dc7b46a5ce57ad02c0240"
  fn: "symbol()(string)"
  is: "nWISDOM"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x29bf22381a5811dec89dc7b46a5ce57ad02c0240"
  fn: "totalSupply()(uint256)"
  is: 3186858703
  says: "the supply here is 3,186 nWISDOM"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x6330a14fc1520cfdf0834ccf23b15fd47a89a651"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x065277a59aa2f0f3d0fb92bc32f2e6bcef1cdfbb53ffce7141b6801fb15be29a"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x6330a14fc1520cfdf0834ccf23b15fd47a89a651", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006330a14fc1520cfdf0834ccf23b15fd47a89a65100000000000000000000000000000000000000000000000000000000000075d8"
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
  args: ["0x6330a14fc1520cfdf0834ccf23b15fd47a89a651"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006330a14fc1520cfdf0834ccf23b15fd47a89a651000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006330a14fc1520cfdf0834ccf23b15fd47a89a651000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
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
  call: "0x6330a14fc1520cfdf0834ccf23b15fd47a89a651"
  fn: "owner()(address)"
  is: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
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
- id: "owner-delay"
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "the owner is a timelock of two days; the delegate does not have to wait for it"
  for: [notes]
- id: "redeem-open"
  call: "0x57aa9d6c6be5695ddd1ebd3d0b6d3e38c0ec5ccf"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0x6330a14fc1520cfdf0834ccf23b15fd47a89a651", "0x77a84317"]
  is: true
  says: "anyone may redeem nWISDOM at once at this contract"
  for: [what, notes]
- id: "redeem-pot"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x29bf22381a5811dec89dc7b46a5ce57ad02c0240"]
  is: 2195823
  says: "2.20 USDC were there to pay with at the block"
  for: [what, notes]
- id: "redeem"
  call: "0x6330a14fc1520cfdf0834ccf23b15fd47a89a651"
  data: "0x77a8431700000000000000000000000000000000000000000000000000000000001e27b000000000000000000000000099999999999999999999999999999999999999990000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x29bf22381a5811dec89dc7b46a5ce57ad02c0240":
      stateDiff:
        "0x77468996d19e0125117ef815b1f26c9be03907698e036a61b22eb60eaead74e9": "0x00000000000000000000000000000000000000000000000000000000001e27b0"
        "0x80e38048522c1824cc161953da930bcbb7ecf581191184b73c0ece4b5dbbd418": "0x00000000000000000000000000000000000000000000000000000000001e27b0"
  is: "0x00000000000000000000000000000000000000000000000000000000001add250000000000000000000000000000000000000000000000000000000000000a54"
  says: "a stranger with 1.98 nWISDOM gets 1.76 USDC for them at once"
  for: [what, notes]
- id: "fulfil-closed"
  call: "0x57aa9d6c6be5695ddd1ebd3d0b6d3e38c0ec5ccf"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0x6330a14fc1520cfdf0834ccf23b15fd47a89a651", "0x36ac15ef"]
  is: false
  says: "paying a requested redemption is not open to everyone"
  for: [notes]
- id: "fees-1"
  call: "0x6330a14fc1520cfdf0834ccf23b15fd47a89a651"
  fn: "claimableFees(uint8)(uint256)"
  args: [0]
  is: 0
  says: "none of the USDC in this contract is the team's fees"
  for: [whose, notes]
- id: "fees-2"
  call: "0x6330a14fc1520cfdf0834ccf23b15fd47a89a651"
  fn: "claimableFees(uint8)(uint256)"
  args: [1]
  is: 0
  says: "none of the USDC in this contract is the team's fees"
  for: [whose, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0d19c22cfabd35ff675bb13fdc56f8d733adbfb/minter-homes-2/README.md"
  says: "on Solana the other end mints, and on Plume the same contract runs"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: nWISDOM: its own _credit mints vault shares; a 3-of-6 Safe can switch three verifiers without the timelock; a stranger redeems for USDC while the vault has some"
  claims: "e3b27ec16d5d74ab72e579236ed894ff322006b0c659eb0f04514e45b68ee15e"
related: []
---

## What happens

This contract is the LayerZero bridge of nWISDOM: it mints nWISDOM when a message from Solana says so. It counts once three verifiers have signed it with ECDSA keys. Whoever recovers five keys mints nWISDOM at will. Anyone who holds it gets USDC for it here at once, while the vault has some.

## Evidence

- [Its code](https://etherscan.io/address/0x426c2a520503b602ee484663097feb8f460c1dfd#code) mints vault shares for whatever amount a delivered message states, with no assets paid in.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 3,186 nWISDOM, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain, and its own `_credit` (NestVaultOFT.sol line 124, which replaces the library's) has the vault mint shares with no assets paid in.

Peers are set for 2 chains; the run uses Solana. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x426c2a520503b602ee484663097feb8f460c1dfd
- EIP-1967 admin slot at block 26,740,000: 0xc74385e727fe3340d09982646eb6605e9e310704
- Sourcify for 0x6330a14fc1520cfdf0834ccf23b15fd47a89a651: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan (a Similar Match only) for 0x426c2a520503b602ee484663097feb8f460c1dfd: not verified; Etherscan shows only a Similar Match of 0x815fe33c3c356d03ae3e3c0955e69b4528fc49fa, a lead
- value at block 26,740,000: 0.00 ETH + 1 priced token = $8
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the five keys the verifiers need.
- The owner, which sets the senders and the delegate, is a timelock of two days. The delegate switches the verifiers without that wait.
- Where forged nWISDOM can go: anyone may redeem it here for USDC at once (redeem-open, redeem). The vault had 2.20 USDC at the block (redeem-pot). A larger redemption has to be requested, and only accounts the team allows can pay it (fulfil-closed). So what forged nWISDOM takes is whatever the vault has in hand.
- Whose money: the $8 is USDC in the vault contract. None of it is the team's fees (fees-1, fees-2), so it is read as the redeemers'.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
