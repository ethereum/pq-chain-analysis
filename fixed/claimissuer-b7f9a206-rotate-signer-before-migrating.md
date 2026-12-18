---
id: claimissuer-b7f9a206-rotate-signer-before-migrating
format: 2
title: Claim issuer's signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the claim signer moves to real code; a management key can add a new claim key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  name: ClaimIssuer
  code: verified
  code_url: https://etherscan.io/address/0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755#code
  copies: 3
  family: d65034f7237ba73dd901a72d2f430902
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Add a new claim key with addKey and reissue claims before the account that signs claims takes real code.
evidence_level: source
checks:
- id: name
  source: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  file: '@onchain-id/solidity/contracts/ClaimIssuer.sol'
  line: 7
  has: contract ClaimIssuer is IClaimIssuer, Identity {
  says: the verified contract is ClaimIssuer
  for:
  - name
- id: ecdsa
  source: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  line: 563
  has: address recoveredAddress = ecrecover(dataHash, va, ra, sa);
  says: the claim signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: claimcheck
  source: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  file: '@onchain-id/solidity/contracts/ClaimIssuer.sol'
  lines:
  - 58
  - 66
  has: if (keyHasPurpose(hashedAddr, 3) && (isClaimRevoked(sig) == false)) {
  says: isClaimValid accepts a claim only when the recovered address holds a claim key and the signature is not
    revoked
  for:
  - action
  - evidence-1
  - justification
  - what
- id: purpose
  source: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  line: 489
  has: if (purpose == 1 || purpose == _purpose) return true;
  says: a management key also passes the claim-key check
  for:
  - evidence-1
  - what
- id: addkey
  source: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  lines:
  - 181
  - 184
  has: function addKey(bytes32 _key, uint256 _purpose, uint256 _type) public delegatedOnly onlyManager
  says: addKey adds a key with a purpose, for a management key
  for:
  - action
  - justification
  - what
- id: removekey
  source: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  lines:
  - 275
  - 278
  has: function removeKey(bytes32 _key, uint256 _purpose) public delegatedOnly onlyManager
  says: removeKey removes a key's purpose, for a management key
  for:
  - what
- id: onlymgr
  source: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  lines:
  - 28
  - 30
  has: require(msg.sender == address(this) || keyHasPurpose(keccak256(abi.encode(msg.sender)), 1)
  says: onlyManager admits the contract itself or a caller whose address holds a management key, with no signature
  for:
  - action
  - what
- id: mgmtkeys
  call: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  fn: getKeysByPurpose(uint256)(bytes32[])
  args:
  - 1
  is:
  - '0x0e774b1c5c50d356a0e03dcd483a48f492345c21e5313787d9e8d70bc8f84047'
  says: one management key is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: claimkeys
  call: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  fn: getKeysByPurpose(uint256)(bytes32[])
  args:
  - 3
  is:
  - '0x20928750ac945097fb2ed0d6a655f16ede176230652a5ac9a7ae5419d6eccf0c'
  says: one claim key is set at the block
  for:
  - what
- id: oldkey
  call: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  fn: keyHasPurpose(bytes32,uint256)(bool)
  args:
  - '0x794ec76ffdbc1cdcce59dcd712269431490f83afd5d69c003f283b4149867da6'
  - 1
  is: false
  says: the deployer's key (hash of 0x7f1cd202…10d0) no longer manages the issuer
  for:
  - evidence-2
- id: txmgmt
  tx: '0xc635357d0c60ff42be0826e7c3d4822c60597d8922ecacdc4a9abc49f3917285'
  to: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  ok: true
  says: addKey of the current management key, sent by the deployer, succeeded
  for:
  - evidence-2
- id: txremove
  tx: '0x6acd2a6a78b120e3049ce2ea346a2d54b891814755c5d65f954536b44ed73f67'
  to: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  ok: true
  says: removeKey of the deployer's own management key succeeded
  for:
  - evidence-2
- id: txclaim
  tx: '0xcf8446dda1c56cc2cfcec0f813f9a8783277527025c911da6f5a62fb22a48826'
  to: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  ok: true
  says: addKey of the current claim key succeeded
  for:
  - notes
- id: noerc
  selector: '0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 entry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7f9a206, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ONCHAINID ClaimIssuer: claims it signs stop counting if the claim key''s account takes real code;
    the management key can addKey/removeKey without a signature. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ONCHAINID ClaimIssuer: claims checked by plain ecrecover against one claim key; a management key can addKey/removeKey directly. Live, whose not established. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "e0723526fd0aadbd110c1038a8db5e0d89bfd9151240b7131cad25c12c2cc35f"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims recover by ecrecover to a stored key hash (ecdsa, claimcheck, purpose); a management key rotates keys by direct call (addkey, onlymgr), one of each key set (mgmtkeys, claimkeys); no ERC-1271 selector (noerc)"
  claims: "e0723526fd0aadbd110c1038a8db5e0d89bfd9151240b7131cad25c12c2cc35f"
related: []
---

## What happens

This claim issuer accepts a claim while its ECDSA signer holds a claim or management key here. If that signer's account takes real code, the claims it signed stop counting; an EIP-7702 delegation keeps working. One claim key and one management key are set; a management key can add or remove keys.

## Evidence

- [isClaimValid](https://etherscan.io/address/0xb7f9a206ae8eba2d99e9fe4de7205202a3e9d755#code) recovers the signer with ECDSA and accepts it only if it holds a claim or management key.
- The deployer's key [added a new management key](https://etherscan.io/tx/0xc635357d0c60ff42be0826e7c3d4822c60597d8922ecacdc4a9abc49f3917285) and [removed its own](https://etherscan.io/tx/0x6acd2a6a78b120e3049ce2ea346a2d54b891814755c5d65f954536b44ed73f67).

## Reviewer notes

### Mechanism

isClaimValid (ClaimIssuer.sol, lines 46-70) hashes the identity, topic and data with the Ethereum signed-message prefix, recovers the signer through getRecoveredAddress (Identity.sol, line 563, ecrecover) and returns true when keccak256(abi.encode(recovered)) has purpose 3 or 1 (keyHasPurpose, line 489) and the signature is not revoked. An identity calls it in addClaim (Identity.sol, line 357), and verifiers call it whenever they check a claim, so a stored claim is re-checked each time. Under EIP-8151 a signer with real code recovers nothing, the hash matches no key, and its claims read as invalid. addKey and removeKey (lines 181-210, 275-321) are onlyManager: a management key calls them directly, by msg.sender, so a manager whose own account has real code can still rotate; the contract itself can also call them through execute and approve, which need a management key. At block 26,438,999 getKeysByPurpose(1) holds one key and getKeysByPurpose(3) one key, so the signed path is live. The deployer 0x7f1cd202ce65972e4d2ba3da7ba1d7d7310810d0 added the claim key (tx 0xcf8446dd…) and the management key, then removed its own management key. The holders of the two keys are known only by their hashes. Not upgradeable: no proxy, no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the source has none and the runtime code lacks the isValidSignature selector 0x1626ba7e.
- Ruled out: a rated finding for claims already issued (others rely on stored claims): the issuer can already void them without migrating, by revokeClaim, revokeClaimBySignature or removing the key, so migrating adds nothing and this stays a notice.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all available gas.
- Ruled out: the old management key of the deployer: it no longer has a key here (getKey returns no purposes).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
