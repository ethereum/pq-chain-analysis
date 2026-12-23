---
id: fillableswapsettlementmodule-a846d040-rotate-signer-before-migrating
format: 2
title: Protocol cosigner keys must rotate before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a cosigner moves to real code; the router's owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa846d040904ddc177ccba22b8af633175e115944'
  name: FillableSwapSettlementModule
  code: verified
  code_url: https://etherscan.io/address/0xa846d040904ddc177ccba22b8af633175e115944#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Add a replacement cosigner with addSigner, then removeSigner the old key, before its account takes real
  code.
evidence_level: source
checks:
- id: ecr
  source: '0xa846d040904ddc177ccba22b8af633175e115944'
  file: BridgeCosignatureLib.sol
  line: 134
  has: signer = ecrecover(hash, v, r, s);
  says: the cosignature is recovered with plain ecrecover, with no code-size or ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xa846d040904ddc177ccba22b8af633175e115944'
  file: BridgeCosignatureLib.sol
  line: 135
  has: if (signer == address(0)) revert SignatureLib.InvalidSignature();
  says: an empty recovery reverts
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0xa846d040904ddc177ccba22b8af633175e115944'
  file: BridgeCosignatureLib.sol
  lines:
  - 72
  - 74
  has: if (!SignersRegistryLib.isSignerApproved(protocolSigner))
  says: the recovered signer must be on the approved list
  for:
  - evidence-1
  - what
- id: skip
  source: '0xa846d040904ddc177ccba22b8af633175e115944'
  file: BridgeCosignatureLib.sol
  line: 63
  has: if (cosignature.length == 0) return;
  says: an empty cosignature skips the check
  for:
  - what
- id: add-sel
  selector: '0x4e76d6a48a2c4ab682ef8c5a1311800e6bbedeb2'
  fn: addSigner(address)
  says: the registry module has addSigner
  for:
  - action
  - evidence-2
  - justification
- id: rem-sel
  selector: '0x4e76d6a48a2c4ab682ef8c5a1311800e6bbedeb2'
  fn: removeSigner(address)
  says: the registry module has removeSigner
  for:
  - action
  - evidence-2
- id: owner-add
  call: '0x0000000000bbf5c5fd284e657f01bd000933c96d'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0abfd500b000f206400bee0e0409000380090896'
  is: ''
  says: a call to the router from its owner adds a signer without reverting
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger
  call: '0x0000000000bbf5c5fd284e657f01bd000933c96d'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x32b2baa3'
  says: the same call from a stranger reverts
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Protocol cosigner keys must rotate before their accounts take real code. Orders that carry a protocol
    cosignature are accepted only if ECDSA recovers a signer on the approved list; orders without one skip the check.
    An approved signer whose account takes real code stops counting (an EIP-7702 delegation keeps working); the
    router''s owner can add signers. Add a replacement cosigner with addSigner, then removeSigner the old key, before
    its account takes real INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter unsure, objections
    kept as the reader''s notes, none a failing part: key-state: whether any approved cosigner exists, or already
    has code, could not be read without a wide log scan.'
related: []
---

## What happens

Orders that carry a protocol cosignature are accepted only if ECDSA recovers a signer on the approved list; orders without one skip the check. An approved signer whose account takes real code stops counting (an EIP-7702 delegation keeps working); the router's owner can add signers.

## Evidence

- [The cosignature check](https://etherscan.io/address/0xa846d040904ddc177ccba22b8af633175e115944#code) recovers the signer with ecrecover, reverts if none comes back, and requires it on the approved list.
- [The signers registry module](https://etherscan.io/address/0x4e76d6a48a2c4ab682ef8c5a1311800e6bbedeb2#code) has addSigner and removeSigner; the router's owner can call them and a stranger cannot.

## Reviewer notes

### Mechanism

The module (a Portikus V2 module, run by the router at 0x0000000000bbF5c5Fd284e657F01Bd000933C96D) verifies the user's signature in SignatureLib.verify: an owner with real code is asked through ERC-1271, so the user path does not break. Only the bridge cosignature is recovered by plain ecrecover (BridgeCosignatureLib._extractSigner, lines 126-136) and compared with the approved-signers mapping kept in the router's storage (lines 63-74). A zero recovery reverts. An empty cosignature returns before any check (line 63). addSigner and removeSigner live in the registry module 0x4E76...EDEb2 and are owner-only on the router.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the user's own signature: SignatureLib.verify asks an owner with real code through ERC-1271 (lines 79-97), so it does not rely on ecrecover for such owners; the dossier replay that fails with code at the owner hits that ERC-1271 branch, which behaves the same today, so it is not cited.
- Ruled out: a path without a signature: an empty user signature uses a pre-signature (SignatureLib lines 76-78), a separate path; an empty cosignature skips the check, so orders without a cosignature still settle.
- Ruled out: a rated issue: the module has no fixed gas amount for the recovery and forwards no sender-gas-limit failure in the dossier; nothing here fails with nobody migrating.

### Questions

- Which addresses are approved cosigners at block 26,438,999? The list is a mapping in the router's storage; only the SignerAdded and SignerRemoved logs of 0x0000000000bbF5c5Fd284e657F01Bd000933C96D show it. isSignerApproved is false for its ten registered agents, its owner and the registry, so no approved signer is established.
- Who holds the cosigner key (the team or a service), and who operates the owner contract 0x0ABfd500B000f206400beE0e0409000380090896?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
