---
id: nestvaultoft-f991a58e-dvn-mint
format: 2
title: "Forged bridge messages mint nACRDX without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b"
  name: "NestVaultOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b#code
  proxy_of: "0x291b73aa9645b4bbdc61ca827d14557c2e61c39a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc37a1c17f63a86bb6f54f3bf7f324a82936faba8"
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
  source: "0x291b73aa9645b4bbdc61ca827d14557c2e61c39a"
  file: "contracts/NestVaultOFT.sol"
  line: 124
  has: "SHARE.enter(address(0), ERC20(address(0)), 0, _to, _amountLD);"
  says: "a delivered transfer mints vault shares for the amount the message states, with no assets paid in"
  for: [what, evidence-1]
- id: "token"
  call: "0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b"
  fn: "token()(address)"
  is: "0x2a3e301dbd45c143dfbb7b1ce1c55bf0bbf161cb"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x2a3e301dbd45c143dfbb7b1ce1c55bf0bbf161cb"
  fn: "symbol()(string)"
  is: "nACRDX"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x2a3e301dbd45c143dfbb7b1ce1c55bf0bbf161cb"
  fn: "totalSupply()(uint256)"
  is: 9919443
  says: "the supply here is 9.919 nACRDX"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b"
  fn: "peers(uint32)(bytes32)"
  args: [30370]
  is: "0x000000000000000000000000f991a58e1cfd4ac26843c33e0eb2adf47d341f2b"
  says: "a sender is set for Plume, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Plume counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f991a58e1cfd4ac26843c33e0eb2adf47d341f2b00000000000000000000000000000000000000000000000000000000000076a2"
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
  args: ["0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f991a58e1cfd4ac26843c33e0eb2adf47d341f2b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f991a58e1cfd4ac26843c33e0eb2adf47d341f2b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-code"
  code: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, notes]
- id: "delegate-threshold"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 6 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b"
  fn: "owner()(address)"
  is: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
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
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getOwners()(address[])"
  is: ["0xe57f85ddf8923ebf787d09e4d20968d266731199", "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3", "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4", "0x8583383122c98985d50a49ddb8dd1e550ac49631", "0x635123a42549896177612eaa6f8218f752b03783", "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"]
  says: "the owners of that Safe"
  for: [what, evidence-2, notes]
- id: "delegate-owner-1"
  code: "0xe57f85ddf8923ebf787d09e4d20968d266731199"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0x8583383122c98985d50a49ddb8dd1e550ac49631"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0x635123a42549896177612eaa6f8218f752b03783"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-6"
  code: "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "owner-delay"
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "the owner is a timelock whose changes wait two days"
  for: [notes]
- id: "owner-proposer"
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"]
  is: true
  says: "the delegate Safe proposes what the owner timelock does"
  for: [notes]
- id: "owner-executor-open"
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: true
  says: "anyone may execute what the owner timelock scheduled"
  for: [notes]
- id: "owner-admin"
  call: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x8a8f1c32020c8c8a05e2ebd8860f3c8134f0b0e4"]
  is: true
  says: "its admin is the timelock 0x8a8f1c32"
  for: [notes]
- id: "owner-admin-delay"
  call: "0x8a8f1c32020c8c8a05e2ebd8860f3c8134f0b0e4"
  fn: "getMinDelay()(uint256)"
  is: 604800
  says: "that admin timelock waits seven days"
  for: [notes]
- id: "proxy-admin"
  call: "0xc37a1c17f63a86bb6f54f3bf7f324a82936faba8"
  fn: "owner()(address)"
  is: "0x8faacdc65de5d78975df4f9dc4b6548979ceb23a"
  says: "the proxy admin is owned by the owner timelock"
  for: [notes]
- id: "instant-rule"
  source: "0x291b73aa9645b4bbdc61ca827d14557c2e61c39a"
  file: "contracts/NestVaultCore.sol"
  line: 342
  has: "function instantRedeem(uint256 _shares, address _receiver, address _owner)"
  says: "the vault's instant redemption entry point"
  for: [notes]
