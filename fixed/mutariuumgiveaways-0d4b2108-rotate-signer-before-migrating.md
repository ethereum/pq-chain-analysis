---
id: mutariuumgiveaways-0d4b2108-rotate-signer-before-migrating
format: 2
title: Claim signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: The signer is the recovered address; setRole carries a role guard, so a role-1 account can be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  name: MutariuumGiveaways
  code: verified
  code_url: https://etherscan.io/address/0x0d4b210864de12b3f561edbe858a1725d73ac3ac#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Revoke the signer's role 1 with setRole before that signer account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  file: contracts/MutariuumGiveaways.sol
  line: 8
  has: contract MutariuumGiveaways is Roles {
  says: the contract declaration
  for:
  - name
- id: claim-head
  source: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  file: contracts/MutariuumGiveaways.sol
  line: 15
  has: function claim(
  says: claim header
  for:
  - what
- id: verify-call
  source: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  file: contracts/MutariuumGiveaways.sol
  line: 22
  has: _verifySignature(nft, sender, tokenIds, blockNumber, signature);
  says: claim calls the verification
  for:
  - what
- id: recover
  source: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  file: contracts/MutariuumGiveaways.sol
  line: 62
  has: return ECDSA.recover(hash, signature);
  says: the signer comes from ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  file: contracts/MutariuumGiveaways.sol
  line: 50
  has: if (!_hasRole(signer, 1)) {
  says: the recovered address must hold role 1
  for:
  - evidence-1
  - justification
  - what
- id: window
  source: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  file: contracts/MutariuumGiveaways.sol
  line: 39
  has: if (block.number > blockNumber + 10) {
  says: the block-number line
  for:
  - what
- id: setrole
  source: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  file: contracts/Roles.sol
  line: 37
  has: function setRole(address user, uint8 role, bool status) external virtual {
  says: setRole header
  for:
  - action
  - justification
- id: guard
  source: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  file: contracts/Roles.sol
  line: 38
  has: _checkRole(msg.sender, 0);
  says: setRole checks the caller for role 0
  for:
  - action
  - justification
- id: bits
  source: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  file: libraries/Bits.sol
  line: 10
  has: r := and(shr(offset, p), 1)
  says: role n is bit n
  for:
  - what
- id: logs
  logs: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  topic: '0x3e4657b0da61ffd251af36cb52bd766075e299a246b4cb5f3a200bdbdea2c093'
  from: 17209725
  to: 17209725
  has: 0000000000000000000000008e678c8a276c93ed69592ebeb7f4a2628872442d
  says: a RoleUpdated log in block 17,209,725 names this account
  for:
  - evidence-2
  - what
- id: roles-holder
  call: '0x0d4b210864de12b3f561edbe858a1725d73ac3ac'
  fn: getRoles(address)(bytes32)
  args:
  - '0x8e678c8a276c93ed69592ebeb7f4a2628872442d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: getRoles reads 2 for that account
  for:
  - action
  - evidence-2
  - what
- id: code
  code: '0x8e678c8a276c93ed69592ebeb7f4a2628872442d'
  is: empty
  says: that account has no code
  for:
  - what
- id: nonce
  nonce: '0x8e678c8a276c93ed69592ebeb7f4a2628872442d'
  is: 0
  says: that account has sent no transaction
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
- who: r-0x0d4b2108, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is the recovered address; setRole carries a role guard, so a
    role-1 account can be replaced. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers via ECDSA.recover (MutariuumGiveaways.sol:62) and requires role 1 (:50); getRoles reads 2 for the log's account, no code, nonce 0; setRole guarded by role 0 (Roles.sol:38)"
  claims: "f0011fe4a0598d1036f5445160b3239c1ba87c551ef6349ce3158762462ef905"
related: []
---

## What happens

claim recovers a signer with ECDSA.recover and reverts unless that address holds role 1. A RoleUpdated log names an account for role 1; getRoles reads 2 for it, it has no code and has sent no transaction. claim reverts when block.number is above the passed blockNumber plus 10.

## Evidence

- [The role check](https://etherscan.io/address/0x0d4b210864de12b3f561edbe858a1725d73ac3ac#code) compares the recovered address with role 1.
- [The RoleUpdated log](https://etherscan.io/tx/0x704da89a5ba3a81406da58f78b5f779200675b6160aba6dd7f580a318be554c7#eventlog) names the account that getRoles reads 2 for.

## Reviewer notes

### Mechanism

Checks claim-head, verify-call, recover and cmp show claim reaching the recovery and the role-1 comparison. Checks setrole and guard show setRole and its role-0 guard line. Checks logs, roles-holder, bits, code and nonce read one named account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Check window shows the block-number line of the signed path; the passed blockNumber is a caller input.

### Questions

- Whether a given claim passes the blockNumber line is a caller input, not read here.
- Whether the NFT owner has approved this contract to transfer is not read here.
- The complete list of role-1 holders is not read here; one RoleUpdated log is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
