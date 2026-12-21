---
id: parentcofactory-5c6d4116-rotate-signer-before-migrating
format: 2
title: ParentCo escrow signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Stops once the signer takes real code; the officers hold the owner role and can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c6d411600774c8fe1aa805d78f03202d7fcd47f'
  name: ParentCoFactory
  code: verified
  code_url: https://etherscan.io/address/0x6111678298ff45e7da9dca9cc764cb7804e978cb#code
  proxy_of: '0x6111678298ff45e7da9dca9cc764cb7804e978cb'
  copies: 2
  family: 4fd02f3f57fc7e568e1edb444a50b2a0
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the escrowed signature with setParentCoSignatureHash before the signing officer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x6111678298ff45e7da9dca9cc764cb7804e978cb'
  file: src/ParentCoFactory.sol
  lines:
  - 456
  - 460
  has: ).recover(parentCoSignatureHash);
  says: each officer's escrow digest is recovered from the stored signature and compared with that officer's address
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x6111678298ff45e7da9dca9cc764cb7804e978cb'
  file: src/ParentCoFactory.sol
  line: 466
  has: if (!signerFound) revert UnauthorizedEscrowSigner();
  says: the deployment reverts when no officer matches
  for:
  - evidence-1
  - what
- id: setsig
  source: '0x6111678298ff45e7da9dca9cc764cb7804e978cb'
  file: src/ParentCoFactory.sol
  line: 201
  has: function setParentCoSignatureHash(bytes memory _parentCoSignatureHash) public onlyOwner {
  says: the stored signature is replaced by an owner-only function
  for:
  - action
  - evidence-2
  - justification
- id: setoff
  source: '0x6111678298ff45e7da9dca9cc764cb7804e978cb'
  file: src/ParentCoFactory.sol
  line: 209
  has: function setParentCoOfficers(CompanyOfficer[] memory _officers) public onlyOwner {
  says: the officer list is replaced by an owner-only function
  for:
  - action
  - evidence-2
  - justification
- id: ownermod
  source: '0x6111678298ff45e7da9dca9cc764cb7804e978cb'
  file: src/libs/auth.sol
  lines:
  - 190
  - 193
  has: AUTH.onlyRole(AUTH.OWNER_ROLE(), msg.sender);
  says: onlyOwner asks the auth contract for the owner role
  for:
  - action
  - evidence-2
  - justification
- id: auth
  call: '0x5c6d411600774c8fe1aa805d78f03202d7fcd47f'
  fn: AUTH()(address)
  is: '0x5e369543B9AC450e6fE38Bb88d5B76c4e51F4982'
  says: the factory's auth contract
  for:
  - notes
- id: role0
  call: '0x5e369543b9ac450e6fe38bb88d5b76c4e51f4982'
  fn: userRoles(address)(uint256)
  args:
  - '0x51c7c8F83F8C43D83ec5a5e0EB2a2863839B864d'
  is: '99'
  says: officer 0 holds the owner role
  for:
  - action
  - evidence-2
  - justification
- id: role1
  call: '0x5e369543b9ac450e6fe38bb88d5b76c4e51f4982'
  fn: userRoles(address)(uint256)
  args:
  - '0x0Cc6C3576a8019526064160066cd36F7784844c4'
  is: '99'
  says: officer 1 holds the owner role
  for:
  - evidence-2
  - justification
- id: role2
  call: '0x5e369543b9ac450e6fe38bb88d5b76c4e51f4982'
  fn: userRoles(address)(uint256)
  args:
  - '0x719304183f09a84C4D8dA8d64BDB6C6E0EEede4E'
  is: '99'
  says: officer 2 holds the owner role
  for:
  - evidence-2
  - justification
- id: off0
  call: '0x5c6d411600774c8fe1aa805d78f03202d7fcd47f'
  fn: parentCoOfficers(uint256)(address,string,string,string)
  args:
  - '0'
  is:
  - '0x51c7c8F83F8C43D83ec5a5e0EB2a2863839B864d'
  - Francesco Mosterts
  - admin@umia.finance
  - Director
  says: officer 0
  for:
  - what
- id: off1
  call: '0x5c6d411600774c8fe1aa805d78f03202d7fcd47f'
  fn: parentCoOfficers(uint256)(address,string,string,string)
  args:
  - '1'
  is:
  - '0x0Cc6C3576a8019526064160066cd36F7784844c4'
  - Nicolas Racchi
  - nicolas@umia.finance
  - Director
  says: officer 1
  for:
  - what
- id: off2
  call: '0x5c6d411600774c8fe1aa805d78f03202d7fcd47f'
  fn: parentCoOfficers(uint256)(address,string,string,string)
  args:
  - '2'
  is:
  - '0x719304183f09a84C4D8dA8d64BDB6C6E0EEede4E'
  - Jonas Bostoen
  - jonasbostoen@fastmail.com
  - Director
  says: officer 2; index 3 reverts, so three officers are stored
  for:
  - what
- id: code0
  code: '0x51c7c8f83f8c43d83ec5a5e0eb2a2863839b864d'
  is: empty
  says: officer 0 has no code
  for:
  - what
- id: sigrec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x44177cfb7c62c1ca800e840670f91435e8cd0478e30bb3942a788e86abaafe52000000000000000000000000000000000000000000000000000000000000001c556c1247ea2b23565dd4217588b8e0a72b9efe75fb383a78bc64b87b9ff840582b1abbb7417b6254dbdaa81b45c686643c54c044f3dcaec32f380e35e0c90ec7'
  is: '0x00000000000000000000000051c7c8f83f8c43d83ec5a5e0eb2a2863839b864d'
  says: the stored signature over officer 0's escrow digest recovers to officer 0
  for:
  - what
- id: tx1
  tx: '0x0d67353030695e9d410ab9740d17dfa1c6685e2d165b56ee5dfd8cc28a1f3625'
  to: '0x5c6d411600774c8fe1aa805d78f03202d7fcd47f'
  ok: true
  says: a call to the factory (deployCorpContractFor, selector 0x4894ad53) succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5c6d4116, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ParentCo escrow signer must rotate its key before moving to real code. The factory''s signed deployment
    requires a stored signature to recover to one of its three stored officers. The signature now recovers to the
    first officer, a plain account. If that account takes real code, the signed deployment reverts; an EIP-7702
    delegation keeps working. Replace the escrowed signature with setParentCoSignatureHash before the signing officer''s
    account takes INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The factory's signed deployment requires a stored signature to recover to one of its three stored officers. The signature now recovers to the first officer, a plain account. If that account takes real code, the signed deployment reverts; an EIP-7702 delegation keeps working.

## Evidence

- [deployCorpContractFor](https://etherscan.io/address/0x6111678298ff45e7da9dca9cc764cb7804e978cb#code) recovers the stored signature, matches it to an officer and reverts if none matches.
- [The setters](https://etherscan.io/address/0x6111678298ff45e7da9dca9cc764cb7804e978cb#code) for the signature and officers are owner-only; all three officers hold the owner role on the auth contract.
- [A signed deployment](https://etherscan.io/tx/0x0d67353030695e9d410ab9740d17dfa1c6685e2d165b56ee5dfd8cc28a1f3625) succeeded through this check.

## Reviewer notes

### Mechanism

deployCorpContractFor (lines 424-466) loops over parentCoOfficers, hashes each officer's name and contact into an EIP-712 digest (escrowAuthorizationHash) and recovers it with OpenZeppelin ECDSA from the one stored signature parentCoSignatureHash. The officer whose eoa equals the recovered address becomes the signing officer; if none matches it reverts UnauthorizedEscrowSigner. setParentCoSignatureHash and setParentCoOfficers (lines 201, 209) replace the stored values and need the owner role on the auth contract (onlyOwner: AUTH.onlyRole(OWNER_ROLE)). At the block the stored signature recovers to officer 0, and all three officers hold role 99.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the recovery at line 459 is plain ECDSA on bytes; no code-size branch or ERC-1271 call.
- Ruled out: Setter: owner-only, and the three officers hold the owner role (99) at the block; nobody else was listed (owners cannot be listed without logs).
- Ruled out: Direct path: deployCorp (line 270) is public and deploys a company without a signature, but it creates no agreements, so it is not the same act.
- Ruled out: PQ-15: the signature is recovered in the same call that uses it, and an owner can replace it; no other party holds it.
- Ruled out: Breaks by itself: the two calls in the last 90 days succeeded and the source fixes no gas for the recovery.
- Ruled out: The agreement registry also receives this stored signature; its own check is another contract, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
