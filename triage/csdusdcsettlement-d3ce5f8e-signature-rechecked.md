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
  whose: users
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
- Use: Etherscan lists 20 transactions, all from 0x78967f9d (locks, settlements, refunds), the last a lock at block 25,274,615; Xatu shows no call in the 90 days to the block. The 5 USDC likely sit under that last lock, which refundExpiredLock returns to its buyer.
- Earlier version 0xd439b2c4 (same deployer, verified) pulls USDC only at settlement, so its buyer can already withhold payment without migrating: not filed. 0xc139825d (same deployer, same functions) has no verified source, no call and no USDC: not filed.

### History

- 2026-12-22: found for #4480 among the deployments of the account that deployed csdusdcsettlement-d8fe2edb; scaffolded by tools/new_finding.py at block 26684592.
