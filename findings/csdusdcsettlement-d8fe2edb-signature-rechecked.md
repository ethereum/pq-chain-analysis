---
id: csdusdcsettlement-d8fe2edb-signature-rechecked
format: 2
title: CSD sellers lose payment if a buyer's account takes real code after the lock
status: confirmed
severity: CRITICAL
justification: A buyer with real code voids settlement after the seller delivered CSD; the USDC refunds and the
  code cannot change.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  name: CsdUsdcSettlement
  code: verified
  code_url: https://etherscan.io/address/0xd8fe2edbdf415303eaf64927d5385e6aade702c4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Deploy a settlement that does not re-check the buyer's ECDSA signature at settlement, and move trading to
  it.
evidence_level: source
checks:
- id: lockrecover
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 144
  has: if (_recover(authHash, authSig) != auth.buyer) revert BadSignature();
  says: the lock requires the buyer's ECDSA signature on the authorization
  for:
  - evidence-1
  - what
- id: lockpull
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 146
  has: if (!IERC20(auth.usdc).transferFrom(auth.buyer, address(this), auth.usdcAmount)) {
  says: the lock pulls the buyer's USDC into the contract
  for:
  - evidence-1
  - what
  - whose
- id: csdproof
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  lines:
  - 47
  - 56
  has: struct CsdPaymentProofAttestation { bytes32 csdTxid; bytes32 csdGenesisHash; bytes32 sellerCsdScriptHash;
  says: settlement checks a CSD payment attestation with a genesis hash, txid and seller script
  for:
  - justification
  - what
- id: settlerecover
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 205
  has: if (_recover(authHash, authSig) != auth.buyer) revert BadSignature();
  says: settlement recovers the buyer's signature again before paying the seller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: executor
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 185
  has: if (!registry.trustedExecutor(msg.sender)) revert UnauthorizedExecutor();
  says: only a trusted executor can call settleCsdUsdc
  for:
  - evidence-2
- id: settlepay
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 222
  has: if (!IERC20(auth.usdc).transfer(auth.sellerUsdcRecipient, auth.usdcAmount)) {
  says: settlement pays the seller's USDC recipient
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: lockflag
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 150
  has: usdcLocked[authHash] = true;
  says: the lock marks the authorization's USDC as locked
  for:
  - justification
  - what
- id: refundguard
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  lines:
  - 168
  - 170
  has: if (!usdcLocked[authHash]) revert AuthorizationNotLocked(authHash);
  says: the refund requires the lock flag and runs after the lock time
  for:
  - justification
  - what
- id: refundtime
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 170
  has: if (block.timestamp <= lockedUntil[authHash]) revert AuthorizationLocked(authHash, lockedUntil[authHash]);
  says: the refund opens only after the lock ends
  for:
  - evidence-2
  - justification
  - what
- id: refundbuyer
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 175
  has: if (!IERC20(auth.usdc).transfer(auth.buyer, auth.usdcAmount)) {
  says: the refund pays the USDC back to the buyer
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: lockwindow
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  lines:
  - 191
  - 199
  has: bool isLocked = lockedUntil[authHash] >= block.timestamp;
  says: settlement is allowed only while the lock has not ended
  for:
  - notes
- id: revoked
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  lines:
  - 193
  - 195
  has: if (registry.revokedAuth(authHash) && !isLocked) {
  says: revocation does not stop settlement while the lock runs
  for:
  - notes
- id: recoverfn
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 242
  has: function _recover(bytes32 digest, bytes calldata sig) internal pure returns (address) {
  says: the recovery is an internal pure function, so it calls no contract
  for:
  - what
- id: ecrecover
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 258
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is a plain ecrecover call
  for:
  - what
- id: zerorevert
  source: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  file: src/CsdUsdcSettlement.sol
  line: 259
  has: if (signer == address(0)) revert BadSignature();
  says: a zero address from ecrecover reverts with BadSignature
  for:
  - justification
  - what
- id: registry
  call: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  fn: registry()(address)
  is: '0xb826a1b3d46c2155d19ad2c747e489a0f13a6998'
  says: the immutable registry the settlement checks
  for:
  - notes
- id: owner-trusted
  call: '0xb826a1b3d46c2155d19ad2c747e489a0f13a6998'
  fn: trustedExecutor(address)(bool)
  args:
  - '0x78967f9d1993482122efe6628c3fedcb6f4938dd'
  is: true
  says: the registry owner is a trusted executor, so the settlement path is live
  for:
  - notes
- id: registry-owner
  call: '0xb826a1b3d46c2155d19ad2c747e489a0f13a6998'
  fn: owner()(address)
  is: '0x78967f9d1993482122efe6628c3fedcb6f4938dd'
  says: the registry's owner account
  for:
  - notes
- id: owner-nonce
  nonce: '0x78967f9d1993482122efe6628c3fedcb6f4938dd'
  is: 78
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
  - '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  is: 2000000
  says: the contract holds 2 USDC at the block
  for:
  - whose
- id: no-owner
  call: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  fn: owner()(address)
  reverts: true
  says: the settlement has no owner() function
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-3
  - justification
- id: no-proxy
  storage: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so it is not a proxy
  for:
  - action
  - evidence-3
  - justification
- id: gas-all
  bytecode: '0xd8fe2edbdf415303eaf64927d5385e6aade702c4'
  has: 60015afa
  says: the call to 0x01 forwards all gas (PUSH1 0x01 GAS STATICCALL)
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for real code; only its own code can vouch
  for:
  - justification
  - what
- id: study-use
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census tail table records 4 recoveries by 1 caller, last at block 25,231,230
  for:
  - notes
- id: other-code
  code: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  is: contract
  bytes: 14506
  says: another contract named CsdUsdcSettlement runs different, larger code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8fe2edb, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: CsdUsdcSettlement 0xd8fe2edb rechecks the buyer''s ECDSA signature at settleCsdUsdc after the seller
    delivered CSD; real code at the buyer voids settlement, the seller loses, and the USDC refunds to the buyer
    after lockedUntil. No ERC-1271, owner or upgrade; CRITICAL funds-loss. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show settleCsdUsdc rechecks the buyer's signature after CSD delivery and refunds the buyer if it fails; seller loses, no update path, CRITICAL fits."
  claims: "25a3e67e99d4e061e9f99c1a71dcae44045deb866f8fd811127d672a16455bcd"
related: []
---

## What happens

A buyer's signature locks its USDC; the seller pays CSD on the CSD chain, and settlement pays the seller. Settlement re-checks the buyer's signature; a buyer with real code voids settlement, the seller loses, and the USDC refunds to the buyer after the lock. Only the buyer's code can vouch.

## Evidence

- [lockCsdUsdcAuthorization](https://etherscan.io/address/0xd8fe2edbdf415303eaf64927d5385e6aade702c4#code) checks the buyer's ECDSA signature and pulls the buyer's USDC into the contract.
- [settleCsdUsdc](https://etherscan.io/address/0xd8fe2edbdf415303eaf64927d5385e6aade702c4#code), callable only by a trusted executor, re-checks the buyer's signature before paying the seller; [refundExpiredLock](https://etherscan.io/address/0xd8fe2edbdf415303eaf64927d5385e6aade702c4#code) returns the USDC to the buyer once the lock ends.
- The [contract](https://etherscan.io/address/0xd8fe2edbdf415303eaf64927d5385e6aade702c4#code) has no owner or upgrade function, so its code cannot be changed.

## Reviewer notes

### Mechanism

lockCsdUsdcAuthorization (lines 130-161) requires registry.trustedExecutor(msg.sender) (134), rejects finalized or revoked authorizations (138-139) and times outside validAfter/validBefore (140-142), requires _recover(authHash, authSig) == auth.buyer (144), pulls auth.usdcAmount of auth.usdc from auth.buyer (146), and sets usdcLocked and lockedUntil = min(now + 600, validBefore) (150-158). settleCsdUsdc (180-240) requires a trusted executor (185) and lockedUntil[authHash] >= block.timestamp (191, 197-199); revocation blocks it only when not locked (193-195). It re-recovers authHash with the same authSig and requires auth.buyer (205), checks the CSD payment attestation against the authorization (207-214), marks the CSD tx consumed and the authorization finalized (215-216), and transfers auth.usdcAmount to auth.sellerUsdcRecipient (222). _recover (242-262) is internal pure: it calls ecrecover (258) and reverts BadSignature when the signer is address(0) (259). refundExpiredLock (163-178) is callable by anyone once block.timestamp > lockedUntil[authHash] (170) and transfers auth.usdcAmount to auth.buyer (175). Under EIP-8151 ecrecover returns nothing for an account with real code, so settlement reverts at 205 and the buyer recovers the USDC after the lock ends. The contract has no owner or upgrade function; registry is immutable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: _recover is internal pure and only calls ecrecover (242-262); no contract-signature branch.
- Ruled out: Direct seller path: settleCsdUsdc always requires _recover == auth.buyer (205); the only other USDC transfer pays auth.buyer (175).
- Ruled out: Buyer taking the USDC back without migrating: refundExpiredLock needs block.timestamp > lockedUntil (170), settlement needs lockedUntil >= block.timestamp (191-199), and revocation does not stop settlement while locked (193-195).
- Ruled out: Update path: owner() reverts, upgradeTo(address) is absent and the EIP-1967 slot is empty; the immutable registry only gates trusted executors.
- Ruled out: Unused implementation: not a proxy, holds 2 USDC at the block; the census tail table records 4 recoveries by 1 caller, last in block 25,231,230 (2026-06-02).
- Ruled out: Fixed gas: the call to 0x01 forwards all gas (PUSH1 0x01 GAS STATICCALL); no replay for this address is in the dossier.
- Ruled out: Amended EIP-8151 vouch: only the buyer's own code can vouch, in the settlement transaction the trusted executor sends; the buyer gains when settlement fails, and an EIP-7702 delegation still recovers.
- Ruled out: Another CsdUsdcSettlement at 0x8863f0c4… runs different, larger code and has its own card; the dossier lists no copy of this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
