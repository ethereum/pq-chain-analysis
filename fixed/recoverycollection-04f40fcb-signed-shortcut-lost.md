---
id: recoverycollection-04f40fcb-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04f40fcb8e11d2ed4ff40613dda83503fdeb2e3e'
  name: RecoveryCollection
  code: verified
  code_url: https://etherscan.io/address/0x3cc43649f45a3f797de250efbfe82242cce6f96b#code
  proxy_of: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  copies: 37
  family: e87acdb5bc308cf8e9a77524ff00da74
  upgradeable: 'yes'
  admin: '0x10d9c2dbc00a8605ff7de44961d90da580887eb3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x04f40fcb8e11d2ed4ff40613dda83503fdeb2e3e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003cc43649f45a3f797de250efbfe82242cce6f96b'
  says: the proxy runs the RecoveryCollection implementation at 0x3cc43649
  for:
  - what
- id: supply
  call: '0x04f40fcb8e11d2ed4ff40613dda83503fdeb2e3e'
  fn: totalSupply()(uint256)
  is: '1'
  says: 'one token exists at this address: the collection is set up and in use'
  for:
  - what
- id: sel-dbs
  selector: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has delegateBySig
  for:
  - what
- id: sel-delegate
  selector: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  fn: delegate(address)
  says: the implementation has a direct delegate
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: src-votes
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: src/token/RecoveryCollection.sol
  line: 27
  has: ERC721VotesUpgradeable,
  says: the collection inherits ERC721 votes
  for:
  - what
- id: src-units
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC721/extensions/ERC721VotesUpgradeable.sol
  line: 44
  has: return balanceOf(account);
  says: 'an account''s voting units are its token balance: one vote per token'
  for:
  - what
- id: src-dbs
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 109
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - action
  - evidence-1
  - what
- id: src-expiry
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 117
  has: 'require(block.timestamp <= expiry, "Votes: signature expired");'
  says: the signed path checks the signature's own expiry
  for:
  - what
- id: src-recover
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 118
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA and acts for that address
  for:
  - evidence-1
  - justification
  - what
- id: src-nonce
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 124
  has: 'require(nonce == _useNonce(signer), "Votes: invalid nonce");'
  says: the signed path consumes the signer's own nonce
  for:
  - what
- id: src-delegate
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 101
  has: function delegate(address delegatee) public virtual override {
  says: delegate is a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-delegate-caller
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 102
  has: address account = _msgSender();
  says: delegate moves the caller's own votes
  for:
  - evidence-2
- id: src-pause
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: src/token/RecoveryCollection.sol
  line: 110
  has: whenNotPaused
  says: the pause sits in _beforeTokenTransfer, on transfers
  for:
  - notes
- id: src-upgrade
  source: '0x3cc43649f45a3f797de250efbfe82242cce6f96b'
  file: src/token/RecoveryCollection.sol
  line: 162
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(ADMIN_ROLE) {}
  says: an ADMIN_ROLE holder can replace the implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-04f40fcb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running RecoveryCollection (one token): delegateBySig recovers with ECDSA only, delegate
    the twin, live; the pause covers transfers only. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness.
    Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA (VotesUpgradeable 118), delegate is the twin; slot points at the implementation, one token, pause only in transfers"
  claims: "15977b6fe301ab3c42cb04adbd01620b0c42d7d2521b6973c3c3f128ee5f8a89"
related: []
---

## What happens

This NFT collection gives one vote per token; a holder delegates by an ECDSA-signed delegateBySig or a direct delegate call. The signed path is open at the block and one token exists. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x3cc43649f45a3f797de250efbfe82242cce6f96b#code) recovers the signer with ECDSA and moves its votes; the code holds no ERC-1271 selector.
- [delegate](https://etherscan.io/address/0x3cc43649f45a3f797de250efbfe82242cce6f96b#code) moves the caller's own votes without a signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points at the RecoveryCollection implementation, an ERC-721 with ERC721Votes (one vote per token, ERC721VotesUpgradeable.sol line 44). delegateBySig (VotesUpgradeable.sol lines 109-126) checks the expiry (line 117), recovers the signer with ECDSAUpgradeable.recover (line 118), consumes the signer's nonce (line 124) and delegates the signer's votes (line 125). delegate (lines 101-104) does the same for msg.sender. Neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder loses only the signed form. The pause (RecoveryCollection.sol line 110) sits in _beforeTokenTransfer and does not touch delegation. ADMIN_ROLE can replace the implementation (line 162).

### Checks

- Header facts: this address alone, at block 26,438,999; 37 addresses run this code.
- Ruled out: an unused address: the proxy points at the RecoveryCollection code and totalSupply() is 1 at the block, so it is in use, not an implementation.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the implementation's code.
- Ruled out: another signed function: the only recovery in the source is ECDSAUpgradeable.recover in delegateBySig.
- Ruled out: a pause or phase on the signed path: whenNotPaused guards only _beforeTokenTransfer (RecoveryCollection.sol line 110).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
