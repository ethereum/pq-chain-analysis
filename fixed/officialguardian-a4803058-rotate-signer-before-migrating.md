---
id: officialguardian-a4803058-rotate-signer-before-migrating
format: 2
title: Loopring guardian managers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a manager moves its account to real code; the owner can replace a manager first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4803058963e1314a938dbb4d9027d156e034f6f'
  name: OfficialGuardian
  project: loopring
  code: verified
  code_url: https://etherscan.io/address/0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2#code
  proxy_of: '0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a manager key with addManager and removeManager before that manager moves its account to real code.
evidence_level: source
checks:
- id: isvalid
  source: '0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2'
  file: contracts/base/OfficialGuardian.sol
  line: 33
  has: return isManager(_signHash.recoverECDSASigner(_signature))?
  says: isValidSignature answers true when the recovered signer is a manager
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2'
  file: contracts/lib/SignatureUtil.sol
  line: 99
  has: return ecrecover(signHash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: addmanager
  source: '0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2'
  file: contracts/lib/OwnerManagable.sol
  line: 63
  has: function addManager(address manager)
  says: a function adds a manager key
  for:
  - action
  - evidence-2
  - justification
- id: removemanager
  source: '0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2'
  file: contracts/lib/OwnerManagable.sol
  lines:
  - 72
  - 74
  has: onlyOwner
  says: removeManager removes a manager key and only the owner calls it
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xa4803058963e1314a938dbb4d9027d156e034f6f'
  fn: owner()(address)
  is: '0x4374d3d032b3c96785094ec9f384f07077792768'
  says: the owner that can add and remove managers
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x4374d3d032b3c96785094ec9f384f07077792768'
  is: empty
  says: the owner is a plain key
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x4374d3d032b3c96785094ec9f384f07077792768'
  is: 2489
  says: the owner key has sent 2,489 transactions, so it is live
  for:
  - evidence-2
- id: managers
  call: '0xa4803058963e1314a938dbb4d9027d156e034f6f'
  fn: managers()(address[])
  is:
  - '0xdae82cab062453468965f1e3955a6387739c09da'
  - '0xfa2ff833b556d23b96df5d8ad65730b97294333b'
  says: two manager keys are set at the block
  for:
  - what
- id: upgradeto
  source: '0xa4803058963e1314a938dbb4d9027d156e034f6f'
  file: contracts/thirdparty/proxies/OwnedUpgradeabilityProxy.sol
  line: 74
  has: function upgradeTo(address implementation) public onlyProxyOwner {
  says: the proxy owner can point this address at a new implementation
  for:
  - upgradeable
- id: proxyowner
  call: '0xa4803058963e1314a938dbb4d9027d156e034f6f'
  fn: proxyOwner()(address)
  is: '0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97'
  says: the proxy owner who can upgrade it
  for:
  - admin
  - upgradeable
- id: team
  source: '0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2'
  file: contracts/base/OfficialGuardian.sol
  line: 2
  has: Copyright 2017 Loopring Technology Limited.
  says: the verified source names Loopring as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4803058, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Loopring''s live OfficialGuardian proxy (verified): it gives ERC-1271 approval only when a signature
    recovers by ECDSA to one of its two manager keys, with no ERC-1271 or code-size fallback for a manager. The
    owner, a live key, can replace managers with addManager and removeManager first. A PQ-17 migration notice, INFORMATIONAL
    (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (OfficialGuardian.sol:33) accepts only an ECDSA-recovered manager; owner EOA (nonce 2489) can swap managers via onlyOwner addManager/removeManager"
  claims: "43ab4a572cf022780be4534c369387f401e599e5da2257d7c54557f3a6971bbe"
related: []
---

## What happens

This Loopring guardian approves for wallets through ERC-1271 when a signature recovers by ECDSA to one of its two manager keys. A manager that moves its account to real code stops being recovered, so its approvals fail; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://sourcify.dev/#/lookup/0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2) answers true when the ECDSA-recovered address is a manager.
- The [owner](https://sourcify.dev/#/lookup/0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2), a key that has sent 2,489 transactions, can add and remove managers.

## Reviewer notes

### Mechanism

The address is an OwnedUpgradeabilityProxy delegating to the verified OfficialGuardian implementation (implementation() read at the block). isValidSignature (OfficialGuardian.sol line 33) recovers the signer with recoverECDSASigner, which calls ecrecover (SignatureUtil.sol line 99), and answers the ERC-1271 magic value when that address is in the manager set. A Loopring wallet that names this contract as guardian asks it through ERC-1271 because the guardian has code. Under EIP-8151 a manager whose account holds real code is no longer recovered, so isValidSignature returns 0 for its signatures. The manager set is held in storage: addManager and removeManager (OwnerManagable.sol lines 63 and 72-74) are onlyOwner, and the owner at the block is an EOA with 2,489 transactions. Owner calls are direct calls checked by msg.sender (Ownable.sol line 30), so they keep working even if the owner itself moves to real code. The proxy owner, a contract (a Safe proxy), can also upgrade the implementation (upgradeTo, OwnedUpgradeabilityProxy.sol line 74). pendingOwner is set to that same Safe, so ownership of the guardian may move to it once it calls claimOwnership.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for managers with code: isValidSignature recovers by ECDSA only and compares with the manager set (line 33).
- Ruled out: unused implementation: this is the proxy itself, initialized, with an owner and two managers at the block.
- Ruled out: unset key: managers() returns two addresses at the block, both without code (one has sent 20,895 transactions, the other none and is presumed live).
- Ruled out: a direct path: transact (OfficialGuardian.sol lines 38-52) is onlyManager by msg.sender and keeps working for a migrated manager, but whether a guardian's direct call to a wallet replaces its signed approval depends on the wallet code, which this review did not read; the card does not claim either way.
- Ruled out: a rated issue: no fixed gas amount is given to the precompile (Solidity ecrecover forwards gas), and nothing breaks with nobody migrating.
- Ruled out: the quantum-exposure of the manager keys is a separate confirmed card on this contract (shared guardian keys), not this issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
