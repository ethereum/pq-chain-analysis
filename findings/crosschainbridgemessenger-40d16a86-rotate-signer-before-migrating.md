---
id: crosschainbridgemessenger-40d16a86-rotate-signer-before-migrating
format: 2
title: Paxos bridge witness and attestor keys must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a witness or attestor key moves to real code; the bridge manager can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  name: CrossChainBridgeMessenger
  project: paxos
  code: verified
  code_url: https://etherscan.io/address/0xb9de5840469185bc07c217077685fa1eec7b362f#code
  proxy_of: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdd05d7769c622ab60aed26318b2a5b0308b77683'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the witness or attestor role to a new key before that key's account moves to real code.
evidence_level: source
checks:
- id: team
  source: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  file: contracts/CrossChainBridgeMessenger.sol
  line: 38
  has: '@custom:security-contact smart-contract-security@paxos.com'
  says: the verified source names Paxos as its team
  for:
  - project
  - what
- id: witness-check
  source: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  file: contracts/CrossChainBridgeMessenger.sol
  lines:
  - 228
  - 229
  has: if (!hasRole(WITNESS_ROLE, witness)) revert NotWitness(witness);
  says: the recovered witness must hold WITNESS_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: attestor-check
  source: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  file: contracts/CrossChainBridgeMessenger.sol
  lines:
  - 245
  - 246
  has: if (!hasRole(ATTESTOR_ROLE, attestor)) revert NotAttestor(attestor);
  says: the recovered attestor must hold ATTESTOR_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  file: PaxosToken/contracts/lib/ECRecover.sol
  line: 37
  has: address signer = ecrecover(digest, v, r, s);
  says: signatures are recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: mints-paused
  source: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  file: contracts/CrossChainBridgeMessenger.sol
  line: 216
  has: if ($.mintsPaused) revert CompleteSendPaused();
  says: completeSend stops when mints are paused
  for:
  - what
- id: not-paused
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: mintsPaused()(bool)
  is: 'false'
  says: mints are not paused at the block
  for:
  - notes
- id: usdg-domain
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: tokenForAssetDomainId(uint32)(address)
  args:
  - 3
  is: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  says: USDG is registered for minting under asset domain 3
  for:
  - what
- id: complete-tx
  tx: '0x17109377798a8e06c62a1216ccdd02e65bb0876194bc288fbe8961eefa3b9b99'
  to: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  ok: true
  says: a completeSend call to this proxy succeeded
  for:
  - evidence-2
  - what
- id: witness-holds
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: isWitness(address)(bool)
  args:
  - '0x800ac3242a6bacfca4b510be2cc6a156f9c28025'
  is: 'true'
  says: 0x800a...8025 holds WITNESS_ROLE
  for:
  - notes
- id: attestor-holds
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: isAttestor(address)(bool)
  args:
  - '0x531f8a5df301199c1a307fdf0353335f0295bfea'
  is: 'true'
  says: 0x531f...bfea holds ATTESTOR_ROLE
  for:
  - notes
- id: witness-code
  code: '0x800ac3242a6bacfca4b510be2cc6a156f9c28025'
  is: empty
  says: the witness has no code
  for:
  - notes
- id: attestor-code
  code: '0x531f8a5df301199c1a307fdf0353335f0295bfea'
  is: empty
  says: the attestor has no code
  for:
  - notes
- id: role-admin-w
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7'
  is: '0xcce296b040332a080e6df13515a3ec2869e21cd20f7344af0987ddb938d8bd21'
  says: BRIDGE_MANAGER_ROLE administers WITNESS_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: role-admin-a
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4'
  is: '0xcce296b040332a080e6df13515a3ec2869e21cd20f7344af0987ddb938d8bd21'
  says: BRIDGE_MANAGER_ROLE administers ATTESTOR_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant
  source: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 151
  - 152
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a role's admin can grant it to a new account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: manager
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xcce296b040332a080e6df13515a3ec2869e21cd20f7344af0987ddb938d8bd21'
  - '0xdd05d7769c622ab60aed26318b2a5b0308b77683'
  is: 'true'
  says: 0xdd05...7683 holds BRIDGE_MANAGER_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delay
  call: '0xdd05d7769c622ab60aed26318b2a5b0308b77683'
  fn: getMinDelay()(uint256)
  is: '86400'
  says: the bridge manager is a timelock with a one-day minimum delay
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 check
  for:
  - evidence-1
- id: usdg-bal
  call: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  is: '400000'
  says: the proxy holds 0.4 USDG (6 decimals)
  for:
  - whose
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
- id: fees-note
  source: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  file: contracts/CrossChainBridgeMessenger.sol
  line: 21
  has: Fee-bearing completions retain fees in this contract until an authorized withdrawal.
  says: what the contract holds is retained fees
  for:
  - whose
- id: withdraw-fees
  source: '0xb9de5840469185bc07c217077685fa1eec7b362f'
  file: contracts/base/CrossChainBridgeMessengerAdmin.sol
  lines:
  - 92
  - 98
  has: IERC20(token).safeTransfer(recipient, amount);
  says: FEE_WITHDRAWER_ROLE can withdraw held tokens
  for:
  - whose
