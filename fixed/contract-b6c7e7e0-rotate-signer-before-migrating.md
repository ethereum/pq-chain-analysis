---
id: contract-b6c7e7e0-rotate-signer-before-migrating
format: 2
title: Sale project manager's signer must be rotated before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key's account moves to real code; an admin can then install a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6c7e7e0cd3bcc1fef4922e33743c7da2bead3e5'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6c7e7e0cd3bcc1fef4922e33743c7da2bead3e5#code
  proxy_of: '0x4b41020564139b3ef74e94c17f3ec338319e82ae'
  copies: 1
  upgradeable: 'yes'
  admin: '0xac2ae8adf0fe80e8cd56e76075533456d0f5ec7f'
value:
  usd: 30
  basis: held
activity: {}
impact: liveness
action: Install a new signer key with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: slot-load
  bytecode: '0x4b41020564139b3ef74e94c17f3ec338319e82ae'
  has: 60cd54859392506001600160a01b03169050620028ed
  says: the signer is loaded from slot 0xcd and passed to the recover-and-compare routine
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x4b41020564139b3ef74e94c17f3ec338319e82ae'
  has: 60019060a0016020604051602081039080840390855afa
  says: the routine calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x4b41020564139b3ef74e94c17f3ec338319e82ae'
  has: 1626ba7e
  absent: true
  says: the implementation never asks an ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xb6c7e7e0cd3bcc1fef4922e33743c7da2bead3e5'
  slot: '0xcd'
  is: '0x00000000000000000000000055416632f7da2533c37077ab059f389a41760866'
  says: the stored signer key is set at the block
  for:
  - what
- id: signer-code
  code: '0x55416632f7da2533c37077ab059f389a41760866'
  is: empty
  says: the signer account has no code today, so its signatures count
  for:
  - notes
- id: setter
  bytecode: '0x4b41020564139b3ef74e94c17f3ec338319e82ae'
  has: 620018e16000336200198c565b620019005760405162461bcd60e51b8152600401620008e09062003841565b60cd80546001600160a01b0319166001600160a01b0392909216
  says: setSigner checks role 0x00 for the caller, then writes the new signer into slot 0xcd
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  call: '0xb6c7e7e0cd3bcc1fef4922e33743c7da2bead3e5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0ce95c55797bcfaf30c3968afa0bda6b7ba8df74'
  is: 'true'
  says: the owner holds DEFAULT_ADMIN_ROLE and can call setSigner
  for:
  - action
  - justification
  - what
- id: projects
  storage: '0xb6c7e7e0cd3bcc1fef4922e33743c7da2bead3e5'
  slot: '0xca'
  is: '0x0000000000000000000000000000000000000000000000000000000000000027'
  says: the proxy counts 39 projects
  for:
  - notes
- id: p37-end
  storage: '0xb6c7e7e0cd3bcc1fef4922e33743c7da2bead3e5'
  slot: '0xce67bdc8fd920ab75c0ab22043e696e33097d21b43eeee1a23c8523c9b705a85'
  is: '0x0000000000000000000000000000000000000000000000000000000067b5f1ef'
  says: project 37's presale window ends at 1739977199 (2025-02-19)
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
- who: r-b6c7e7e0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProjectManager proxy (unverified implementation 0x4b410205): createProject and presale purchase
    recover with inline ECDSA against the signer in slot 0xcd, no ERC-1271; an admin (DEFAULT_ADMIN_ROLE, a plain
    account) can replace it with setSigner. LOW to INFORMATIONAL migration notice (PQ-17). Project creation has
    no time window, so the path is live. Refuter agrees; verify_card accepted. Left open: whose the 0.0165 ETH is.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both entry points load slot 0xcd and recover with ecrecover, no ERC-1271 (slot-load, ecrecover, no1271); setSigner is admin-only and the admin is a plain account (setter, admin)"
  claims: "69d8a91c0493aef3e7fe9de6d088c8dc165101f7dce23a55d0a0b5ed3a891bdd"
related: []
---

## What happens

This proxy needs an ECDSA signature from one stored signer key to create a sale project or to buy in a whitelist presale. If that key's account takes real code, its signatures stop counting until an admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x4b41020564139b3ef74e94c17f3ec338319e82ae#code) recovers the signer with ecrecover and compares it with a stored key, with no ERC-1271 call; setSigner replaces that key.

## Reviewer notes

### Mechanism

Unverified implementation 0x4b41...82ae behind an EIP-1967 proxy. Two entry points load the signer from storage slot 0xcd and pass it to one routine that builds the Ethereum signed-message hash, calls the ecrecover precompile with all remaining gas and reverts with INVALID_SIGNATURE when the recovered address differs: selector 0x2eec096e (creates a project through the factory at slot 0xcb, with a KNOWN_TX replay guard) and selector 0x2f2ba599 (presale purchase, signature required when the project's whitelist flag is set). The recovery is inline ECDSA with a 65-byte length check (OpenZeppelin-style); the library version cannot be read from unverified bytecode, and no ERC-1271 call or code-size branch exists, so a signer with code is never asked. setSigner (0x6c19e783) checks hasRole(DEFAULT_ADMIN_ROLE, caller) and writes slot 0xcd. At the block the signer is 0x5541...0866, an account with no code and nonce 0, and owner 0x0ce9...df74 holds DEFAULT_ADMIN_ROLE. The proxy has 39 projects; the latest presale window read (project 37) ended at 1739977199 (2025-02-19), but project creation stays open to anyone holding a signer signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation and the only recovery is a call to the ecrecover precompile.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: a dead setter: setSigner is gated on DEFAULT_ADMIN_ROLE, which owner 0x0ce9...df74 holds at the block; that account has no code.
- Ruled out: a closed path: presale windows read at the block are past, but signed project creation has no time window, so the signer path is live.
- Ruled out: a direct path for the signer: no function lets the signer key approve a creation or a whitelist buy by calling directly, so this is a stored-key notice, not a signed shortcut.

### Questions

- Whose is the 0.0165 ETH the proxy holds: project revenue owed to project owners, platform fees, or both? The bytecode is unverified and the split was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
