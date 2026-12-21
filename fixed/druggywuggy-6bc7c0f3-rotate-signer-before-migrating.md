---
id: druggywuggy-6bc7c0f3-rotate-signer-before-migrating
format: 2
title: Druggy Wuggy presale signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints stop if the signer key's account takes real code; the owner can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa'
  name: DruggyWuggy
  code: verified
  code_url: https://etherscan.io/address/0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x565787b2b3e0d27ea0a3512ff0c19e74fcc8bb3a'
value:
  usd: 108
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setWhiteListSigningAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa'
  file: contracts/DruggyWuggy.sol
  lines:
  - 139
  - 149
  has: whiteListSigningAddress ==
  says: in presale, mint requires the recovered signer to equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa'
  file: contracts/DruggyWuggy.sol
  line: 139
  has: if(state == Status.PRESALE) {
  says: the signature is checked only in the presale phase
  for:
  - what
- id: setter
  source: '0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa'
  file: contracts/DruggyWuggy.sol
  lines:
  - 60
  - 62
  has: function setWhiteListSigningAddress(address _signingAddress) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - justification
- id: salestate
  source: '0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa'
  file: contracts/DruggyWuggy.sol
  lines:
  - 64
  - 66
  has: function setSaleState(uint newState) external onlyOwner {
  says: the owner can set the sale phase
  for:
  - what
- id: state
  call: '0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa'
  fn: state()(uint8)
  is: '2'
  says: the sale is in its public phase (SALE)
  for:
  - what
- id: signer
  call: '0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa'
  fn: whiteListSigningAddress()(address)
  is: '0xc429c9a7db096b4e5795d280a203f8dbc284c9d7'
  says: the stored signer is set
  for:
  - what
- id: owner
  call: '0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa'
  fn: owner()(address)
  is: '0x565787b2b3e0d27ea0a3512ff0c19e74fcc8bb3a'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x565787b2b3e0d27ea0a3512ff0c19e74fcc8bb3a'
  is: 10
  says: the owner account has sent transactions
  for:
  - notes
- id: signercode
  code: '0xc429c9a7db096b4e5795d280a203f8dbc284c9d7'
  is: empty
  says: the signer has no code yet
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6bc7c0f3-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: mint (DruggyWuggy.sol lines 131-154) checks the signature only when state is PRESALE (line 139):
    it recovers an eth-signed hash of msg.sender with OpenZeppelin ECDSA and requires it to equal whiteListSigningAddress
    (lines 140-149). The owner replaces the signer with setWhiteListSigningAddress (lines 60-62) and sets the phase
    with setSaleState (lines 64-66). At the block, state is 2 (SALE), so mints need no signature; the owner is an
    account with no code and nonce 10, the signer an account with no code and nonce 6. INFORMATIONAL PQ-17 (was
    LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing source and node checks (presale-only signer recovery, owner-settable signer and phase, state SALE, live owner); PQ-17 migration-notice at INFORMATIONAL with liveness impact and a rotate action follows the rules."
  claims: "6a406047414528a4e86b5fd10d5e33f0e7e56a2053f37dc84d7ae80b21e84648"
related: []
---

## What happens

In presale, this NFT mint accepts a buyer only with a signature recovered to the stored whitelist signer. The sale is in its public phase, needing no signature; the owner can reopen presale. If the signer's account takes real code, presale mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x6bc7c0f34f777e0ef53546d170b07a20d4168ffa#code) recovers the buyer's whitelist signature and compares it with whiteListSigningAddress.

## Reviewer notes

### Mechanism

mint (DruggyWuggy.sol lines 131-154) checks the signature only when state is PRESALE (line 139): it recovers an eth-signed hash of msg.sender with OpenZeppelin ECDSA and requires it to equal whiteListSigningAddress (lines 140-149). The owner replaces the signer with setWhiteListSigningAddress (lines 60-62) and sets the phase with setSaleState (lines 64-66). At the block, state is 2 (SALE), so mints need no signature; the owner is an account with no code and nonce 10, the signer an account with no code and nonce 6.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: mint compares the recovered address directly (lines 140-149).
- Ruled out: a closed path: the owner is a live account and setSaleState can reopen presale.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA through a plain staticcall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
