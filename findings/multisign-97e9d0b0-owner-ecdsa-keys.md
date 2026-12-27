---
id: multisign-97e9d0b0-owner-ecdsa-keys
format: 2
title: RLUSD can be minted without limit on two of 31 forgeable signer keys
status: confirmed
severity: LOW
justification: Two forged keys mint unlimited RLUSD; RLUSD's admin multisig can move the minter role in one call.
category: quantum-exposure
pattern: PQ-12
study: null
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  name: MultiSign
  project: ripple
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Give RLUSD's minter role to a contract that checks post-quantum signatures, then revoke this multisig's.
evidence_level: executed
checks:
- id: recover
  source: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  file: src/contracts/MultiSign.sol
  line: 174
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: weight
  source: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  file: src/contracts/MultiSign.sol
  line: 180
  has: require(signatureWeights >= quorum
  says: the signers' weights must reach the quorum
  for:
  - what
  - evidence-1
- id: quorum
  call: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  fn: quorum()(uint256)
  is: 2
  says: the quorum is a weight of 2
  for:
  - what
  - evidence-1
  - justification
- id: signers
  call: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  fn: signers()(address[])
  is:
  - '0x08bf6b47a0c266d36f5beb6c4d5c9447510a3519'
  - '0x151c28c983469c35e708c4e6b4dc397784e5b507'
  - '0x2f5529d567f3a9ef83683565c5c04a5a5e2b3daa'
  - '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  - '0x4a6c7980d40ed0b8fa9aca2e45cdeb0e79462713'
  - '0x56e5e4c566533209e0bfd15e7961043eaae5a64f'
  - '0x596ae6c0b61fb7589f80a18f51b935fb81a764ae'
  - '0x5d8afae2846cf368b5865900b84fb6bdedb4a9d5'
  - '0x728e96ad32132471735ab7819ed099cd1f41036b'
  - '0x731f739dc2cde39242ca18b5288d3bc7829ec0b6'
  - '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  - '0x7b464154b075cad01ba6a48f348613c0efedeb0a'
  - '0x7d153525335cdab0153b851af06bf7918c564b27'
  - '0x8834c1da20b048088b12c868488c5a1b1b5b0b0c'
  - '0x8c6eba786ef89932be1bb8abed2523a8eff8eeb6'
  - '0x92b6650be4c3b8794fad03393ce9793036236347'
  - '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  - '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  - '0x9f046331ac6c438284929f8d7bef2501b49bf6b0'
  - '0xa2d23a6ed8465d9cbbf778d4daf4fd3c52b5f495'
  - '0xa7471bd513fd220ed959a05e80369534261e7fea'
  - '0xabe01fb89d12f87f779e5211b43c48256a2c940c'
  - '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  - '0xb181276c37d1f64000d94a6f14d47d025ad2bc56'
  - '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  - '0xcb5613d3047eda46ed3ebd8da4384e3a0a5157e7'
  - '0xd9c6d8189bc8535e458e1db34fe8e2bcc5eaa5a9'
  - '0xdb2e22ce2da374ab82d5995198d6cf2c5b849945'
  - '0xe02389e49c5740c91723acd3460cabb209703775'
  - '0xe5b4d8de1564db851b21c286f4fb79ac49956aab'
  - '0xff07d5fd7ce5d93f38c1d600018cc55b318852e6'
  says: 31 signers at the block
  for:
  - what
  - evidence-1
- id: mint
  call: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  data: '0x11858c7a00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000011111111111111111111111111111111111111110000000000000000000000008292bb45bf1ee4d140127049757c2e0ff06317ed000000000000000000000000000000000000000000000000000000000007a12000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000024b95ac3e9913698c6c0eee62cdbdb7792c4b727c8dc6cf27e476bef6f1e1610fcd30369221708a5fea385467ca39ef924156187abbb58590b6b2b6901ddfe50d00000000000000000000000000000000000000000000000000000000000000027ada771f5d7575100292283d31d6cf88b042bd4355f317663c781c3f5a4fddf43e04e2d141d18d62b6f960f7711f2cb0b16a60b4580deddceb15b0ffe33d8c83000000000000000000000000000000000000000000000000000000000000004440c10f1900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591':
      stateDiff:
        '0x5ea267a08d2320b9a65741866cf7582fcb185bbb998a72571d144181e26ee70f': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf7c2354102b8e4bd5178391c16be0a3d9cd974ca080dfb35bd5de46e9e0a9bc1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x00421859b5b7f4766d99b7969768165594b3e01dbd8e221f3b8c3d8e95297c06': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x88609dbedc745c1be010262b847c641a3d72302aed937045ddef9b1105a20b1f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with two test keys set as signers of weight 1, a mint of 1 billion RLUSD they sign goes through
  for:
  - what
  - evidence-2
  - justification
- id: mint-one-key
  call: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  data: '0x11858c7a00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000011111111111111111111111111111111111111110000000000000000000000008292bb45bf1ee4d140127049757c2e0ff06317ed000000000000000000000000000000000000000000000000000000000007a12000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000014b95ac3e9913698c6c0eee62cdbdb7792c4b727c8dc6cf27e476bef6f1e1610f00000000000000000000000000000000000000000000000000000000000000017ada771f5d7575100292283d31d6cf88b042bd4355f317663c781c3f5a4fddf4000000000000000000000000000000000000000000000000000000000000004440c10f1900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591':
      stateDiff:
        '0x5ea267a08d2320b9a65741866cf7582fcb185bbb998a72571d144181e26ee70f': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xf7c2354102b8e4bd5178391c16be0a3d9cd974ca080dfb35bd5de46e9e0a9bc1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x00421859b5b7f4766d99b7969768165594b3e01dbd8e221f3b8c3d8e95297c06': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x88609dbedc745c1be010262b847c641a3d72302aed937045ddef9b1105a20b1f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000355369676e6174757265207765696768747320646f6e27742061646420757020746f207468652072657175697265642071756f72756d0000000000000000000000'
  says: with the same override and one signature, the same mint is refused
  for:
  - evidence-2
  - notes
- id: mint-not-signers
  call: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  data: '0x11858c7a00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000011111111111111111111111111111111111111110000000000000000000000008292bb45bf1ee4d140127049757c2e0ff06317ed000000000000000000000000000000000000000000000000000000000007a12000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000024b95ac3e9913698c6c0eee62cdbdb7792c4b727c8dc6cf27e476bef6f1e1610fcd30369221708a5fea385467ca39ef924156187abbb58590b6b2b6901ddfe50d00000000000000000000000000000000000000000000000000000000000000027ada771f5d7575100292283d31d6cf88b042bd4355f317663c781c3f5a4fddf43e04e2d141d18d62b6f960f7711f2cb0b16a60b4580deddceb15b0ffe33d8c83000000000000000000000000000000000000000000000000000000000000004440c10f1900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003141646472657373207265636f76657265642066726f6d207369676e6174757265206973206e6f742061207369676e65722e000000000000000000000000000000'
  says: without the override, the test keys are refused
  for:
  - evidence-2
  - notes
- id: minter
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  - '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  is: true
  says: this multisig holds RLUSD's minter role
  for:
  - what
  - evidence-3
- id: admin-role
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x66fc2d9e4897cf3886a340a4cabc23cca2ac6a0e'
  is: true
  says: the multisig 0x66fc2d9e holds RLUSD's admin role
  for:
  - evidence-3
  - justification
  - action
- id: admin-revoke
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  data: '0xd547741ff0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc900000000000000000000000097e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  from: '0x66fc2d9e4897cf3886a340a4cabc23cca2ac6a0e'
  is: 0x
  says: RLUSD's admin can revoke this multisig's minter role
  for:
  - justification
  - action
  - evidence-3
- id: admin-grant
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  data: '0x2f2ff15df0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc90000000000000000000000001111111111111111111111111111111111111111'
  from: '0x66fc2d9e4897cf3886a340a4cabc23cca2ac6a0e'
  is: 0x
  says: and can grant the role to another account
  for:
  - justification
  - action
  - evidence-3
- id: other-grant
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  data: '0x2f2ff15df0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc90000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  says: another account cannot
  for:
  - notes
- id: admin-quorum
  call: '0x66fc2d9e4897cf3886a340a4cabc23cca2ac6a0e'
  fn: quorum()(uint256)
  is: 7
  says: the admin multisig needs a weight of 7
  for:
  - notes
- id: admin-ecdsa
  source: '0x66fc2d9e4897cf3886a340a4cabc23cca2ac6a0e'
  file: src/contracts/MultiSign.sol
  line: 174
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: the admin multisig runs the same code and recovers its signers with ECDSA
  for:
  - notes
- id: supply
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: totalSupply()(uint256)
  is: 2407516742863033958578410406
  says: RLUSD supply at the block, the value named
  for:
  - whose
  - notes
- id: used
  call: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  fn: nonce()(uint256)
  is: 920
  says: the multisig has run 920 calls and is in use
  for:
  - notes
- id: ripple
  source: '0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
  file: src/contracts/MultiSign.sol
  line: 12
  has: '@custom:security-contact bugs@ripple.com'
  says: the verified source names Ripple's security contact
  for:
  - project
  - what
- {"id": "admin-signers", "call": "0x66fc2d9e4897cf3886a340a4cabc23cca2ac6a0e", "fn": "signers()(address[])", "is": ["0x07808a134bd2bc8714993a6a4314449ea289df37", "0x0ed0c62aebe31fde32531ee8f8660900a184aad9", "0x1e88672935a5aec6222d4cdcf1a1e210eda7361a", "0x2abbee8057bbb0c3a3aa02e7b6a976359c120e26", "0x42d887d2198c171308e465fd77293f1507b5e4bd", "0x46eb68d9ea5f69cd56b062898ae0b393fc4ccaf6", "0x7bb2161de41fa3232b58c724196e34b2c4ea8a3b", "0xa50b04d5ca1f13b40a2f240190917aea87f5c700", "0xd8e1af528960ed42c29bd9d3aa01b241235d2078", "0xdb1a4212d48ced9b35533455ee49f99fcfb89ec2", "0xea23cc32e2eb009a0623c5faf8070bb32445fdc9"], "says": "the admin multisig has 11 signers", "for": ["notes"]}
- {"id": "ntt-minter", "call": "0x8292bb45bf1ee4d140127049757c2e0ff06317ed", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9", "0x2a71afb11f4633a2681eaa19a01c47990f67e938"], "is": true, "says": "the NttManager 0x2a71afb1 holds RLUSD's minter role too", "for": ["notes"]}
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA recover (174), weight 2 of 31 signers (read 31 on node), 1bn RLUSD mint passes with two test keys, one refused; minter role and admin revoke/grant checked; $2.41B equals supply at the $1 feed."
  claims: "1a35710f4a878a6c3491ac54ca8186cc591d571dae7d15ad27968e208f608e1b"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 19 checks hold; the admin multisig lists 11 signers with a quorum weight of 7, and RLUSD gives the NttManager 0x2a71afb1 the minter role"
  claims: "331d6f247669880bac5cbf493ba6f4542af8a770c3c221af8e0012ec3cf8f703"
related:
- multisign-97e9d0b0-rotate-signer-before-migrating
- multisign-97e9d0b0-sender-gas-limits
- nttmanager-2a71afb1-guardian-signatures
---

## What happens

This Ripple multisig can mint RLUSD. It runs any call that two of its 31 signers sign with ECDSA. A quantum attacker who derives two of those keys can mint RLUSD without limit and sell it, at the cost of everyone who holds the token.

## Evidence

- [execute](https://etherscan.io/address/0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591#code) recovers each signature with ECDSA and needs a total weight of 2; each signer has a weight of 1.
- In a simulation, two test keys set as signers mint 1 billion RLUSD through [this multisig](https://etherscan.io/address/0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591); one key is refused.
- [RLUSD](https://etherscan.io/address/0x8292bb45bf1ee4d140127049757c2e0ff06317ed#code) gives this multisig its minter role; the token's [admin multisig](https://etherscan.io/address/0x66fc2d9e4897cf3886a340a4cabc23cca2ac6a0e) can revoke it and name another minter.

## Reviewer notes

### Mechanism

execute (MultiSign.sol) requires executor == msg.sender, hashes the destination, data, nonce, executor and gas limit under EIP-712, recovers each signer (line 174), adds the weights and compares them with the quorum (180), then calls the destination (188). RLUSD.mint(address,uint256) asks only for the MINTER role, which this multisig holds, and has no cap that stopped a mint of 1 billion. The executor can be any account: the attacker signs for its own.

### Checks

- eth_getCode at block 26,700,000: 4,889 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591: verified, name MultiSign
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- The two-key simulation writes isSigner and weights (mapping slots 3 and 4) for two test keys with an override and signs a real EIP-712 digest at nonce 920.
- RLUSD has another minter, the NttManager 0x2a71afb1, which has its own card.
- Ruled out: an ERC-1271 path; only recovered addresses count.
- Rated LOW: one known operator, Ripple, moves the minter role in one call, and an account that has moved to post-quantum keys can hold it directly, so no new contract has to come first. The admin that would do it is another ECDSA multisig (a weight of 7, 11 signers), itself forgeable, so it has to act first.
- Value: this multisig holds nothing, so value.usd is 0. At stake is every holder's RLUSD: a supply of 2,407,516,743 at block 26,700,000, about $2.41 billion.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment and checks written; the mint executed with two test keys.
- 2026-12-26: finder: checks added for facts the notes stated without one.
