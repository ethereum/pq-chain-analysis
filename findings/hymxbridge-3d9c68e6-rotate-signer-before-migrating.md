---
id: hymxbridge-3d9c68e6-rotate-signer-before-migrating
format: 2
title: "Users' money locks if two of this bridge's three signers take real code"
status: confirmed
severity: CRITICAL
justification: Payouts and new signers both need two of the three signers; no other account can pay, replace one or upgrade.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  name: HymxBridge
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 10914
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Have two signers replace each key (replaceOwner, through submit) before a second signer's account takes real code."
evidence_level: source
checks:
- id: submit-open
  source: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  file: hymx-bridge.sol
  line: 204
  has: ) public whenNotPaused returns (bytes32, bool) {
  says: submit checks only that the contract is not paused, nothing about the sender
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: recover
  source: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  file: hymx-bridge.sol
  line: 209
  has: address owner = ecAddress(id, sigs[i]);
  says: submit recovers each signer with ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: count
  source: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  file: hymx-bridge.sol
  line: 219
  has: if (!isConfirmed(id)) return (id, false);
  says: and pays only once enough signers have signed
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: self-only
  source: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  file: hymx-bridge.sol
  line: 73
  has: require(msg.sender == address(this), "not_wallet");
  says: "onlyWallet: only the contract itself may call"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: replace
  source: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  file: hymx-bridge.sol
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
  source: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  file: hymx-bridge.sol
  line: 120
  has: function addOwner(address owner) public onlyWallet {
  says: and a signer added the same way
  for:
  - justification
  - notes
- id: executes
  source: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  file: hymx-bridge.sol
  line: 233
  has: payable public onlyWallet
  says: the other function that pays is for the contract itself too
  for:
  - justification
  - notes
- id: operator-only-pauses
  source: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  file: hymx-bridge.sol
  line: 114
  has: function setPaused(bool _paused) public onlyOperator {
  says: the operator pauses
  for:
  - notes
- id: owners
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  fn: getOwners()(address[])
  is:
  - "0xd20137b2776037f07b60359ce79d8f2f4ff5ec56"
  - "0xc6bc28e78a506d8c96506079e66e9614ea270ae7"
  - "0x952ff59dc8bbadb372975afd229c571b6cbba29a"
  says: the three signers
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: required
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  fn: getRequire()(uint256)
  is: 2
  says: two of them must sign
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: open
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  fn: getPaused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: signer-1
  code: "0xd20137b2776037f07b60359ce79d8f2f4ff5ec56"
  is: empty
  says: signer 1 is an account without code
  for:
  - notes
- id: signer-2
  code: "0xc6bc28e78a506d8c96506079e66e9614ea270ae7"
  is: empty
  says: signer 2 is an account without code
  for:
  - notes
- id: signer-3
  code: "0x952ff59dc8bbadb372975afd229c571b6cbba29a"
  is: empty
  says: signer 3 is an account without code
  for:
  - notes
- id: pay-two
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b27fa8503875f83d8718512fef81a15bc8cfbb9f4b7fc19d632008161506496b04cbf8f4cb9decd3099f70de837cbba00015622df797dad6cd97167b711e01db1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fbfb00a8ec121db6597af361519be2e6cba85221f5d9a2fca8a3b25c62b498ab4a0adfa145e8bf8947e35c8130f495a0e26047295d5a45de5f0448503dfa94431c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa746c376f92a628ed734f8a8014cb0746ceb8749165a6be88b4a8e4385285bcb0000000000000000000000000000000000000000000000000000000000000001"
  says: with two test keys as signers, a payout both signed goes through when a stranger sends it
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pay-one
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b27fa8503875f83d8718512fef81a15bc8cfbb9f4b7fc19d632008161506496b04cbf8f4cb9decd3099f70de837cbba00015622df797dad6cd97167b711e01db1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa746c376f92a628ed734f8a8014cb0746ceb8749165a6be88b4a8e4385285bcb0000000000000000000000000000000000000000000000000000000000000000"
  says: with one signature it does not
  for:
  - what
  - justification
  - notes
- id: pay-real
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  data: "0x87c784b100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b27fa8503875f83d8718512fef81a15bc8cfbb9f4b7fc19d632008161506496b04cbf8f4cb9decd3099f70de837cbba00015622df797dad6cd97167b711e01db1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fbfb00a8ec121db6597af361519be2e6cba85221f5d9a2fca8a3b25c62b498ab4a0adfa145e8bf8947e35c8130f495a0e26047295d5a45de5f0448503dfa94431c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  is: "0xa746c376f92a628ed734f8a8014cb0746ceb8749165a6be88b4a8e4385285bcb0000000000000000000000000000000000000000000000000000000000000000"
  says: with the real signers stored, the test signatures count for nothing
  for:
  - notes
- id: replace-two
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  data: "0x87c784b1000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111110000000000000000000000003d9c68e6b4c7105a6ae66c30b204a73f053bd45d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044e20056e6000000000000000000000000952ff59dc8bbadb372975afd229c571b6cbba29a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041e4a3b4fad1a5f574ed01bd0bf2f79b0f92bfe9dffafc7d360cb2844786c425dc64f0c624bd259ccd71bfd505fe9a6e6536de648df88891c1b79140020cbb722f1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004125290b8e52bd272ae474ffc2ca44495c08b1bd379bab1c643194f8bcc75c914d4ad479fb530031d093b6366c2c2343fda77ffe252bd723b6d87c4cd0cdb293021c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xf78f8a2b0e01ed5c26312e83429ddd4fa68b45e130939f2973cb8fcd13fde75d0000000000000000000000000000000000000000000000000000000000000001"
  says: two signatures replace a signer through submit
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: replace-one
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  data: "0x87c784b1000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111110000000000000000000000003d9c68e6b4c7105a6ae66c30b204a73f053bd45d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044e20056e6000000000000000000000000952ff59dc8bbadb372975afd229c571b6cbba29a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e4a3b4fad1a5f574ed01bd0bf2f79b0f92bfe9dffafc7d360cb2844786c425dc64f0c624bd259ccd71bfd505fe9a6e6536de648df88891c1b79140020cbb722f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x000000000000000000000000beee704176bb65f46b75e2a502bcbe9ea9321021"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x000000000000000000000000edd3a271800df80725e0c54a2bb0dcec56ed8ca3"
        "0x0b7bdd68eea6ba93deb220d21d65dbc2b7ce89697f1d2e1f431d6fb4e0df76e6": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x417c239dcaebd74cdcb60125c27c281663dddcfcfbd39e57fa325a3e167c0df7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xf78f8a2b0e01ed5c26312e83429ddd4fa68b45e130939f2973cb8fcd13fde75d0000000000000000000000000000000000000000000000000000000000000000"
  says: one does not
  for:
  - justification
  - notes
- id: replace-signer
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  data: "0xe20056e6000000000000000000000000952ff59dc8bbadb372975afd229c571b6cbba29a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0xd20137b2776037f07b60359ce79d8f2f4ff5ec56"
  reverts_with: not_wallet
  says: nor can a signer by a direct call
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: operator
  call: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  fn: getOperator()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no operator is set, so nobody can pause
  for:
  - notes
- id: no-1271
  bytecode: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  has: 1626ba7e
  absent: true
  says: "the code holds no ERC-1271 selector: it never asks a signer's account"
  for:
  - what
  - notes
- id: no-impl
  storage: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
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
  storage: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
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
  storage: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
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
  selector: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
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
  - "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  is: 2329661528674476973
  says: the contract holds 2.33 ETH at the block
  for:
  - what
  - evidence-3
  - notes
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  is: 7249014274
  says: it holds 7,249 USDC
  for:
  - what
  - evidence-3
  - notes
- id: deposit-1
  tx: "0x0e467b765998b8c4ad6464ac892ef5aa734f21f3953b4e04cad0548d0e5d487e"
  ok: true
  says: a user pays in 151.30 USDC
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: deposit-2
  tx: "0xf9e00e96b2c4ea56b75846d033648a595280d6381f1acb261ba42149059c565c"
  ok: true
  says: another user pays in 157 USDC
  for:
  - what
  - whose
  - notes
- id: deposit-3
  tx: "0x047b9cc8a4750516fd607d6e0421f292ed77dc3b845169f9721df5c39d0db10f"
  to: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  ok: true
  says: a third pays in ETH
  for:
  - what
  - whose
  - notes
- id: receive
  source: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  file: hymx-bridge.sol
  line: 178
  has: emit Deposit(msg.sender, msg.value);
  says: ETH sent to the contract is logged as a deposit of its sender
  for:
  - what
  - whose
  - notes
- id: last-payout
  tx: "0xaf339a01865981cfb9617018e721be85fd7dde974dbc959fc5e307e00a652b3b"
  to: "0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d"
  ok: true
  says: a submit in block 26,711,825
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
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c0bf-6cb5-72d2-9813-d2c02a0ae703, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm 3 signers/threshold 2, ecrecover submit, signature-only replaceOwner, no upgrade, and 2.33 ETH + 7,249 USDC held."
  claims: "4977697571d9eeb8e2e61356567ae7dedaadcaedbe5bc9aeddf017204cb75148"
related:
- everpay-38741a69-rotate-signer-before-migrating
---

## What happens

This bridge holds money its users paid in and pays out through submit, which anyone can send, on ECDSA signatures of two of its three signers. Only the same signatures can replace a signer, and nothing upgrades the code. If two signers' accounts take real code, all it holds is locked.

## Evidence

- [submit](https://etherscan.io/address/0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d#code) checks nothing about its sender. It recovers each signature with ecrecover and pays once two of the three stored signers have signed.
- [replaceOwner](https://etherscan.io/address/0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d#code) and the other signer changes run only when the contract calls itself, which takes a submit two signers signed. There is no upgrade.
- It [holds](https://etherscan.io/address/0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d) 2.33 ETH and 7,249 USDC that users sent to it, as in this [deposit](https://etherscan.io/tx/0x0e467b765998b8c4ad6464ac892ef5aa734f21f3953b4e04cad0548d0e5d487e) of 151.30 USDC.

## Reviewer notes

### Mechanism

submit (hymx-bridge.sol, 197-230) builds an id from its arguments, recovers each signature through ecAddress (260-285, ecrecover) and stores a confirmation per signer; isConfirmed (243-251) counts the stored signers that confirmed and needs `required`, 2. It then calls the signed target. addOwner, removeOwner, replaceOwner, changeRequirement, setOperator and executes carry onlyWallet (72-75): msg.sender must be the contract, which only submit can bring about. No operator is set. The contract is no proxy and its source has no delegatecall.

Under EIP-8151 a signer with real code recovers to nothing, so with two such signers no payout and no signer change passes. Their code could vouch only in a transaction that runs it first, and a user who waits for a payout can't make it. submit has no gate that limits it to the signers, so the amended text doesn't cover it.

### Checks

- eth_getCode at block 26,732,540: 12,434 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0x3d9c68e6b4c7105a6ae66c30b204a73f053bd45d: verified, name HymxBridge
- value at block 26,732,540: 2.33 ETH + 1 priced token = $10,914
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"; the census on #6053): CRITICAL.
- The source is EverPay's but for the contract's name; its three signers are its own.
- Runs: `pay-two` and `replace-two` put two test keys in the first two signer slots and use real ECDSA signatures; one signature isn't enough.
- It is in use: `last-payout` is from block 26,711,825. 34 accounts have sent it USDC (explorer's transfer list).

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: filed directly for #6053, as the lead asked on #209 (04:14); the review pool holds a row for this address.
