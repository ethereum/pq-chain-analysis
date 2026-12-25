---
id: certifications-422cf367-entry-by-own-signature-only
format: 2
title: Signers whose accounts take real code cannot have signatures recorded here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; the owner sends the call, so the signer
  cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  name: Certifications
  project: blockdemy
  code: verified
  code_url: https://etherscan.io/address/0x422cf367028de0d3d5af9a7e3cb62d6acd17165d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f51c1c875e1a91a26166b6c65f190e9e3010ea9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell signers to have their signatures recorded before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: code
  code: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  is: contract
  bytes: 4585
  says: the address holds 4,585 bytes of contract code at the block
  for:
  - notes
- id: sig-fn
  source: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  file: Certifications.sol
  line: 188
  has: function addSignatureToCertificate(address _signer, bytes32 _fingerprint, bytes memory _signature) onlyOwner()
    public returns(bool) {
  says: addSignatureToCertificate is onlyOwner and takes the signer, fingerprint and signature
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover-call
  source: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  file: Certifications.sol
  line: 189
  has: address signer = _fingerprint.recoverAddress(_signature);
  says: the signer is recovered from the signature and the fingerprint
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  file: Certifications.sol
  line: 116
  has: return ecrecover(toEthSignedMessageHash(_fingerprint), v, r, s);
  says: recoverAddress calls the ecrecover precompile over the eth-signed fingerprint
  for:
  - evidence-1
  - what
- id: compare
  source: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  file: Certifications.sol
  line: 191
  has: require(_signer == signer, "Signature does not corresponds to signer");
  says: the recovered address must equal the signer named in the call
  for:
  - action
  - evidence-1
  - what
- id: store
  source: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  file: Certifications.sol
  line: 192
  has: fingerprints[_fingerprint].signatures[_signer] = _signature;
  says: the signature is stored under the named signer on the certificate
  for:
  - what
- id: cert-exists
  source: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  file: Certifications.sol
  line: 190
  has: require(fingerprints[_fingerprint].exists, "Certificate does not exists");
  says: the fingerprint must already be a certificate the owner added
  for:
  - what
- id: onlyowner-mod
  source: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  file: Certifications.sol
  lines:
  - 37
  - 40
  has: 'require(isOwner(), "Ownable: caller is not the owner");'
  says: the onlyOwner gate reverts for any sender other than the owner
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  fn: owner()(address)
  is: '0x4f51c1c875e1a91a26166b6c65f190e9e3010ea9'
  says: the owner at the block is 0x4F51c1c875e1A91a26166B6c65f190e9E3010ea9
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x4f51c1c875e1a91a26166b6c65f190e9e3010ea9'
  is: empty
  says: the owner is an account without code at the block
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x4f51c1c875e1a91a26166b6c65f190e9e3010ea9'
  is: 370
  says: the owner has sent 370 transactions by the block
  for:
  - notes
- id: not-owner-call
  call: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  fn: addSignatureToCertificate(address,bytes32,bytes)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000000000000000000000deadbeef'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner cannot call the recording function
  for:
  - evidence-2
  - justification
  - what
- id: owner-call
  call: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  fn: addSignatureToCertificate(address,bytes32,bytes)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000000000000000000000deadbeef'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x4f51c1c875e1a91a26166b6c65f190e9e3010ea9'
  reverts_with: Certificate does not exists
  says: the owner passes the owner gate and reaches the certificate check
  for:
  - evidence-2
  - justification
  - what
- id: add-cert-owner
  call: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  fn: addCertificate(bytes32,address,uint256,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000000000000000000000deadbeef'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 2000000000
  from: '0x4f51c1c875e1a91a26166b6c65f190e9e3010ea9'
  is: true
  says: the owner can still add a certificate at the block
  for:
  - notes
- id: no-1271
  selector: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 function
  for:
  - action
- id: no-1271-legacy
  selector: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 function
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: gas
  bytecode: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  has: 5afa158015610f2257
  says: the ecrecover call forwards all remaining gas (GAS STATICCALL), not a fixed amount
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 163 recoveries on this code, the last at block 9,593,586 in 2020
  for:
  - evidence-3
  - what
- id: team
  source: '0x422cf367028de0d3d5af9a7e3cb62d6acd17165d'
  file: Certifications.sol
  line: 134
  has: Blockdemy Certifications
  says: the verified source names this contract Blockdemy Certifications
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-422cf367, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Certifications: the owner records a signer''s ECDSA signature with addSignatureToCertificate (Certifications.sol:188-194),
    which recovers the signer with ecrecover (line 116) and requires the recovered address to equal the signer named
    in the call (line 191); only the owner may send (onlyOwner, lines 37-40; owner 0x4f51c1c8 is a code-less EOA
    with nonce 370), so a signer whose account takes real code cannot vouch and the recording fails; no ERC-1271
    or direct path; the contract holds 0 ETH. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch,
    by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party (the owner) sends the
    checking call, which the card''s check names; until the owner rules, such rows do not move to fixed/. The refuter
    agreed with no objection. Corrected by the reader after the refuter: one check''s says text was reworded (wording
    only); verify_card re-accepted the card.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Certifications.sol 188-194: addSignatureToCertificate is onlyOwner and recovers the signer with ecrecover (line 116) requiring it to equal the named signer (line 191); owner 0x4f51c1c8 is a code-less EOA (nonce 370), no ERC-1271 or direct path, contract holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (owner sends, signer cannot vouch)."
  claims: "5c781547f69b3c0f3746b326e6eb66e543ddb9dc308ea3b53824e568ed6a061d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner sends the call and earns nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "6ef9c91df66649f280442e951233b375adb93daf62903b873a911e1151bcb9a4"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-fn shows addSignatureToCertificate is onlyOwner and nothing pays the owner for recording it: no-vouch holds"
  claims: "6ef9c91df66649f280442e951233b375adb93daf62903b873a911e1151bcb9a4"
related: []
---

## What happens

The contract's owner records a signer's ECDSA signature on a certificate, requiring the recovered address to equal the signer named in the call. A signer whose account has real code cannot vouch, since the owner sends the call, so the recording fails. The last recorded signature check was in 2020.

## Evidence

- [addSignatureToCertificate](https://etherscan.io/address/0x422cf367028de0d3d5af9a7e3cb62d6acd17165d#code) recovers the signer with ecrecover and requires the recovered address to equal the signer named in the call.
- Only the owner can call [addSignatureToCertificate](https://etherscan.io/address/0x422cf367028de0d3d5af9a7e3cb62d6acd17165d#code); the owner is an account without code, so a signer whose account has real code cannot send it or vouch.
- [The census](https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv) records 163 recoveries on this code, the last at block 9,593,586 in 2020.

## Reviewer notes

### Mechanism

addSignatureToCertificate (Certifications.sol, lines 188-194) is onlyOwner. It calls _fingerprint.recoverAddress(_signature) (line 189; the ECDSA library at lines 91-129), which splits the 65-byte signature, normalises v to 27 or 28, and calls Solidity's ecrecover on toEthSignedMessageHash(_fingerprint) (line 116; hash at lines 124-128). It requires fingerprints[_fingerprint].exists (line 190) and _signer == signer (line 191), then stores the signature at fingerprints[_fingerprint].signatures[_signer] (line 192). The compiled ecrecover (runtime 0xec8-0xf31) forwards all remaining gas and zeroes its 32-byte output slot (0xecf-0xed2) before the STATICCALL to 0x01, so the empty output EIP-8151 returns for an account with real code reads as address(0) and the comparison at line 191 fails. The onlyOwner gate (lines 37-40) leaves only the owner able to send the call: owner() is 0x4F51c1c875e1A91a26166B6c65f190e9E3010ea9 at the block, an account without code with nonce 370. Only the owner can send addSignatureToCertificate, which stores the signature and pays nobody, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The census records 163 recoveries on this code, the last at block 9,593,586; the owner can still add a certificate at the block, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the runtime code has neither isValidSignature selector and recoverAddress calls ecrecover only (line 116).
- Ruled out: a direct path for the signer: the runtime code has only owner, isOwner, renounceOwnership, transferOwnership, addCertificate, addSignatureToCertificate and getSignature; only addSignatureToCertificate stores a signature and it is onlyOwner.
- Ruled out: the signer as sender: a call to addSignatureToCertificate from 0x1 reverts 'Ownable: caller is not the owner'; a call from the owner passes the gate and reverts at the certificate check; the owner is an account without code (nonce 370), so it cannot call the signer's account first.
- Ruled out: a signature another party relied on before the check: the signature is checked and stored in the same call; no earlier party acts on it.
- Ruled out: a closed path: the owner is set and a call from the owner to addCertificate succeeds at the block; the signed path is dormant (last recovery at block 9,593,586), not closed.
- Ruled out: an implementation or a copy: the code is this address's own (4,585 bytes, verified), not a proxy, and the dossier lists no copies or dependents.
- Ruled out: funds at stake: the contract holds 0 ETH and has no payable or token-transfer function.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's sender ruling of 2026-12-23: the owner sends the call and earns nothing, so it stays no-vouch.
