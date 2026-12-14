---
id: scribbles-fc4207ea-rotate-signer-before-migrating
format: 2
title: Scribbles presale signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The presale check works until the signer's account takes real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc4207ea9abf94bb586ca179b8abd0622f71945a'
  name: Scribbles
  code: verified
  code_url: https://etherscan.io/address/0xfc4207ea9abf94bb586ca179b8abd0622f71945a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x830d6bb490e57876356174f4a589086ba653adce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Call setSigner with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0xfc4207ea9abf94bb586ca179b8abd0622f71945a'
  file: contracts/Scribbles.sol
  line: 233
  has: require(_isValidSignature(msg.sender, _signature) == true, "Not whitelisted");
  says: the presale mint requires a valid signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0xfc4207ea9abf94bb586ca179b8abd0622f71945a'
  file: contracts/Scribbles.sol
  lines:
  - 603
  - 604
  has: address signer_ = hash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfc4207ea9abf94bb586ca179b8abd0622f71945a'
  file: contracts/Scribbles.sol
  line: 444
  has: function setSigner(address signer_) public onlyOwner {
  says: only the owner can replace the signer
  for:
  - action
  - justification
- id: presale-set
  source: '0xfc4207ea9abf94bb586ca179b8abd0622f71945a'
  file: contracts/Scribbles.sol
  line: 434
  has: function setPresaleStatus(bool _saleActive) public onlyOwner {
  says: the owner switches the presale
  for:
  - what
- id: presale-off
  call: '0xfc4207ea9abf94bb586ca179b8abd0622f71945a'
  fn: presaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: signer
  call: '0xfc4207ea9abf94bb586ca179b8abd0622f71945a'
  fn: getSigner()(address)
  is: '0x830d6bb490e57876356174f4a589086ba653adce'
  says: the stored signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xfc4207ea9abf94bb586ca179b8abd0622f71945a'
  fn: owner()(address)
  is: '0x830d6bb490e57876356174f4a589086ba653adce'
  says: the owner is the same account as the signer
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0x830d6bb490e57876356174f4a589086ba653adce'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0x830d6bb490e57876356174f4a589086ba653adce'
  min: 77
  says: the signer account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc4207ea, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: the presale mint trusts one stored signer the owner replaces
    with setSigner; the presale is off at the block, so the path is dormant but the owner can reopen it.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint1 requires presaleActive (Scribbles.sol:232) and a signature recovered by ECDSA to the stored signer (601-604); only owner setSigner changes it; presale off at block, stated as dormant."
  claims: "6d9427081b8bb888bf112d9ac4de804670cfc71730c8a58731110f314ae3bd33"
related: []
---

## What happens

Scribbles accepts a presale mint only if an ECDSA signature recovers to the stored signer. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The presale is switched off at the block, and the owner can switch it on.

## Evidence

- [mint1](https://etherscan.io/address/0xfc4207ea9abf94bb586ca179b8abd0622f71945a#code) requires a valid signature, and the check recovers the signer with ECDSA and compares it to the stored signer.

## Reviewer notes

### Mechanism

mint1 (check mint) requires presaleActive and a valid signature; the signature check (recover) compares the ECDSA-recovered address with the stored signer; setSigner (setter) replaces it for the owner (owner). The signer (signer) and the owner are the same address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the check at recover compares only the recovered address.
- Ruled out: The signer account has no code and has sent transactions (signer-code, signer-nonce).
- Ruled out: Presale is off (presale-off); the owner path setPresaleStatus (presale-set) can reopen it, so the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
