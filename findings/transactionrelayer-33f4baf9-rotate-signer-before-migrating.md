---
id: transactionrelayer-33f4baf9-rotate-signer-before-migrating
format: 2
title: Securitize relayer stops accepting a signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a signer's account takes real code; its role can be moved to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33f4baf9054b5f8f3a84e9122f141929c566b84d'
  name: TransactionRelayer
  project: securitize
  code: verified
  code_url: https://etherscan.io/address/0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf#code
  proxy_of: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  copies: 17
  family: 118a0fd37f0238c3c96a66634f6518da
  upgradeable: 'yes'
  admin: '0x9c838a27966863ba35c59bba89260e147bead7af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move each signing key's exchange or issuer role to a fresh key in the trust service before that account
  takes real code.
evidence_level: executed
checks:
- id: sig
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: contracts/utils/TransactionRelayer.sol
  line: 156
  has: address recovered = ECDSA.recover(digest, signature);
  says: the relayer recovers the signer from an ECDSA signature
  for:
  - evidence-1
  - what
- id: role
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: contracts/utils/TransactionRelayer.sol
  lines:
  - 157
  - 158
  has: require(approverRole == ROLE_EXCHANGE || approverRole == ROLE_ISSUER, 'Invalid signature');
  says: the recovered address must hold the exchange or issuer role
  for:
  - evidence-1
  - justification
  - what
- id: trust
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: contracts/service/ServiceConsumer.sol
  lines:
  - 130
  - 132
  has: return IDSTrustService(getDSService(TRUST_SERVICE));
  says: the role is read from the contract stored for service id 1
  for:
  - what
- id: doc
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: contracts/utils/TransactionRelayer.sol
  lines:
  - 110
  - 112
  has: signed by an authorized signer (exchange or issuer)
  says: the code documents the signer as an exchange or issuer
  for:
  - evidence-1
- id: unset
  call: '0x33f4baf9054b5f8f3a84e9122f141929c566b84d'
  fn: getDSService(uint256)(address)
  args:
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: 'no trust service is set at the block: service id 1 is the zero address'
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x33f4baf9054b5f8f3a84e9122f141929c566b84d'
  fn: owner()(address)
  is: '0x9c838a27966863ba35c59bba89260e147bead7af'
  says: the owner at the block is 0x9c838a...bead7af
  for:
  - action
