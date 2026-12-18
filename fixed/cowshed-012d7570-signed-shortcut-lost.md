---
id: cowshed-012d7570-signed-shortcut-lost
format: 2
title: COWShed user loses signed hooks if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the user moves its account to real code; the admin can still run hooks directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x012d75704175988473853e992d468ea13701d09a"
  name: "COWShed"
  project:
  label:
  code: verified
  code_url: https://eth.blockscout.com/address/0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09?tab=contract
  proxy_of: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  copies: 398
  family: "0x0dffac9c12c7213477b5b14f4004feb952ffcc74ae3cf14e00d3c2e753d02599"
  upgradeable: "yes"
  admin: "0x3a5610c9cd175cf437f7d2f964dcb0ac846219e9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Run the hooks directly with trustedExecuteHooks, make the user's new code answer ERC-1271, or pre-sign the
  hooks first.
evidence_level: source
checks:
- id: impl
  storage: "0x012d75704175988473853e992d468ea13701d09a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  says: the proxy runs the verified COWShed implementation
  for: [proxy_of, what]
- id: ver
  call: "0x012d75704175988473853e992d468ea13701d09a"
  fn: VERSION()(string)
  is: "2.1.0"
  says: the implementation reports version 2.1.0
  for: [notes]
- id: te
  call: "0x012d75704175988473853e992d468ea13701d09a"
  fn: trustedExecutor()(address)
  is: "0x0a654985c5856ab562237286f36d55c0ff637213"
  says: the proxy is initialized, with a trusted executor set
  for: [notes]
- id: admin-src
  source: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  file: src/COWShedStorage.sol
  line: 37
  has: "return IAdminView(address(this)).admin();"
  says: the admin is read from the proxy's own admin() view
  for: [admin]
- id: admin-call
  call: "0x012d75704175988473853e992d468ea13701d09a"
  fn: admin()(address)
  from: "0x012d75704175988473853e992d468ea13701d09a"
  is: "0x3a5610c9cd175cf437f7d2f964dcb0ac846219e9"
  says: the proxy answers admin() only to itself, with the admin 0x3a5610c9cd175cf437f7d2f964dcb0ac846219e9
  for: [admin, what]
- id: admin-code
  code: "0x3a5610c9cd175cf437f7d2f964dcb0ac846219e9"
  is: empty
  says: the admin is a plain address
  for: [what, justification]
- id: admin-nonce
  nonce: "0x3a5610c9cd175cf437f7d2f964dcb0ac846219e9"
  is: 17
  says: the admin has nonce 17
  for: [notes]
- id: upgrade-fn
  source: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  file: src/COWShed.sol
  line: 132
  has: "function updateImplementation(address newImplementation) external onlyAdmin {"
  says: the admin can upgrade the proxy
  for: [upgradeable]
- id: exec-src
  source: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  file: src/COWShed.sol
  line: 55
  has: "function executeHooks(Call[] calldata calls, bytes32 nonce, uint256 deadline, bytes calldata signature) external {"
  says: executeHooks runs calls only with a signature over them
  for: [what]
- id: auth-src
  source: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  file: src/COWShed.sol
  line: 58
  has: "LibAuthenticatedHooks.authenticateHooks(calls, nonce, deadline, admin, signature, domainSeparator());"
  says: executeHooks authenticates the signature against the proxy's admin
  for: [what, evidence-1]
- id: code-first
  source: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  file: src/LibAuthenticatedHooks.sol
  line: 43
  has: "if (user.code.length > 0) {"
  says: a user with code is checked through ERC-1271, before any ECDSA recovery
  for: [what, evidence-1]
- id: ecdsa-fallback
  source: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  file: src/LibAuthenticatedHooks.sol
  lines: [48, 51]
  has: "address recovered = ECDSA.recover(toSign, v, r, s); return user == recovered;"
  says: ECDSA only runs for a user with no code
  for: [what, evidence-1]
- id: trusted-src
  source: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  file: src/COWShed.sol
  line: 117
  has: "function trustedExecuteHooks(Call[] calldata calls) external onlyTrustedRole {"
  says: the admin can run the same calls directly, with no signature
  for: [evidence-2, action, justification]
