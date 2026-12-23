---
id: artblocksoracle-0ff48248-rotate-signer-before-migrating
format: 2
title: Trait oracle stops taking updates if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ff482487c8594168c92f0126eb123d6c2df17d6'
  name: ArtblocksOracle
  code: verified
  code_url: https://etherscan.io/address/0x0ff482487c8594168c92f0126eb123d6c2df17d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle signer with setOracleSigner before that key's account takes real code.
evidence_level: source
checks:
- id: require
  source: '0x0ff482487c8594168c92f0126eb123d6c2df17d6'
  file: contracts/ArtblocksOracle.sol
  line: 164
  has: require(_signer == oracleSigner, ERR_UNAUTHORIZED);
  says: the recovered signer must equal the stored oracleSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0ff482487c8594168c92f0126eb123d6c2df17d6'
  file: contracts/SignatureChecker.sol
  line: 38
  has: return ECDSA.recover(_hash, _signature);
  says: the signer is recovered with ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: update
  source: '0x0ff482487c8594168c92f0126eb123d6c2df17d6'
  file: contracts/ArtblocksOracle.sol
  line: 264
  has: _requireOracleSignature(_structHash, _signature, _signatureKind);
  says: updateTrait requires the oracle signature before recording memberships
  for:
  - what
- id: setter
  source: '0x0ff482487c8594168c92f0126eb123d6c2df17d6'
  file: contracts/ArtblocksOracle.sol
  lines:
  - 148
  - 151
  has: function setOracleSigner(address _oracleSigner) external onlyOwner {
  says: the owner can replace the oracle signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x0ff482487c8594168c92f0126eb123d6c2df17d6'
  fn: owner()(address)
  is: '0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed'
  says: the owner is set at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed'
  is: 84
  says: the owner has sent transactions
  for:
  - notes
- id: signer
  call: '0x0ff482487c8594168c92f0126eb123d6c2df17d6'
  fn: oracleSigner()(address)
  is: '0x936a504dd1189b7a7f4f81534105a84d22dea06c'
  says: the oracle signer is set at the block
  for:
  - notes
- id: signercode
  code: '0x936a504dd1189b7a7f4f81534105a84d22dea06c'
  is: empty
  says: the oracle signer has no code yet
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
- who: r-0ff48248, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArtblocksOracle: every trait write needs an ECDSA signature from the stored oracleSigner (plain
    ecrecover, no ERC-1271 branch); the owner (no code, 84 transactions) replaces it with setOracleSigner. Re-rated
    LOW to INFORMATIONAL, PQ-17. Stays a candidate with the author''s open question (which team runs it and whether
    anything reads it). Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _requireOracleSignature (ArtblocksOracle.sol:153-165) gates all three writes with ECDSA-only recovery; setOracleSigner is onlyOwner; signer and owner read live at the block"
  claims: "4bddee0d7508584e47b2356c0bb123cba47ba1215da425b5cc6f66814ddf3775"
related: []
---

## What happens

This oracle records NFT traits and accepts new traits and updates only with an ECDSA signature from one stored oracle signer. If that signer's account takes real code, its signatures stop counting and no update is accepted; an EIP-7702 delegation keeps working.

## Evidence

- [_requireOracleSignature](https://etherscan.io/address/0x0ff482487c8594168c92f0126eb123d6c2df17d6#code) recovers the signer with ECDSA and requires it to equal the stored oracleSigner.
- [setOracleSigner](https://etherscan.io/address/0x0ff482487c8594168c92f0126eb123d6c2df17d6#code) lets the owner, an account with no code, replace the signer.

## Reviewer notes

### Mechanism

setProjectInfo, setFeatureInfo and updateTrait (ArtblocksOracle.sol lines 179-326) each call _requireOracleSignature first (lines 153-165), which recovers the signer through SignatureChecker.recover (SignatureChecker.sol lines 22-39, OpenZeppelin ECDSA.recover, ecrecover at ECDSA.sol line 170) and requires it to equal the stored oracleSigner. The signature kind EXTERNAL reverts, so ECDSA is the only accepted proof. setOracleSigner (lines 148-151) is onlyOwner. At the block oracleSigner is 0x936a504dd1189b7a7f4f81534105a84d22dea06c (no code, nonce 0, a key that only signs off-chain) and owner is 0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed (no code, nonce 84). The read path hasTrait does not check signatures and keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: SignatureChecker.recover has none, and the EXTERNAL kind reverts (SignatureChecker.sol lines 29-38).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin, which forwards all gas (ECDSA.sol line 170).
- Ruled out: an unset key or dead owner: oracleSigner and owner are both set to accounts without code at the block.
- Ruled out: a direct owner write of trait data: no function writes traits without the oracle signature.
- Ruled out: a renounced owner: owner() returns a live account with 84 transactions sent.

### Questions

- Which team runs this oracle, and does any contract or market still read hasTrait from it? The dossier lists no dependents and no calls in the last 90 days, and the trait entries tried (project 0, 1 and 23) are empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
