---
id: everpay-38741a69-rotate-signer-before-migrating
format: 2
title: "EverPay users' money locks if two of its three signers' accounts take real code"
status: confirmed
severity: CRITICAL
justification: Payouts and new signers both need two of the three signers; no other account can pay, replace one or upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  name: EverPay
  code: verified
  code_url: https://etherscan.io/address/0x38741a69785e84399fcf7c5ad61d572f7ecb1dab#code
  copies: 3
  family: 244e6e23dc9f13c0229c85dd2b913416
  upgradeable: 'no'
value:
  usd: 181244
  basis: held
  whose: users
activity:
  txs_90d: 4
impact: funds-locked
unfixed: third-party
action: "Have two signers replace each key (replaceOwner, through submit) before a second signer's account takes real code."
evidence_level: source
checks:
- id: submit-open
  source: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  file: EverPay.sol
  line: 204
  has: ) public whenNotPaused returns (bytes32, bool) {
  says: submit checks only that the contract is not paused, nothing about the sender
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: recover
  source: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  file: EverPay.sol
  line: 209
  has: address owner = ecAddress(id, sigs[i]);
  says: submit recovers each signer with ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: count
  source: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  file: EverPay.sol
  line: 219
  has: if (!isConfirmed(id)) return (id, false);
  says: and pays only once enough signers have signed
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: self-only
  source: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  file: EverPay.sol
  line: 73
  has: require(msg.sender == address(this), "not_wallet");
  says: "onlyWallet: only the contract itself may call"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: replace
  source: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  file: EverPay.sol
  line: 148
  has: function replaceOwner(address owner, address newOwner) public onlyWallet {
  says: a signer is replaced only in a call of the contract to itself
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: add
  source: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  file: EverPay.sol
  line: 120
  has: function addOwner(address owner) public onlyWallet {
  says: and a signer added the same way
  for:
  - justification
  - notes
- id: executes
  source: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  file: EverPay.sol
  line: 233
  has: payable public onlyWallet
  says: the other function that pays is for the contract itself too
  for:
  - justification
  - notes
- id: operator-only-pauses
  source: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  file: EverPay.sol
  line: 114
  has: function setPaused(bool _paused) public onlyOperator {
  says: the operator pauses
  for:
  - notes
- id: owners
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  fn: getOwners()(address[])
  is:
  - "0x5c3066ffc4de627a6b9ea5c3e61e1bf2c369a196"
  - "0x6dfe3866098805e6e9fa43d7993a71663324cbae"
  - "0xc5d71acadd3243f027b1bf47170d26d76376d24c"
  says: the three signers
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: required
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  fn: getRequire()(uint256)
  is: 2
  says: two of them must sign
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: open
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  fn: getPaused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: signer-1
  code: "0x5c3066ffc4de627a6b9ea5c3e61e1bf2c369a196"
  is: empty
  says: signer 1 is an account without code
  for:
  - notes
- id: signer-2
  code: "0x6dfe3866098805e6e9fa43d7993a71663324cbae"
  is: empty
  says: signer 2 is an account without code
  for:
  - notes
- id: signer-3
  code: "0xc5d71acadd3243f027b1bf47170d26d76376d24c"
  is: empty
  says: signer 3 is an account without code
  for:
  - notes
- id: pay-two
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041caea14464249e3ca8dc85b5ea49c4bfdb2e9bdadfda4d61a74b1f1b7c7c5103a265300ced769ba40af51d9799a2ad41506b7135eaf9f1d92fb4bdd40b3981e9e1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b132c151c6a503b6c540f7d3ca395f3ddda9859ffc8d6f024dd1a4e7e58ea6dd13cc7a3f70b3aee63012bf6eb30e6f320cc3a9513b2be811ed38e7badfce84ba1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4c7d47b81c7ad8f68787fb554962857f66369c29dd05afa4d8ffef013bc753c60000000000000000000000000000000000000000000000000000000000000001"
  says: with two test keys as signers, a payout both signed goes through when a stranger sends it
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pay-one
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041caea14464249e3ca8dc85b5ea49c4bfdb2e9bdadfda4d61a74b1f1b7c7c5103a265300ced769ba40af51d9799a2ad41506b7135eaf9f1d92fb4bdd40b3981e9e1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4c7d47b81c7ad8f68787fb554962857f66369c29dd05afa4d8ffef013bc753c60000000000000000000000000000000000000000000000000000000000000000"
  says: with one signature it does not
  for:
  - what
  - justification
  - notes
- id: pay-real
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041caea14464249e3ca8dc85b5ea49c4bfdb2e9bdadfda4d61a74b1f1b7c7c5103a265300ced769ba40af51d9799a2ad41506b7135eaf9f1d92fb4bdd40b3981e9e1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b132c151c6a503b6c540f7d3ca395f3ddda9859ffc8d6f024dd1a4e7e58ea6dd13cc7a3f70b3aee63012bf6eb30e6f320cc3a9513b2be811ed38e7badfce84ba1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  is: "0x4c7d47b81c7ad8f68787fb554962857f66369c29dd05afa4d8ffef013bc753c60000000000000000000000000000000000000000000000000000000000000000"
  says: with the real signers stored, the test signatures count for nothing
  for:
  - notes
- id: replace-two
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  data: "0x87c784b10000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000038741a69785e84399fcf7c5ad61d572f7ecb1dab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044e20056e6000000000000000000000000c5d71acadd3243f027b1bf47170d26d76376d24c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000418bbe3ca58bbd03cbc5660f78058df0ee3714024f1368021647e4401aecd129a817985592c67a93118a91af68f70641421d0d15ac90d62134d66755a6bdd2bcd01c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004162aec099fdbcbf31e946ce6e41e12d612e1f94764e41359dbb9ee36ced5aa796309b6d107d353e663d58bb7527f8603b237ac97151610e855166529c513fd38e1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x150465bc19e9cb0c7d5acff4c86ca9b9400802400a50f25340edf60a868001650000000000000000000000000000000000000000000000000000000000000001"
  says: two signatures replace a signer through submit
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: replace-one
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  data: "0x87c784b10000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000038741a69785e84399fcf7c5ad61d572f7ecb1dab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044e20056e6000000000000000000000000c5d71acadd3243f027b1bf47170d26d76376d24c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000418bbe3ca58bbd03cbc5660f78058df0ee3714024f1368021647e4401aecd129a817985592c67a93118a91af68f70641421d0d15ac90d62134d66755a6bdd2bcd01c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x150465bc19e9cb0c7d5acff4c86ca9b9400802400a50f25340edf60a868001650000000000000000000000000000000000000000000000000000000000000000"
  says: one does not
  for:
  - justification
  - notes
- id: replace-operator
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  data: "0xe20056e6000000000000000000000000c5d71acadd3243f027b1bf47170d26d76376d24c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x8a3934a3d68a70cf7f614c384a5505c49ec8c5ec"
  reverts_with: not_wallet
  says: the operator cannot replace a signer
  for:
  - justification
  - notes
- id: replace-signer
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  data: "0xe20056e6000000000000000000000000c5d71acadd3243f027b1bf47170d26d76376d24c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x5c3066ffc4de627a6b9ea5c3e61e1bf2c369a196"
  reverts_with: not_wallet
  says: nor can a signer by a direct call
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: operator
  call: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  fn: getOperator()(address)
  is: "0x8a3934a3d68a70cf7f614c384a5505c49ec8c5ec"
  says: the operator
  for:
  - notes
- id: no-1271
  bytecode: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  has: 1626ba7e
  absent: true
  says: "the code holds no ERC-1271 selector: it never asks a signer's account"
  for:
  - what
  - notes
- id: no-impl
  storage: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty
  for:
  - what
  - evidence-2
  - justification
  - notes
  - upgradeable
- id: no-proxy-admin
  storage: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty
  for:
  - what
  - evidence-2
  - justification
  - notes
  - upgradeable
- id: no-beacon
  storage: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 beacon slot is empty
  for:
  - what
  - evidence-2
  - justification
  - notes
  - upgradeable
- id: no-upgrade
  selector: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
  - evidence-2
  - justification
  - notes
  - upgradeable
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  is: 21780285949539749502
  says: the contract holds 21.78 ETH at the block
  for:
  - what
  - evidence-3
  - notes
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  is: 133737045692
  says: it holds 133,737 USDC
  for:
  - what
  - evidence-3
  - notes
- id: holds-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  is: 7975391083
  says: it holds 7,975 USDT
  for:
  - evidence-3
  - notes
- id: holds-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: balanceOf(address)(uint256)
  args:
  - "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  is: 200721651905562636917
  says: it holds 200.72 DAI
  for:
  - notes
- id: deposit-1
  tx: "0x4f005421195ca28150b1ce5aaf8b9c523548514a33e5482ae350d3c50d88391b"
  ok: true
  says: a user pays in USDC
  for:
  - what
  - whose
  - notes
- id: deposit-2
  tx: "0x36110d9f75208b4764dfbb117b75357a70cc4e93723b37456b094384c9c60d5f"
  ok: true
  says: another user pays in USDC
  for:
  - what
  - whose
  - notes
- id: receive
  source: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  file: EverPay.sol
  line: 178
  has: emit Deposit(msg.sender, msg.value);
  says: ETH sent to the contract is logged as a deposit of its sender
  for:
  - what
  - whose
  - notes
- id: depositors
  ref: https://github.com/ethereum/pq-chain-analysis/blob/2c6b1b1fe9ae8f3faf2eb096ee77e285ba4c5d2c/self-replacing-signers/README.md
  says: "deposits by range of blocks, with the count of accounts that paid in: hundreds in each range up to block 23,500,000"
  for:
  - what
  - whose
  - evidence-3
  - notes
- id: last-payout
  tx: "0x7323b04a7d96575f59892c67630105cc56c551c942164c73520eec2ad5dab2cc"
  to: "0x38741a69785e84399fcf7c5ad61d572f7ecb1dab"
  ok: true
  says: a payout in block 26,378,880
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a2c0bf-6cb5-72d2-9813-d2c02a0ae703, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm 3 signers/threshold 2, ecrecover submit, signature-only signer changes, operator can only pause, no upgrade, and 21.78 ETH/133,737 USDC/7,975 USDT held."
  claims: "10e009f7a02d4b40adde125036f4e4354056195a784315a8dca1f0df036b09d2"
related: []
---

## What happens

EverPay holds money its users paid in and pays out through submit, which anyone can send, on ECDSA signatures of two of its three signers. Only the same signatures can replace a signer, and nothing upgrades the code. If two signers' accounts take real code, all it holds is locked.

## Evidence

- [submit](https://etherscan.io/address/0x38741a69785e84399fcf7c5ad61d572f7ecb1dab#code) checks nothing about its sender. It recovers each signature with ecrecover and pays once two of the three stored signers have signed.
- [replaceOwner](https://etherscan.io/address/0x38741a69785e84399fcf7c5ad61d572f7ecb1dab#code) and the other signer changes run only when the contract calls itself, which takes a submit two signers signed. There is no upgrade.
- It [holds](https://etherscan.io/address/0x38741a69785e84399fcf7c5ad61d572f7ecb1dab) 21.78 ETH, 133,737 USDC and 7,975 USDT that hundreds of accounts paid in.

## Reviewer notes

### Mechanism

submit (EverPay.sol, 197-230) builds an id from its arguments, recovers each signature through ecAddress (260-285, ecrecover) and stores a confirmation per signer; isConfirmed (243-251) counts the stored signers that confirmed and needs `required`, 2. It then calls the signed target. addOwner, removeOwner, replaceOwner, changeRequirement, setOperator and executes carry onlyWallet (72-75): msg.sender must be the contract, which only submit can bring about. The operator can only pause (114). The contract is no proxy and its source has no delegatecall.

Under EIP-8151 a signer with real code recovers to nothing, so with two such signers no payout and no signer change passes. Their code could vouch only in a transaction that runs it first, and a user who waits for a payout can't make it. submit has no gate that limits it to the signers, so the amended text doesn't cover it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"): CRITICAL.
- Runs at the block: `pay-two` and `replace-two` put two test keys in the first two signer slots and use real ECDSA signatures; one signature isn't enough, and the operator and a signer are refused a direct replaceOwner.
- Whose money: the check `depositors` counts the accounts that paid in ETH, USDC, USDT and DAI, from ethPandaOps Xatu logs.
- It is in use: `last-payout` is from block 26,378,880.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: back from fixed/ (the census on #6053): only its own signers' signatures replace a signer. INFORMATIONAL to CRITICAL, liveness to funds-locked.
