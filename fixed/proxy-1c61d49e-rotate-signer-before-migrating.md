---
id: proxy-1c61d49e-rotate-signer-before-migrating
format: 2
title: 'The Compact Emissary: rotate an ECDSA signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a sponsor's stored signer moves its own account to real code; the sponsor can store
  a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263#code
  proxy_of: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sponsors to store a new signer with setConfig before a stored signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  lines:
  - 301
  - 303
  has: return (ECDSA.recoverCalldata(digest, signatureData) == signer);
  says: the ECDSA validator compares a recovery with the signer the sponsor stored
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: store
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  lines:
  - 114
  - 168
  has: slot.storeAddress(signer);
  says: setConfig stores the signer from the config under the sponsor's config id and lock tag
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: self
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  lines:
  - 201
  - 205
  has: if (account != msg.sender) {
  says: a sponsor calling setConfig itself needs no signature of its own
  for:
  - action
  - what
- id: allocator
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  lines:
  - 162
  - 214
  has: if (!init) {
  says: replacing a signer already stored under the same config id also needs the allocator's signature; a new config
    id does not
  for:
  - action
  - justification
- id: emit
  source: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  file: src/emissary/Emissary.sol
  line: 217
  has: emit EmissaryConfigUpdated(account, config.validator, lockTag);
  says: every setConfig emits EmissaryConfigUpdated
  for:
  - evidence-2
  - what
- id: impl
  call: '0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263'
  fn: implementation()(address)
  is: '0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c'
  says: the proxy runs this implementation
  for:
  - proxy_of
  - what
- id: nologs
  logs: '0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263'
  topic: '0xea8685e1180d143cf8e858e730853108cb4f6b46f3ab63a29074da66ca1d9e0e'
  from: 24534681
  count: 0
  says: no config was set on the proxy in this range
  for:
  - evidence-2
  - what
- id: owner
  call: '0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263'
  fn: owner()(address)
  is: '0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f'
  says: the proxy's owner
  for:
  - upgradeable
- id: upgrade
  source: '0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263'
  file: node_modules/solady/src/utils/UpgradeableBeacon.sol
  line: 148
  has: function upgradeTo(address newImplementation) public virtual onlyOwner {
  says: the owner can replace the implementation
  for:
  - upgradeable
- id: impl-unused
  ref: https://github.com/ethereum/pq-chain-analysis/blob/e13c0e712e7b282b858fc88857f0820f9adae34c/implementation-removals/README.md#L51
  says: 'the search of storage and calls over all blocks: only this proxy names the implementation, and nobody called it directly'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c61d49e-q, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: the study lead (2026-12-01): the Emissary proxy in use (runs 0x6d104cb9; only its live owner can upgradeTo):
    any sponsor can store an ECDSA signer for itself with setConfig and must rotate it before that signer''s account
    takes real code; no config set yet. INFORMATIONAL PQ-17. New row added by the reader; refuter agreed.'
related: []
---

## What happens

This proxy runs The Compact Emissary 0x6d104cb9. setConfig lets any sponsor store an ECDSA signer for itself. Once that signer's account takes real code its signatures fail; an EIP-7702 delegation keeps working. No config is set here yet.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) compares an ECDSA recovery with the sponsor's stored signer; [setConfig](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) stores it.
- No EmissaryConfigUpdated logs on [this proxy](https://etherscan.io/address/0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263#code) from block 24,534,681 to 26,438,999.

## Reviewer notes

### Mechanism

_validateSignature (Emissary.sol 301-303) loads the signer stored for the sponsor, config id and lock tag and compares ECDSA.recoverCalldata with it, with no ERC-1271 fallback. setConfig (114-218) stores that signer from the first 20 bytes of validatorConfig (167-168); a sponsor calling it itself needs no signature (201), and replacing a signer already stored under the same config id also needs the allocator's ERC-1271 signature (211-214), while a fresh config id does not. Every call emits EmissaryConfigUpdated (217). This proxy (an UpgradeableBeacon whose fallback delegates) runs implementation 0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c, and its owner 0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f (an EIP-7702-delegated account) can upgrade it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a stored ECDSA signer: the ECDSA validator only compares the recovery with the stored address (lines 301-303).
- Ruled out: a closed path: setConfig is open to any sponsor at any time (lines 114-218), so the empty event history does not close it.
- Ruled out: the implementation 0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c alone: nobody uses it on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: the note on the implementation is corrected, because its own card is removed: its address is not used on its own (#6053).
- 2026-12-29: the name is removed and the code is marked as unverified: Etherscan shows the source of a similar contract, not one verified for this proxy (#6391).
