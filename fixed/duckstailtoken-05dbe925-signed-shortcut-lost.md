---
id: duckstailtoken-05dbe925-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose vote delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder can still delegate by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  name: DuckstailToken
  code: verified
  code_url: https://etherscan.io/address/0x05dbe925606d1b0b3fc939fd6273036a89cd71f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2321883b7b675efda4647b567abf983efec6db0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate with a direct delegate call once their account takes real code; signed delegation
  stops for them.
evidence_level: source
checks:
- id: sig-fn
  source: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  file: DuckstailToken.sol
  line: 1023
  has: function delegateBySig(
  says: the token has a delegateBySig function
  for:
  - what
- id: recover
  source: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  file: DuckstailToken.sol
  line: 1059
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  file: DuckstailToken.sol
  line: 1060
  has: 'require(signatory != address(0), "DKS::delegateBySig: invalid signature");'
  says: an empty recovery result reverts the signed delegation
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  file: DuckstailToken.sol
  line: 1061
  has: 'require(nonce == nonces[signatory]++, "DKS::delegateBySig: invalid nonce");'
  says: the only other checks are the signer's nonce
  for:
  - what
- id: expiry
  source: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  file: DuckstailToken.sol
  line: 1062
  has: 'require(now <= expiry, "DKS::delegateBySig: signature expired");'
  says: and the signed deadline; no global guard
  for:
  - what
- id: apply
  source: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  file: DuckstailToken.sol
  line: 1063
  has: return _delegate(signatory, delegatee);
  says: the recovered address is taken as the delegator
  for:
  - evidence-1
  - what
- id: direct
  source: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  file: DuckstailToken.sol
  line: 1010
  has: function delegate(address delegatee) external {
  says: a direct delegate function exists
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-body
  source: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  file: DuckstailToken.sol
  line: 1011
  has: return _delegate(msg.sender, delegatee);
  says: delegate does the same act for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  is: contract
  says: the token's code is at the address at the block
  for:
  - what
- id: sel-direct
  selector: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  fn: delegate(address)
  says: the deployed code has delegate
  for:
  - evidence-2
- id: sel-sig
  selector: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x05dbe925606d1b0b3fc939fd6273036a89cd71f1'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form some compilers use
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-05dbe925, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DuckstailToken: delegateBySig recovers with ecrecover only, delegate the twin, no guard beyond
    signature, nonce and expiry. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed;
    no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (1059-1063), delegate direct (1010-1012); no pause or setting on the path; code read"
  claims: "9aeccdac4ea438d1b9d931caca4697471938fe1d9026399e4294251dc2d21ed4"
related: []
---

## What happens

This token lets a holder delegate its votes by a signed message or by a direct call. The signed path recovers the signer with ECDSA and asks no contract signer; nothing pauses it. A holder whose account takes real code loses it and keeps the direct call; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x05dbe925606d1b0b3fc939fd6273036a89cd71f1#code) takes the ecrecover result as the delegator and rejects a zero result.
- [delegate](https://etherscan.io/address/0x05dbe925606d1b0b3fc939fd6273036a89cd71f1#code) does the same for the caller with no signature.

## Reviewer notes

### Mechanism

delegateBySig (lines 1023-1064) builds an EIP-712 digest of Delegation(delegatee, nonce, expiry), recovers the signer with ecrecover (1059), requires a non-zero result (1060), the signer's next nonce (1061) and an unexpired deadline (1062), then calls _delegate(signatory, delegatee) (1063). _delegate, _moveDelegates and _writeCheckpoint (1125-1175) only move vote checkpoints. No pause, phase, cap or owner setting is on the path; the owner functions (renounceOwnership, transferOwnership, two mint functions) do not touch it, so the path is live while the code is at the address. delegate (1010-1012) does the same act for msg.sender. Under EIP-8151 a holder with real code recovers to nothing and line 1060 reverts; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature in the source, and the ERC-1271 selector is absent from the runtime code in both plain and shifted forms.
- Ruled out: a stored signer that needs rotating: the recovered address is the delegator itself, compared with nothing stored, so not a stored-key notice.
- Ruled out: a lost act: delegate (1010-1012) does the same for the caller, so nothing is locked and this is a signed-shortcut notice.
- Ruled out: a dormant or closed path: delegateBySig has only per-signature checks (1060-1062) and no global guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
