---
id: contract-3d825c92-rotate-signer-before-migrating
format: 2
title: Vault deposit helper admins must hand over their role before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the admin key moves to real code; the admin can first add a new admin.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d825c920cf56578b7a229b7bfc4468babba0f85'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d825c920cf56578b7a229b7bfc4468babba0f85#code
  proxy_of: '0x7d40379f5871b3737abbc82f39a0ae77af6a4393'
  copies: 2
  family: 011ffe8aefd00f0ea1a79b79b4a4a069
value:
  usd: 45
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin with addWhitelistAdmin before moving the admin's account to real code.
evidence_level: bytecode
checks:
- id: deny
  call: '0x3d825c920cf56578b7a229b7bfc4468babba0f85'
  fn: vaultDeposit(address,address,uint256,uint256,bytes)
  args:
  - '0x2f08119C6f07c006695E079AAFc638b8789FAf18'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '1'
  - '777'
  - '0x5b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d1b'
  reverts_with: signer is not an admin
  says: a vault deposit signed by a key without the admin role reverts
  for:
  - evidence-1
  - justification
  - what
- id: deny2
  call: '0x3d825c920cf56578b7a229b7bfc4468babba0f85'
  fn: vaultWithdraw(address,uint256,address,uint256,bytes)
  args:
  - '0x2f08119C6f07c006695E079AAFc638b8789FAf18'
  - '1'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '778'
  - '0x5b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d1b'
  reverts_with: signer is not an admin
  says: a vault withdrawal signed by a key without the admin role reverts
  for:
  - what
- id: deny3
  call: '0x3d825c920cf56578b7a229b7bfc4468babba0f85'
  fn: addSignedWhitelisted(address,bytes)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '0x5b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d1b'
  reverts_with: signer is not an admin
  says: a signed whitelist addition by a non-admin reverts
  for:
  - what
- id: msg
  bytecode: '0x7d40379f5871b3737abbc82f39a0ae77af6a4393'
  has: 7369676e6572206973206e6f7420616e2061646d696e
  says: the code holds the revert text 'signer is not an admin'
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x7d40379f5871b3737abbc82f39a0ae77af6a4393'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: admin
  call: '0x3d825c920cf56578b7a229b7bfc4468babba0f85'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x92443e3abe17bda272f8aee46221f55c1dcfcda3'
  is: 'true'
  says: 0x92443e3a…cda3 holds the admin role at the block
  for:
  - action
  - justification
- id: admincode
  code: '0x92443e3abe17bda272f8aee46221f55c1dcfcda3'
  is: empty
  says: the admin account has no code
  for:
  - action
- id: addadmin
  selector: '0x7d40379f5871b3737abbc82f39a0ae77af6a4393'
  fn: addWhitelistAdmin(address)
  says: the code has addWhitelistAdmin, by which an admin adds another admin
  for:
  - action
  - justification
- id: addok
  call: '0x3d825c920cf56578b7a229b7bfc4468babba0f85'
  from: '0x92443e3abe17bda272f8aee46221f55c1dcfcda3'
  is: 0x
  says: the admin can add another admin by a direct call
  data: '0x7362d9c8000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - action
  - justification
- id: addno
  call: '0x3d825c920cf56578b7a229b7bfc4468babba0f85'
  fn: addWhitelistAdmin(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x2268993340d46Dd38004Dc1177E2F7902096c982'
  reverts_with: 'WhitelistAdminRole: caller does not have the WhitelistAdmin role'
  says: an account without the admin role cannot add one
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d825c92-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The address is a minimal clone of 0x7d40379f\u20264393. vaultDeposit, vaultWithdraw, addSignedWhitelisted
    and addSignedWhitelistAdmin hash their arguments as an Ethereum signed message, recover the signer with ecrecover
    (a staticcall forwarding all gas) and require isWhitelistAdmin(signer), else revert ''signer is not an admin''.
    0x92443e3a\u2026cda3 holds the admin role at the block and has no code. addWhitelistAdmin (admin-only, direct
    call) adds another admin; renounceWhitelistAdmin drops one. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode
    evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims are backed by passing checks: non-admin signatures revert, no ERC-1271, admin is a live EOA, and addWhitelistAdmin is callable directly. INFORMATIONAL PQ-17 matches the rules, and the 7702 sentence follows the rules text."
  claims: "813995d5ba1bed38d185a3486751bb58c6a3b95edf1f1aba6bd0dc44d5ddbb0f"
related: []
---

## What happens

This unverified contract runs vault deposits, withdrawals and whitelist additions only with a signature that recovers to an address holding its admin role. An admin whose account takes real code can no longer sign these; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x7d40379f5871b3737abbc82f39a0ae77af6a4393#code) rejects a signature from a non-admin with 'signer is not an admin'.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x7d40379f…4393. vaultDeposit, vaultWithdraw, addSignedWhitelisted and addSignedWhitelistAdmin hash their arguments as an Ethereum signed message, recover the signer with ecrecover (a staticcall forwarding all gas) and require isWhitelistAdmin(signer), else revert 'signer is not an admin'. 0x92443e3a…cda3 holds the admin role at the block and has no code. addWhitelistAdmin (admin-only, direct call) adds another admin; renounceWhitelistAdmin drops one.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the code.
- Ruled out: A gas amount fixed in the code: the recovery staticcall takes GAS (forwards all).
- Ruled out: Value: holds about 45 USDT; whose it is is not shown.

### Questions

- Are there admins other than 0x92443e3abe17bda272f8aee46221f55c1dcfcda3? Only the role events can list them.
- Whose are the 45.5 USDT this address holds?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
