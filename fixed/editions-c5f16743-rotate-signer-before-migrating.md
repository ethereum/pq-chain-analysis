---
id: editions-c5f16743-rotate-signer-before-migrating
format: 2
title: Editions signed mints stop if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; a new signing key can be authorized first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5f167436534886ad3d16b37df907598ad93c62a'
  name: Editions
  code: verified
  code_url: https://etherscan.io/address/0xc5f167436534886ad3d16b37df907598ad93c62a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3201
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorize a new signing key, and drop the old one, before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc5f167436534886ad3d16b37df907598ad93c62a'
  file: src/plugins/Editions.sol
  line: 525
  has: return ecrecover(prefixedHash, v, r, s);
  says: the mint signature is recovered with ecrecover and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xc5f167436534886ad3d16b37df907598ad93c62a'
  file: src/plugins/Editions.sol
  lines:
  - 334
  - 337
  has: isAuthorizedById(params.id, SIGNER_ROLE, signer)
  says: signatureMint requires the recovered address to hold the signer role for the edition
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xc5f167436534886ad3d16b37df907598ad93c62a'
  file: src/plugins/Editions.sol
  lines:
  - 203
  - 208
  has: function mint(
  says: a public mint at the edition's stored price needs no signature
  for:
  - what
- id: grant
  source: '0xc5f167436534886ad3d16b37df907598ad93c62a'
  file: src/core/Registry.sol
  lines:
  - 133
  - 139
  has: rolePermissions[msg.sender][_operator][_role] = _isAuthorized;
  says: an id owner grants or revokes a role for a key of its choice
  for:
  - action
  - justification
- id: whitelist
  source: '0xc5f167436534886ad3d16b37df907598ad93c62a'
  file: src/core/Registry.sol
  lines:
  - 106
  - 111
  has: contractPermissions[_contract] = _isAuthorized;
  says: registry admins add or remove whitelisted addresses
  for:
  - action
- id: auth
  call: '0x62979a822cfe507521e43c5aff1761d66d02cb8b'
  fn: isAuthorizedById(uint64,address,bytes4)(bool)
  args:
  - '0xaa00c18a4aabb10e'
  - '0x229958eb3b8fb06dc345f86f4dba53050663ca66'
  - '0xe2f4eaae'
  is: true
  says: the key that signed the mints is still authorized as signer for the edition
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x8962b4ebe444f2fa4ef74e631a084726ad9bdc3d'
  min: 825
  says: the edition's owner is a live account that can grant a new signer
  for:
  - action
- id: tx
  tx: '0x09c6b8b1fc8363957fd7b46b23ec0284b4eca40bb58c271ce3fcfcfc1d8f5024'
  to: '0xc5f167436534886ad3d16b37df907598ad93c62a'
  ok: true
  says: a signed mint went through
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5f16743, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Editions (verified): signatureMint recovers the signer with plain ecrecover and checks its role
    in the registry the contract uses; the authorized key 0x229958eb can be replaced by a role grant first. Signed
    mints carry price, window and supply in the signature; the plain mint at the listed price is a different act,
    so PQ-17, not PQ-19. Re-rated from LOW to INFORMATIONAL PQ-17. The 1.77 ETH is credited to sellers and curators
    (whose left open). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by re-run checks (ecrecover-only recovery, signer-role gate, open public mint, owner role grant, signer authorized, signed mint succeeded); a trusted signer key that must rotate before migrating fits PQ-17, migration-notice, INFORMATIONAL with liveness impact."
  claims: "82e9c9384fdd986379a211796479183ef01cdc69ce1c5ee2c9b2e05ab3efafc3"
related: []
---

## What happens

Editions sells NFT editions and lets buyers mint at terms signed by an authorized key, recovered with ECDSA. If that key's account takes real code, its signed mints fail; an EIP-7702 delegation keeps working. Plain mint at the listed price stays open.

## Evidence

- [signatureMint](https://etherscan.io/address/0xc5f167436534886ad3d16b37df907598ad93c62a#code) recovers the signer with ecrecover and requires it to hold the signer role for the edition.
- A [signed mint](https://etherscan.io/tx/0x09c6b8b1fc8363957fd7b46b23ec0284b4eca40bb58c271ce3fcfcfc1d8f5024) that succeeded; its signer is authorized at the block.

## Reviewer notes

### Mechanism

signatureMint (Editions.sol 322-337) rebuilds an EIP-191 hash of the mint terms, recovers the signer with a plain ecrecover (line 525, all gas forwarded by the compiler) and asks the registry (0x62979a82...) isAuthorizedById for SIGNER_ROLE. The registry's isAuthorized accepts the id owner, an admin, an operator, a role granted by the id owner, or a whitelisted contract address (Registry.sol 190-208). The signer recovered in 79 mints up to block 17,405,331 (0x229958eb...) is authorized at the block through the contract whitelist, which registry admins set with setContractPermission; the id owner of edition 0xaa00c18a4aabb10e (0x8962b4eb..., an EIP-7702 delegated account, nonce 825) can also grant the role to a new key with setUserRolePermission. There is no ERC-1271 path. mint() (203-283) sells at the stored price without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback: verifySignature and recoverSigner (453-526) only call ecrecover.
- Ruled out: fixed gas: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: closed edition: edition 0xaa00c18a4aabb10e is open (closed false) at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
