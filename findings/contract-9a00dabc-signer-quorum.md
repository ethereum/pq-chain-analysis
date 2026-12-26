---
id: contract-9a00dabc-signer-quorum
format: 2
title: "Swap contract pays out on its signers' forgeable ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys release the swap contract's own USDT; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9a00dabcb2cc9086fc5a663ce15bed080b43df22"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9a00dabcb2cc9086fc5a663ce15bed080b43df22#code
  proxy_of: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb89c582b590d5364eaa3365b1170a98dbc415ec1"
value:
  usd: 55
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check post-quantum signatures on its swap release and payouts."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "signer-cmp"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "600090815260a0602052604090205490915060ff161515600114611eea57"
  says: "the recovered address is looked up in the signer mapping at slot 0xa0, and a miss reverts INVALID_SIGNER"
  for:
  - what
  - evidence-1
  - justification
- id: "validator-cmp"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "600090815260a4602052604090205490915060ff16610b6657"
  says: "on the second signed call each recovered address is looked up in the validator mapping at slot 0xa4, and a miss reverts INVALID_SIGNATURE"
  for:
  - notes
- id: "no-1271"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "1626ba7e"
  absent: true
  says: "the code never asks a signer through ERC-1271"
  for:
  - notes
- id: "setter"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "5b806001141561328c5773ffffffffffffffffffffffffffffffffffffffff8316600090815260a06020526040902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0016831515179055"
  says: "the setter writes a boolean for an address into the signer mapping at slot 0xa0 (role 1)"
  for:
  - evidence-2
  - evidence-3
- id: "setter-validator"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "5b80600314156133425773ffffffffffffffffffffffffffffffffffffffff8316600090815260a46020526040902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00168315151790555b"
  says: "the same setter writes a boolean for an address into the validator mapping at slot 0xa4 (role 3)"
  for:
  - evidence-3
  - notes
- id: "owner-guard"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "5b60655473ffffffffffffffffffffffffffffffffffffffff16331461322f57"
  says: "the setter first requires the caller to be the owner stored at slot 0x65"
  for:
  - evidence-2
- id: "owner"
  call: "0x9a00dabcb2cc9086fc5a663ce15bed080b43df22"
  fn: "owner()(address)"
  is: "0xd27ecd309f04bfbea90907ad2359de3f794a7b66"
  says: "the proxy's owner at the block"
  for:
  - evidence-2
- id: "not-paused"
  storage: "0x9a00dabcb2cc9086fc5a663ce15bed080b43df22"
  slot: "0x97"
  is: "0x000000000000000000000000000000000000000186a000000000000001f40000"
  says: "byte 1 of slot 0x97, the maintenance flag the signed functions check, is zero"
  for:
  - notes
- id: "admin-recovered"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "5b73ffffffffffffffffffffffffffffffffffffffff8316600090815260a1602052604090205490915060ff16801561355b57"
  says: "the two addresses recovered in 0xf280c91c are both looked up in the admin mapping 0xa1"
  for:
  - notes
- id: "admin-pays-caller"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "609d546136619073ffffffffffffffffffffffffffffffffffffffff16338a613847"
  says: "after the admin checks, 0xf280c91c sends the token at slot 0x9d to the caller"
  for:
  - notes
- id: "up-admin"
  storage: "0x9a00dabcb2cc9086fc5a663ce15bed080b43df22"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000b89c582b590d5364eaa3365b1170a98dbc415ec1"
  says: "the proxy's admin contract, which can replace the code"
  for:
  - justification
  - action
- id: "up-owner"
  call: "0xb89c582b590d5364eaa3365b1170a98dbc415ec1"
  fn: "owner()(address)"
  is: "0xc3fc7702905038826ebcfc66d142686948f3dbaa"
  says: "the account that controls the admin contract"
  for:
  - justification
  - action
