---
id: contract-4110b84b-rotate-signer-before-migrating
format: 2
title: LegionPreLiquidSaleV2's investment signer must rotate before migrating
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if Legion's signer account takes real code; Legion can rotate the signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4110b84b96208c887f12282cf4637a57fb25d919"
  name: "LegionPreLiquidSaleV2"
  project: "legion"
  label:
  code: verified
  code_url: https://etherscan.io/address/0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a#code
  proxy_of: "0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a"
  copies: 11
  family: "0x3d4c3f07fdbcba00ceec2ed2b24d6e1406102d72d6823d3a52dde1f9992755be"
  upgradeable: "no"
  admin: "0x4a7aca57a685c9e893f60a716415e5e588500533"
value:
  usd: 139953
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have Legion update the signer in its address registry and call syncLegionAddresses before the old signer's account takes real code.
evidence_level: source
checks:
- id: cloneaddr
  bytecode: "0x4110b84b96208c887f12282cf4637a57fb25d919"
  has: "11077eddfc6db5abfdb9e019a64172b5d8e81a3a"
  says: the minimal proxy's embedded target is the LegionPreLiquidSaleV2 implementation
  for:
  - notes
  - name
  - proxy_of
  - upgradeable
- id: clonecode
  code: "0x4110b84b96208c887f12282cf4637a57fb25d919"
  is: contract
  bytes: 44
  says: a 44-byte minimal-proxy clone, not an EIP-7702 delegation
  for:
  - notes
- id: invest-src
  source: "0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a"
  file: src/LegionPreLiquidSaleV2.sol
  line: 70
  has: _verifyLegionSignature(signature);
  says: invest, the only way to put capital into the sale, requires a Legion signature first
  for:
  - evidence-1
  - what
- id: recover
  source: "0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a"
  file: src/LegionSale.sol
  lines: [751, 753]
  has: if (_data.recover(_signature) != addressConfig.legionSigner) revert Errors.InvalidSignature();
  says: the signature check recovers by plain ECDSA and reverts unless it recovers the stored legionSigner exactly
  for:
  - evidence-1
  - justification
  - what