- id: setter
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: contracts/service/ServiceConsumer.sol
  lines:
  - 120
  - 124
  has: function setDSService(uint256 _serviceId, address _address) public override onlyMaster returns (bool) {
  says: setDSService writes the service map and is restricted to the master
  for:
  - what
- id: onlymaster
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: contracts/service/ServiceConsumer.sol
  lines:
  - 46
  - 49
  has: if (owner() != msg.sender) require(getTrustService().getRole(msg.sender) == ROLE_MASTER
  says: the master is the owner, or a holder of the master role in the trust service
  for:
  - what
- id: set-owner
  call: '0x33f4baf9054b5f8f3a84e9122f141929c566b84d'
  fn: setDSService(uint256,address)(bool)
  args:
  - 1
  - '0x00000000000000000000000000000000000000aa'
  from: '0x9c838a27966863ba35c59bba89260e147bead7af'
  is: true
  says: a call from the owner sets service id 1
  for:
  - action
  - evidence-2
  - what
- id: set-other
  call: '0x33f4baf9054b5f8f3a84e9122f141929c566b84d'
  fn: setDSService(uint256,address)(bool)
  args:
  - 1
  - '0x00000000000000000000000000000000000000aa'
  from: '0x3333333333333333333333333333333333333333'
  reverts: true
  says: any other sender cannot set it while no trust service is set
  for:
  - evidence-2
- id: sim-today
  call: '0x33f4baf9054b5f8f3a84e9122f141929c566b84d'
  data: '0xb99725c7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041f044dcb4ea56d6af1714afec667f3cd255d06729949c7cc186b6266236a4899663fe212d585f48e3976f36df657f392eac73e2f0c1e8efeb44bc3cd65df635f01c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c9c380000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f696e766573746f722d746573742d310000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts: true
  says: the same signed call reverts at the block, as no trust service is set
  for:
  - what
- id: sim-role
  call: '0x33f4baf9054b5f8f3a84e9122f141929c566b84d'
  data: '0xb99725c7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041f044dcb4ea56d6af1714afec667f3cd255d06729949c7cc186b6266236a4899663fe212d585f48e3976f36df657f392eac73e2f0c1e8efeb44bc3cd65df635f01c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c9c380000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f696e766573746f722d746573742d310000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  is: 0x
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x600460005260206000f3'
    '0x33f4baf9054b5f8f3a84e9122f141929c566b84d':
      stateDiff:
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7d': '0x00000000000000000000000000000000000000000000000000000000000000aa'
  says: with a trust service that answers the exchange role, the signed call executes
  for:
  - notes
- id: sim-norole
  call: '0x33f4baf9054b5f8f3a84e9122f141929c566b84d'
  data: '0xb99725c7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041f044dcb4ea56d6af1714afec667f3cd255d06729949c7cc186b6266236a4899663fe212d585f48e3976f36df657f392eac73e2f0c1e8efeb44bc3cd65df635f01c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c9c380000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f696e766573746f722d746573742d310000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: Invalid signature
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x600060005260206000f3'
    '0x33f4baf9054b5f8f3a84e9122f141929c566b84d':
      stateDiff:
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7d': '0x00000000000000000000000000000000000000000000000000000000000000bb'
  says: with a trust service that answers no role, the same call reverts Invalid signature
  for:
  - notes
- id: ecrecover
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0))
  says: the signer comes from the ecrecover precompile, and a null answer is an invalid signature
  for:
  - what
- id: throws
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: the recovery reverts when the precompile returns nothing
  for:
  - what
