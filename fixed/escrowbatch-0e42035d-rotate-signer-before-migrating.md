---
id: escrowbatch-0e42035d-rotate-signer-before-migrating
format: 2
title: Minter signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a role holder's account takes real code; an admin can then grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e42035d8778b89c87aa289a13e53470fa58e33d'
  name: EscrowBatch
  code: verified
  code_url: https://etherscan.io/address/0x0e42035d8778b89c87aa289a13e53470fa58e33d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the admin grant the minter role to a new key and revoke the old one before the holder's account takes
  real code.
evidence_level: source
checks:
- id: name
  source: '0x0e42035d8778b89c87aa289a13e53470fa58e33d'
  file: contracts/escrow/escrow_batch.sol
  line: 11
  has: contract EscrowBatch is AccessControl {
  says: the contract is named EscrowBatch
  for:
  - name
- id: ecdsa
  source: '0x0e42035d8778b89c87aa289a13e53470fa58e33d'
  file: contracts/escrow/escrow_batch.sol
  lines:
  - 64
  - 71
  has: require(hasRole(MINTER_ROLE, recovered), "Invalid signature");
  says: the recovered address must hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: body
  source: '0x0e42035d8778b89c87aa289a13e53470fa58e33d'
  file: contracts/escrow/escrow_batch.sol
  lines:
  - 51
  - 80
  has: function claimBatch(
  says: the whole claimBatch body is lines 51 to 80
  for:
  - what
- id: grant
  source: '0x0e42035d8778b89c87aa289a13e53470fa58e33d'
  file: contracts/escrow/escrow_batch.sol
  lines:
  - 27
  - 32
  has: grantRole(MINTER_ROLE, _minter);
  says: grantMinter grants the minter role
  for:
  - action
- id: revoke
  source: '0x0e42035d8778b89c87aa289a13e53470fa58e33d'
  file: contracts/escrow/escrow_batch.sol
  lines:
  - 34
  - 39
  has: revokeRole(MINTER_ROLE, _minter);
  says: revokeMinter revokes the minter role
  for:
  - action
- id: admin
  source: '0x0e42035d8778b89c87aa289a13e53470fa58e33d'
  file: contracts/escrow/escrow_batch.sol
  lines:
  - 27
  - 30
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: grantMinter is restricted to the default admin role
  for:
  - action
  - justification
- id: grantlog
  logs: '0x0e42035d8778b89c87aa289a13e53470fa58e33d'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 13646213
  to: 13646213
  has: 000000000000000000000000a9d418babdc35f492e714302fdb372f818347ca6
  says: one block holds a grant of the minter role to the holder read
  for:
  - what
- id: hasrole
  call: '0x0e42035d8778b89c87aa289a13e53470fa58e33d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xa9d418babdc35f492e714302fdb372f818347ca6'
  is: true
  says: that holder still has the minter role at the block
  for:
  - justification
  - what
- id: holdercode
  code: '0xa9d418babdc35f492e714302fdb372f818347ca6'
  is: empty
  says: the holder's account has no code
  for:
  - what
- id: holdernonce
  nonce: '0xa9d418babdc35f492e714302fdb372f818347ca6'
  is: 0
  says: the holder's account has sent no transaction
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
- who: r-0x0e42035d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-2: only one minter is shown; other holders are not ruled out, wording should stay ''the holder
    read'''
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until a role holder''s account takes real code; an admin can then
    grant the role to a new key.; the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: what-2: only one minter is shown; other holders are not ruled out, wording should stay ''the holder
    read''.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimBatch (escrow_batch.sol:64-71) recovers with ecrecover and requires hasRole(MINTER_ROLE); body shows no ERC-1271 branch; holder read via RoleGranted log, hasRole, empty code, nonce 0."
  claims: "caa9cf7e9d7cd3946bc193e670fc369caf19940a824da5a2a9e6f6c7a8628c07"
related: []
---

## What happens

claimBatch recovers a signature with ecrecover and requires the recovered address to hold the minter role. The role holder read at the block has no code and has sent no transaction. If that account takes real code, its signatures stop being accepted.

## Evidence

- [claimBatch](https://etherscan.io/address/0x0e42035d8778b89c87aa289a13e53470fa58e33d#code) requires the recovered address to hold the minter role.

## Reviewer notes

### Mechanism

ecdsa shows the recovery and the role requirement; body shows the whole function; grantlog and hasrole show the holder read; holdercode and holdernonce show its account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: body covers the whole function and has none.
- Ruled out: a direct twin: grant and revoke are the only role setters shown, both guarded as admin shows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
