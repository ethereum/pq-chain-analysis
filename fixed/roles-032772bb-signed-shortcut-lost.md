---
id: roles-032772bb-signed-shortcut-lost
format: 2
title: Zodiac Roles relayed module calls lost once a module takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only the relayed shortcut; the module's own direct call still works if it still sends one.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x032772bb6a911cb76e06f98caf6b512a5b6be4a6"
  name: "Roles"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xf2964ce6161ce0e75964fe7927ce114cb0b283d5
  proxy_of: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  copies: 92
  family: "0x471d8b3b419f1eb955230c0326c8812176df49bf3c7b414a563fda5a3c6c10b6"
  upgradeable: "no"
  admin: "0xe8d5496117d8b946b6372f446caa92b7268e2366"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the module call directly, or relay in the contract-signature format once its account has real code.
evidence_level: source
checks:
- id: clone
  bytecode: "0x032772bb6a911cb76e06f98caf6b512a5b6be4a6"
  has: "73f2964ce6161ce0e75964fe7927ce114cb0b283d55af4"
  says: the account is a clone that delegates every call to the Roles implementation
  for: [proxy_of, name, what, upgradeable, notes]
- id: owner-call
  call: "0x032772bb6a911cb76e06f98caf6b512a5b6be4a6"
  fn: owner()(address)
  is: "0xe8d5496117d8b946b6372f446caa92b7268e2366"
  says: the clone is initialized, with an owner set
  for: [what, admin, notes]
- id: modules-list
  call: "0x032772bb6a911cb76e06f98caf6b512a5b6be4a6"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args: ["0x0000000000000000000000000000000000000001", "10"]
  is: [["0xdc330704f57607f0e018d1d6fb1657ab382aad78", "0x22cd537c39690f757b60cc1fc0747a17660a3fae"], "0x0000000000000000000000000000000000000001"]
  says: two modules are enabled on this clone, each a stored address that can call directly or sign on its own behalf
  for: [what, evidence-1, notes]
- id: moduleonly-src
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: contracts/PermissionChecker.sol
  line: 27
  has: ") internal moduleOnly returns (Consumption[] memory) {"
  says: every module call is gated by moduleOnly before checking role membership
  for: [what, notes]
- id: moduleonly-direct
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "@gnosis.pm/zodiac/contracts/core/Modifier.sol"
  line: 79
  has: "if (modules[msg.sender] == address(0)) {"
  says: a caller that is itself a registered module passes outright, with no signature required at all
  for: [what, evidence-2, action, justification, notes]
- id: moduleonly-fallback
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "@gnosis.pm/zodiac/contracts/core/Modifier.sol"
  lines: [78, 84]
  has: "modifier moduleOnly() {"
  says: a different caller may instead relay the call with a signature from a registered module; the recovered
    signer must be a registered module
  for: [what, evidence-1, justification, notes]
- id: ecrecover-src
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol"
  line: 64
  has: "return (hash, ecrecover(hash, v, r, s));"
  says: a relayed call's appended signature with a non-zero v recovers the signer by plain ecrecover
  for: [what, evidence-1, justification, notes]
- id: erc1271-src
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol"
  lines: [50, 59]
  has: "address signer = address(uint160(uint256(r)));"
  says: v set to zero instead names a signer directly and asks it through ERC-1271, with no ecrecover
  for: [what, action, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #527)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: moduleOnly passes a registered module calling directly (Modifier.sol 79) and only falls back to an appended ecrecover signature (SignatureChecker 64) for relays; v=0 asks ERC-1271."
  claims: "042a74899f0847b214a6747493ab49b1b1a0243801c5b92a5fc4576afc3a67be"
related: []
---

## What happens

A registered module acts here by calling directly, or by having someone relay its appended signature, recovered by
plain ecrecover. If the module takes real code that cannot answer in the contract format, only the relay is lost;
its own direct call still works.

## Evidence

- [moduleOnly](https://sourcify.dev/#/lookup/0xf2964ce6161ce0e75964fe7927ce114cb0b283d5) lets another caller relay a module's call with a plain-ECDSA signature, recovered by ecrecover.
- [moduleOnly](https://sourcify.dev/#/lookup/0xf2964ce6161ce0e75964fe7927ce114cb0b283d5) also passes outright for a module calling directly as msg.sender, with no signature at all.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of Zodiac's Roles mod `0xf2964ce6`, verified on Sourcify; it is initialized
(owner `0xe8d54961`) and has two enabled modules. Every call to execTransactionFromModule, execTransactionWithRole
and their ReturnData variants runs `_authorize` (PermissionChecker.sol line 27), decorated with the inherited
`moduleOnly` modifier. That modifier (Modifier.sol line 79) checks `modules[msg.sender]` first: a registered module
calling directly passes with no signature check of any kind. Only when the caller is not itself a registered module
does `moduleOnly` fall back to `moduleTxSignedBy()` on a signature appended to the call's calldata (lines 78-84),
requiring the recovered signer to be a registered module. The appended signature's format is chosen by whoever
relays it: a non-zero `v` is treated as plain ECDSA and recovered with `ecrecover` (SignatureChecker.sol line 64, no
code check, no fallback); `v` set to zero instead reads a signer address directly out of the signature and asks
that address through ERC-1271 (lines 50-59), with no ecrecover at all. Under EIP-8151, a module whose account takes
real code can no longer be recovered by the relayed ECDSA format; its own direct calls as msg.sender are untouched,
so the module (or its owner) keeps every act by sending transactions itself, or by relaying in the contract-format
signature once its new code answers ERC-1271.

### Checks

- Header facts at block 26,590,000; 92 clones of this family (post-snapshot rows, #527) run this implementation,
  none holding priced value. The family's first row, `0x001de576…`, has no module enabled at all, so no caller can
  ever be recognised as a module there, by either path; this card is filed on the next row that has modules
  enabled, `0x032772bb…`, with two.
- Ruled out: PQ-17 (a stored key a holder must rotate): the direct-call branch (moduleOnly, line 79) means the
  signed path is a shortcut beside a surviving direct call from the same party, which is PQ-19, not a notice about
  the signed path being the only route.
- Not addressed: whether either of this clone's two registered modules signs with a plain ECDSA key today, or
  whether it can still send transactions directly after taking real code; that needs their own on-chain history,
  out of scope for this family's parent card.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #530, family F10 of the post-snapshot rows).
- 2026-12-09: moved from rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost (PQ-19): moduleOnly's
  direct-call branch (Modifier.sol line 79) means a module keeps every act by calling directly; only the relayed
  shortcut is lost.
