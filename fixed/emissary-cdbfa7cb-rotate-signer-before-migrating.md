---
id: emissary-cdbfa7cb-rotate-signer-before-migrating
format: 2
title: Emissary refuses a sponsor's ECDSA signer once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a configured signer moves its account to real code; the sponsor can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  name: Emissary
  code: verified
  code_url: https://etherscan.io/address/0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139#code
  copies: 4
  family: d0dd9c1aa4d602b12e93c43653ec0c23
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new signer or a passkey with setConfig, under a fresh configId, before a configured ECDSA signer's
  account moves to real code.
evidence_level: source
checks:
- id: code
  code: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  is: contract
  says: the address holds contract code at the block
  for:
  - notes
- id: sponsor
  source: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  file: src/emissary/Emissary.sol
  line: 20
  has: Manages configurations for stateless validators associated with sponsor accounts and lock tags
  says: configurations belong to sponsor accounts, the users
  for:
  - what
  - whose
- id: load
  source: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  file: src/emissary/Emissary.sol
  line: 301
  has: address signer = sponsor.configSlot(configId, lockTag, ECDSA_VALIDATOR).loadAddress();
  says: the ECDSA path loads the signer stored for the sponsor
  for:
  - evidence-1
- id: recover
  source: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  file: src/emissary/Emissary.sol
  line: 303
  has: return (ECDSA.recoverCalldata(digest, signatureData) == signer);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 88
  - 110
  has: if returndatasize() { break }
  says: recoverCalldata reverts with InvalidSignature when the precompile returns nothing
  for:
  - what
- id: setconfig
  source: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  file: src/emissary/Emissary.sol
  line: 114
  has: function setConfig(address account, EmissaryConfig calldata config, EmissaryEnable calldata enableData) external
    {
  says: setConfig is an external function that writes a sponsor's configuration
  for:
  - action
  - evidence-2
  - justification
- id: store
  source: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  file: src/emissary/Emissary.sol
  lines:
  - 158
  - 168
  has: slot.storeAddress(signer);
  says: for the ECDSA validator, setConfig stores a new signer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: user
  source: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  file: src/emissary/Emissary.sol
  lines:
  - 201
  - 205
  has: require(account.isValidSignatureNowCalldata(digest, enableData.userSig), InvalidSignature());
  says: the sponsor must call setConfig itself or sign the change
  for:
  - evidence-2
- id: init
  source: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  file: src/emissary/Emissary.sol
  lines:
  - 211
  - 215
  has: require(config.allocator.isValidERC1271SignatureNowCalldata(digest, enableData.allocatorSig), InvalidSignature());
  says: the allocator's ERC-1271 signature is needed only when the slot was already set
  for:
  - action
- id: newid
  source: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  file: src/emissary/Emissary.sol
  line: 164
  has: init = (currentSigner == address(0));
  says: a configId with no signer stored counts as first setup
  for:
  - action
- id: logs-start
  logs: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  topic: '0xea8685e1180d143cf8e858e730853108cb4f6b46f3ab63a29074da66ca1d9e0e'
  from: 25480622
  to: 25482621
  count: 0
  says: no configuration was set in the first 2,000 blocks after deployment
  for:
  - notes
- id: logs-end
  logs: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  topic: '0xea8685e1180d143cf8e858e730853108cb4f6b46f3ab63a29074da66ca1d9e0e'
  from: 26437000
  to: 26438999
  count: 0
  says: no configuration was set in the last 2,000 blocks before the pinned block
  for:
  - notes
- id: deployed
  code: '0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139'
  is: empty
  at: 25480621
  says: the contract did not exist before block 25,480,622
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Emissary (verified): a sponsor names a stored ECDSA signer that approves claims; the sponsor can
    replace it with setConfig directly or by signature, and under a new configId the allocator''s signature is not
    needed, so the key is replaceable: moved to rotate-signer-before-migrating. Not a proxy. Refuter (unsure) raised
    PQ-15, since The Compact checks the claim later; the reader keeps PQ-17 as the lead chose for the same source
    at 0x6d104cb9 and 0x1c61d49e. Refuter asked to say the path is open to any sponsor: corrected. Whether any sponsor
    has set a signer is not established (no config seen in the log windows read). INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Emissary (verified): a sponsor names a stored ECDSA signer that approves claims; the sponsor can replace it with setConfig directly or by signature, and under a new configId the allocator's signatu..."
  claims: "a5178a0848ad6f96b103c73d75d22d99951fbefaea4a4d2ce6ad2d1454315a7e"
related: []
---

## What happens

Emissary lets any sponsor, at any time, name an ECDSA signer that approves claims on its behalf. It recovers the signature and compares it with the stored signer, with no other way to ask that signer. Once the signer's account takes real code, its claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://repo.sourcify.dev/1/0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139) loads the sponsor's stored signer and compares it with the address ECDSA recovers.
- [setConfig](https://repo.sourcify.dev/1/0xcdbfa7cbd02866c837ed1cf05f77e6755dc59139) stores a new signer when the sponsor calls it or signs for it.

## Reviewer notes

### Mechanism

verifyClaim (Emissary.sol line 249) calls _validateSignature. For validator 0x1 it loads the signer stored for sponsor, configId and lock tag (line 301, reverting when unset) and returns whether ECDSA.recoverCalldata(digest, signature) equals it (line 303). Solady's recoverCalldata reverts with InvalidSignature when the precompile returns nothing (ECDSA.sol lines 89-90, 109), so under EIP-8151 a signer whose account has real code can no longer approve a claim through this path. setConfig (lines 114-218) stores the first 20 bytes of validatorConfig as the signer (lines 158-168). It needs the sponsor as caller or the sponsor's signature, checked by code size then ERC-1271 (line 201-205), and the allocator's ERC-1271 signature only when the slot is already set (lines 211-215); a new configId starts unset (line 164), so the sponsor can add a new signer, a passkey (lines 169-180) or a custom validator without the allocator.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an ECDSA signer with real code: the ECDSA branch (lines 298-303) has none; only the sponsor's own signature in setConfig is asked through ERC-1271 (SignatureCheckerLib lines 90-119).
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no upgrade selector; the replacement is per sponsor through setConfig, not an upgrade, so the row is rotate-signer-before-migrating, not signer-upgrade-only.
- Ruled out: implementation code used only by proxies: the address is a standalone contract with its own state and a permissionless setConfig, so it is in use as a registry.
- Ruled out: configured signers at the block: EmissaryConfigUpdated logs in the first 2,000 blocks after deployment (25,480,622) and the last 2,000 blocks before 26,438,999 show none; the range between was not scanned, so whether any sponsor has an ECDSA signer set is not established.
- Ruled out: the contract holds no funds (value 0 at the block); what is at stake is sponsors' claims elsewhere that rely on this check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
