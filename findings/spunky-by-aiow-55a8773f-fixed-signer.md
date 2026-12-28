---
id: spunky-by-aiow-55a8773f-fixed-signer
format: 2
title: Twin claims check a signer address that is written in the source
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55a8773f00d83c1945c571f3020a6f305ff9dc47'
  name: Spunky_by_AIOW
  code: verified
  code_url: https://etherscan.io/address/0x55a8773f00d83c1945c571f3020a6f305ff9dc47#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4872335a0087853fb2306abc865da2c078fa0149'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the claim signer's account plain until all twins are claimed, or deploy a new claim contract first."
evidence_level: source
checks:
- id: name
  source: '0x55a8773f00d83c1945c571f3020a6f305ff9dc47'
  file: Spunky_by_AIOW.sol
  line: 2355
  has: contract Spunky_by_AIOW is
  says: the contract is named Spunky_by_AIOW
  for:
  - name
- id: claim
  source: '0x55a8773f00d83c1945c571f3020a6f305ff9dc47'
  file: Spunky_by_AIOW.sol
  line: 2434
  has: function clamTwin(bytes memory signature, uint tokenId) public {
  says: clamTwin takes a signature and a token id
  for:
  - what
- id: recover
  source: '0x55a8773f00d83c1945c571f3020a6f305ff9dc47'
  file: Spunky_by_AIOW.sol
  lines:
  - 2446
  - 2455
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner compares signerAddress with the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: declared
  source: '0x55a8773f00d83c1945c571f3020a6f305ff9dc47'
  file: Spunky_by_AIOW.sol
  line: 2359
  has: address private signerAddress = 0x6798c70B983A6A62fac6296C3d9f472fBfb3730A;
  says: the signer is written in its declaration
  for:
  - action
  - justification
  - what
  - action
- id: slot
  storage: '0x55a8773f00d83c1945c571f3020a6f305ff9dc47'
  slot: '0xf'
  is: '0x0000000000000000000000006798c70b983a6a62fac6296c3d9f472fbfb3730a'
  says: slot 15 reads the declared signer address
  for:
  - what
- id: signer-code
  code: '0x6798c70b983a6a62fac6296c3d9f472fbfb3730a'
  is: empty
  says: the signer address holds no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x6798c70b983a6a62fac6296c3d9f472fbfb3730a'
  is: 0
  says: the signer address has sent no transaction
  for:
  - what
- id: gate
  source: '0x55a8773f00d83c1945c571f3020a6f305ff9dc47'
  file: Spunky_by_AIOW.sol
  line: 2436
  has: require(isLaunched, "NFT collection not yet launched");
  says: clamTwin requires isLaunched
  for:
  - what
- id: launched
  call: '0x55a8773f00d83c1945c571f3020a6f305ff9dc47'
  fn: isLaunched()(bool)
  is: 'true'
  says: isLaunched reads true
  for:
  - what
- id: mint
  source: '0x55a8773f00d83c1945c571f3020a6f305ff9dc47'
  file: Spunky_by_AIOW.sol
  line: 2441
  has: super._mint(msg.sender, tokenId);
  says: clamTwin mints the token to the caller
  for:
  - what
- id: "who-sends"
  source: "0x55a8773f00d83c1945c571f3020a6f305ff9dc47"
  file: "Spunky_by_AIOW.sol"
  line: 2441
  has: "super._mint(msg.sender, tokenId);"
  says: "clamTwin acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims check an ECDSA recovery against a signer address written in the declaration;
    that address holds no code. (candidate); the refuter was unsure, with these remarks the reader accepted as wording
    or stated limits: rechecked-later: unclaimed-token signatures held by winners could make this PQ-15; not checkable
    without a log scan.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: clamTwin mints (2434-2441), the signer is declared at 2359 (slot 15 agrees), has no code and nonce 0, and isLaunched reads true."
  claims: "10bef115dadc60b3a6bf6b00e97a808880f78ff80168499feca5b63149be3a43"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "0c8a4a33c30a2f70723b83a7d36db3fdf3f687ad925b083c43b021e252e832df"
related: []
---

## What happens

clamTwin mints a token to a caller who brings an ECDSA signature of one signer written in the code. If its account takes real code, claims fail and claimants can't make it vouch; an EIP-7702 delegation still works. Claims are open at the block.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x55a8773f00d83c1945c571f3020a6f305ff9dc47#code) compares the stored signer with the recovered address.

## Reviewer notes

### Mechanism

clamTwin (check claim) requires verifyAddressSigner (recover) and then mints to the caller (mint); signerAddress is declared with its value (declared) and slot 15 reads it (slot). The signer has no code (signer-code) and nonce 0 (signer-nonce). The claim also requires isLaunched (gate), which reads true (launched). Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- signerAddress is written once, at its declaration (line 2359); a search of the verified source finds no other write.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
