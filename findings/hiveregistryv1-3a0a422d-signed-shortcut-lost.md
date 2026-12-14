---
id: hiveregistryv1-3a0a422d-signed-shortcut-lost
format: 2
title: 'HiveRegistry: a registrar that takes real code loses the signed registration'
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay is lost, and only by moving the registrar's account to real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a0a422dc20e2350d775962381ed8dbf3e965e3f'
  name: HiveRegistryV1
  code: verified
  code_url: https://etherscan.io/address/0x7cfed0691e515e0d7821168ef54e09e359c9649a#code
  proxy_of: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  copies: 4
  family: de1c9b78295447889d50d892817cd34a
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell the registrar to register DPTs with the direct call, or replace its key with updateRole, before moving
  that account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  file: contracts/bonding_curves/HiveRegistryV1.sol
  line: 205
  has: address signer = _hashTypedDataV4(__hashStruct(_req)).recover(_signature);
  says: eip712RegisterAsDPT recovers the request signer with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, whose answer EIP-8151 withholds for an account with real code
  for:
  - what
- id: zero
  source: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 174
  - 175
  has: return (address(0), RecoverError.InvalidSignature);
  says: no address from ecrecover is an invalid signature, which recover turns into a revert
  for:
  - what
- id: role
  source: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  file: contracts/bonding_curves/HiveRegistryV1.sol
  lines:
  - 692
  - 698
  has: isOperatorInRole(_authorizedBy, ROLE_DPT_REGISTRAR)
  says: the recovered signer must hold the stored DPT registrar role
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  file: contracts/bonding_curves/HiveRegistryV1.sol
  line: 694
  has: isSenderInRole(ROLE_DPT_REGISTRAR)
  says: the direct path admits the caller when it holds the same role
  for:
  - evidence-2
  - justification
  - what