- id: fee-withdrawer
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xcecef922ac6ded813804bed2d5fdf033decf4a090fa3c9b9f529302a0aff6455'
  - '0xdd05d7769c622ab60aed26318b2a5b0308b77683'
  is: 'true'
  says: the timelock holds FEE_WITHDRAWER_ROLE
  for:
  - notes
- id: inbound
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: getInboundRateLimitState(uint16,uint32)(uint256,uint256,uint256,uint256)
  args:
  - 7
  - 3
  is:
  - '100000000000000'
  - '94000000000000'
  - '1157407407'
  - '1794950267'
  says: the inbound limit for source chain 7 and asset domain 3 has 94,000,000 of 100,000,000 USDG left
  for:
  - notes
- id: rate-limiter
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x15975e67e85433b86162c65eeaf7d19d2b619671751d1f6d4d320dc195d465db'
  - '0xdd05d7769c622ab60aed26318b2a5b0308b77683'
  is: 'true'
  says: the timelock holds RATE_LIMITER_ROLE
  for:
  - notes
- id: default-admin
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: defaultAdmin()(address)
  is: '0xdd05d7769c622ab60aed26318b2a5b0308b77683'
  says: the timelock is the default admin, which authorizes upgrades
  for:
  - notes
- id: pauser
  call: '0x40d16a860e295fb4e096cdb5e99c32721194add4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x139c2898040ef16910dc9f44dc697df79363da767d8bc92f2e310312b816e46d'
  - '0x3af3e85f4f97de7ad0f000b724fb77fe5ffc024b'
  is: 'true'
  says: 0x3af3...024b holds PAUSE_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-40d16a86, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paxos CrossChainBridgeMessenger proxy: mints such as USDG need ECDSA signatures from a witness key
    and an attestor key, with no ERC-1271 path; the bridge manager role, held by a timelock with a one-day delay,
    can move either role to a new key. Confirmed INFORMATIONAL PQ-17, live: not paused and mints succeed. The card
    does not claim these are the only role holders, since logs could not be read on the node. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: completeSend (CrossChainBridgeMessenger.sol 228-229, 245-246) needs ecrecover'd WITNESS/ATTESTOR roles; timelock admins both roles; live: mintsPaused false, tx 0x1710\u2026 ran completeSend"
  claims: "5aafc4e9961b4ad0e581d694545040245c5e104633564acbbe88ced8f7a92d5a"
related: []
---

## What happens

Paxos's bridge mints tokens such as USDG on Ethereum only when a witness key and an attestor key both sign with ECDSA; mints are live and in use. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working. A one-day timelock can give the role to a new key.

## Evidence

- [completeSend](https://etherscan.io/address/0xb9de5840469185bc07c217077685fa1eec7b362f#code) recovers the witness and attestor signatures with ecrecover and requires each role, with no ERC-1271 path.
- [This transaction](https://etherscan.io/tx/0x17109377798a8e06c62a1216ccdd02e65bb0876194bc288fbe8961eefa3b9b99) completed a USDG transfer into Ethereum through this proxy.
- Witness and attestor roles are granted by the [bridge manager](https://etherscan.io/address/0xdd05d7769c622ab60aed26318b2a5b0308b77683), a timelock with a one-day delay.

## Reviewer notes

### Mechanism

completeSend (CrossChainBridgeMessenger.sol 208-288) stops if mintsPaused, recovers the witness signature over the burn receipt with ECRecover.recover (plain ecrecover, lines 228-229 and ECRecover.sol 37) and requires WITNESS_ROLE, checks version, destination chain and the nonce, then recovers the attestor signature over the receipt plus mint amount and expiry and requires ATTESTOR_ROLE (245-246). It then mints the registered token to the recipient, subject to the inbound rate limit. At the block mintsPaused is false, USDG is registered under asset domain 3, and the inbound limit for source chain 7 and domain 3 has 94,000,000 USDG of 100,000,000 left (refill setter: RATE_LIMITER_ROLE, the timelock). PAUSE_ROLE (0x3af3...024b) can pause mints. WITNESS_ROLE and ATTESTOR_ROLE have BRIDGE_MANAGER_ROLE as admin (initialize, 74-75), held by the TimelockController 0xdd05...7683 (min delay 86,400 s), which is also default admin and can upgrade. The witness 0x800a...8025 and attestor 0x531f...bfea hold their roles at the block; both have no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a witness or attestor with code: the source has no isValidSignature, and the runtime code lacks selector 0x1626ba7e.
- Ruled out: a direct path that mints without the signatures: only completeSend calls increaseSupplyToAddress in this contract; owner functions manage tokens, roles, limits and fee withdrawal.
- Ruled out: a break under EIP-8151 alone: the recovery uses the ecrecover builtin with all gas forwarded, so no fixed gas amount is involved.
- Ruled out: a closed path: mints are not paused, USDG is registered and completeSend succeeded at block 26,395,012.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
