---
id: hzntoken-09f795cd-fixed-signer
format: 2
title: 'HZN mint key must stay an EOA or delegation: it cannot be replaced'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  name: HZNToken
  code: verified
  code_url: https://etherscan.io/address/0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7684cf162df806cb31dc72ca337aba68ebfed69'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy a new contract with another signer first."
evidence_level: source
checks:
- id: signer
  source: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  file: HZN.sol
  line: 44
  has: address constant SIGNER = 0x8983B079f9bD27F6Aec4bd637016b22b0E80D729;
  says: the signing key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  file: HZN.sol
  lines:
  - 215
  - 218
  has: require(signer == SIGNER
  says: the signature is recovered with ECDSA and must equal the constant
  for:
  - evidence-1
  - justification
  - what
- id: settime
  source: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  file: HZN.sol
  lines:
  - 125
  - 131
  has: function setMintTime(
  says: the owner can change both mint times
  for:
  - what
- id: times
  call: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  fn: whitelistBatchTime()(uint256)
  is: '1920736800'
  says: the whitelist mint opens in 2030
  for:
  - what
- id: owner
  call: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  fn: owner()(address)
  is: '0xF7684CF162Df806Cb31DC72CA337Aba68eBFeD69'
  says: the owner is a live address with no code
  for:
  - what
- id: waittime
  call: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  fn: waitlistBatchTime()(uint256)
  is: 1920736800
  says: the wait-list mint opens at timestamp 1,920,736,800 (2030)
  for:
  - what
- id: "who-sends"
  source: "0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4"
  file: "HZN.sol"
  line: 76
  has: "_safeMint(msg.sender, 1);"
  says: "whitelistMint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
- id: uses-wl
  source: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  file: HZN.sol
  line: 71
  has: signerIsValid(HASH_1, _signature)
  says: whitelistMint requires the signature to recover the constant signer
  for:
  - what
  - evidence-1
  - justification
- id: uses-wait
  source: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  file: HZN.sol
  line: 83
  has: signerIsValid(HASH_2, _signature)
  says: waitListMint requires the signature to recover the constant signer
  for:
  - what
  - justification
- id: team-mint
  source: '0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4'
  file: HZN.sol
  lines:
  - 91
  - 96
  has: function teamMint(uint256 _quantity)
  says: teamMint is onlyOwner and mints without a signature
  for:
  - what
  - notes
- id: owner-code
  code: '0xf7684cf162df806cb31dc72ca337aba68ebfed69'
  is: empty
  says: 'the owner has no code'
  for:
  - what
- id: owner-nonce
  nonce: '0xf7684cf162df806cb31dc72ca337aba68ebfed69'
  min: 1
  says: 'the owner is an account that sends transactions'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09f795cd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: teamMint is onlyOwner with no signature; say ''public mints'' need the signature (the
    card was edited after this answer)'
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HZN: the public mints need a signature from one key fixed in the code (no setter); the owner''s
    team mint does not; both mint times are 2030: PQ-17 INFORMATIONAL under fixed-signer rather than rotate-signer.
    The refuter objected that the owner''s team mint needs no signature, and the reviewer that the wait-list time
    had no check; both corrected (text, check waittime).'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both mint times read 1920736800 (2030) via whitelistBatchTime and waitlistBatchTime checks; SIGNER is a constant (HZN.sol:44, 218), no setter or ERC-1271 path; setMintTime is owner-only."
  claims: "98f15d5e77afd76afc9eaaf1657c3db3ef6a3d68b257589b771c50d504ff97df"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HZN.sol:44 fixes SIGNER; whitelistMint and waitListMint recover it (lines 71, 83), teamMint is onlyOwner unsigned; owner (nonce 68) only sets the 2030 mint times; no setter or 1271 path"
  claims: "953b19618c0ed39be6bd908e9c78eadefc22ae204033c6cdb9d7851476cd94bf"
related: []
---

## What happens

HZN's public mints need a signature from one key written into its code; the owner's team mint does not. If that key takes real code, its signatures stop counting and nothing can set another key. Minters cannot make it vouch. Both mint times are set to 2030; the owner can change them.

## Evidence

- [The signer is a constant](https://etherscan.io/address/0x09f795cd8d4074e00c7b75b75cc33ca5d53f79c4#code) and every signed mint recovers the signature against it.

## Reviewer notes

### Mechanism

whitelistMint and waitListMint use signerIsValid (HZN.sol 211-220): ECDSA recover of the hash of (contract, batch, msg.sender) must equal the constant SIGNER (line 44). No setter exists for SIGNER; only a redeployment changes it. Owner-only setMintTime (125-131) sets when the mints open; teamMint (91-97) mints without a signature. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: signerIsValid only calls recover (lines 215-218).
- Ruled out: a setter for the signer: none in the source; SIGNER is a constant.
- Ruled out: the signer today is an EOA with nonce 0 at the block, so nothing has moved yet.
- Ruled out: direct path: teamMint lets the owner mint without a signature, but buyers have no unsigned path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: the action is filled in; who holds the key does not change it.
- 2026-12-29: screened for a reader: the check on the fixed signer now backs the action (#209).
