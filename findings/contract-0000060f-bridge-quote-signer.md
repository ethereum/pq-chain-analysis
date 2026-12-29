---
id: contract-0000060f-bridge-quote-signer
format: 2
title: Bridge quotes rest on one stored QUOTE_SIGNER key the admin can replace
status: confirmed
severity: MEDIUM
justification: "A forged quote signer feeds arbitrary bridge parameters; no setting replaces the ECDSA check, an upgrade does."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0000060f57812b90781cfde286e09cbddec11000"
  name: "SmartBridgeRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x410a6bb0b070781cbb249031afce7cc1f92ec650#code
  proxy_of: "0x410a6bb0b070781cbb249031afce7cc1f92ec650"
  copies: 1
  family: "0x0b81d23fddd6f4d3638c1d409bd4dea87592e02743407a1e65291663535cd273"
  upgradeable: "yes"
  admin: "0x000081ae0ed43d39b2dc585f77c07ad0a87adba0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the router to check a post-quantum signature on each quote; granting the role only names another ECDSA key."
evidence_level: source
checks:
- id: quote-src
  source: "0x410a6bb0b070781cbb249031afce7cc1f92ec650"
  file: src/SmartBridgeRouter.sol
  lines: [300, 307]
  has: "if (err != ECDSA.RecoverError.NoError || !hasRole(QUOTE_SIGNER_ROLE, signer)) {"
  says: the signed bridge quote must recover to a holder of the stored QUOTE_SIGNER_ROLE
  for: [what, evidence-1, justification, action]
- id: fix-impl
  storage: "0x0000060f57812b90781cfde286e09cbddec11000"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000410a6bb0b070781cbb249031afce7cc1f92ec650"
  says: "the address is a proxy that runs the router code at 0x410a6bb0"
  for: [action, notes]
- id: fix-upgrader
  call: "0x0000060f57812b90781cfde286e09cbddec11000"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3", "0x000081ae0ed43d39b2dc585f77c07ad0a87adba0"]
  is: true
  says: "the admin holds the upgrader role"
  for: [action, justification, notes]
- id: fix-upgrade
  call: "0x0000060f57812b90781cfde286e09cbddec11000"
  data: "0x4f1ef2860000000000000000000000000000000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000081ae0ed43d39b2dc585f77c07ad0a87adba0"
  override: {"0x0000000000000000000000000000000000000abc": {"code": "0x7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc5f5260205ff3"}}
  is: "0x"
  says: "called by the admin, an upgrade passes; a stub that answers proxiableUUID stands in for the new code"
  for: [action, justification, notes]
- id: fix-upgrade-other
  call: "0x0000060f57812b90781cfde286e09cbddec11000"
  data: "0x4f1ef2860000000000000000000000000000000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x0000000000000000000000000000000000000abc": {"code": "0x7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc5f5260205ff3"}}
  reverts_with: "0xe2517d3f"
  says: "the same upgrade from another account is refused"
  for: [notes]
- id: fix-gate
  source: "0x410a6bb0b070781cbb249031afce7cc1f92ec650"
  file: src/SmartBridgeRouter.sol
  line: 606
  has: "function _authorizeUpgrade(address) internal override onlyRole(UPGRADER_ROLE) {}"
  says: "only a holder of the upgrader role can upgrade the router"
  for: [action, justification, notes]
- id: fix-admin-key
  code: "0x000081ae0ed43d39b2dc585f77c07ad0a87adba0"
  is: empty
  says: "the admin is an account without code, held by a key"
  for: [action, justification, notes]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-4
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: _useQuote requires the quote's recovered signer to hold QUOTE_SIGNER_ROLE (source ok at the block); the role is admin-granted and replaceable"
  claims: "0e25f2d33006aa8fbaef39bbe7e3497685a771be029eb7610d394cf4fb542eaf"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: _useQuote requires the quote's recovered signer to hold QUOTE_SIGNER_ROLE (source ok at the block); the role is admin-granted and replaceable"
  claims: "0e038d72ec15884a3742ac02d1792482cbe2c7c2796fb21c3bcd5185366d4f90"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fix is a UUPS upgrade by the admin, a codeless account holding the upgrader role (fix-upgrader, fix-gate, fix-admin-key); the stub run passes for it and is refused for others. MEDIUM fits."
  claims: "22ce594836669b22ef675251fca2350c49c8e50f669f1b35ffca796210ab8d90"
related: []
---

## What happens

This SmartBridgeRouter instance gates its bridged transfers behind signed quotes: the quote's signer must hold the stored QUOTE_SIGNER_ROLE. A forger of that key feeds arbitrary quote parameters; a new role holder would be an ECDSA key too, so only an upgrade by the admin changes the check.

## Evidence

- [_useQuote](https://etherscan.io/address/0x410a6bb0b070781cbb249031afce7cc1f92ec650#code) recovers the quote and requires QUOTE_SIGNER_ROLE.

## Reviewer notes

### Mechanism

The address is a minimal-proxy-style account of SmartBridgeRouter 0x410a6bb0b070781cbb249031afce7cc1f92ec650 (verified source). _useQuote (src/SmartBridgeRouter.sol lines 300-307) recovers the quote's EIP-712 signature with ECDSA.tryRecover and requires hasRole(QUOTE_SIGNER_ROLE, signer); the marked quote then authorises the bridge parameters. The role is admin-granted (an OpenZeppelin AccessControl default admin), so the key is replaceable by a call. A forger of the quote signer controls the parameters signed quotes carry; the holder must also rotate before migrating, since its account taking code stops the recovery.

### Checks

- Header facts: this address alone, at block 26,590,000.
- Rating: MEDIUM (exposure rubric, step 3). The quote is recovered with ECDSA, so a role holder can only be an ECDSA key, and the fix is an upgrade by the admin, one plain account.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-28: LOW to MEDIUM (step 3; the owner's census session on #6124): no setting replaces the ECDSA check. The fix is an upgrade, simulated from the admin.
- 2026-12-28: step 7: the upgrade gate and the admin key are checked (#6194).