- id: direct
  source: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  file: contracts/bonding_curves/HiveRegistryV1.sol
  lines:
  - 214
  - 217
  has: function registerAsDPT(TradeableShares.SharesSubject calldata _dpt) external virtual {
  says: registerAsDPT registers the NFT for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  file: contracts/utils/InitializableAccessControl.sol
  line: 236
  has: function updateRole(address operator, uint256 role) public {
  says: an access manager can replace a role through updateRole
  for:
  - action
- id: access-manager
  source: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  file: contracts/utils/InitializableAccessControl.sol
  line: 238
  has: require(isSenderInRole(ROLE_ACCESS_MANAGER), "access denied");
  says: updateRole is open to a caller holding the access manager role
  for:
  - action
- id: registrar-eoa
  code: '0x511b96673b06c37daa18cc3dfb3920f616b49eb1'
  is: empty
  bytes: 0
  says: the account holding every role has no code at the block, so it signs today
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x7cfed0691e515e0d7821168ef54e09e359c9649a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: roles
  call: '0x3a0a422dc20e2350d775962381ed8dbf3e965e3f'
  fn: getRole(address)(uint256)
  args:
  - '0x511b96673b06c37daa18cc3dfb3920f616b49eb1'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the account 0x511b9667 holds every role at the block, DPT registrar included
  for:
  - evidence-3
- id: sender-role
  call: '0x3a0a422dc20e2350d775962381ed8dbf3e965e3f'
  fn: isSenderInRole(uint256)(bool)
  args:
  - 65536
  from: '0x511b96673b06c37daa18cc3dfb3920f616b49eb1'
  is: true
  says: that account passes the direct path's role check at the block
  for:
  - evidence-3
- id: signed-stranger
  call: '0x3a0a422dc20e2350d775962381ed8dbf3e965e3f'
  data: '0x9a1d7ce40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041ed5ed20583cae9438cbba970d96110400a523f32faa8ea23e76e022d38f2e23850654205137642bb9ffeaeb375ce8c6f3f0ca6478d3102eb326511c4207c4d2d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: not authorized
  says: a valid ECDSA signature from an account without the role is refused, so the stored role is what the code
    checks
  for:
  - what
- id: direct-ok
  call: '0x3a0a422dc20e2350d775962381ed8dbf3e965e3f'
  data: '0x396ab56f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b1'
  from: '0x511b96673b06c37daa18cc3dfb3920f616b49eb1'
  is: 0x
  says: the account holding the role registers the same NFT by a direct call
  for:
  - evidence-2
- id: direct-stranger
  call: '0x3a0a422dc20e2350d775962381ed8dbf3e965e3f'
  data: '0x396ab56f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: not authorized
  says: a caller without the role cannot register directly
  for:
  - notes
- id: initialized
  call: '0x3a0a422dc20e2350d775962381ed8dbf3e965e3f'
  fn: personalityContract()(address)
  is: '0xDd70AF84BA86F29bf437756B655110D134b5651C'
  says: 'the proxy was initialized: its personality contract is set at the block'
  for:
  - notes
- id: features
  call: '0x3a0a422dc20e2350d775962381ed8dbf3e965e3f'
  fn: features()(uint256)
  is: 7
  says: the registry's feature bits are set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a0a422d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19). HiveRegistryV1''s eip712RegisterAsDPT recovers the signer
    and checks it against the stored DPT registrar role, while registerAsDPT does the same registration from msg.sender,
    so a registrar whose account takes real code loses only the signed shortcut and can still register directly.
    The role holder named is the codeless deployer EOA 0x511b...; other holders would show only in role-grant events,
    which were not read, and the card claims none. Refuter agreed, confirming the direct path with a call from the
    registrar.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The registry recovers the signer and checks it against the stored DPT registrar role, while registerAsDPT does the same registration from msg.sender, so a registrar whose account takes real code loses only the signed shortcut. PQ-19 and INFORMATIONAL fit; the row was moved from PQ-17."
  claims: "eb394bcf0c1e9bd81b1fc8655290abe34220fc25643ce8bd7f78a7f446ce5165"
related: []
---

## What happens

HiveRegistryV1 registers an NFT as a DPT when a DPT registrar signs an EIP-712 request that anyone can submit. A registrar whose account takes real code can no longer sign and its request is refused; a delegated account still signs, and the registrar can register the NFT directly.

## Evidence

- [eip712RegisterAsDPT](https://etherscan.io/address/0x7cfed0691e515e0d7821168ef54e09e359c9649a#code) recovers the signer with ECDSA and needs it to hold the stored DPT registrar role; it never asks the signer's account.
- [registerAsDPT](https://etherscan.io/address/0x7cfed0691e515e0d7821168ef54e09e359c9649a#code) registers the same NFT for the caller with no signature, so a registrar keeps the act after its account takes real code.
- At the block the account [0x511b96673b06c37daa18cc3dfb3920f616b49eb1](https://etherscan.io/address/0x511b96673b06c37daa18cc3dfb3920f616b49eb1) holds every role, DPT registrar included, and has no code.

## Reviewer notes

### Mechanism

eip712RegisterAsDPT (HiveRegistryV1.sol, lines 195-209) checks the request's time window, consumes the nonce of _req.dptOwner, recovers the signer with ECDSA (ECDSAUpgradeable.sol, line 102 and 173; a zero address from ecrecover becomes InvalidSignature and recover reverts) and passes it as _authorizedBy to __registerDPT. That function requires isSenderInRole(ROLE_DPT_REGISTRAR) || isOperatorInRole(_authorizedBy, ROLE_DPT_REGISTRAR) (lines 690-698) and then marks the NFT registered (lines 701-706). registerAsDPT (lines 214-217) calls the same __registerDPT with msg.sender and no signature. Neither function checks a feature flag or a pause, and no path calls ERC-1271. updateRole (InitializableAccessControl.sol, line 236) lets an access manager replace a role, and the account 0x511b9667 holds every role at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the implementation's runtime code, and no source line calls the signer's account.
- Ruled out: a second recovery path: the implementation's source recovers a signature only in eip712RegisterAsDPT (line 205).
- Ruled out: a lock on the registrar: registerAsDPT registers the same NFT for the caller without a signature, and the account holding every role passes that check at the block.
- Ruled out: an implementation never initialized: personalityContract() and iNftContract() are set and features() is 7 at the block, so this proxy is in use.
- Ruled out: who else holds the DPT registrar role: not read, since role grants are events; the card does not claim one holder.
- Ruled out: the other three addresses the header counts: this card is this address's own, and no other copy was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
