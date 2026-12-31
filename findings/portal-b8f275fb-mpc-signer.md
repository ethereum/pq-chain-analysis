---
id: portal-b8f275fb-mpc-signer
format: 2
title: "Symbiosis Portal releases locked tokens on one forgeable MPC key"
status: confirmed
severity: MEDIUM
justification: "Its only releaser runs calls signed by one ECDSA MPC key; only a proxy upgrade changes what Portal trusts."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26739200
contract:
  address: "0xb8f275fbf7a959f4bce59999a2ef122a099e81a8"
  name: "Portal"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb8f275fbf7a959f4bce59999a2ef122a099e81a8#code
  proxy_of: "0x4387bd011de13db2e7f22878337e4152d870e89b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1da522b35363c1eda4833bc121c8f3c67b2caa75"
value:
  usd: 1444704
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move BridgeV2 to a post-quantum signer once one exists, or upgrade Portal to trust a bridge that verifies one."
evidence_level: source
checks:
- id: bridge
  call: '0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'
  fn: bridge()(address)
  is: '0x5523985926aa12ba58dc5ad00ddca99678d7227e'
  says: Portal's bridge is BridgeV2 0x55239859
  for:
  - what
  - evidence-1
  - justification
- id: only-bridge
  source: '0x4387bd011de13db2e7f22878337e4152d870e89b'
  file: Portal.sol
  line: 126
  has: 'require(bridge == msg.sender, "Symb: caller is not the bridge");'
  says: the release functions run only for the bridge
  for:
  - what
  - evidence-1