- id: sync-src
  source: "0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a"
  file: src/LegionSale.sol
  lines: [442, 444]
  has: function syncLegionAddresses() external virtual onlyLegion {
  says: Legion can re-pull the signer (and other addresses) from the registry at any time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlylegion-src
  source: "0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a"
  file: src/LegionSale.sol
  line: 61
  has: if (msg.sender != addressConfig.legionBouncer) revert Errors.NotCalledByLegion();
  says: only Legion's bouncer can trigger that re-sync
  for:
  - evidence-2
  - what
- id: legionsigner
  storage: "0x4110b84b96208c887f12282cf4637a57fb25d919"
  slot: "0xf"
  is: "0x00000000000000000000000018eafffa3238251e5cdd1293e61218849fd64916"
  says: the stored legionSigner this clone currently trusts
  for:
  - justification
  - what
  - whose
- id: signer-code
  code: "0x18eafffa3238251e5cdd1293e61218849fd64916"
  is: empty
  says: the signer is a plain address
  for:
  - justification
  - what
- id: registry-src
  source: "0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a"
  file: src/interfaces/ILegionAddressRegistry.sol
  line: 39
  has: function setLegionAddress(bytes32 id, address updatedAddress) external;
  says: the registry lets its owner replace the signer id Legion later syncs
  for:
  - action
  - evidence-2
  - what
- id: registry-owner
  call: "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  fn: owner()(address)
  is: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  says: the registry's owner, who can set a new signer, is the same address as this sale's legionBouncer
  for:
  - action
  - what
  - admin
- id: bouncer-code
  code: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  is: contract
  says: Legion's bouncer and registry owner is a live contract
  for:
  - action
  - whose
- id: invested
  call: "0x4110b84b96208c887f12282cf4637a57fb25d919"
  fn: saleStatusDetails()((uint256,uint256,uint256,uint256,bytes32,bytes32,bool,bool,bool))
  is:
  - "139953000000"
  - "0"
  - "0"
  - "0"
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - false
  - false
  - false
  says: investors have put 139,953 USDC into this sale so far, not canceled
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: team
  source: "0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a"
  file: "src/LegionSale.sol"
  line: 35
  has: '@author Legion'
  says: 'the implementation''s verified source names Legion as author'
  for: [notes]
- id: team-line
  source: "0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a"
  file: src/LegionPreLiquidSaleV2.sol
  line: 29
  has: "* @author Legion"
  says: the verified source names Legion as its author
  for: [project]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-17
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: invest requires a plain-ECDSA Legion signature against stored legionSigner; the bouncer can syncLegionAddresses from the registry, whose owner can set a new signer."
  claims: "044341e0bd29e7be0a8006c1d758119828519c99fe1a4c9ee40e070c1e2d0f93"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "ee2c518c838729d879c9693cf1eda63e4c56596dff4aac89b6298a35ffd7a5de"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the investment signature is checked before the sale records it; the verified source names Legion as author, backing the project"
  claims: "78059758f5db3f5450a55a1cf5ddc7a7b7dcb0e15923ea69f2ac5a0430ad8f3b"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x11077edd, verified on Sourcify or Blockscout (#1114)"
  claims: "5c7d48bf9aa8e1627a08d6a544ee671d6f07ee56ea57482156cdd197d2ccde8c"
related: []
---

## What happens

Investing capital in this Legion pre-liquid sale needs a signature from Legion's stored signer, checked by plain ECDSA. If that signer's account takes real code, new investments fail until Legion updates its registry and syncs a new signer.

## Evidence

- [invest](https://sourcify.dev/server/repo-ui/1/0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a) requires a Legion signature, verified by plain ECDSA against the stored legionSigner, before taking any capital.
- Legion can [re-sync](https://sourcify.dev/server/repo-ui/1/0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a) the signer from its address registry at any time, and the [registry](https://etherscan.io/address/0x58ddd0816120cab3e646dd57b9722b016552aed7#code) lets its owner replace that entry.
- Investors have already put [139,953 USDC](https://etherscan.io/address/0x4110b84b96208c887f12282cf4637a57fb25d919) into this sale.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal-proxy clone whose embedded target is LegionPreLiquidSaleV2 0x11077eddfc6db5abfdb9e019a64172b5d8e81a3a, initialized (sale ongoing, not canceled). invest (line 70) is the only way an investor can put capital in, and it calls _verifyLegionSignature (LegionSale.sol, lines 751-753) first, which recovers a signature over (msg.sender, address(this), chainid) by plain ECDSA (OpenZeppelin's ECDSA.recover, no ERC-1271 branch) and reverts unless it recovers the stored addressConfig.legionSigner exactly (this clone's own storage, slot 15: 0x18eafffa3238251e5cdd1293e61218849fd64916, a plain address). Legion's bouncer (addressConfig.legionBouncer, same contract as the address registry's owner, 0x4a7aca57a685c9e893f60a716415e5e588500533) can call syncLegionAddresses (lines 442-444, onlyLegion at line 61) at any time, which re-reads the signer id from LegionAddressRegistry; the registry's owner can set a new address for that id first (ILegionAddressRegistry.setLegionAddress). So Legion can rotate the signer in two steps: update the registry, then call syncLegionAddresses on this clone (and each of its siblings).

### Checks

- Team: line 35 of src/LegionSale.sol in the implementation's verified source reads "@author Legion".
- Header facts: this address alone, at block 26,590,000; the family counts 11 clones of this code; this is the family's richest, with $139,953 in USDC invested.
- Ruled out: a lost signed shortcut (PQ-19): invest has no direct-call equivalent that skips _verifyLegionSignature; nothing else lets an investor put capital in.
- Ruled out: an ERC-1271 route: the recover call used here is OpenZeppelin's plain ECDSA.recover, with no ERC-1271 staticcall anywhere on this path.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unset signer: the stored legionSigner is non-zero and the registry currently answers the same address for the signer id, so the two are in sync.
- Ruled out: an ended or canceled sale making this moot: saleStatusDetails and preLiquidSaleConfiguration both show the sale still open (not canceled, hasEnded false), so invest is still live.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
- 2026-12-09: team legion confirmed from the implementation's verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
