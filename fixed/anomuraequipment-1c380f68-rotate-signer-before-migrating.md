---
id: anomuraequipment-1c380f68-rotate-signer-before-migrating
format: 2
title: Anomura claim signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail while the signer's account holds real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c380f68968c8ddb8f5af2604e8770d9f7334501'
  name: AnomuraEquipment
  code: verified
  code_url: https://etherscan.io/address/0x41e4b3f6a4e25a830db28479f10cda7bca6eedb5#code
  proxy_of: '0x41e4b3f6a4e25a830db28479f10cda7bca6eedb5'
  copies: 2
  family: a24fb55c49bb8f0d75f7ea087b2255e2
  upgradeable: 'yes'
  admin: '0xce0f0c15c018a250ee938b203a8fb1b3dddf740a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSignerAddress before its account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x41e4b3f6a4e25a830db28479f10cda7bca6eedb5'
  file: contracts/AnomuraEquipment.sol
  line: 158
  has: ECDSAUpgradeable.recover(digest, signature) == _signerAddress
  says: claim recovers the signature with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x41e4b3f6a4e25a830db28479f10cda7bca6eedb5'
  file: contracts/AnomuraEquipment.sol
  lines:
  - 292
  - 297
  has: _signerAddress = signerAddress_;
  says: setSignerAddress writes the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterrole
  source: '0x41e4b3f6a4e25a830db28479f10cda7bca6eedb5'
  file: contracts/AnomuraEquipment.sol
  line: 294
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: setSignerAddress needs the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole
  call: '0x1c380f68968c8ddb8f5af2604e8770d9f7334501'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xe902f901801f51385817a84fda42dc4f87d46a94'
  says: the first holder of the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincount
  call: '0x1c380f68968c8ddb8f5af2604e8770d9f7334501'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the default admin role has one holder
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0xe902f901801f51385817a84fda42dc4f87d46a94'
  is: empty
  says: the admin account has no code
  for:
  - what
- id: claimlive
  call: '0x1c380f68968c8ddb8f5af2604e8770d9f7334501'
  fn: claimLive()(bool)
  is: 'false'
  says: claiming is switched off at the block
  for:
  - what
- id: signerslot
  storage: '0x1c380f68968c8ddb8f5af2604e8770d9f7334501'
  slot: 305
  is: '0x0000000000000000000000009128c112f6bb0b2d888607ae6d36168930a37087'
  says: the storage word holding the signer
  for:
  - what
- id: signercode
  code: '0x9128c112f6bb0b2d888607ae6d36168930a37087'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: claimtx
  tx: '0x6d1d646c04a831805c234000383fa949977d756d4f4d1164919003e2533dec25'
  to: '0x1c380f68968c8ddb8f5af2604e8770d9f7334501'
  ok: true
  says: a claim to this contract succeeded in December 2022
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
- who: r-1c380f68, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Anomura claim signer key must be replaced before its account takes real code. Claims need a Merkle
    proof and a signature from a stored signer key; claiming is switched off at the block. If the signer''s account
    takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The admin, a plain account,
    can replace the key. Replace the signer with setSignerAddress before its account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Claims need a Merkle proof and a signature from a stored signer key; claiming is switched off at the block. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The admin, a plain account, can replace the key.

## Evidence

- [claim](https://etherscan.io/address/0x41e4b3f6a4e25a830db28479f10cda7bca6eedb5#code) recovers the signature with ECDSA and compares it with the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x41e4b3f6a4e25a830db28479f10cda7bca6eedb5#code) lets the admin role replace the signer.
- [A claim](https://etherscan.io/tx/0x6d1d646c04a831805c234000383fa949977d756d4f4d1164919003e2533dec25) passed this check in December 2022.

## Reviewer notes

### Mechanism

claim (AnomuraEquipment.sol, lines 135-163) requires a Merkle proof for msg.sender, claimLive, an unused nonce and no earlier claim, then recovers the EIP-712 signature with ECDSAUpgradeable.recover and requires it to equal _signerAddress (line 158). There is no ERC-1271 branch. _signerAddress (slot 305 in the proxy, located by scanning storage and matching the signer of real claims) is an account with no code, nonce 9. setSignerAddress (lines 292-297) replaces it and needs DEFAULT_ADMIN_ROLE; the only holder is an account with no code. claimLive is false at the block; toggleClaimStatus (admin) reopens it. The fallback delegatecalls to an action delegate (ERC-5050 receiver code).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: claim has none (lines 135-163).
- Ruled out: a direct path without the signature: airDropMysteryPart (admin only) mints without it, but a claimant has none, so a claimant is blocked.
- Ruled out: recoveries in the fallback's delegate (0x7621ad8e...): its bytecode has no ECDSA strings and no staticcall to the precompile; read by eye, not proven.
- Ruled out: who holds the signer key is not shown by any check; the action is addressed to the admin, who can replace it.
- Ruled out: paused: isPaused is false and does not guard claim; claimLive is false, so the path is dormant, not closed for good (admin reopens it).
- Ruled out: the one call in the last 90 days (0xb3bf1e0c...) used selector 0xcef6d209, not claim; no recovery by this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
