---
id: artblocksoracle-7bfce399-rotate-signer-before-migrating
format: 2
title: NFT trait oracle signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer with setOracleSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  name: ArtblocksOracle
  code: verified
  code_url: https://etherscan.io/address/0x7bfce39939526773fe50cb2f5af5db3027d86ec7#code
  copies: 3
  family: 37ea4c88bc1b11621d73bc284d40c654
  upgradeable: 'no'
  admin: '0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the oracle signer with setOracleSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  file: contracts/SignatureChecker.sol
  line: 38
  has: return ECDSA.recover(_hash, _signature);
  says: the signature is recovered with OpenZeppelin ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover builtin
  for:
  - what
- id: match
  source: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  file: contracts/ArtblocksOracle.sol
  line: 177
  has: require(_signer == oracleSigner, ERR_UNAUTHORIZED);
  says: the recovered address must equal the stored oracleSigner
  for:
  - evidence-1
  - justification
  - what
- id: p1
  source: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  file: contracts/ArtblocksOracle.sol
  line: 197
  has: _requireOracleSignature(_msg.structHash(), _signature, _signatureKind);
  says: setProjectInfo requires the oracle signature first
  for:
  - what
- id: p2
  source: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  file: contracts/ArtblocksOracle.sol
  line: 232
  has: _requireOracleSignature(_msg.structHash(), _signature, _signatureKind);
  says: setFeatureInfo requires the oracle signature first
  for:
  - what
- id: p3
  source: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  file: contracts/ArtblocksOracle.sol
  line: 279
  has: _requireOracleSignature(_structHash, _signature, _signatureKind);
  says: updateTrait requires the oracle signature first
  for:
  - what
- id: signer
  call: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  fn: oracleSigner()(address)
  is: '0xdc56d37ba9bf33dadc125dfdc3e292d81db238ad'
  says: the stored signer is 0xdc56d37ba9bf33dadc125dfdc3e292d81db238ad
  for:
  - what
- id: signercode
  code: '0xdc56d37ba9bf33dadc125dfdc3e292d81db238ad'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: set
  source: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  file: contracts/ArtblocksOracle.sol
  lines:
  - 161
  - 164
  has: oracleSigner = _oracleSigner;
  says: setOracleSigner (onlyOwner) stores a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 42
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7bfce39939526773fe50cb2f5af5db3027d86ec7'
  fn: owner()(address)
  is: '0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed'
  says: owner() returns 0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed'
  is: 84
  says: the owner has sent 84 transactions, so its key is live
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7bfce399, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Art Blocks oracle: writes are accepted only with an ECDSA signature equal to the one stored oracleSigner
    (no ERC-1271, the external signature kind always reverts). Signer and owner are accounts without code (nonces
    58 and 84). Nothing breaks unless the signer moves to code: migration notice, LOW to INFORMATIONAL, PQ-17. Action:
    the owner replaces the signer with setOracleSigner first. Readers of the oracle were not established. Refuter
    agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "7aed2eb2117957e80e086aed427443eea6290680aac76ab93b26ea60bd1089a7"
related: []
---

## What happens

This oracle records NFT project and trait data only when the message carries an ECDSA signature of its one stored signer. If that signer's account takes real code, writes stop; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [_requireOracleSignature](https://etherscan.io/address/0x7bfce39939526773fe50cb2f5af5db3027d86ec7#code) recovers the signature with ECDSA and requires it to equal the stored oracleSigner.
- [setOracleSigner](https://etherscan.io/address/0x7bfce39939526773fe50cb2f5af5db3027d86ec7#code) lets the owner store a new signer.

## Reviewer notes

### Mechanism

setProjectInfo (192-), setFeatureInfo (227-) and updateTrait (273-) each call _requireOracleSignature first (197, 232, 279); multicall (470-495) only dispatches to them. _requireOracleSignature (166-178) calls SignatureChecker.recover, which hashes the message as personal_sign or EIP-712 and calls OpenZeppelin ECDSA.recover (SignatureChecker.sol 38), i.e. the ecrecover builtin (ECDSA.sol 170); the EXTERNAL kind reverts (36). The result must equal the stored oracleSigner (177). oracleSigner at the block is 0xdc56d37ba9bf33dadc125dfdc3e292d81db238ad, an account without code with nonce 58. setOracleSigner (161-164) is onlyOwner; owner() is 0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed, an account without code with nonce 84, so the owner is live. onlyOwner checks msg.sender, so the owner moving to real code does not stop it. Reads (hasTrait) need no signature. Who reads this oracle and whether any trait was written could not be read without logs; the dossier lists no call in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature call; recovery is ECDSA.recover only (SignatureChecker.sol 38).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin (ECDSA.sol 170), which forwards all gas.
- Ruled out: a write without a signature: all three writers call _requireOracleSignature first, and the EXTERNAL kind reverts; the owner cannot write traits directly.
- Ruled out: a dead owner: owner() is an account without code with nonce 84.
- Ruled out: other copies: the row names 2 more addresses with this code; this card is this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
