---
id: trustlinqadminguard-f9b0115f-fixed-signer
format: 2
title: Vault factory guard's approvals stop if its fixed approver key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; it is fixed in the code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf9b0115fb730a1267d025fe6530faa314822ae9c"
  name: "TrustLinqAdminGuard"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf9b0115fb730a1267d025fe6530faa314822ae9c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the approver key takes real code, deploy a guard with a fresh approver and have the factory switch its admin.
evidence_level: source
checks:
- id: recover
  source: "0xf9b0115fb730a1267d025fe6530faa314822ae9c"
  file: "contracts/TrustLinqAdminGuard.sol"
  line: 416
  has: "if (recoverError != ECDSA.RecoverError.NoError || signer != i_approver) {"
  says: an approval recovers with ECDSA and requires the approver
  for: [what, evidence-1, notes]
- id: signed-other-key
  call: "0xf9b0115fb730a1267d025fe6530faa314822ae9c"
  data: "0x82d1e5d301010101010101010101010101010101010101010101010101010101010101010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000006b18cd9000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041dfc0538a86d971aaab9f73275dd0af40d966afffb6b901cf7c10dcb1f87314d778b15891869b94bff70b04e849f62817e05106d112da10147ff06bc0b8fe28451b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0e5356e5d6005ded5301d56453169a975292e8ab"
  reverts_with: "0xd76170d0"
  says: the operator's createVault with another key's approval is refused (InvalidSignature)
  for: [what, evidence-1]
- id: signer
  call: "0xf9b0115fb730a1267d025fe6530faa314822ae9c"
  fn: "i_approver()(address)"
  is: "0x5500c1690385dcc2af354c7e2e3bf707f5873f64"
  says: the signer is 0x5500...3f64
  for: [evidence-2]
- id: signer-code
  code: "0x5500c1690385dcc2af354c7e2e3bf707f5873f64"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: no-1271
  bytecode: "0xf9b0115fb730a1267d025fe6530faa314822ae9c"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: immutable
  source: "0xf9b0115fb730a1267d025fe6530faa314822ae9c"
  file: "contracts/TrustLinqAdminGuard.sol"
  line: 69
  has: "address public immutable i_approver; // Key 2."
  says: the approver is an immutable
  for: [what, justification, evidence-2, notes]
- id: factory-admin
  call: "0xe71977579928f2dda98132b60a27aa3d14e57f1f"
  fn: "getAdmin()(address)"
  is: "0xf9b0115fb730a1267d025fe6530faa314822ae9c"
  says: the guard is its factory's admin
  for: [what, evidence-2, notes]
- id: admin-change
  selector: "0xe71977579928f2dda98132b60a27aa3d14e57f1f"
  fn: "createChangeAdminProposal(address)"
  says: the factory can change its admin by proposal
  for: [action, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createVault and approveAdd require tryRecover == immutable i_approver (416); the guard is the factory's admin, which the factory can change by proposal."
  claims: "b9e3440f06f68a09b8f660ca9354c615f136e069d25f0dfe8f09fdd3e81994e4"
related: []
---

## What happens

This guard, the admin of a vault factory, creates vaults and approves whitelist additions only with a signature from
its approver key, recovered with ECDSA. The key is fixed in the code, so if its account takes real code, both stop
until the factory's super admins install another admin.

## Evidence

- [_checkApproval](https://etherscan.io/address/0xf9b0115fb730a1267d025fe6530faa314822ae9c#code) recovers the approval with ECDSA and requires the approver.
- [The guard](https://etherscan.io/address/0xf9b0115fb730a1267d025fe6530faa314822ae9c#readContract) names its approver, a plain key fixed in the code, and
  is the factory's admin.

## Reviewer notes

### Mechanism

createVault and approveAdd (operator only) call _checkApproval (lines 411-419), which requires ECDSA.tryRecover to
return the immutable i_approver. The guard is the factory's admin (getAdmin); the factory has super admins and an
admin-change proposal. Under EIP-8151 an approver whose account has real code is not recovered, so new vaults and
whitelist additions stop.

### Checks

- Header facts at block 26,590,000; row 213 of the post-snapshot rows (#465, task #534), family `0xbaba77ac`.
- The approver key has nonce 0; the operator key has nonce 191.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #534).