- id: forged-swap
  call: '0x9a00dabcb2cc9086fc5a663ce15bed080b43df22'
  data: '0x101586c20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000234934000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000007a250d5630b4cf539739df2c5dacb4c659f2488d000000000000000000000000000000000000000000000000000000000121eac0000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000004e200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000041d94d2b60a0702eec60bd6799bf1055aef7a30b972957dddba68caf9b7d14fa920ea2fbf8299b50e99bfa0eda439e0571e647f4153a9433696616d81e7fb578401c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041eac2b69988b5a5fbfe7d306224dfee546d42185ea7c815f98bebc328a31f3a182e8ad2aa661672f0b9ed304683bfaf6bba2bfef44fb01f369754139ba2a3f43e1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d807514547b0caa30b38266ce1d8cd922a8507159e12407879bdffacc688fc6a3ca9acb5ed6cd7c6f1080eb250be643ddcc6cbd0261b011380f2c0b3dc1f83111c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415c9af3b28bde62683261ff5a6e598d82073cbd133a73975d159d012a2d1a508e0ced3d1dc86d429d8277bd26514325a0eb9aa2f60468b4ac0530cf9225808d8b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d726ca3188309fb932f125b689017a2268924730627de03a85aa83158cc9b304337258da5cf7aefb28cb55ea3c2691e5c902a34b6e0c907c5e75c5ae7ddca8e11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc3b0170c972e4c4b88556a80f6a6507f962f231d'
  is: 0x
  override:
    '0x9a00dabcb2cc9086fc5a663ce15bed080b43df22':
      stateDiff:
        '0x6f4c7a68e07b57f708df9f6dbcaf67e4bb35f5df44757e695591cd3889ea563b': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x132952528a00d7e7ee11f20561addfa67a36c51bb2e84a7c733bff18a1a45226': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0463441f8f9f1632250ea4bcf85bb692c375f619e42fe26cc3f01700dac796ee': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x5706c270ea03859fb6a06fb5828006ff5184cbb343a6d9dae89fb41091a8c6b0': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x3fa280aa00cfbcea90ac67b547ca627615be94835dbd918b2f5c1d36d3770981': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with five test keys as validators, a forged swap order (0x101586c2) for 37 of the 37.5 USDT held passes
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: forged-plain
  call: '0x9a00dabcb2cc9086fc5a663ce15bed080b43df22'
  data: '0x101586c20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000234934000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000007a250d5630b4cf539739df2c5dacb4c659f2488d000000000000000000000000000000000000000000000000000000000121eac0000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000004e200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000041d94d2b60a0702eec60bd6799bf1055aef7a30b972957dddba68caf9b7d14fa920ea2fbf8299b50e99bfa0eda439e0571e647f4153a9433696616d81e7fb578401c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041eac2b69988b5a5fbfe7d306224dfee546d42185ea7c815f98bebc328a31f3a182e8ad2aa661672f0b9ed304683bfaf6bba2bfef44fb01f369754139ba2a3f43e1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d807514547b0caa30b38266ce1d8cd922a8507159e12407879bdffacc688fc6a3ca9acb5ed6cd7c6f1080eb250be643ddcc6cbd0261b011380f2c0b3dc1f83111c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415c9af3b28bde62683261ff5a6e598d82073cbd133a73975d159d012a2d1a508e0ced3d1dc86d429d8277bd26514325a0eb9aa2f60468b4ac0530cf9225808d8b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d726ca3188309fb932f125b689017a2268924730627de03a85aa83158cc9b304337258da5cf7aefb28cb55ea3c2691e5c902a34b6e0c907c5e75c5ae7ddca8e11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc3b0170c972e4c4b88556a80f6a6507f962f231d'
  reverts: true
  says: the same order is refused while those keys are not validators
  for:
  - what
  - notes
- id: signed-swap
  tx: '0x5b60a2d81dcc36478470ec59545f25505b634f5b556a5af3d6b3251fcf53d992'
  to: '0x9a00dabcb2cc9086fc5a663ce15bed080b43df22'
  ok: true
  says: a real order of May 2023, signed by five validators, paid out of the contract's USDT
  for:
  - what
  - evidence-2
  - notes
- id: float
  tx: '0x1b1704f2eeb6a10be8ac3e0799f44e1dbd2fc1433b3a247b781fc24b50f9d3ae'
  to: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  ok: true
  says: a plain transfer of 1,000 USDT seeded the contract, with no balance recorded for the sender
  for:
  - notes
  - whose
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a00dabcb2cc9086fc5a663ce15bed080b43df22'
  is: 37515773
  says: the contract holds 37.515773 USDT at the block
  for:
  - what
  - notes
  - whose
- id: seed-log
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000c3fc7702905038826ebcfc66d142686948f3dbaa'
  - '0x0000000000000000000000009a00dabcb2cc9086fc5a663ce15bed080b43df22'
  from: 15879614
  to: 15879614
  count: 1
  has: 3b9aca00
  says: the seed was a plain transfer of 1,000 USDT from the owner of the proxy admin to the contract
  for:
  - notes
  - whose
