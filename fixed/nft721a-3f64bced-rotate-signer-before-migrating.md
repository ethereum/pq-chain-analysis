---
id: nft721a-3f64bced-rotate-signer-before-migrating
format: 2
title: 'NFT721A: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'whiteListReserveAvailable and waitListReserveAvailable are both false; the owner can set either back to true.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  name: NFT721A
  code: verified
  code_url: https://etherscan.io/address/0x3f64bced4cc5e47f2262791d4e1caedabac59bb9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfbbdbe3bd9d7de6392f3c07e1fe5154e5bf7d8e0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 63
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  file: contracts/producerC.sol
  line: 307
  has: return signer == recoverSigner(hash, signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  file: contracts/producerC.sol
  line: 46
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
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
- id: wl-condition
  source: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  file: 'contracts/producerC.sol'
  line: 98
  has: 'require(whiteListReserveAvailable, "White list reserve not available!");'
  says: 'whiteListReserve needs whiteListReserveAvailable true, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: wait-condition
  source: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  file: 'contracts/producerC.sol'
  line: 132
  has: 'require(waitListReserveAvailable, "Wait list reserve not available!");'
  says: 'waitListReserve needs waitListReserveAvailable true, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: flags-zero
  storage: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  slot: 13
  is: '0x0000000000000000000000000000000000000000000000000000000001000000'
  says: 'Both low bytes of slot 13 (whiteListReserveAvailable, waitListReserveAvailable) are 0x00 at the block'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: wl-setter
  source: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  file: 'contracts/producerC.sol'
  line: 50
  has: 'function setWhiteListReserveAvailable(bool _whiteListReserveAvailable) public onlyOwner {'
  says: 'The owner can set whiteListReserveAvailable true'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: wait-setter
  source: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  file: 'contracts/producerC.sol'
  line: 54
  has: 'function setWaitListReserveAvailable(bool _waitListReserveAvailable) public onlyOwner {'
  says: 'The owner can set waitListReserveAvailable true'
  for:
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x3f64bced4cc5e47f2262791d4e1caedabac59bb9'
  fn: 'owner()(address)'
  is: '0xfbbdbe3bd9d7de6392f3c07e1fe5154e5bf7d8e0'
  says: 'The owner can set either flag true'
  for:
  - action
  - evidence-2
  - notes
- id: owner-code
  code: '0xfbbdbe3bd9d7de6392f3c07e1fe5154e5bf7d8e0'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - notes
- id: owner-nonce
  nonce: '0xfbbdbe3bd9d7de6392f3c07e1fe5154e5bf7d8e0'
  min: 1
  says: 'The owner''s transaction count at the block'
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
  note: "tools/verify_card.py, another model, from --prepare: both reserve flags are false in slot 13 and gate the only callers of matchAddressSigner (producerC.sol:98,132); setters and setSigner are onlyOwner, owner a codeless EOA"
  claims: "728e845fa4dd2ac7c6603d94f2397005bedb342a59be67421ca041b353d3947c"
related: []
---

## What happens

NFT721A's two signed reservation functions are dormant: whiteListReserveAvailable and waitListReserveAvailable are both false, so each reverts first. The owner can set either back to true. A signer whose account later takes real code has its signature refused; EIP-7702 delegations still work.

## Evidence

- [whiteListReserve and waitListReserve](https://etherscan.io/address/0x3f64bced4cc5e47f2262791d4e1caedabac59bb9#code) each require their own available flag, both false at the block.
- [setWhiteListReserveAvailable and setWaitListReserveAvailable](https://etherscan.io/address/0x3f64bced4cc5e47f2262791d4e1caedabac59bb9#code) set the flags; only the owner can call them.
- The signer at the block is [0x956e…ecc8](https://etherscan.io/address/0x956e09208c07caacab72f2cca39b3ed0769fecc8), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/producerC.sol, line 302) recovers a signer on line 307 and tests it on line 307 against the signer it keeps in storage (signer() returns 0x956e09208c07caacab72f2cca39b3ed0769fecc8). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/producerC.sol, line 46) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whiteListReserveAvailable and waitListReserveAvailable (slot 13, both low bytes 0x00) are false, and both whiteListReserve (line 98) and waitListReserve (line 132) revert on their available flag before matchAddressSigner runs. The owner, an account without code that has sent transactions, can set either flag true with setWhiteListReserveAvailable (line 50) or setWaitListReserveAvailable (line 54); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states both reserve-available flags are false and the owner's setters that reopen them and how it reopens; migration notice and rating stand.