- id: unsynth
  source: '0x4387bd011de13db2e7f22878337e4152d870e89b'
  file: Portal.sol
  line: 297
  has: ) external onlyBridge whenRunning {
  says: unsynthesize is bridge-only and needs Portal running
  for:
  - what
  - evidence-1
- id: unsynth-pay
  source: '0x4387bd011de13db2e7f22878337e4152d870e89b'
  file: Portal.sol
  line: 305
  has: TransferHelper.safeTransfer(_token, _to, _amount - _stableBridgingFee);
  says: unsynthesize pays the named token to the named recipient
  for:
  - what
  - evidence-1
  - justification
- id: tracked-sub
  source: '0x4387bd011de13db2e7f22878337e4152d870e89b'
  file: Portal.sol
  line: 302
  has: balanceOf[_token] = balanceOf[_token] - _amount;
  says: a release first draws down the balance Portal tracks for the token
  for:
  - what
  - notes
- id: bridge-set
  source: '0x4387bd011de13db2e7f22878337e4152d870e89b'
  file: Portal.sol
  line: 152
  has: bridge = _bridge;
  says: the bridge is set in the initializer, the only place Portal writes it
  for:
  - action
  - justification
  - notes
- id: transmitter
  call: '0x5523985926aa12ba58dc5ad00ddca99678d7227e'
  fn: isTransmitter(address)(bool)
  args:
  - '0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'
  is: true
  says: BridgeV2 trusts Portal as a receive side it may call
  for:
  - what
  - evidence-2
- id: bv2-impl
  storage: '0x5523985926aa12ba58dc5ad00ddca99678d7227e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001995bb51aabe557ce119249289c37e0bf5282f32'
  says: BridgeV2 runs 0x1995bb51, whose source backs the checks below
  for:
  - evidence-2
- id: bv2-sig
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  line: 73
  has: 'require(SignatureChecker.isValidSignatureNow(mpc(), hash, signature), "BridgeV2: invalid signature");'
  says: BridgeV2 accepts a request signed by the MPC key
  for:
  - what
  - evidence-2
  - justification
- id: bv2-call
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  line: 252
  has: (bool success, bytes memory data) = _receiveSide.call(_callData);
  says: and calls the trusted receive side with the request's calldata
  for:
  - what
  - evidence-2
- id: mpc
  call: '0x5523985926aa12ba58dc5ad00ddca99678d7227e'
  fn: mpc()(address)
  is: '0x6fa7e8fafa2bf1f0e0677d82716b0da405731f88'
  says: the MPC signer is 0x6fa7e8fa
  for:
  - what
  - evidence-2
- id: mpc-eoa
  code: '0x6fa7e8fafa2bf1f0e0677d82716b0da405731f88'
  is: empty
  says: the MPC signer has no code, so its signature is checked with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: paused
  call: '0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'
  fn: paused()(bool)
  is: false
  says: Portal is not paused
  for:
  - notes
- id: safemode
  call: '0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'
  fn: safeMode()(bool)
  is: false
  says: Portal is not in safe mode
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'
  is: 1270862076492
  says: Portal holds about 1,270,862 USDC locked for bridged users
  for:
  - what
  - whose
  - evidence-3
- id: usdc-tracked
  call: '0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 1270829740643
  says: of which it tracks about 1,270,830 USDC as releasable
  for:
  - what
  - evidence-3
  - notes
- id: usdc-floor
  call: '0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'
  fn: reserveFloor(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: no reserve floor holds USDC back
  for:
  - notes
- id: owner
  call: '0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'
  fn: owner()(address)
  is: '0x5112eba9bc2468bb5134cbfbeab9334edae7106a'
  says: Portal's owner 0x5112eba9 can pause it
  for:
  - notes
- id: g-owner-threshold
  call: '0x5112eba9bc2468bb5134cbfbeab9334edae7106a'
  fn: getThreshold()(uint256)
  is: 3
  says: Portal's owner 0x5112eba9 is a Safe needing 3 of its 5 owners
  for:
  - notes
- id: g-owners
  call: "0x5112eba9bc2468bb5134cbfbeab9334edae7106a"
  fn: "getOwners()(address[])"
  is: ["0x1ff01aecfe949a948fc28058fc36945c44e6a9c8", "0xdd335d90de6e4ece62c966ff07a000cf26e19c0e", "0x74bcc68b52e3de4c105cee3eb1814fe496a60ab9", "0x32e42eee9586d685a40a26f8bac4197cea967b5f", "0x03b297540faa0378de101ded2df308a6bb291d1c"]
  says: "that Safe has five owners"
  for: [notes]
- id: g-owner-1ff01a
  code: "0x1ff01aecfe949a948fc28058fc36945c44e6a9c8"
  is: empty
  says: "this owner of the Safe is a plain account"
  for: [notes]
- id: g-owner-dd335d
  code: "0xdd335d90de6e4ece62c966ff07a000cf26e19c0e"
  is: empty
  says: "this owner of the Safe is a plain account"
  for: [notes]
- id: g-owner-74bcc6
  code: "0x74bcc68b52e3de4c105cee3eb1814fe496a60ab9"
  is: empty
  says: "this owner of the Safe is a plain account"
  for: [notes]
- id: g-owner-32e42e
  code: "0x32e42eee9586d685a40a26f8bac4197cea967b5f"
  is: empty
  says: "this owner of the Safe is a plain account"
  for: [notes]
- id: g-owner-03b297
  code: "0x03b297540faa0378de101ded2df308a6bb291d1c"
  is: empty
  says: "this owner of the Safe is a plain account"
  for: [notes]
- id: g-admin-owner
  call: '0x1da522b35363c1eda4833bc121c8f3c67b2caa75'
  fn: owner()(address)
  is: '0x5112eba9bc2468bb5134cbfbeab9334edae7106a'
  says: Portal's proxy admin is owned by the same Safe
  for:
  - notes
- id: g-bridge-admin
  storage: '0x5523985926aa12ba58dc5ad00ddca99678d7227e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001da522b35363c1eda4833bc121c8f3c67b2caa75'
  says: BridgeV2 is upgraded by the same proxy admin
  for:
  - notes
- id: g-bridge-owner
  call: '0x5523985926aa12ba58dc5ad00ddca99678d7227e'
  fn: owner()(address)
  is: '0x5112eba9bc2468bb5134cbfbeab9334edae7106a'
  says: BridgeV2's owner is the same Safe
  for:
  - notes
- id: g-change-mpc
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: BridgeV2.sol
  line: 210
  has: function changeMPC(address _newMPC) external onlyOwnerOrMPC returns (bool) {
  says: the owner (or the MPC key) can replace the MPC key
  for:
  - notes
- id: g-change-now
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: BridgeV2.sol
  line: 267
  has: newMPCEffectiveTime = block.timestamp;
  says: a new MPC key takes effect at once
  for:
  - notes
- id: g-direct
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: BridgeV2.sol
  lines:
  - 126
  - 129
  has: function receiveRequestV2(bytes memory _callData, address _receiveSide) external onlyMPC whenRunning
  says: the MPC key can also send the request itself, a transaction it signs with the same key
  for:
  - notes
- id: g-pauser
  call: '0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'
  fn: pauser()(address)
  is: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  says: Portal obeys the safe-mode pauser 0x3e4adcf9
  for:
  - notes
- id: g-pauser-owner
  call: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  fn: owner()(address)
  is: '0x5112eba9bc2468bb5134cbfbeab9334edae7106a'
  says: the pauser is owned by the same Safe
  for:
  - notes
- id: g-pauser-state
  call: '0x3e4adcf98e77f6d8022639f7135be4a3850033ed'
  fn: isPaused()(bool)
  is: false
  says: the pauser is not in safe mode
  for:
  - notes
- id: g-mpc-nonce
  nonce: '0x6fa7e8fafa2bf1f0e0677d82716b0da405731f88'
  is: 0
  says: the MPC key has never sent a transaction itself; requests arrive signed
  for:
  - notes
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show unsynthesize is bridge-only and pays the named token; BridgeV2 runs any request the MPC key (no code) signs; Portal tracks 1.31M USDC with a zero reserve floor; running."
  claims: "a674851cded34f943fcced131fbd0d584fa1d16df4a9f0f63d757d6927096297"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BridgeV2 runs any request one plain-key MPC key signs, and Portal pays it (bv2-sig, mpc-eoa, unsynth-pay); the 3-of-5 Safe of plain-key owners upgrades both (g-owners, g-owner-*, g-admin-owner)"
  claims: "f2e0e251ee22b022e285a4cae6ee8151c639034013e1ce371167093f60f8a296"
related: [bridgev2-55239859-mpc-signer, gnosissafe-5112eba9-admin-owner-keys]
---

## What happens

This Symbiosis Portal holds tokens locked for bridged users and releases them only when its bridge calls. The bridge runs any request signed by one MPC key checked with ECDSA, so forging that key releases what Portal tracks, about 1.27 million USDC.

## Evidence

- The [Portal](https://etherscan.io/address/0x4387bd011de13db2e7f22878337e4152d870e89b#code) pays the named token to the named recipient only when its bridge, BridgeV2 0x55239859, calls.
- [BridgeV2](https://etherscan.io/address/0x1995bb51aabe557ce119249289c37e0bf5282f32#code) calls Portal, a trusted receive side, on a request signed by its MPC key, an account without code.
- It holds about 1,270,862 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xb8f275fbf7a959f4bce59999a2ef122a099e81a8), of which it tracks about 1,270,830 as releasable.

## Reviewer notes

### Mechanism

Portal.unsynthesize is onlyBridge and whenRunning (not paused, not in safe mode). It draws the amount down from the balance Portal tracks for the token and pays the named recipient. BridgeV2 accepts a request signed by mpc() and calls a trusted receive side with its calldata; Portal is one. The MPC signer has no code, so SignatureChecker checks it with ECDSA. Portal writes bridge only in its initializer, so only a proxy upgrade by its admin changes what it trusts; BridgeV2's own card covers changing the MPC key. One key passes: the MPC key, which has never sent a transaction itself, signs requests for receiveRequestV2Signed and could also send them through receiveRequestV2. Guards: no cap on a release (the USDC reserve floor is 0); the owner Safe (3 of 5) owns Portal, BridgeV2, their proxy admin and the safe-mode pauser, which is off, and can replace the MPC key with immediate effect. The path is live.

### Checks

- eth_getCode at block 26,739,200: 2,141 bytes
- EIP-1967 implementation slot at block 26,739,200: 0x4387bd011de13db2e7f22878337e4152d870e89b
- EIP-1967 admin slot at block 26,739,200: 0x1da522b35363c1eda4833bc121c8f3c67b2caa75
- Sourcify/Blockscout/Routescan for 0xb8f275fbf7a959f4bce59999a2ef122a099e81a8: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x4387bd011de13db2e7f22878337e4152d870e89b: verified, name Portal
- value at block 26,739,200: 0.00 ETH + 7 priced tokens = $1,444,704
- Only USDC's tracked balance and reserve floor are read; other tokens' releasable amounts are not read.
- Rated MEDIUM like BridgeV2's card: the fix is an upgrade or a new signer, once a post-quantum one exists.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read the MPC paths, the pause and safe-mode guards, the reserve floor and who owns each; checks g-* added. Confirmed.
- 2026-12-29: read again at block 26,739,200 (#6541): the MPC key is 0x6fa7e8fa since block 26,734,346, still one key without code. USDC and value re-read. MEDIUM stands.
- 2026-12-30: the five owners of the Safe that can make the fix are read; all are plain accounts (#6545).
