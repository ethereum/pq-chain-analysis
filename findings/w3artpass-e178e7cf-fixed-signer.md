---
id: w3artpass-e178e7cf-fixed-signer
format: 2
title: 'W3artPass: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c'
  name: W3artPass
  code: verified
  code_url: https://etherscan.io/address/0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c'
  file: weart.sol
  line: 145
  has: return hash.toEthSignedMessageHash().recover(v, r, s) == signer;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c'
  file: weart.sol
  line: 33
  has: address constant signer = 0x6a6b0c3D0c9123777eA2bF2e6344071a18da3c42;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c'
  file: 'weart.sol'
  line: 62
  has: 'require(isFreeMintActive, "Free mint is not active");'
  says: 'freeMint needs the free mint active before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c'
  fn: 'isFreeMintActive()(bool)'
  is: 'false'
  says: 'The free mint is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c'
  file: 'weart.sol'
  line: 138
  has: 'function toggleFreeMintStatus() external onlyOwner {'
  says: 'The owner can turn the free mint on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c'
  fn: 'owner()(address)'
  is: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  says: 'The owner can reopen the free mint'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  min: 181
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: "who-sends"
  source: "0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c"
  file: "weart.sol"
  line: 69
  has: "require(_verifySignature(keccak256(abi.encodePacked(\"w3free\", msg.sender, maxMintsFree)), v, r, s), \"Invalid sig\");"
  says: "freeMint acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: signer-const
  bytecode: "0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c"
  has: "736a6b0c3d0c9123777ea2bf2e6344071a18da3c42"
  says: "the code pushes the constant signer 0x6a6b...3c42"
  for: [what, justification, notes]
- id: signer-code
  code: '0x6a6b0c3d0c9123777ea2bf2e6344071a18da3c42'
  is: empty
  says: 'the signer has no code: an ECDSA key controls it'
  for:
  - what
  - justification
  - action
  - notes
- id: signer-nonce
  nonce: '0x6a6b0c3d0c9123777ea2bf2e6344071a18da3c42'
  is: '0'
  says: 'the signer account has sent no transaction'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: freeMint needs isFreeMintActive (weart.sol:62), off; owner without code can toggle it; signer is a constant (line 33)"
  claims: "6e6e00b3a8d2cc88858839fca6bccaa5fdb2d6855bd132c387063495809dc67b"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: weart.sol:33 fixes the signer; freeMint recovers it (line 145) and needs isFreeMintActive (off); owner (nonce 181) can toggle; signer has no code; no 1271 path"
  claims: "7b9a508bf4255907d52f3f1cd962e270f4cdca301d5ad4e71f099221a60acb23"
related: []
---

## What happens

W3artPass' freeMint is dormant: the free mint is off. The owner can turn it on; then mints need the fixed signer's ECDSA signature, and fail if that signer takes real code. Claimants cannot make it vouch; a 7702 delegation still works. The signer cannot be replaced, so only a new contract avoids it.

## Evidence

- [freeMint](https://etherscan.io/address/0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c#code) needs the free mint active, then checks an ECDSA signature against a signer fixed at deployment.
- [toggleFreeMintStatus](https://etherscan.io/address/0xe178e7cf58ca08432e064c472f4b5dc7bf342c2c#code) turns the free mint on; only the owner can call it. No function replaces the signer.
- The free mint is off; the owner is [0x3ff9…ce3e](https://etherscan.io/address/0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (weart.sol, line 144) recovers a signer on line 145 and tests it on line 145 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 33 of weart.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isFreeMintActive is false and freeMint (line 62) needs it true; the public mint is paid, a different act. The owner, an account without code that has sent transactions, can call toggleFreeMintStatus (line 138); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the free mint that is off and the owner's toggleFreeMintStatus that reopens it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-29: screened for a reader: a check ties the signer to the contract (#209).
