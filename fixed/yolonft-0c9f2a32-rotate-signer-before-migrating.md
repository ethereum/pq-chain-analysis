---
id: yolonft-0c9f2a32-rotate-signer-before-migrating
format: 2
title: Mint signing key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from the stored key stop counting once its account takes real code; that key can hand
  over ownership first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  name: YoloNFT
  code: verified
  code_url: https://etherscan.io/address/0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand over ownership with transferOwnership before moving the signing key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  file: YoloNFT.sol
  line: 917
  has: contract YoloNFT is ERC1155 {
  says: the contract is named YoloNFT
  for:
  - name
- id: mint
  source: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  file: YoloNFT.sol
  lines:
  - 964
  - 970
  has: verifySign(uri, msg.sender, sign);
  says: mint calls verifySign with the caller and the signature
  for:
  - what
- id: verify
  source: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  file: YoloNFT.sol
  line: 959
  has: function verifySign(
  says: the verification function header
  for:
  - evidence-1
- id: compare
  source: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  file: YoloNFT.sol
  line: 961
  has: require(owner == ecrecover(
  says: the recovered address is compared with the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  file: YoloNFT.sol
  line: 944
  has: function transferOwnership(address newOwner) public onlyOwner
  says: transferOwnership is guarded by onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  file: YoloNFT.sol
  line: 937
  has: require(owner == msg.sender,
  says: onlyOwner compares the caller with the stored owner
  for:
  - action
  - evidence-2
  - justification
- id: slot
  storage: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  slot: '0xe'
  is: '0x000000000000000000000000372bfbd5e5f6f5efb72e3093cdc15c1fbbcb130c'
  says: the stored owner of the contract's own declaration (slot 14) is this address
  for:
  - action
  - justification
  - what
- id: scode
  code: '0x372bfbd5e5f6f5efb72e3093cdc15c1fbbcb130c'
  is: empty
  says: the stored owner's account holds no code
  for:
  - what
- id: snonce
  nonce: '0x372bfbd5e5f6f5efb72e3093cdc15c1fbbcb130c'
  is: 14
  says: the stored owner's account has sent 14 transactions
  for:
  - what
- id: bad
  call: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  reverts_with: Owner sign verification failed
  says: a mint with a zero signature reaches the signature check and reverts with its message
  data: '0xc3c7945500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: assign
  source: '0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab'
  file: YoloNFT.sol
  line: 947
  has: owner = newOwner;
  says: transferOwnership assigns the new owner to the stored owner
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0c9f2a32, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored key stop counting once its account takes real
    code; that key can hand over ownership first.; the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint->verifySign compares ecrecover with stored owner (YoloNFT.sol:961); owner slot 0xe is an empty-code EOA; onlyOwner transferOwnership (944-947) replaces it; no pause or cap guards."
  claims: "c97cc6a14abe9f384ea86b52edf53ca4c835c84bb7ab8c246e1037bca62c76d1"
related: []
---

## What happens

A mint needs a signature that recovers to the stored owner key. That key's account holds no code and has sent 14 transactions. A mint with a bad signature reverts with the signature error.

## Evidence

- [verifySign](https://etherscan.io/address/0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab#code) recovers the signer and compares it with the stored owner.
- [transferOwnership](https://etherscan.io/address/0x0c9f2a3263baa78e8f1b7a83b321fd43953911ab#code) replaces that owner when the owner calls it.

## Reviewer notes

### Mechanism

mint (check mint) calls the verification whose comparison is check compare; the stored owner is read by check slot; transferOwnership (check setter) is guarded by check guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the account of the stored key has no code (check scode) and a mint with a bad signature reaches the signature error (check bad).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
