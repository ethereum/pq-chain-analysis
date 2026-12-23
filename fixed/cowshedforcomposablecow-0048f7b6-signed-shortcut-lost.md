---
id: cowshedforcomposablecow-0048f7b6-signed-shortcut-lost
format: 2
title: CoW hooks proxy owner loses signed hooks if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that answers no ERC-1271; it can still run hooks directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0048f7b6aff606abe117d365e02e7f47487d755e"
  name: "COWShedForComposableCoW"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf0d400089d5b9faca64e3422ad6614546587cffb#code
  proxy_of: "0xf0d400089d5b9faca64e3422ad6614546587cffb"
  copies: 92
  family: "0x3e6be401fb9a27051205a571dca17b393cc7ac7253b000bd6a0254faab2e9fc0"
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Run hooks with trustedExecuteHooks directly, or make the owner's new code answer ERC-1271, once it takes real code.
evidence_level: source
checks:
- id: code-first
  source: "0xf0d400089d5b9faca64e3422ad6614546587cffb"
  file: src/LibAuthenticatedHooks.sol
  line: 43
  has: "if (user.code.length > 0) {"
  says: a signed hook batch asks an owner with code through ERC-1271
  for: [what, evidence-1]
- id: erc1271
  source: "0xf0d400089d5b9faca64e3422ad6614546587cffb"
  file: src/LibAuthenticatedHooks.sol
  line: 44
  has: "bool isAuthorized = IERC1271(user).isValidSignature(toSign, signature) == MAGIC_VALUE_1271;"
  says: with the full signature
  for: [what, evidence-1, action]
- id: ecdsa
  source: "0xf0d400089d5b9faca64e3422ad6614546587cffb"
  file: src/LibAuthenticatedHooks.sol
  lines: [50, 51]
  has: "address recovered = ECDSA.recover(toSign, v, r, s);"
  says: and recovers a code-less owner's signature with ECDSA
  for: [what, evidence-1]
- id: signed-hooks
  call: "0x0048f7b6aff606abe117d365e02e7f47487d755e"
  data: "0xffdacefc0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8baa579f"
  says: a hook batch signed by another key is refused (InvalidSignature)
  for: [evidence-1]
- id: direct-src
  source: "0xf0d400089d5b9faca64e3422ad6614546587cffb"
  file: src/COWShed.sol
  line: 117
  has: "function trustedExecuteHooks(Call[] calldata calls) external onlyTrustedRole {"
  says: hooks can also run on a direct call
  for: [what, evidence-2, justification]
- id: trusted-role
  source: "0xf0d400089d5b9faca64e3422ad6614546587cffb"
  file: src/COWShed.sol
  line: 31
  has: "if (msg.sender != _admin() && msg.sender != _state().trustedExecutor) {"
  says: from the owner or the trusted executor
  for: [evidence-2]
- id: admin
  call: "0x0048f7b6aff606abe117d365e02e7f47487d755e"
  fn: admin()(address)
  from: "0x0048f7b6aff606abe117d365e02e7f47487d755e"
  is: "0x47655c3b13dd14a54f8ae3cf17cfda12f7f91cd7"
  says: the proxy's owner (admin), which the proxy tells only itself
  for: [what, evidence-2]
- id: admin-code
  code: "0x47655c3b13dd14a54f8ae3cf17cfda12f7f91cd7"
  is: empty
  says: the owner is a plain address
  for: [justification]
- id: admin-direct
  call: "0x0048f7b6aff606abe117d365e02e7f47487d755e"
  data: "0xc764c61500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x47655c3b13dd14a54f8ae3cf17cfda12f7f91cd7"
  is: "0x"
  says: the owner can call trustedExecuteHooks directly
  for: [evidence-2, justification, action]
- id: other-direct
  call: "0x0048f7b6aff606abe117d365e02e7f47487d755e"
  data: "0xc764c61500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x608e3928"
  says: another address cannot (OnlyTrustedRole)
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: executeHooks checks the owner ERC-1271-first once it has code, trustedExecuteHooks takes the owner directly, and the owner has no code."
  claims: "39999f16cd44b497bc05947bcfa8619a62b74754640ab694c3e2876cd3636949"
- who: "skylenet:T-01a26047-4b23-77e1-8498-a99fa98a3df9, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check holds on the node: executeHooks checks ERC-1271 for an owner with code else ECDSA; trustedExecuteHooks accepts the plain-address owner directly and refuses another caller"
  claims: "3da5c0be1a7ea688b0a658c57e27fc7e7211e9e3deaf81b7238151f80bc05253"
related: []
---

## What happens

This proxy runs CoW Protocol hooks for its owner: a hook batch signed by the owner (ECDSA for a code-less owner,
ERC-1271 for one with code), or a direct call. If the owner's account takes real code that answers no ERC-1271,
signed batches stop; the owner can still run hooks directly.

## Evidence

- [executeHooks](https://etherscan.io/address/0xf0d400089d5b9faca64e3422ad6614546587cffb#code) checks the owner's signature: ERC-1271 if the owner has code,
  ECDSA if not; a batch signed by another key is refused.
- [trustedExecuteHooks](https://etherscan.io/address/0xf0d400089d5b9faca64e3422ad6614546587cffb#code) runs hooks on a direct call from the owner or the
  trusted executor.

## Reviewer notes

### Mechanism

The address is a COW Shed proxy (CoW Protocol's per-user hooks account) running COWShedForComposableCoW `0xf0d40008`.
executeHooks (COWShed, lines 55-63) authenticates a batch with LibAuthenticatedHooks.authenticateHooks: an owner with
code is asked through ERC-1271 (lines 43-45), a code-less owner is recovered with ECDSA (lines 50-51). The owner
(`admin()`, which the proxy answers only to itself) and the trusted executor (the factory) can run any batch through
trustedExecuteHooks (line 117), so the owner keeps the act by a direct call. Because the code is checked first, the
owner's migration (its account taking code), not EIP-8151's change to ecrecover, decides which path applies.

### Checks

- Header facts at block 26,590,000; 92 proxies created in blocks 26,438,000 to 26,588,999 run this implementation (the
  post-snapshot proxy rows of #524). None holds anything; this is the first.
- The owner `0x47655c3b` has no code and over 1,000 transactions.
- Ruled out: a locked balance: the owner's direct trustedExecuteHooks runs any call.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #554, family 12 of the post-snapshot proxy rows).
- 2026-12-10: code_url points at the implementation's Etherscan page, where its verified source is; Etherscan has no source for the proxy (task #1249).