- id: setrole
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: contracts/trust/IDSTrustService.sol
  lines:
  - 71
  - 74
  has: function setRole(
  says: the trust service can set a role for an address
  for:
  - action
  - justification
  - what
- id: removerole
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: contracts/trust/IDSTrustService.sol
  lines:
  - 82
  - 84
  has: function removeRole(
  says: and it can remove a role
  for:
  - notes
- id: legacy
  call: '0x33f4baf9054b5f8f3a84e9122f141929c566b84d'
  data: '0x13c01cb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not implemented
  says: execute reverts not implemented, so executePreApprovedTransaction is the only signed path
  for:
  - notes
- id: no1271
  selector: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so a signer with real code is not asked another way
  for:
  - notes
- id: admin-sel
  selector: '0x9c838a27966863ba35c59bba89260e147bead7af'
  fn: setDSService(uint256,address)
  says: the owner's code carries the setDSService selector
  for:
  - notes
- id: admin-getter
  call: '0x9c838a27966863ba35c59bba89260e147bead7af'
  fn: getDSService(uint256)(address)
  args:
  - 1
  reverts: true
  says: the owner has no getDSService of its own
  for:
  - notes
- id: admin-owner
  call: '0x9c838a27966863ba35c59bba89260e147bead7af'
  fn: owner()(address)
  is: '0xd69fefe5df62373dcbde3e1f9625cf334a2dae78'
  says: the owner contract's own owner is that account
  for:
  - notes
- id: live-nonce
  nonce: '0xd69fefe5df62373dcbde3e1f9625cf334a2dae78'
  is: 2967
  says: the account behind the owner contract has sent 2,967 transactions
  for:
  - notes
- id: team
  source: '0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf'
  file: contracts/utils/TransactionRelayer.sol
  line: 2
  has: Copyright 2025 Securitize Inc. All rights reserved.
  says: the verified source names Securitize as the author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33f4baf9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The relayer executes a call only for a signature that recovers to an account holding the exchange
    or issuer role in its trust service, read through getRole on service 1; there is no ERC-1271 path and an empty
    recovery reverts. INFORMATIONAL, PQ-17: nothing fails unless a signer''s account takes real code, and its role
    can move to a new key first. Dormant at the block: getDSService(1) is the zero address, so every executePreApprovedTransaction
    reverts, and only the master can set the service; the master is a live contract whose own owner has a live nonce.
    The recovery forwards all gas and the signature is checked in the same call that uses it, so neither a gas nor
    a re-checked-signature finding applies. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relayer recovers the signer with ECDSA and requires the exchange or issuer role from its trust service, which is unset at the block so the path is dormant; only the master can set the service, and the master is a live contract. PQ-17 and INFORMATIONAL fit."
  claims: "a4651a23a66023f73ee25efed22c1baf6d3580c2128de06ddb271282659436ca"
related: []
---

## What happens

The relayer executes any call signed by an account with the exchange or issuer role in the trust service it points at. A signer whose account takes real code is refused until its role moves to a new key. That service is unset at this block, so no relay runs today; only the owner can set one.

## Evidence

- [executePreApprovedTransaction](https://etherscan.io/address/0x76ed0ad5d2becd736d1426a0d0368599ffea8aaf#code) recovers the signer with ECDSA and requires the exchange or issuer role from the trust service; an EIP-7702 delegation still recovers.
- The [relayer](https://etherscan.io/address/0x33f4baf9054b5f8f3a84e9122f141929c566b84d#readContract) has no trust service set at this block; a call from its owner sets one, and any other sender cannot.

## Reviewer notes

### Mechanism

executePreApprovedTransaction (TransactionRelayer.sol lines 120-126) checks the block limit and calls _executePreApprovedTransaction (146-162): the investor nonce must match, _hashTx builds the EIP-712 digest, ECDSA.recover (156) recovers the signer, and the recovered address must hold ROLE_EXCHANGE or ROLE_ISSUER (157-158) in the trust service; the nonce is bumped and the destination is called with the data (160-161). getTrustService() is IDSTrustService(getDSService(TRUST_SERVICE)), service id 1 (ServiceConsumer.sol 130-132). At block 26,438,999 services[1] is the zero address, so getRole is called on address(0) and the call reverts before anything is relayed. The only writer of the service map is setDSService (ServiceConsumer.sol 120-124), master-only (46-49): while the trust service is unset, only owner() passes. owner() is the contract 0x9c838a...bead7af, a batch admin whose code calls setDSService on a list of addresses; its owner 0xd69f...ae78 is a live account (nonce 2,967). The recovery is Solidity's ecrecover (ECDSA.sol 148), so a signer whose account takes real code recovers as zero and recover reverts with ECDSAInvalidSignature (149-150, 173). Simulated at the block: with a trust service stubbed at service id 1 to return the exchange role, a signed pre-approved call executes; with a stub returning no role it reverts Invalid signature; as the chain is, it reverts; a call from the owner sets service id 1 and any other sender reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the runtime code has no isValidSignature selector, and the only recovery is ECDSA.recover at line 156.
- Ruled out: path closed for good: the trust service is unset, but setDSService is owner-only and a call from the owner sets service id 1; the owner is the batch admin contract 0x9c838a...bead7af, whose code carries the setDSService selector as a call it makes and has no getDSService of its own, and whose own owner is a live account with 2,967 transactions.
- Ruled out: the same act by a direct call: there is no unsigned entry point; execute, executeByInvestor and executeByInvestorWithBlockLimit are pure and revert 'not implemented', so executePreApprovedTransaction is the only signed path.
- Ruled out: breaks by itself: the recovery is Solidity's ecrecover, which forwards all gas; no fixed or capped gas amount on the path.
- Ruled out: the other 16 addresses that run this code: this card is this address's own state, and its trust service is unset; each copy's roles and use are its own.
- Ruled out: a rated signature-rechecked finding: the signature is checked in the same call that uses it, and no other party holds one that this contract re-checks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
