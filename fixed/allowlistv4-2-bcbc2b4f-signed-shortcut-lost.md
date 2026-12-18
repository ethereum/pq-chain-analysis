---
id: allowlistv4-2-bcbc2b4f-signed-shortcut-lost
format: 2
title: Superstate allowlist loses owner-signed updates if the owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed updates stop once the owner account has real code; the owner can still call setAllowed directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcbc2b4fb2abe1c598c9ea91e0b03338e4728d1f'
  name: AllowlistV4_2
  project: superstate
  code: verified
  code_url: https://etherscan.io/address/0x2151706cb4763c20381a8860e25a713f6e1e3b93#code
  proxy_of: '0x2151706cb4763c20381a8860e25a713f6e1e3b93'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbd09445048322ed9d83f99cede8f8dc0fc0fbd46'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Switch signed allowlist updates to direct setAllowed calls before moving the owner account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2151706cb4763c20381a8860e25a713f6e1e3b93'
  file: protocol/allowlist/src/v4.2/AllowlistV4_2.sol
  line: 1231
  has: if (ECDSA.recover(digest, v, r, s) != owner()) revert InvalidSigner();
  says: a signed update counts only when ECDSA recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x2151706cb4763c20381a8860e25a713f6e1e3b93'
  file: protocol/allowlist/src/v4.2/AllowlistV4_2.sol
  lines:
  - 1198
  - 1200
  has: function setAllowed(address addr, address token, bool allowed) external onlyOwner {
  says: the owner sets the same permission by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xbcbc2b4fb2abe1c598c9ea91e0b03338e4728d1f'
  fn: owner()(address)
  is: '0x7747940adbc7191f877a9b90596e0da4f8deb2fe'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0x7747940adbc7191f877a9b90596e0da4f8deb2fe'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: team
  source: '0x2151706cb4763c20381a8860e25a713f6e1e3b93'
  file: protocol/allowlist/src/v4.2/AllowlistV4_2.sol
  line: 1073
  has: (Superstate)
  says: the verified source names Superstate as its author
  for:
  - project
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
- who: r-bcbc2b4f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 0xbcbc2b4f is Superstate''s AllowlistV4_2 proxy (verified implementation 0x2151706c): a signed allowlist
    update is accepted only when ECDSA recovers owner() (line 1231), with no ERC-1271 path; the owner can make the
    same change directly with setAllowed and setAllowedBatch (lines 1198-1207). Moved to signed-shortcut-lost, PQ-19,
    INFORMATIONAL (from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: setAllowedWithSignature requires ECDSA.recover==owner() (line 1231) while owner-only setAllowed calls the same _setAllowed; owner is a live code-less EOA, so PQ-19 holds"
  claims: "d34e13a89cc3f3ed2da338800b79160012239c9d8d18108f98a038f244fb6d54"
related: []
---

## What happens

Superstate's allowlist stores, per token, which addresses are allowed. Anyone can submit an update the owner signed with ECDSA; the owner can also call setAllowed directly. If the owner account takes real code, signed updates fail; an EIP-7702 delegation keeps working.

## Evidence

- [setAllowedWithSignature](https://etherscan.io/address/0x2151706cb4763c20381a8860e25a713f6e1e3b93#code) accepts an update only when ECDSA recovers the owner.
- [setAllowed](https://etherscan.io/address/0x2151706cb4763c20381a8860e25a713f6e1e3b93#code) makes the same change by a direct call from the owner.

## Reviewer notes

### Mechanism

The proxy runs AllowlistV4_2 (version 4.2.0). setAllowedWithSignature (lines 1213-1235) checks the deadline and the per-address nonce, hashes an EIP-712 SetAllowed message, and requires ECDSA.recover of it to equal owner() (line 1231), then calls _setAllowed. setAllowed and setAllowedBatch (lines 1198-1207) call the same _setAllowed when the owner calls them directly. The owner at the block is an account with no code and 2,269 transactions sent. Under EIP-8151, once the owner account has real code, the recovery returns nothing and every signed update reverts with InvalidSigner; the direct path still works. The owner can also hand ownership to another key with the two-step transferOwnership and acceptOwnership.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: line 1231 compares the recovered address with owner() and asks the owner nothing.
- Ruled out: a lost function: setAllowed and setAllowedBatch make the same change by direct call (lines 1198-1207), so this is a lost shortcut, not a key that must be rotated.
- Ruled out: an unused address: owner() answers through the proxy and VERSION() returns 4.2.0, so the proxy is initialized and in use.
- Ruled out: a fixed gas amount: the recovery goes through the ECDSA library, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
