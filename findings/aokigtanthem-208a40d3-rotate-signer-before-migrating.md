---
id: aokigtanthem-208a40d3-rotate-signer-before-migrating
format: 2
title: AokiGTAnthem mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer can be replaced by itself; no fix is needed until that account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x208a40d3d8e4d438d95e0647a2e4e0d78e6525b5'
  name: AokiGTAnthem
  code: verified
  code_url: https://etherscan.io/address/0x208a40d3d8e4d438d95e0647a2e4e0d78e6525b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6d3a33a1c66083859765b9d6e407d095a908193'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the signer key with setSteevzPokket before moving the signer's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x208a40d3d8e4d438d95e0647a2e4e0d78e6525b5'
  file: AokiGTAnthem.sol
  line: 1910
  has: return unkaSTEEV == ECDSA.recover(ECDSA.toEthSignedMessageHash(makkewlfraze), sekretwordzes);
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: mint
  source: '0x208a40d3d8e4d438d95e0647a2e4e0d78e6525b5'
  file: AokiGTAnthem.sol
  line: 1866
  has: require(_verifySignature(unkaSTEEVzbakpokket, makkewlfraze, sekretwordzes));
  says: minting requires the signer's signature
  for:
  - what
- id: setter
  source: '0x208a40d3d8e4d438d95e0647a2e4e0d78e6525b5'
  file: AokiGTAnthem.sol
  line: 1892
  has: function setSteevzPokket(address _newtroll) external iZunkaSTEEVzbakpokketn {
  says: the signer can replace the signer key
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x208a40d3d8e4d438d95e0647a2e4e0d78e6525b5'
  slot: '0x6'
  is: '0x00000000000000000000000001d7cfb4bceb9dd6e917b59434590698c953e36c'
  says: the stored signer is an address with no code
  for:
  - justification
- id: goorno
  call: '0x208a40d3d8e4d438d95e0647a2e4e0d78e6525b5'
  fn: GOorNO()(bool)
  is: false
  says: minting by signature is switched off at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-208a40d3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AokiGTAnthem: mints one token to a caller with an ECDSA signature from a stored signer that can
    replace its own key; minting is off at the block. PQ-17 INFORMATIONAL, was LOW. Corrected after the reviewer''s
    first rejection (an unbacked claim about holdings removed). Refuter agreed.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms mint requires _verifySignature (l.1866), ECDSA compare only (l.1910), setSteevzPokket gated by msg.sender==signer (l.1852,1892); GOorNO false read at block; no holdings claim made."
  claims: "473927641556dcc50bf6059c973c51d44dc3fc2b6e44711ec523f21b5905a24e"
related: []
---

## What happens

AokiGTAnthem mints one token to a caller who presents an ECDSA signature from a stored signer address. If that signer account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Minting is switched off now; the signer can replace its own key.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x208a40d3d8e4d438d95e0647a2e4e0d78e6525b5#code) recovers the signature with ECDSA and compares it to the stored signer.

## Reviewer notes

### Mechanism

MAKEdatSWEATmoozik requires _verifySignature(unkaSTEEVzbakpokket, ...), which compares ECDSA.recover to the stored signer (line 1910). Only that signer can call setSteevzPokket (line 1892) to replace itself. The signer slot 6 holds an EOA with nonce 75 and no code at the block. Minting is off (GOorNO false), 500 of 521 minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: _verifySignature only compares the recovered address (line 1910).
- Ruled out: the owner's withdrawToOwner moves ETH only; no claim is made about what the contract holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
