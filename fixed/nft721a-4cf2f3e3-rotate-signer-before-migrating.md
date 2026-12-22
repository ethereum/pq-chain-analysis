---
id: nft721a-4cf2f3e3-rotate-signer-before-migrating
format: 2
title: 'NFT721A: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed mints are off and sold out. If the owner reopens them, a signer with real code breaks them; replace it first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  name: NFT721A
  code: verified
  code_url: https://etherscan.io/address/0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  file: contracts/peking.sol
  line: 249
  has: return signer == recoverSigner(hash, signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  file: contracts/peking.sol
  line: 37
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  fn: signer()(address)
  is: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  says: The signer it keeps in storage is 0x956e09208c07caacab72f2cca39b3ed0769fecc8 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pass-condition
  source: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  file: 'contracts/peking.sol'
  line: 110
  has: 'require(passMintAvailable, "Mint not available!");'
  says: 'passMint needs the pass mint switched on'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: wl-condition
  source: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  file: 'contracts/peking.sol'
  line: 147
  has: 'require(whiteListMintAvailable, "White list mint not available!");'
  says: 'whiteListMint needs the whitelist mint switched on'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-condition
  source: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  file: 'contracts/peking.sol'
  lines:
  - 112
  - 113
  has: 'require( _nextTokenId() + quantity <= maxCount,'
  says: 'Both signed mints need room below maxCount'
  for:
  - what
  - notes
- id: switches-off
  storage: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  slot: '0x11'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'The pass, whitelist and public mint switches are all off'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap
  call: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  fn: 'maxCount()(uint256)'
  is: '2777'
  says: 'The cap is 2777'
  for:
  - what
  - notes
- id: next-id
  storage: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000ad9'
  says: 'The next token id is 2777, so no mint fits under the cap'
  for:
  - what
  - notes
- id: switch-setter
  source: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  file: 'contracts/peking.sol'
  lines:
  - 49
  - 54
  has: 'function setPassMintAvailable(bool _passMintAvailable) public onlyOwner {'
  says: 'The owner can switch the signed mints back on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: cap-setter
  source: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  file: 'contracts/peking.sol'
  lines:
  - 33
  - 34
  has: 'function setMaxCount(uint256 _maxCount) public onlyOwner { maxCount = _maxCount;'
  says: 'The owner can raise the cap'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37'
  fn: 'owner()(address)'
  is: '0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: matchAddressSigner (peking.sol:249) checks stored EOA signer, no 1271; mint switches off and next id 2777 = cap; owner EOA can reopen, setMaxCount, setSigner"
  claims: "bf759db19f427b008d89ae4cdf081b381882dbc5fcbbfa6efb2b0f0dc445e2f9"
related: []
---

## What happens

NFT721A's signed pass and whitelist mints are shut: both are switched off and all 2,777 tokens are minted. The owner can reopen them; then they need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [passMint and whiteListMint](https://etherscan.io/address/0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37#code) need a switch on and room under the cap, and check the stored signer's ECDSA signature.
- [setSigner, the mint switches and setMaxCount](https://etherscan.io/address/0x4cf2f3e3343924a4b804a8a36f76f0043b11ab37#code) replace the signer and reopen the mints; only the owner can call them.
- Both switches are off; the owner is [0xe3fe…c776](https://etherscan.io/address/0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/peking.sol, line 244) recovers a signer on line 249 and tests it on line 249 against the signer it keeps in storage (signer() returns 0x956e09208c07caacab72f2cca39b3ed0769fecc8). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/peking.sol, line 37) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the mint switches (slot 17) are all off, needed at lines 110 and 147, and the next token id (slot 0) is 2777, equal to maxCount(), so no positive quantity fits (line 113). The owner, an account without code that has sent transactions, can reopen them with the switch setters (lines 49, 53) and setMaxCount (line 33); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the switched-off, sold-out signed mints and the owner's setters that reopen them; migration notice and rating stand.
