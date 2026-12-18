---
id: rogbotkingdom-04eeb930-rotate-signer-before-migrating
format: 2
title: Mint ticket signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint tickets are recovered with ECDSA only; the owner can replace the stored signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04eeb930cc99eb4b45777c8b3636d67b582624dc'
  name: RogbotKingdom
  code: verified
  code_url: https://etherscan.io/address/0x04eeb930cc99eb4b45777c8b3636d67b582624dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7f12a276d52331f8907555ae0a80c22d539c8f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x04eeb930cc99eb4b45777c8b3636d67b582624dc'
  file: contracts/ext/WithSignatureControl.sol
  line: 38
  has: return signer == hash.recover(_signature);
  says: the stored signer is compared with the ECDSA recovery of the signature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x04eeb930cc99eb4b45777c8b3636d67b582624dc'
  file: contracts/ext/WithSignatureControl.sol
  lines:
  - 23
  - 25
  has: function updateSignerAddress(address _address) external onlyOwner
  says: the owner replaces the signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x04eeb930cc99eb4b45777c8b3636d67b582624dc'
  fn: owner()(address)
  args: []
  is: '0xF7F12A276d52331f8907555aE0A80C22D539c8F0'
  says: the owner is this account
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x04eeb930cc99eb4b45777c8b3636d67b582624dc'
  fn: signerAddress()(address)
  args: []
  is: '0xc2ccba0b95d4dd4e7515e1522206e6a5dff6cfed'
  says: the signer the contract reads now
  for:
  - what
- id: state
  call: '0x04eeb930cc99eb4b45777c8b3636d67b582624dc'
  fn: state()(uint8)
  args: []
  is: 0
  says: the sale state reads 0
  for:
  - what
- id: signercode
  code: '0xc2ccba0b95d4dd4e7515e1522206e6a5dff6cfed'
  is: empty
  says: the signer the contract reads now has no code
  for:
  - what
- id: signernonce
  nonce: '0xc2ccba0b95d4dd4e7515e1522206e6a5dff6cfed'
  is: 0
  says: the signer the contract reads now has sent no transaction
  for:
  - what
- id: mintguard
  source: '0x04eeb930cc99eb4b45777c8b3636d67b582624dc'
  file: contracts/RogbotKingdom.sol
  line: 78
  has: ProjectState.PioneerSale == state
  says: mint requires the sale state to be one of three values
  for:
  - what
- id: setstate
  source: '0x04eeb930cc99eb4b45777c8b3636d67b582624dc'
  file: contracts/ext/WithStateControl.sol
  line: 23
  has: function updateProjectState(ProjectState _newState) external onlyOwner
  says: the owner sets the state
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x04eeb930, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Mint tickets are recovered with ECDSA only; the owner can replace the stored
    signer.; the refuter was agree, with no objections. The wording the refuter or reviewer remarked on was fixed
    by the author after that answer and the reviewer accepts it later, so no new refuter was run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sale state 0 (Prepare) and mint's 1/3/5 guard (RogbotKingdom.sol:78, enum in WithStateControl.sol) are read; signer read, no code, nonce 0; updateSignerAddress is onlyOwner."
  claims: "ca3a11ba4492a987c469aeec5441a8a66d9dc0a24cd212a63be7606cefc4c440"
related: []
---

## What happens

Mint compares a stored signer with the ECDSA recovery of a ticket; the owner can replace that signer. At the block the sale state reads 0, and mint needs state 1, 3 or 5; the owner sets the state. The current signer has no code and no transaction.

## Evidence

- [isSignedBySigner](https://etherscan.io/address/0x04eeb930cc99eb4b45777c8b3636d67b582624dc#code) compares the stored signer with the ECDSA recovery of the signature.

## Reviewer notes

### Mechanism

ecdsa: the ticket check returns whether the stored signer equals the ECDSA recovery; no ERC-1271 call appears in it. setter and owner: the owner-only setter replaces the signer and owner reads an account. signer, signercode, signernonce: the current signer's code and nonce. state: the sale state value. mintguard, setstate: mint needs one of three states and the owner sets it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signercode and signernonce show the signer read by signer has no code and sent nothing at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
