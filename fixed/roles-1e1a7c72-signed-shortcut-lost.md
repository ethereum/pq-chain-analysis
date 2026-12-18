---
id: roles-1e1a7c72-signed-shortcut-lost
format: 2
title: Roles modifier's module loses signed calls if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a module's account takes real code; that account can still call the modifier directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1e1a7c727ef9bac71f533000aa996e14e5d599b0"
  name: "Roles"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e1a7c727ef9bac71f533000aa996e14e5d599b0#code
  proxy_of: "0x9646fdad06d3e24444381f44362a3b0eb343d337"
  copies: 10
  family: "0x87911cbc6aa0496e6bcb07dab2462b9c76daea130dede6dcc57d0adf307fa7ec"
  upgradeable:
  admin: "0xd9d9e5a5336d16477b73784c9754c76927dfa386"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call the modifier directly from the module, or sign with an ERC-1271 contract signature, once the module takes real code.
evidence_level: source
checks:
- id: module-gate
  source: "0x9646fdad06d3e24444381f44362a3b0eb343d337"
  file: "@gnosis.pm/zodiac/contracts/core/Modifier.sol"
  lines: [79, 80]
  has: "(bytes32 hash, address signer) = moduleTxSignedBy();"
  says: a caller that is not a module may instead append a module's signature
  for: [what, evidence-1]
- id: ecdsa
  source: "0x9646fdad06d3e24444381f44362a3b0eb343d337"
  file: "@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol"
  line: 64
  has: "return (hash, ecrecover(hash, v, r, s));"
  says: an appended signature is recovered with ecrecover
  for: [what, evidence-1]
- id: erc1271
  source: "0x9646fdad06d3e24444381f44362a3b0eb343d337"
  file: "@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol"
  line: 59
  has: "_isValidContractSignature(signer, hash, data[start:end])"
  says: or, with v = 0, checked through the signer's ERC-1271
  for: [action]
- id: role-member
  source: "0x9646fdad06d3e24444381f44362a3b0eb343d337"
  file: contracts/PermissionChecker.sol
  line: 35
  has: "if (!role.members[sentOrSignedByModule()]) {"
  says: the same role check applies to a module that calls and to one that signs
  for: [what, justification]
- id: modules
  call: "0x1e1a7c727ef9bac71f533000aa996e14e5d599b0"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args: ["0x0000000000000000000000000000000000000001", "10"]
  is: [["0xeb208a38bc8f7a0e9aab29e91284254dc7073964"], "0x0000000000000000000000000000000000000001"]
  says: the modifier has one enabled module, 0xeb20...3964
  for: [what, evidence-2]
- id: module-code
  code: "0xeb208a38bc8f7a0e9aab29e91284254dc7073964"
  is: delegation
  says: the module is a key-held account with an EIP-7702 delegation, which still signs with ECDSA
  for: [what, justification]
- id: module-direct
  call: "0x1e1a7c727ef9bac71f533000aa996e14e5d599b0"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xeb208a38bc8f7a0e9aab29e91284254dc7073964"
  reverts_with: "0xfd8e9f28"
  says: a direct call from the module passes the module check and reaches the role check (NoMembership without a default role)
  for: [evidence-2, justification]
- id: other-direct
  call: "0x1e1a7c727ef9bac71f533000aa996e14e5d599b0"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000dead"
  says: a caller that is not a module is refused (NotAuthorized)
  for: [evidence-1]
- id: signed-other
  call: "0x1e1a7c727ef9bac71f533000aa996e14e5d599b0"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000079be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x4a0bfec1000000000000000000000000000000000000000000000000000000000000dead"
  says: so is one carrying a signature that recovers no module
  for: [evidence-1]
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
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: _authorize carries moduleOnly and accepts the module's direct call; the one module has no code and still calls directly."
  claims: "d1adb923f64720c7fe8e5ac21b155404f9d345ed7a1f166c54c529ea4dbd3ac7"
related: []
---

## What happens

This Zodiac Roles modifier runs its Safe's permitted calls for role members that are enabled modules, sent
directly or signed with ECDSA. If the module's account takes real code, its ECDSA signatures stop counting; it can
still call the modifier directly under the same roles.

## Evidence

- [The module check](https://etherscan.io/address/0x9646fdad06d3e24444381f44362a3b0eb343d337#code) accepts a module calling directly or a module's signature
  appended to the call, recovered with ecrecover (or ERC-1271 when v is 0).
- [The modifier](https://etherscan.io/address/0x1e1a7c727ef9bac71f533000aa996e14e5d599b0#readContract) has one module; its direct call passes the module
  check and is judged by role, exactly as a signed one; anyone else is refused.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of Zodiac's Roles `0x9646fdad`. Its execution functions call _authorize
(PermissionChecker.sol, lines 21-40), which carries moduleOnly (Modifier.sol, lines 78-97) and checks the role of
sentOrSignedByModule() (line 35): a module calling directly, or a module's signature appended to the call, recovered
with ecrecover or checked through ERC-1271 when v is 0. Under EIP-8151 a module with real code is not recovered, so
only its ECDSA signatures stop; direct calls keep the same role checks.

### Checks

- Header facts at block 26,590,000; 10 Roles modifiers created in blocks 26,438,000 to 26,588,999 run this code (the post-snapshot rows of
  #465), none holding anything; this is the first.
- The module has an EIP-7702 delegation and nonce 1. The modifier's owner and avatar is a Safe.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #531, family 26 of the post-snapshot rows).
