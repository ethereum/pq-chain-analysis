---
id: contract-db1ffac4-rotate-signer-before-migrating
format: 2
title: Signed redeem call is accepted from a role-holding signer
status: candidate
severity: INFORMATIONAL
justification: Redeem needs a minter-role signer whose account has no code now; grantRole changes who holds the
  role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  code: bytecode
  code_url: https://etherscan.io/address/0xdb1ffac4690229838477346fefd50179589dc2c4#code
  proxy_of: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  copies: 1
  upgradeable: 'no'
  admin: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new account and revoke it from the current holder before that holder moves its
  account to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  has: 363d3d373d3d3d363d73061fe7d8486d415e299b359c8d07c43fb0b60a465af43d82803e903d91602b57fd5bf3
  says: the runtime code is an EIP-1167 clone that embeds the implementation address
  for:
  - notes
- id: sel-redeem
  selector: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  fn: redeem(address,uint256,uint256,uint256,bytes)
  says: the implementation carries the selector of redeem(address,uint256,uint256,uint256,bytes)
  for:
  - what
- id: sel-grant
  selector: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  fn: grantRole(bytes32,address)
  says: the implementation carries the selector of grantRole(bytes32,address)
  for:
  - what
- id: sel-revoke
  selector: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  fn: revokeRole(bytes32,address)
  says: the implementation carries the selector of revokeRole(bytes32,address)
  for:
  - notes
- id: sel-minter
  selector: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  fn: MINTER_ROLE()
  says: the implementation carries the selector of MINTER_ROLE()
  for:
  - what
- id: minter-id
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  fn: MINTER_ROLE()(bytes32)
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: MINTER_ROLE() through the clone returns this role id
  for:
  - what
- id: paused
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  fn: paused()(bool)
  is: 'false'
  says: paused() through the clone reads false
  for:
  - notes
- id: grant-log
  logs: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 19321643
  to: 19321643
  has: ba6cf9a243609be5b506bde0c94ab6a3afebf8b7
  says: in block 19,321,643 the clone logged a RoleGranted event for this role naming the holder
  for:
  - what
- id: has-role
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  is: 'true'
  says: hasRole for this role id and the holder reads true at the block
  for:
  - what
- id: holder-code
  code: '0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  is: empty
  says: the holder has no code at the block
  for:
  - justification
  - what
- id: holder-nonce
  nonce: '0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  is: 0
  says: the holder has sent no transaction
  for:
  - what
- id: diff-refused
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  data: '0xe1d733390000000000000000000000008d980b3f2f25e84bde1d1f3446c0292642efed130000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041431b058fd5f95ded99c6a80b7be7442d5953ced554940aac98f8638c0df08b6948a8deedf655b5ed8c0669a7cb5a5901af386c8a69e2938a1f06a35185c3a77a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  reverts_with: 'RMX: Invalid signature'
  says: a redeem call carrying a throwaway key's signature reverts with this message
  for:
  - evidence-1
  - justification
  - what
- id: diff-accepted
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  data: '0xe1d733390000000000000000000000008d980b3f2f25e84bde1d1f3446c0292642efed130000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041431b058fd5f95ded99c6a80b7be7442d5953ced554940aac98f8638c0df08b6948a8deedf655b5ed8c0669a7cb5a5901af386c8a69e2938a1f06a35185c3a77a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  override:
    '0xdb1ffac4690229838477346fefd50179589dc2c4':
      stateDiff:
        '0x600a2bb9316bc5ed7ea7ed0acdeaa4b85b46906e87b4f5dd50a62c68fb9b0ca5': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the same call returns when the throwaway key's address holds the role (one storage entry set)
  for:
  - evidence-1
  - justification
  - what
- id: diff-changed-arg
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  data: '0xe1d733390000000000000000000000008d980b3f2f25e84bde1d1f3446c0292642efed130000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041431b058fd5f95ded99c6a80b7be7442d5953ced554940aac98f8638c0df08b6948a8deedf655b5ed8c0669a7cb5a5901af386c8a69e2938a1f06a35185c3a77a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  override:
    '0xdb1ffac4690229838477346fefd50179589dc2c4':
      stateDiff:
        '0x600a2bb9316bc5ed7ea7ed0acdeaa4b85b46906e87b4f5dd50a62c68fb9b0ca5': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'RMX: Invalid signature'
  says: with the same override, the same signature and one changed argument reverts with that message
  for:
  - what
- id: grant-admin
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000003333333333333333333333333333333333333333'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  is: 0x
  says: grantRole for the role id called from the admin-role holder returns
  for:
  - action
  - justification
  - what
- id: grant-other
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000003333333333333333333333333333333333333333'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'AccessControl: account 0x1111111111111111111111111111111111111111 is missing role'
  says: the same call from another account reverts with a missing-role message
  for:
  - action
  - justification
  - what
- id: revoke-admin
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  data: '0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000ba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  is: 0x
  says: revokeRole for the role id and the holder called from the admin-role holder returns
  for:
  - action
- id: revoke-other
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  data: '0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000ba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'AccessControl: account 0x1111111111111111111111111111111111111111 is missing role'
  says: the same call from another account reverts with a missing-role message
  for:
  - action
- id: admin-has
  call: '0xdb1ffac4690229838477346fefd50179589dc2c4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  is: 'true'
  says: the account used as caller holds the zero role id (the default admin role id) at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xdb1ffac4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Redeem needs a minter-role signer whose account has no code now; grantRole
    changes who holds the role. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence of What happens, Evidence, justification and action is backed by a passing check (diff-refused/diff-accepted/diff-changed-arg, has-role, holder-code, holder-nonce, grant/revoke admin and other, admin-has). The card is a candidate with its open question stated (callers allowed to redeem not read; paused() reads false). Empty whose with usd 0 is correct."
  claims: "fee9c90e788aa1b7ce321558d19f3d43e11d67bb443452dd5e94d667c00b7118"
related: []
---

## What happens

A redeem call signed by a throwaway key reverts with RMX: Invalid signature, and returns once that key holds the minter role. An account holding the minter role has no code and has sent no transaction. grantRole returns from the admin-role holder and reverts from another caller.

## Evidence

- [Clone page](https://etherscan.io/address/0xdb1ffac4690229838477346fefd50179589dc2c4#code): a redeem call signed by a key that holds the minter role returns; without the role it reverts.

## Reviewer notes

### Mechanism

clone shows the code is a clone of the implementation. diff-refused and diff-accepted show the redeem call flips from refusing to returning when one role entry for the signing key is set; diff-changed-arg shows the signature is tied to the arguments. grant-log, has-role, holder-code and holder-nonce read one holder of the role. grant-admin, grant-other, revoke-admin and revoke-other read who can change role holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No source is verified for the implementation, so the card rests on bytecode and differential calls (diff-refused, diff-accepted, diff-changed-arg).

### Questions

- The implementation is unverified: which callers may be the redeemer of a redeem call is not read; the differential calls use the admin-role holder as caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
