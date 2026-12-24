---
id: registryv2-d1f08ebe-entry-by-own-signature-only
format: 2
title: Registry cannot record attestations of signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the operator sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1f08ebecb3b2a3d693f0c2e3b3e4a77ad864236'
  name: RegistryV2
  project: blubird
  code: verified
  code_url: https://etherscan.io/address/0x2689f3da52849b70cbae57d56971885090bd9d73#code
  proxy_of: '0x2689f3da52849b70cbae57d56971885090bd9d73'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Record each signer's attestations before it moves its account to real code, or upgrade to also accept ERC-1271
  signatures.
evidence_level: source
checks:
- id: recover
  source: '0x2689f3da52849b70cbae57d56971885090bd9d73'
  file: src/base/AttestableUpgradeable.sol
  lines:
  - 63
  - 64
  has: if (recovered != signer) revert SignerMismatch(recovered, signer);
  says: the signature is recovered with ECDSA and must equal the signer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: record
  source: '0x2689f3da52849b70cbae57d56971885090bd9d73'
  file: src/base/AttestableUpgradeable.sol
  lines:
  - 66
  - 69
  has: signers[index] = signer;
  says: a passing attestation is stored with its signer
  for:
  - what
- id: gate
  source: '0x2689f3da52849b70cbae57d56971885090bd9d73'
  file: src/registry/RegistryV2.sol
  lines:
  - 114
  - 120
  has: onlyRole(OPERATOR_ROLE)
  says: only holders of the operator role can send attestV2
  for:
  - evidence-1
  - justification
  - what
- id: upgrade
  source: '0x2689f3da52849b70cbae57d56971885090bd9d73'
  file: src/registry/RegistryV2.sol
  line: 286
  has: function _authorizeUpgrade(address) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: the default admin can upgrade the code
  for:
  - action
- id: count
  call: '0xd1f08ebecb3b2a3d693f0c2e3b3e4a77ad864236'
  fn: assetCount()(uint256)
  args: []
  is: '0'
  says: no attestation has been recorded at the block
  for:
  - justification
  - what
- id: paused
  call: '0xd1f08ebecb3b2a3d693f0c2e3b3e4a77ad864236'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the registry is not paused
  for:
  - notes
- id: name
  call: '0xd1f08ebecb3b2a3d693f0c2e3b3e4a77ad864236'
  fn: name()(string)
  args: []
  is: Blubird Demo Registry
  says: the registry names itself Blubird Demo Registry
  for:
  - project
  - what
- id: uri
  call: '0xd1f08ebecb3b2a3d693f0c2e3b3e4a77ad864236'
  fn: contractURI()(string)
  args: []
  is: https://rwa.getblubird.com/api/public/metadata/registries/9e1c59aa-c799-4aad-8b6d-a3cdc5497958
  says: its metadata is served by Blubird
  for:
  - project
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1f08ebecb3b2a3d693f0c2e3b3e4a77ad864236'
  is: '0'
  says: the registry holds no ETH
  for:
  - justification
- id: hashonly
  source: '0x2689f3da52849b70cbae57d56971885090bd9d73'
  file: src/registry/RegistryV2.sol
  lines:
  - 104
  - 111
  has: function attestAsset(bytes32 assetHash)
  says: attestAsset lets an operator record a bare hash with no signature and no signer
  for:
  - what
- id: record-line
  source: '0x2689f3da52849b70cbae57d56971885090bd9d73'
  file: src/base/AttestableUpgradeable.sol
  lines:
  - 66
  - 71
  has: signers[index] = signer;
  says: attestV2 stores the attestation and pays the operator nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1f08ebe, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the registry also records hash-only attestations with no signature (attestAsset); the
    card should say a signer-attributed attestation is recorded only if the signature recovers to the named signer
    (the card was edited after this answer)'
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Blubird RegistryV2 proxy records an attestation credited to a named signer (attestV2) only when ECDSA
    recovers that signer, and only an operator sends attestV2; bare-hash attestations (attestAsset, lines 104-111)
    need no signature. A demo registry with no attestations yet and 0 ETH; the admin 0xc883...dc44 is an account
    without code and can upgrade. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s
    interim rule (15:00 UTC on #209). Corrected after the refuter: what sentence 1 now limits the signature check
    to attestations credited to a named signer (check hashonly).'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Blubird RegistryV2 proxy records an attestation credited to a named signer (attestV2) only when ECDSA recovers that signer, and only an operator sends attestV2; bare-hash attestations (attestAsset, lines 104-111) need no signature. A demo registry with no attestations yet and 0 ETH; the admin 0xc883...dc44 is an account without code and can upgrade. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209). Corrected after the refuter: what sentence 1 now limits the signature check to attestations credited to a named signer (check hashonly)."
  claims: "6d4a6c810de84f6da4b771940b7698a70aa6265c0d216323dfde423f543d30d7"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the operator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "53c0cb71055010f5cf4ef7567add8ec62ffab4987cfafb7cd6b4e676c4764583"
related: []
---

## What happens

This Blubird registry also stores bare hashes, but credits an attestation to a named signer only if its ECDSA signature recovers to that signer. An operator sends that call and earns nothing, so the signer cannot vouch. None is recorded yet.

## Evidence

- [attestV2](https://etherscan.io/address/0x2689f3da52849b70cbae57d56971885090bd9d73#code) is gated to the operator role and reverts unless the ECDSA recovery equals the named signer.

## Reviewer notes

### Mechanism

RegistryV2.attestV2 (lines 114-121) is onlyRole(OPERATOR_ROLE), whenNotPaused, and calls AttestableUpgradeable._attestV2 (lines 63-71): eip712Digest.recover(sig) through OpenZeppelin ECDSA, which calls ecrecover; it reverts with SignerMismatch unless the recovered address equals the signer argument, then increments assetCount and stores the digest and the signer. There is no ERC-1271 path. Under EIP-8151 a signer whose account has real code recovers nothing, so its attestation cannot be recorded. An operator sends the call and earns nothing (attestV2 stores the attestation and pays the operator nothing (checks gate, record-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. The legacy attestAsset records a hash without a signer and is no substitute. At the block the proxy is not paused, assetCount is 0 and opportunityCount is 0. The DEFAULT_ADMIN_ROLE can upgrade (line 286).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: _attestV2 has none (lines 63-71).
- Ruled out: a direct path: attestAsset (RegistryV2 lines 104-111) stores only a hash with no signer attribution (AttestableUpgradeable lines 46-51), so it does not do the same.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and no other party holds a signature it already acted on; nothing is held (0 ETH).
- Ruled out: an unused implementation: this address is the initialized proxy, named on chain, not paused.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
