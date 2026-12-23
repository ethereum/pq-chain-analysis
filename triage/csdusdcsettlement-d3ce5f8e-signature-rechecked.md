---
id: csdusdcsettlement-d3ce5f8e-signature-rechecked
format: 2
title: "CSD sellers lose payment if a buyer's account takes real code after the lock"
status: candidate
severity: CRITICAL
justification: "A buyer with real code voids settlement after the seller delivered CSD; the USDC refunds and the code cannot change."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-22
block: 26684592
contract:
  address: "0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad"
  name: "CsdUsdcSettlement"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a settlement that does not re-check the buyer's ECDSA signature at settlement, and move trading to it."
evidence_level: source
checks:
- id: lockexec
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 137
  has: if (!registry.trustedExecutor(msg.sender)) revert UnauthorizedExecutor();
  says: only a trusted executor can lock an authorization
  for:
  - notes
- id: lockrecover
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 147
  has: if (_recover(authHash, authSig) != auth.buyer) revert BadSignature();
  says: the lock requires the buyer's ECDSA signature on the authorization
  for:
  - evidence-1
  - what
- id: lockpull
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 149
  has: if (!IERC20(auth.usdc).transferFrom(auth.buyer, address(this), auth.usdcAmount)) {
  says: the lock pulls the buyer's USDC into the contract
  for:
  - evidence-1
  - what
  - whose
- id: lockflag
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 153
  has: usdcLocked[authHash] = true;
  says: the lock marks the authorization's USDC as locked
  for:
  - what
  - justification
- id: csdproof
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  lines:
  - 50
  - 59
  has: struct CsdPaymentProofAttestation {
  says: settlement takes a CSD payment attestation with the CSD txid, genesis hash and seller script
  for:
  - what
  - justification
- id: settleexec
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 204
  has: if (!registry.trustedExecutor(msg.sender)) revert UnauthorizedExecutor();
  says: only a trusted executor can call settleCsdUsdc
  for:
  - evidence-2
- id: lockwindow
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 210
  has: bool isLocked = lockedUntil[authHash] >= block.timestamp;
  says: settlement is allowed only while the lock has not ended
  for:
  - notes
- id: revoked
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  lines:
  - 212
  - 214
  has: if (registry.revokedAuth(authHash) && !isLocked) {
  says: revocation does not stop settlement while the lock runs
  for:
  - notes
- id: settlerecover
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 224
  has: if (_recover(authHash, authSig) != auth.buyer) revert BadSignature();
  says: settlement recovers the buyer's signature again before paying the seller
  for:
  - what
  - evidence-2
  - justification
  - action
- id: settlepay
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 252
  has: if (!IERC20(auth.usdc).transfer(auth.sellerUsdcRecipient, amount)) {
  says: settlement pays the seller's USDC recipient
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: refundtime
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 185
  has: if (block.timestamp <= lockedUntil[authHash]) revert AuthorizationLocked(authHash, lockedUntil[authHash]);
  says: the refund opens only after the lock ends
  for:
  - what
  - evidence-2
  - justification
- id: refundbuyer
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 194
  has: if (!IERC20(auth.usdc).transfer(auth.buyer, amount)) {
  says: the refund pays the locked USDC back to the buyer
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: recoverfn
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 272
  has: function _recover(bytes32 digest, bytes calldata sig) internal pure returns (address) {
  says: the recovery is an internal pure function, so it calls no contract
  for:
  - what
- id: ecrecover
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 288
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is a plain ecrecover call
  for:
  - what
- id: zerorevert
  source: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  file: src/CsdUsdcSettlement.sol
  line: 289
  has: if (signer == address(0)) revert BadSignature();
  says: a zero address from ecrecover reverts with BadSignature
  for:
  - what
  - justification
- id: registry
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  fn: registry()(address)
  is: '0x4bb49f05f4da95807206695094adeb926f84b7a6'
  says: the immutable registry the settlement checks
  for:
  - notes
- id: registry-owner
  call: '0x4bb49f05f4da95807206695094adeb926f84b7a6'
  fn: owner()(address)
  is: '0x78967f9d1993482122efe6628c3fedcb6f4938dd'
  says: the registry's owner account
  for:
  - notes
- id: owner-trusted
  call: '0x4bb49f05f4da95807206695094adeb926f84b7a6'
  fn: trustedExecutor(address)(bool)
  args:
  - '0x78967f9d1993482122efe6628c3fedcb6f4938dd'
  is: true
  says: the registry owner is a trusted executor, so the lock and settlement paths are live
  for:
  - notes
- id: owner-nonce
  nonce: '0x78967f9d1993482122efe6628c3fedcb6f4938dd'
  min: 78
  says: the trusted executor account has sent transactions
  for:
  - notes
- id: owner-code
  code: '0x78967f9d1993482122efe6628c3fedcb6f4938dd'
  is: delegation
  bytes: 23
  target: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  says: the registry owner is an EIP-7702 delegated account
  for:
  - notes
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  is: 5000001
  says: the contract holds 5 USDC at the block
  for:
  - whose
- id: lock-1
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  fn: lockedAmount(bytes32)(uint256)
  args:
  - '0xf02b29095c82c086f5aec8263bccb0a43ea8e29faee21cdc3f3cf40c712ae78e'
  is: '1000000'
  says: open lock 1 of five still holds 1 USDC
  for:
  - whose
  - notes
- id: lock-1-refund
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  data: '0xc7112a9900000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd00000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd65ca851ebecef92058c15689d29bc67c34aacb5590e7b2e3c56a50867a1a8ee200000052c2821f71b19c3d79dfabfb12d4076ba15d83b47d008e582aad6c0d5270bb14cd3bc7fb3b699de1110b8a52397ba093a3a1d03fc9e6d74b6757f937c30000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006a201256000000000000000000000000000000000000000000000000000000006a2020a2b8c05b90259c27623ba0ff76e662c5c8d5e13d9c4044989280af80ecdfc2f00a'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: lock 1, whose buyer is the deployer 0x78967f9d, has expired, and any account can send its refund
  for:
  - whose
  - notes
- id: lock-2
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  fn: lockedAmount(bytes32)(uint256)
  args:
  - '0xd296014b52ec685974824c486db8d365f186325f86f7e499d7828b69906151dc'
  is: '1000000'
  says: open lock 2 of five still holds 1 USDC
  for:
  - whose
  - notes
- id: lock-2-refund
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  data: '0xc7112a9900000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd00000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd65ca851ebecef92058c15689d29bc67c34aacb5590e7b2e3c56a50867a1a8ee200000052c2821f71b19c3d79dfabfb12d4076ba15d83b47d008e582aad6c0d5270bb14cd3bc7fb3b699de1110b8a52397ba093a3a1d03fc9e6d74b6757f937c30000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006a2087f1000000000000000000000000000000000000000000000000000000006a20963d84c636b1d19874d1168fd28add5a5f9eb23002902cbb05359097dd974f17a96d'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: lock 2, whose buyer is the deployer 0x78967f9d, has expired, and any account can send its refund
  for:
  - whose
  - notes
- id: lock-3
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  fn: lockedAmount(bytes32)(uint256)
  args:
  - '0x3e6c2323d236e05161c49981f126b6e849fd6d43c9c1b63388e06f3836aa92c2'
  is: '1000000'
  says: open lock 3 of five still holds 1 USDC
  for:
  - whose
  - notes
- id: lock-3-refund
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  data: '0xc7112a9900000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd00000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd65ca851ebecef92058c15689d29bc67c34aacb5590e7b2e3c56a50867a1a8ee200000052c2821f71b19c3d79dfabfb12d4076ba15d83b47d008e582aad6c0d5270bb14cd3bc7fb3b699de1110b8a52397ba093a3a1d03fc9e6d74b6757f937c30000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006a20954b000000000000000000000000000000000000000000000000000000006a20a397b0eda95d8b1108749a47758f77c519c580e9369858703445e205bf1d616ca7d3'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: lock 3, whose buyer is the deployer 0x78967f9d, has expired, and any account can send its refund
  for:
  - whose
  - notes
- id: lock-4
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  fn: lockedAmount(bytes32)(uint256)
  args:
  - '0xe9372a1f18dd8e0ef64696d35850e7d13399a726fa37947c21107b46ccdb9983'
  is: '1000000'
  says: open lock 4 of five still holds 1 USDC
  for:
  - whose
  - notes
- id: lock-4-refund
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  data: '0xc7112a9900000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd00000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd65ca851ebecef92058c15689d29bc67c34aacb5590e7b2e3c56a50867a1a8ee200000052c2821f71b19c3d79dfabfb12d4076ba15d83b47d008e582aad6c0d5270bb14cd3bc7fb3b699de1110b8a52397ba093a3a1d03fc9e6d74b6757f937c30000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006a209a09000000000000000000000000000000000000000000000000000000006a20a855f353f376866a1c5ba347c8d84db62ce49ad7edb88d5903831731003f09f1829f'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: lock 4, whose buyer is the deployer 0x78967f9d, has expired, and any account can send its refund
  for:
  - whose
  - notes
- id: lock-5
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  fn: lockedAmount(bytes32)(uint256)
  args:
  - '0xf642d6b9edfc53e72fd6c5ef85c7edad406fa0e60f22a238b21cbe238e4ec164'
  is: '1000000'
  says: open lock 5 of five still holds 1 USDC
  for:
  - whose
  - notes
- id: lock-5-refund
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  data: '0xc7112a9900000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd00000000000000000000000078967f9d1993482122efe6628c3fedcb6f4938dd65ca851ebecef92058c15689d29bc67c34aacb5590e7b2e3c56a50867a1a8ee200000052c2821f71b19c3d79dfabfb12d4076ba15d83b47d008e582aad6c0d5270bb14cd3bc7fb3b699de1110b8a52397ba093a3a1d03fc9e6d74b6757f937c30000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006a20a46d000000000000000000000000000000000000000000000000000000006a20b2b9c995eaa818fad0688fcd0974da4f35589c3d6033eea39a88769de28b972c273a'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: lock 5, whose buyer is the deployer 0x78967f9d, has expired, and any account can send its refund
  for:
  - whose
  - notes
- id: lock-last
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  fn: lockedAmount(bytes32)(uint256)
  args:
  - '0xe326ebe6b8f7e40f77f1c74590ee10947cd870dccc8bdc2a3a631ac4b3ef9b29'
  is: '1'
  says: the last lock, also by the deployer as buyer, holds 0.000001 USDC
  for:
  - whose
  - notes
- id: no-owner
  call: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  fn: owner()(address)
  reverts: true
  says: the settlement has no owner() function
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - evidence-3
  - justification
  - action
- id: no-proxy
  storage: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so it is not a proxy
  for:
  - evidence-3
  - justification
  - action
- id: gas-all
  bytecode: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  has: 60015afa
  says: the call to 0x01 forwards all gas (PUSH1 0x01 GAS STATICCALL)
  for:
  - notes
- id: last-lock
  tx: '0x29b8fe812ccf8fc302d1331a71d89394c575e783a6afc0a6594581dad0f5780d'
  to: '0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad'
  ok: true
  says: the last call to the contract, a lock of a buyer's USDC at block 25,274,615
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for real code; only its own code can vouch
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a29cb2-094a-7603-9266-753365b6586c"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related:
- csdusdcsettlement-d8fe2edb-signature-rechecked
- csdusdcsettlement-8863f0c4-signature-rechecked
- csdusdcsettlement-63296678-signature-rechecked
---

## What happens

A buyer's signature locks its USDC; the seller pays CSD on the CSD chain, and settlement pays the seller. Settlement re-checks the buyer's signature; a buyer with real code voids settlement, the seller loses, and the USDC refunds to the buyer after the lock. Only the buyer's code can vouch.

## Evidence

- [lockCsdUsdcAuthorization](https://etherscan.io/address/0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad#code) checks the buyer's ECDSA signature and pulls the buyer's USDC into the contract.
- [settleCsdUsdc](https://etherscan.io/address/0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad#code), callable only by a trusted executor, re-checks the buyer's signature before paying the seller; refundExpiredLock returns the USDC to the buyer once the lock ends.
- The [contract](https://etherscan.io/address/0xd3ce5f8eacf501a11299bad2c6c72850e2fde9ad#code) has no owner or upgrade function, so its code cannot be changed.

## Reviewer notes

### Mechanism

lockCsdUsdcAuthorization (133-166) requires registry.trustedExecutor(msg.sender) (137), rejects finalized or revoked authorizations (141-142) and times outside validAfter/validBefore (143-145), requires _recover(authHash, authSig) == auth.buyer (147), pulls auth.usdcAmount from auth.buyer (149), and sets usdcLocked, lockedAmount and lockedUntil = min(now + 600, validBefore) (153-163). The seller then pays CSD off chain. settleCsdUsdc (199-270) requires a trusted executor (204) and an unexpired lock (210-218; revocation does not stop it while locked), recovers the buyer's signature again (224), checks the CSD payment attestation against the authorization (226-233), and pays lockedAmount to auth.sellerUsdcRecipient (252). refundExpiredLock (178-197) takes no signature: once block.timestamp > lockedUntil (185) it pays lockedAmount to auth.buyer (194). _recover (272-292) is internal pure: ecrecover (288), BadSignature on a zero signer (289). With real code at the buyer, ecrecover returns nothing, settlement reverts at 224, and after the lock the refund returns the USDC to the buyer, while the seller has already delivered CSD. No owner, setter or upgrade; the registry is immutable and only lists trusted executors.

### Checks

- Header facts from the scaffold at block 26,684,592: verified on Etherscan, imported into Sourcify by its Etherscan import on 2026-12-22; 4,078 bytes; proxy slots empty; owner() reverts; 5.000001 USDC held.
- Registry 0x4bb49f05 (owner 0x78967f9d, a trusted executor with nonce 78 and an EIP-7702 delegation); the same account deployed this settlement.
- Ruled out: ERC-1271 path: _recover only calls ecrecover.
- Ruled out: buyer taking the USDC back without migrating: the refund needs the lock to have ended (185), settlement needs it still running (210-218).
- Ruled out: update path: no owner, setter or upgrade function; EIP-1967 slot empty.
- Ruled out: fixed gas: the call to 0x01 forwards all gas.
- Ruled out: amended EIP-8151 vouch: only the buyer's own code can vouch, in the settlement transaction the trusted executor sends, and the buyer gains when settlement fails.
- Use: 20 transactions, all from 0x78967f9d, the last a lock at block 25,274,615. The 5.000001 USDC are the deployer's own: five expired locks of 1 USDC each and the last lock of 0.000001 USDC, all with 0x78967f9d as the buyer. Anyone can send refundExpiredLock, which returns them to it.
- Earlier version 0xd439b2c4 (same deployer, verified) pulls USDC only at settlement, so its buyer can already withhold payment without migrating: not filed. 0xc139825d has no verified source, no call and no USDC: not filed.

### History

- 2026-12-22: found for #4480 among the deployments of the account that deployed csdusdcsettlement-d8fe2edb; scaffolded by tools/new_finding.py at block 26684592.
- 2026-12-22: #4511: whose changed from users to operator, and the locks that hold the USDC corrected. Stays a candidate until #4502 is settled.
