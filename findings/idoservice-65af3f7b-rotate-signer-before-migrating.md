---
id: idoservice-65af3f7b-rotate-signer-before-migrating
format: 2
title: IDOService verifier key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mints and phase setup stop if the verifier account takes real code; the owner can set a
  new verifier.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65af3f7b0a2b68d6696cd7e81977d8b48273429a'
  name: IDOService
  code: verified
  code_url: https://etherscan.io/address/0xdf7d2c1a46903db9bf8a44721763f111901fbfbc#code
  proxy_of: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  copies: 3
  family: 1f1f445fad76254df198336e94890e18
  upgradeable: 'yes'
  admin: '0xbd44e4086b4356718bd1b0f887c90bd6b35b3ab1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifier in the registry with setVerifier before the current verifier account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  file: src/IDO/services/IDO.service.sol
  line: 608
  has: address signer = _messageHashed.toEthSignedMessageHash().recover(
  says: the signature check recovers the signer with ECDSA from the signed message
  for:
  - evidence-1
  - justification
  - what
- id: verifier
  source: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  file: src/IDO/services/IDO.service.sol
  line: 612
  has: signer == IRegistry(registry).getVerifier(),
  says: the recovered signer must equal the verifier the registry returns
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: revert
  source: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: a recovery that returns no address reverts the call
  for:
  - what
- id: whitelist
  source: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  file: src/IDO/services/IDO.service.sol
  lines:
  - 255
  - 280
  has: _signatureVerification(message, _signature);
  says: whitelist mints call the verifier signature check
  for:
  - justification
  - what
- id: whitelist-branch
  source: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  file: src/IDO/services/IDO.service.sol
  line: 229
  has: if (phasesConditions[_phaseId].claimCondition.claimType == 0) {
  says: phases with claim type 0 take the whitelist mint path
  for:
  - what
- id: phase-setup
  source: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  file: src/IDO/services/IDO.service.sol
  lines:
  - 564
  - 573
  has: _signatureVerification(hashedMessage, _signature);
  says: phase condition setup calls the same verifier signature check
  for:
  - justification
  - what
- id: set-phase
  source: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  file: src/IDO/services/IDO.service.sol
  lines:
  - 489
  - 496
  has: function setPhaseCondition(
  says: the owner can add a phase condition at any time
  for:
  - what
- id: phase-time
  source: '0xdf7d2c1a46903db9bf8a44721763f111901fbfbc'
  file: src/IDO/services/IDO.service.sol
  lines:
  - 550
  - 551
  has: claimCondition.start >= block.timestamp
  says: a new phase needs only a start in the future and a later end
  for:
  - what
- id: claim-ended
  call: '0x65af3f7b0a2b68d6696cd7e81977d8b48273429a'
  fn: claim()
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: No investment
  says: claim passes its end-time check and reverts No investment for an empty account
  for:
  - what
- id: end
  call: '0x65af3f7b0a2b68d6696cd7e81977d8b48273429a'
  fn: end()(uint64)
  is: 1726437600
  says: the sale end time is 1726437600
  for:
  - what
- id: registry-call
  call: '0x65af3f7b0a2b68d6696cd7e81977d8b48273429a'
  fn: registry()(address)
  is: '0x123b4924eE9B3cEF66FaFDa941c5c5F9B020982d'
  says: the proxy reads the verifier from the registry at 0x123b4924ee9b3cef66fafda941c5c5f9b020982d
  for:
  - notes
- id: verifier-call
  call: '0x123b4924ee9b3cef66fafda941c5c5f9b020982d'
  fn: getVerifier()(address)
  is: '0x8D4D503142cFeE0A76DeDF4F629fBc0E29b882A1'
  says: the registry returns 0x8D4D503142cFeE0A76DeDF4F629fBc0E29b882A1 as the verifier
  for:
  - action
  - evidence-3
  - what
- id: verifier-code
  code: '0x8d4d503142cfee0a76dedf4f629fbc0e29b882a1'
  is: empty
  says: the verifier account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: verifier-nonce
  nonce: '0x8d4d503142cfee0a76dedf4f629fbc0e29b882a1'
  is: 0
  says: the verifier account has sent no transaction by the block
  for:
  - notes
- id: set-verifier
  source: '0x3f817022740e53767cdc6dd72134b27a21d9055b'
  file: src/common/Registry.sol
  lines:
  - 118
  - 120
  has: function setVerifier(address _verifier) public onlyOwner {
  says: the registry owner can replace the verifier with setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: registry-owner
  call: '0x123b4924ee9b3cef66fafda941c5c5f9b020982d'
  fn: owner()(address)
  is: '0xbd44E4086b4356718Bd1b0f887c90bd6b35b3ab1'
  says: the registry owner is 0xbd44E4086b4356718Bd1b0f887c90bd6b35b3ab1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xbd44e4086b4356718bd1b0f887c90bd6b35b3ab1'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xbd44e4086b4356718bd1b0f887c90bd6b35b3ab1'
  is: 53
  says: the owner account has sent 53 transactions by the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: kickoff
  call: '0x65af3f7b0a2b68d6696cd7e81977d8b48273429a'
  fn: kickoffPhase()(uint32)
  is: 2
  says: the sale kicked off with two phases
  for:
  - notes
- id: spent
  call: '0x65af3f7b0a2b68d6696cd7e81977d8b48273429a'
  fn: totalSpent()(uint256)
  is: 2244629000
  says: the sale recorded 2244629000 units of investment
  for:
  - notes
- id: participants
  call: '0x65af3f7b0a2b68d6696cd7e81977d8b48273429a'
  fn: totalParticipants()(uint32)
  is: 42
  says: 42 accounts invested in the sale
  for:
  - notes
- id: emitter-role
  call: '0x2fbaa87305ace695ec6dd2e896645bb9bbc8b037'
  fn: hasRole(address,address,bytes4)(bool)
  args:
  - '0x65af3f7b0a2b68d6696cd7e81977d8b48273429a'
  - '0xe9fb06a2786c5fb15df1110ce19f7574a2c2151c'
  - '0xb0c3dae6'
  is: true
  says: the access control grants this proxy the emitter's fireEvent role
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-65af3f7b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: IDOService 0x65af3f7b (proxy, implementation 0xdf7d2c1a): phase setup and whitelist mints recover
    with ECDSA and compare with the registry''s verifier 0x8D4D503142cFeE0A76DeDF4F629fBc0E29b882A1 (no code); Registry.setVerifier
    is onlyOwner and the owner 0x3f817022740e53767cdc6dd72134b27a21d9055b is an EOA with 53 transactions. The sale
    ended but the owner can add phases, so the path is dormant, not closed. INFORMATIONAL PQ-17 migration notice.
    Refuter agreed; no corrections.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: _signatureVerification (IDO.service.sol:608-612) compares ecrecover to registry getVerifier (0x8d4d\u20262a1, no code), replaceable by onlyOwner setVerifier (Registry.sol:118)."
  claims: "888998b6b917e788cf5b08d88b1f328a0ecbc1c347372146aded280d419b265d"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: _signatureVerification (IDO.service.sol:608-612) compares ecrecover to registry getVerifier (0x8d4d\u20262a1, no code), replaceable by onlyOwner setVerifier (Registry.sol:118)."
  claims: "888998b6b917e788cf5b08d88b1f328a0ecbc1c347372146aded280d419b265d"
related: []
---

## What happens

The sale has ended, but the owner can add phases; phase setup and whitelist mints need the verifier's signature. The registry owner can replace that key. If the verifier account takes real code, its signatures stop recovering and both paths fail until a key is set; EIP-7702 delegation still works.

## Evidence

- The signature check recovers with ECDSA and compares the signer with the registry's verifier: [IDO.service.sol](https://etherscan.io/address/0xdf7d2c1a46903db9bf8a44721763f111901fbfbc#code#L604).
- The registry's setVerifier is onlyOwner, and the owner is an EOA with 53 transactions: [Registry.sol](https://etherscan.io/address/0x3f817022740e53767cdc6dd72134b27a21d9055b#code#L118).
- At the block the verifier is an account with no code: [0x8D4D503142cFeE0A76DeDF4F629fBc0E29b882A1](https://etherscan.io/address/0x8D4D503142cFeE0A76DeDF4F629fBc0E29b882A1).

## Reviewer notes

### Mechanism

IDOService (implementation 0xdf7d2c1a46903db9bf8a44721763f111901fbfbc, src/IDO/services/IDO.service.sol) checks one signature in _signatureVerification (lines 604-616): it recovers the signer with OpenZeppelin ECDSA.recover (ecrecover precompile, ECDSA.sol line 142) and requires equality with IRegistry(registry).getVerifier(). The proxy's registry() is 0x123b4924ee9b3cef66fafda941c5c5f9b020982d, a proxy whose implementation 0x3f817022740e53767cdc6dd72134b27a21d9055b (Registry.sol) stores verifier and has setVerifier(address) onlyOwner (lines 118-120). Registry owner at the block: 0xbd44e4086b4356718bd1b0f887c90bd6b35b3ab1, an EOA with 53 transactions. Verifier at the block: 0x8d4d503142cfee0a76dedf4f629fbc0e29b882a1, an EOA with no code, nonce 0. _signatureVerification is called by _whitelistMint (line 280; reached from _invest when claimType == 0, line 229) and by _modifyPhaseCondition (line 573; reached from onlyOwner setPhaseCondition and updatePhaseCondition). Under EIP-8151 ecrecover returns nothing for an account with real code, so recover reverts (ECDSAInvalidSignature, line 167) and both paths fail until the owner sets a new verifier. The sale ended (end 1726437600; claim passes its end check and reverts No investment); phases 2, totalSpent 2,244,629,000, participants 42; Emitter.fireEvent grants this proxy its role at the block; the owner can still add a future phase.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: Fixed key and signer-upgrade-only: ruled out. Registry.setVerifier is onlyOwner and the owner is a live EOA (no code, nonce 53); no proxy upgrade is needed.
- Ruled out: ERC-1271: ruled out. The check only recovers ECDSA and compares; a signer with code is not asked another way.
- Ruled out: Key state: ruled out. getVerifier returns 0x8d4d503142cfee0a76dedf4f629fbc0e29b882a1, not zero, and it has no code.
- Ruled out: PQ-15: ruled out. The verifier signature is checked in the call that uses it, not after another party relied on it.
- Ruled out: PQ-16, PQ-19, PQ-21: ruled out. The signature is the verifier's, not a user's own; no direct call replaces it.
- Ruled out: PQ-14: ruled out. No fixed gas is passed to ecrecover; the call forwards all gas.
- Ruled out: EIP-7702: a delegation still recovers under EIP-8151, so only real code breaks the check.
- Ruled out: Other copies: the row counts 3 addresses running this code; this card is about this proxy only (kickoffPhase 2, totalSpent 2,244,629,000, 42 participants).
- Ruled out: The old note about an ERC1155 lazy mint does not match this code; the verified source is an IDO sale service.
- Ruled out: Dormant state: the sale ended in 2024 and the proxy holds no ETH, USDT or USDC at the block, but the owner can add a phase and the verifier key is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