- id: upgrade
  call: '0xb89c582b590d5364eaa3365b1170a98dbc415ec1'
  data: '0x99a88ec40000000000000000000000009a00dabcb2cc9086fc5a663ce15bed080b43df22000000000000000000000000c465b061c4814d01da3e80dbea82f7ea3990d9f0'
  from: '0xc3fc7702905038826ebcfc66d142686948f3dbaa'
  is: 0x
  says: the owner of the proxy admin can upgrade the proxy at the block
  for:
  - justification
  - action
  - notes
- id: upgrade-other
  call: '0xb89c582b590d5364eaa3365b1170a98dbc415ec1'
  data: '0x99a88ec40000000000000000000000009a00dabcb2cc9086fc5a663ce15bed080b43df22000000000000000000000000c465b061c4814d01da3e80dbea82f7ea3990d9f0'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot upgrade the proxy
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aee0-fc99-72dd-98e2-380e96267349, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks hold: the swap release takes five ECDSA validator signatures and, with test keys, takes the contract's 37.5 USDT; the proxy admin's owner can upgrade and seeded it with 1,000 USDT."
  claims: "59de0f16dc98832819381733cfdb10ef0b9029b3488089bfbbac56aa7bd6b9e0"
- who: "skylenet:T-01a2aee0-fc99-72dd-98e2-380e96267349, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks hold: the swap release takes five ECDSA validator signatures and, with test keys, takes the contract's 37.5 USDT; the proxy admin's owner can upgrade and seeded it with 1,000 USDT."
  claims: "ec90d4f28fe5a45d53c025129005af88800cdae919f606c25b2a6f069b9a8931"
related:
- contract-9a00dabc-rotate-signer-before-migrating
---

## What happens

This swap contract pays out a release signed with ECDSA by five validators, from the USDT it holds. A quantum attacker who derives five validator keys can sign a release to any address and take the contract's USDT. Its proxy can be upgraded.

## Evidence

- [The implementation](https://etherscan.io/address/0xc465b061c4814d01da3e80dbea82f7ea3990d9f0#code) recovers each signature with ecrecover and looks the signer up in its stored list.
- [A real release](https://etherscan.io/tx/0x5b60a2d81dcc36478470ec59545f25505b634f5b556a5af3d6b3251fcf53d992) paid out of the contract's USDT; with five test keys as validators, a forged release passes.
- The [owner](https://etherscan.io/address/0xd27ecd309f04bfbea90907ad2359de3f794a7b66) can add and remove signers and validators, who still sign with ECDSA.

## Reviewer notes

### Mechanism

Unverified implementation 0xc465b061. The swap release 0x101586c2 takes five ECDSA signatures, recovers each signer and requires each in the validator mapping at slot 0xa4, else INVALID_SIGNATURE; it swaps the contract's own USDT and pays the ETH to the address in the order. 0xa6cbd76a recovers one signer in mapping 0xa0 and pays the caller's recorded balance in mapping 0xa7. 0xf280c91c and 0xc502615a need two recovered admins and pay the caller. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade. The USDT is the operator's: the contract is a swap float seeded by a plain transfer of 1,000 USDT from the account that owns the proxy admin.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xc465b061c4814d01da3e80dbea82f7ea3990d9f0
- EIP-1967 admin slot at block 26,700,000: 0xb89c582b590d5364eaa3365b1170a98dbc415ec1
- Sourcify for 0x9a00dabcb2cc9086fc5a663ce15bed080b43df22: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0xc465b061c4814d01da3e80dbea82f7ea3990d9f0: not verified
- value at block 26,700,000: 0.01 ETH + 1 priced token = $55 (37.515773 USDT and 0.0113 ETH)
- The proxy admin's owner 0xc3fc7702 can upgrade the proxy; another account cannot (upgrade, upgrade-other).
- The 1,000 USDT seed 0x1b1704f2 was a plain transfer from 0xc3fc7702, the owner of the proxy admin (float, seed-log).
- With five test keys written as validators by stateDiff, a forged release 0x101586c2 for 37 of the 37.5 USDT passes; without the override it reverts (forged-swap, forged-plain).
- Ruled out: a contract signer: no isValidSignature selector.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: the open points below decide impact and whose; MEDIUM proposal kept (step 3: the upgrade).
- 2026-12-25: questions answered: the swap release 0x101586c2 takes five validator keys and can take the contract's own USDT, so impact is funds-loss; the 1,000 USDT seed came from the owner of the proxy admin, so whose is operator; MEDIUM kept (step 3: the proxy upgrade).