- id: trusted-role
  source: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  file: src/COWShed.sol
  line: 31
  has: "if (msg.sender != _admin() && msg.sender != _state().trustedExecutor) {"
  says: trustedExecuteHooks accepts the admin or the trusted executor
  for: [evidence-2, what]
- id: trusted-admin
  call: "0x012d75704175988473853e992d468ea13701d09a"
  data: "0xc764c6150000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003a5610c9cd175cf437f7d2f964dcb0ac846219e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3a5610c9cd175cf437f7d2f964dcb0ac846219e9"
  is: "0x"
  says: the admin can call trustedExecuteHooks directly with no signature
  for: [evidence-2, justification, action]
- id: trusted-other
  call: "0x012d75704175988473853e992d468ea13701d09a"
  data: "0xc764c6150000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003a5610c9cd175cf437f7d2f964dcb0ac846219e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x608e3928"
  says: another address cannot
  for: [notes]
- id: presign-src
  source: "0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09"
  file: src/COWShed.sol
  line: 92
  has: "function preSignHooks(Call[] calldata calls, bytes32 nonce, uint256 deadline, bool signed) external onlyAdmin {"
  says: the admin can also pre-sign a set of hooks, which then run with no signature
  for: [action]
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
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authenticateHooks asks ERC-1271 for code and ECDSA otherwise (LibAuthenticatedHooks 43-51); trustedExecuteHooks runs the admin's calls directly; checks ok."
  claims: "2a9375659c9985aabe7fe31da5d847dc47d0858ed80dfe4b6e8abcecb7113cd2"
related: []
---

## What happens

This COWShed proxy runs a user's hooks through executeHooks only with a signature: by ERC-1271 if the user has
code, else by ECDSA. If the user's account takes real code answering no ERC-1271, signed hooks stop; the admin can
still run the same calls directly, with no signature.

## Evidence

- [authenticateHooks](https://eth.blockscout.com/address/0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09?tab=contract) checks a user with code through ERC-1271 first, and ECDSA only for a user with none.
- [trustedExecuteHooks](https://eth.blockscout.com/address/0xf0d586ab0017fdfe2acf4ab008b3ddb2cf50bb09?tab=contract) lets the proxy's admin run the same calls directly, with no signature at all.

## Reviewer notes

### Mechanism

The address is a COWShed proxy (version 2.1.0, initialized) whose EIP-1967 slot points to the verified implementation
`0xf0d586ab`. Its admin, read from its own admin() view (COWShedStorage.sol line 37), is `0x3a5610c9`, a plain
address with nonce 17. executeHooks (COWShed.sol line 55) authenticates the given signature against that admin
through LibAuthenticatedHooks.authenticateHooks (line 58): a user with code is asked through ERC-1271 first
(LibAuthenticatedHooks.sol line 43), and ECDSA.recover runs only for a user with none (lines 48-51). Under EIP-8151
the admin's account, once it has real code, recovers nothing, so its signed hooks need that code to answer ERC-1271.
The same admin can instead call trustedExecuteHooks directly (COWShed.sol line 117), open to the admin or the proxy's
trusted executor (line 31), which runs arbitrary calls with no signature at all; it can also pre-sign a set of hooks
(preSignHooks, line 92) that then run through executePreSignedHooks with no signature.

### Checks

- Header facts at block 26,590,000; 398 proxies of the post-snapshot proxy rows (#524) run this implementation,
  none holding priced value; this is the family's first row, an initialized proxy.
- The admin can upgrade the implementation (updateImplementation, onlyAdmin), so the proxy itself can always be
  changed by the admin.
- Ruled out: a fixed gas: ECDSA.recover and the ERC-1271 staticcall both get the remaining gas.
- Ruled out: a signature someone else relies on later: a hook's signature is checked in the call that runs it,
  unless it was pre-signed by the admin beforehand, which needs no signature at all.
- Ruled out: a locked account: the admin's direct trustedExecuteHooks call succeeds at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #553, family F8 of the post-snapshot proxy rows).
