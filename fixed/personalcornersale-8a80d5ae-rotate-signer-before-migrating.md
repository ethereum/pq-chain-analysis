---
id: personalcornersale-8a80d5ae-rotate-signer-before-migrating
format: 2
title: PersonalCornerSale presale signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures stop counting if the signer's account takes real code; the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  name: PersonalCornerSale
  code: verified
  code_url: https://etherscan.io/address/0x8a80d5ae71b0f498c4688651f1405047f03f46f2#code
  copies: 5
  family: d8334a0d9f949cf13878d33ef7ada1a6
  upgradeable: 'no'
  admin: '0x06693936d8175de4535f7288530759df3c0aa647'
value:
  usd: 4692
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner set a new signer with setSigner before the current signer's account takes real code or the
  presale restarts.
evidence_level: source
checks:
- id: recover
  source: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  file: PersonalCornerSale.sol
  line: 5688
  has: return hash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with plain ECDSA, with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  file: PersonalCornerSale.sol
  lines:
  - 5697
  - 5705
  has: return extracted == _signer;
  says: the recovered address must equal the stored signer, or the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  file: PersonalCornerSale.sol
  line: 5672
  has: function setSigner(address signer) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: mint
  source: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  file: PersonalCornerSale.sol
  line: 8266
  has: if (isVerified) verifySignature(quantity.toString(), signature);
  says: mint checks the signature in the presale branch when verification is on
  for:
  - evidence-2
  - what
- id: mainsale
  source: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  file: PersonalCornerSale.sol
  line: 8255
  has: if (isMainsaleActive) {
  says: when the main sale is active, mint takes the branch with no signature check
  for:
  - what
- id: signer
  storage: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  slot: '0x3'
  is: '0x00000000000000000000000092604e322b903a1d20d68105689a9d6e73c12481'
  says: the stored signer is 0x92604e32...
  for:
  - what
- id: signer-eoa
  code: '0x92604e322b903a1d20d68105689a9d6e73c12481'
  is: empty
  says: the stored signer is an account without code
  for:
  - justification
  - what
- id: owner
  call: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  fn: owner()(address)
  is: '0x06693936d8175de4535f7288530759df3c0aa647'
  says: the owner who can call setSigner
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x06693936d8175de4535f7288530759df3c0aa647'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: presale-off
  call: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: mainsale-on
  call: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  fn: isMainsaleActive()(bool)
  is: true
  says: the main sale is active at the block
  for:
  - what
- id: verified-on
  call: '0x8a80d5ae71b0f498c4688651f1405047f03f46f2'
  fn: isVerified()(bool)
  is: true
  says: signature verification is switched on
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a80d5ae, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PersonalCornerSale (verified): the presale mints only for buyers with a signature from one stored
    signer, recovered with plain ECDSA; the owner replaces it with setSigner; the presale is off at the block and
    the main sale needs no signature (stated), the owner could restart it; whose unestablished. INFORMATIONAL PQ-17;
    refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: verifySignature compares ECDSA recovery to _signer (PersonalCornerSale.sol:5688,5705), setSigner onlyOwner:5672, presale off/mainsale on, signer and owner code-less."
  claims: "087c759d16672a2a099789fcf8b3872fe81ad54c034f865932613b9e243bbe3c"
related: []
---

## What happens

In its presale, PersonalCornerSale mints only for buyers who bring a signature from one stored signer. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The presale is off at the block and the main sale needs no signature.

## Evidence

- [verifySignature](https://etherscan.io/address/0x8a80d5ae71b0f498c4688651f1405047f03f46f2#code) accepts a mint only if the recovered address equals the stored signer, which setSigner replaces.
- [mint](https://etherscan.io/address/0x8a80d5ae71b0f498c4688651f1405047f03f46f2#code) checks the signature only in the presale branch, and only while verification is on.

## Reviewer notes

### Mechanism

mint (PersonalCornerSale.sol 8238-8269): when isMainsaleActive it skips signatures; else when isPresaleActive and isVerified it calls verifySignature(quantity, signature). verifySignature (5700-5706) recovers with OpenZeppelin ECDSA.recover over the hash of (contract, msg.sender, quantity, secret) and requires the result to equal the private _signer (storage slot 3). No ERC-1271 path exists. setSigner (5672) is onlyOwner; the owner is an account without code. Last signed mints seen in a public table are from early 2022; this is a lead, not cited.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: verifySignature has none (lines 5700-5706).
- Ruled out: key unset: slot 3 holds a signer address with no code.
- Ruled out: a direct path: the main sale (isMainsaleActive) mints without a signature at the block, so only the presale uses the signer.
- Ruled out: path closed for good: the owner is a delegate and setActive can turn the presale back on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
