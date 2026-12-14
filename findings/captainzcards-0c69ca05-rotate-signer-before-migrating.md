---
id: captainzcards-0c69ca05-rotate-signer-before-migrating
format: 2
title: Card sales stop if the quote signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the quote signer moves to real code; the admin can install a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c69ca0579b2e5c8e3c0086d59b114b7a75e6090'
  name: CaptainzCards
  code: verified
  code_url: https://etherscan.io/address/0x5cfe60177b0422d29583857bfccb83cb7f7790fa#code
  proxy_of: '0x5cfe60177b0422d29583857bfccb83cb7f7790fa'
  copies: 2
  family: c176b149551377458f781c5948264a50
  upgradeable: 'yes'
  admin: '0x4245743e6efaa3895565e5ada28d9d09e254a9aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Install a new gate signer with updateGateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5cfe60177b0422d29583857bfccb83cb7f7790fa'
  file: packages/memecoin/src/captainzCards/CaptainzCards.sol
  lines:
  - 211
  - 212
  has: if (recovered != $._gateSigner) revert InvalidSignature();
  says: the quote's signer is recovered with ECDSA and must equal the stored gate signer
  for:
  - evidence-1
  - justification
  - what
- id: paths
  source: '0x5cfe60177b0422d29583857bfccb83cb7f7790fa'
  file: packages/memecoin/src/captainzCards/CaptainzCards.sol
  line: 119
  has: uint256 nonce = _validatePurchase(quote);
  says: purchaseWithPermit2 validates the signed quote first, as purchase does at line 103
  for:
  - what
- id: signer
  call: '0x0c69ca0579b2e5c8e3c0086d59b114b7a75e6090'
  fn: getGateSigner()(address)
  is: '0xadf13367ac07f0abb0808cc6663c5337102c7102'
  says: the gate signer at the block
  for:
  - what
- id: rotate
  source: '0x5cfe60177b0422d29583857bfccb83cb7f7790fa'
  file: packages/memecoin/src/captainzCards/CaptainzCards.sol
  lines:
  - 145
  - 146
  has: function updateGateSigner(address newGateSigner) external override onlyAdmin validAddress(newGateSigner)
    {
  says: the admin can set a new gate signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x0c69ca0579b2e5c8e3c0086d59b114b7a75e6090'
  fn: getAdmin()(address)
  is: '0x4245743e6efaa3895565e5ada28d9d09e254a9aa'
  says: the admin that can replace the gate signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminlive
  nonce: '0x4245743e6efaa3895565e5ada28d9d09e254a9aa'
  min: 1
  says: the admin account has sent transactions
  for:
  - justification
- id: tx
  tx: '0x3838735081cda65a78e3cdfa0b8573bca317528c9e6876c16e53e3051b1da757'
  to: '0x0c69ca0579b2e5c8e3c0086d59b114b7a75e6090'
  ok: true
  says: a purchaseWithPermit2 call with a signed quote succeeded on 2026-10-31
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c69ca05, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: CaptainzCards purchases need a quote from one gate signer without code;
    the live admin can updateGateSigner; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card sales stop if the quote signer's account moves to real code: all 7 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers this is"
  claims: "fc3a3b39c8bbde1daf2a1714fc0ec16b9282e3ffe255da09367c65b3b5ccd72c"
related: []
---

## What happens

Both purchase functions need a price quote signed with ECDSA by the one gate signer key kept in storage. If that key's account moves to real code, purchases revert until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x5cfe60177b0422d29583857bfccb83cb7f7790fa#code) recovers the quote's signer with ECDSA and reverts unless it is the stored gate signer.
- The admin replaces the gate signer with `updateGateSigner`; a [purchase](https://etherscan.io/tx/0x3838735081cda65a78e3cdfa0b8573bca317528c9e6876c16e53e3051b1da757) on 2026-10-31 used a signed quote.

## Reviewer notes

### Mechanism

purchase and purchaseWithPermit2 (CaptainzCards.sol lines 97-126) both call _validatePurchase first (lines 103 and 119). _validatePurchase (lines 201-213) builds the EIP-712 digest of the quote for msg.sender and the buyer's nonce, recovers it with OpenZeppelin ECDSA.recover and reverts InvalidSignature unless the result equals the stored _gateSigner. There is no ERC-1271 branch. updateGateSigner (lines 145-148) is onlyAdmin and sets a new nonzero signer. At block 26,438,999 the gate signer is 0xadf1...7102 (no code, nonce 0, an off-chain signing key), and the admin, owner and upgrader are all 0x4245...a9aa (no code, nonce 2). The upgrader is not renounced, so the UUPS proxy can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct purchase path without the gate signature: both purchase functions call _validatePurchase (lines 103, 119); no other function credits items.
- Ruled out: an ERC-1271 path for a gate signer with code: _validatePurchase has none (lines 211-212).
- Ruled out: a dead admin: getAdmin returns 0x4245...a9aa at the block, an account with no code that has sent transactions (nonce 2).
- Ruled out: the buyer's own Permit2 signature in purchaseWithPermit2 is checked by Permit2, not here; a buyer can approve the token and call purchase instead.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, the dossier lists no replay and no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