- id: "authority-open"
  call: "0x3ac371896a1c17256df1d80eec498920418127a7"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b", "0x77a84317"]
  is: true
  says: "the authority lets a caller with no role call instantRedeem"
  for: [what, notes]
- id: "redeem-test"
  call: "0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b"
  fn: "instantRedeem(uint256,address,address)(uint256,uint256)"
  args: [1000000, "0x9999999999999999999999999999999999999999", "0x9999999999999999999999999999999999999999"]
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2a3e301dbd45c143dfbb7b1ce1c55bf0bbf161cb":
      stateDiff:
        "0x77468996d19e0125117ef815b1f26c9be03907698e036a61b22eb60eaead74e9": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0xac9f7e7f7c4c478507f9631aabae3b682c6000bdaa7879a4a7d7b0bd8affcd54": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: [998152, 1499]
  says: "one forged share redeems at once for 0.998152 USDC"
  for: [what, notes]
- id: "total-assets"
  call: "0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b"
  fn: "totalAssets()(uint256)"
  is: 9915981
  says: "the vault counts 9.92 USDC of assets"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Plume the other end is the vault share contract and mints; nothing is locked"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Plume needs five verifier keys (three verifiers), or three keys of the delegate Safe 0xa08a0dc4, which can switch the verifiers first; forged nACRDX redeems at once for the vault's USDC."
  claims: "9537091f231a3c7dc0461560deb12610fc63f02144d6050b56ae2744bb02c22b"
related: []
---

## What happens

This LayerZero bridge mints nACRDX when a message from Plume says so. Five forged verifier keys on the route from Plume are enough, or three keys of the delegate Safe 0xa08a0dc4, which can switch the verifiers first. Either way they redeem at once for the vault's USDC.

## Evidence

- [Its code](https://etherscan.io/address/0x291b73aa9645b4bbdc61ca827d14557c2e61c39a#code) mints vault shares for whatever amount a delivered message states, with no assets paid in.
- [Three keys of the Safe](https://etherscan.io/address/0xa08a0dc480bd60d1d56c8eec6c722125eafea982) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Plume through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 9.919 nACRDX, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain, and its own `_credit` (NestVaultOFT.sol line 124, which replaces the library's) has the vault mint shares with no assets paid in.

A sender is set for one chain, Plume. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers; its six owners are plain keys (delegate-owners, delegate-owner-1 to 6). The owner is the timelock 0x8faacdc6 (two days), whose proposer is the same Safe and whose executor is open (owner-proposer, owner-executor-open); its admin is the seven-day timelock 0x8a8f1c32 (owner-admin, owner-admin-delay), and the proxy admin 0xc37a1c17 is owned by the owner timelock (proxy-admin).

A shorter way in: three keys of that Safe can name other verifiers at once (switch). That is fewer than the five keys the verifiers need.

No cap, pause or rate limit. The vault's authority lets a holder of forged shares call `instantRedeem` (authority-open), and one share redeems at once for 0.998152 USDC (redeem-test); the vault counts 9.92 USDC of assets (total-assets).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x291b73aa9645b4bbdc61ca827d14557c2e61c39a
- EIP-1967 admin slot at block 26,740,000: 0xc37a1c17f63a86bb6f54f3bf7f324a82936faba8
- Etherscan for 0xf991a58e1cfd4ac26843c33e0eb2adf47d341f2b: verified, name TransparentUpgradeableProxy
- Etherscan for 0x291b73aa9645b4bbdc61ca827d14557c2e61c39a: verified, name NestVaultOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract holds; the run minted the supply again, not measured.
- Refused in the run: the same message with one verifier missing.
- Fewest keys: five, through Plume (verifiers, quorum-38027580, quorum-589dedbd, quorum-a59ba433); the delegate Safe 0xa08a0dc4 needs three keys, fewer than that (delegate, switch).
- Guards: no cap, pause or rate limit on the bridge mint; the vault's authority lets a holder of forged shares call `instantRedeem` (authority-open).
- Where forged nACRDX can go: redeemed at once in its own vault for the USDC it holds (redeem-test, total-assets); on Plume the other end mints (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the owner timelock's roles, the mint guards and the vault's instant redemption (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
