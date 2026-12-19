---
id: dxxtoken-6cd65a4e-signed-shortcut-lost
format: 2
title: DXX token holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops for holders with real code; a direct delegate call does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cd65a4e231d5fb539374e0f58e07c657be3004a'
  name: DXXToken
  code: verified
  code_url: https://etherscan.io/address/0x6cd65a4e231d5fb539374e0f58e07c657be3004a#code
  copies: 1
  admin: '0x158d9ead8f1a6dc302181506c9ce41cc675ba81c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call delegate from their own address instead of signing.
evidence_level: source
checks:
- id: sig
  source: '0x6cd65a4e231d5fb539374e0f58e07c657be3004a'
  file: contracts/4_DXXToken.sol
  lines:
  - 120
  - 121
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover and requires a non-zero result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-delegate
  source: '0x6cd65a4e231d5fb539374e0f58e07c657be3004a'
  file: contracts/4_DXXToken.sol
  line: 124
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: direct
  source: '0x6cd65a4e231d5fb539374e0f58e07c657be3004a'
  file: contracts/4_DXXToken.sol
  lines:
  - 71
  - 73
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x6cd65a4e231d5fb539374e0f58e07c657be3004a'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no DXX tokens exist at the block
  for:
  - what
- id: mint
  source: '0x6cd65a4e231d5fb539374e0f58e07c657be3004a'
  file: contracts/4_DXXToken.sol
  line: 14
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: the owner can mint tokens
  for:
  - what
- id: owner
  call: '0x6cd65a4e231d5fb539374e0f58e07c657be3004a'
  fn: owner()(address)
  args: []
  is: '0x158d9ead8f1a6dc302181506c9ce41cc675ba81c'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0x158d9ead8f1a6dc302181506c9ce41cc675ba81c'
  is: empty
  says: the owner is a key, not a contract
  for:
  - what
- id: owner-live
  nonce: '0x158d9ead8f1a6dc302181506c9ce41cc675ba81c'
  is: 26
  says: the owner key has sent 26 transactions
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
- who: r-6cd65a4e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: DXX delegateBySig ECDSA-only (lines 120-124), delegate open (71-73); supply 0,
    live owner can mint. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dxxtoken-6cd65a4e-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "3a6cf3b7cbda96a51cfd6b294e770700acef505063dc797aaab487ff96768d59"
related: []
---

## What happens

The DXX token lets a holder delegate its votes with an ECDSA signature that anyone can submit. A holder whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and a direct delegate call still works. No tokens exist at the block; the owner can still mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x6cd65a4e231d5fb539374e0f58e07c657be3004a#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (lines 84-125) builds an EIP-712 digest, recovers the signatory with ecrecover (line 120), requires it non-zero, its nonce to match and the expiry not passed (lines 121-123), then calls _delegate(signatory, delegatee). delegate (lines 71-73) calls _delegate(msg.sender, delegatee) with no signature. Under EIP-8151 ecrecover returns nothing for a signatory with real code, so line 121 reverts for that holder; the direct call is unaffected. totalSupply is 0 at the block; mint is onlyOwner and the owner is an EOA with 26 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig has none (lines 120-124).
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover directly, which forwards the gas the compiler gives it.
- Ruled out: a signature another party relies on later: the signature is used once, in the same call, to set the delegate; nothing rechecks it.
- Ruled out: path closed for good: the owner is a live EOA that can mint (lines 14-17), so the path can be used again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
