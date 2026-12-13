---
id: multisigbridge-843ecfdb-manager-signatures
format: 2
title: MultiSigBridge pays out ETH and tokens on three of four managers' ECDSA keys
status: confirmed
severity: MEDIUM
justification: Three forged manager keys pay out the bridge's funds; it cannot be upgraded, so managers must move funds to a new one.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81"
  name: "MultiSigBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x60026525f06e886d30f18d5da25f3d1ef82993ef"
value:
  usd: 24
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the managers approve a successor that checks post-quantum signatures and move the funds there.
evidence_level: source
checks:
- id: recover
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1126
  has: address mAddress = ECDSA.recover(hash, sign);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: ecrecover
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 146
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile directly
  for:
  - what
  - evidence-1
- id: member
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1128
  has: if (managers[mAddress] == 1) {
  says: a recovered address counts only if it is a stored manager
  for:
  - what
  - evidence-1
- id: quorum
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1115
  has: return sManagersCount >= current_min_signatures;
  says: the count of manager signatures must reach current_min_signatures
  for:
  - what
  - evidence-1
- id: min
  call: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  fn: current_min_signatures()(uint8)
  is: '3'
  says: three manager signatures are needed at the block
  for:
  - what
  - evidence-1
- id: managers
  storage: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: the manager list holds four addresses
  for:
  - what
  - evidence-1
- id: withdraw-sig
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1068
  has: require(validSignature(vHash, signatures), "Valid signatures fail");
  says: a withdrawal requires the managers' signatures
  for:
  - what
  - evidence-2
  - justification
- id: withdraw-eth
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1073
  has: to.sendValue(amount);
  says: a withdrawal pays out ETH
  for:
  - what
  - evidence-2
- id: withdraw-token
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1070
  has: transferERC20(ERC20, to, amount);
  says: or tokens
  for:
  - what
  - evidence-2
- id: change
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1081
  has: function createOrSignManagerChange(
  says: a manager change function exists
  for:
  - evidence-3
  - notes
- id: change-sig
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1088
  has: require(validSignature(vHash, signatures), "Valid signatures fail");
  says: a manager change needs the managers' quorum
  for:
  - evidence-3
  - notes
- id: n0-last
  nonce: '0xa70b2095f49a54c4aed44bd19b27dd2d0d9a021e'
  is: 14
  at: 17257923
  says: all 14 were sent by block 17,257,923 (2023-05-14)
  for:
  - notes
- id: upgrade
  call: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  fn: upgrade()(bool)
  is: 'false'
  says: no successor has been approved, so the owner's sweep functions are shut
  for:
  - evidence-3
  - notes
  - action
- id: deposit-token
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1321
  has: token.safeTransferFrom(from, address(this), amount, bugERC20s);
  says: users deposit tokens to cross out
  for:
  - whose
  - evidence-2
- id: deposit-eth
  source: '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  file: MultiSigBridge.sol
  line: 1327
  has: require(msg.value == amount, "Inconsistency Ethereum amount");
  says: or ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81'
  is: '15893104726673092'
  says: the bridge holds about 0.016 ETH
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks re-read ok: withdrawals need 3 of 4 manager ECDSA sigs (lines 1068, 1115-1128; min=3, 4 managers at block) and pay ETH/tokens (1070-1073); no ERC-1271, owner sweep shut (upgrade=false)"
  claims: "d7d7d52ccfdd76fac5c16cc17181b3be74b90b7f4fa30c5003c1cd5a4c99de2f"
related: []
---

## What happens

This bridge holds ETH and tokens users deposit to cross out and pays a withdrawal when three of its four managers sign it with ECDSA. A quantum attacker who derives three manager keys, and sends the call from one of them, can pay out everything it holds.

## Evidence

- [getManagerFromSignatures](https://etherscan.io/address/0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81#code) recovers each signature with ECDSA and needs three of the four managers.
- [createOrSignWithdraw](https://etherscan.io/address/0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81#code) then pays ETH or tokens to the address in the signed message.
- The [bridge](https://etherscan.io/address/0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81#code) cannot be upgraded; a manager change or a move to a successor needs the same quorum.

## Reviewer notes

### Mechanism

createOrSignWithdraw, createOrSignManagerChange and createOrSignUpgrade can be called only by a manager and each requires validSignature (lines 1068, 1088, 1104): getManagerFromSignatures recovers each 65-byte signature with OpenZeppelin ECDSA.recover (ecrecover, line 146), counts it if managers[recovered] == 1 (1128) and needs current_min_signatures, 3 of 4 (1115, 1194). A withdrawal pays ETH (sendValue) or tokens (transfer or mint). The calling manager is an account whose transactions a quantum attacker holding its key can also send. The contract is not upgradeable; its 'upgrade' names a successor after a quorum signs, then the owner sweeps funds there; no successor is approved at the block. Only one manager has ever sent a transaction, the last at block 17,257,923, so the bridge is little used. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is the managers approving a successor.

### Checks

- eth_getCode at block 26,600,000: 17,892 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x60026525f06e886d30f18d5da25f3d1ef82993ef
- Sourcify/Blockscout for 0x843ecfdb484faee8fd9f355ea4cbd0ff242f8f81: verified, name MultiSigBridge
- value at block 26,600,000: 0.02 ETH + 0 priced tokens = $24
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings.
