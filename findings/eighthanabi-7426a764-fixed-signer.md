---
id: eighthanabi-7426a764-fixed-signer
format: 2
title: 'EIGHTHANABI: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  name: EIGHTHANABI
  code: verified
  code_url: https://etherscan.io/address/0x7426a7640f843ce0675b2a7ea82684e792bf466a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x160c2d8e941a7a9a448db73e4acbd4e3d2ffe115'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  file: EIGHTHANABI.sol
  line: 1953
  has: address signer = messagehash.toEthSignedMessageHash().recover(
  says: isMessageValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  file: EIGHTHANABI.sol
  line: 1956
  has: return ethSigner == signer;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  file: EIGHTHANABI.sol
  line: 1828
  has: ethSigner = _ethSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0cecd96249ba92fb8fd2f25898818b58c66c6f86'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  file: 'EIGHTHANABI.sol'
  line: 1850
  has: 'require(!_paused, "8HANABI:: Contract is paused.");'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  fn: '_paused()(bool)'
  is: true
  says: '_paused at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  file: 'EIGHTHANABI.sol'
  lines: [1909, 1910]
  has: 'function pause(bool val) public onlyOwner { _paused = val;'
  says: 'the owner can unpause it with pause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  fn: 'owner()(address)'
  is: '0x160c2d8e941a7a9a448db73e4acbd4e3d2ffe115'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: al-condition
  source: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  file: 'EIGHTHANABI.sol'
  line: 1851
  has: 'require(!_allowlistPaused, "8HANABI:: Allowlist is paused.");'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: al-flag
  call: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  fn: '_allowlistPaused()(bool)'
  is: true
  says: '_allowlistPaused at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: al-setter
  source: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  file: 'EIGHTHANABI.sol'
  lines: [1920, 1921]
  has: 'function ALpause(bool val) public onlyOwner { _allowlistPaused = val;'
  says: 'the owner can unblock the allowlist with ALpause'
  for: [what, evidence-2, notes]
- id: unsigned-mint
  source: '0x7426a7640f843ce0675b2a7ea82684e792bf466a'
  file: 'EIGHTHANABI.sol'
  line: 1885
  has: 'require(_allowlistPaused, "8HANABI:: Allowlist sale is ongoing.");'
  says: 'the unsigned mint runs only while the allowlist sale is paused'
  for: [notes]
- id: "who-sends"
  source: "0x7426a7640f843ce0675b2a7ea82684e792bf466a"
  file: "EIGHTHANABI.sol"
  line: 1873
  has: "_safeMint(msg.sender, _mintAmount);"
  says: "allowlistMint acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (_paused() read; EIGHTHANABI.sol:1850); the owner can reopen it with pause (line 1909); recovery against the signer, no 1271 selector."
  claims: "35f0e59c9b9948ec69ba096fa5fd915e945358ca3cbb62ba5b96e391708c360a"
- who: "parithosh:01a25aa1-836b, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both flags shut allowlistMint; pause() and ALpause() are onlyOwner and the owner holds no code; the deployment-fixed signer 0x0cec\u20266f86 has no code; supply 376 leaves headroom."
  claims: "2cf64633d2b1797275631bd9d6656a1dde5f17eb5b8c621d2d1f19570181dab5"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "24644a7ea9004047e100fc15a3cb82515274ac6c4284e3838b55b2f106f62c15"
related: []
---

## What happens

EIGHTHANABI's allowlistMint checks the ECDSA signature of a signer fixed at deployment and is shut at the block by two flags: the contract is paused and the allowlist sale is paused. If the owner reopens it, a signer with real code breaks it; Allowlisted buyers cannot make it vouch.

## Evidence

- [isMessageValid](https://etherscan.io/address/0x7426a7640f843ce0675b2a7ea82684e792bf466a#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block the contract and its allowlist sale are paused; the owner can reopen it with [pause](https://etherscan.io/address/0x7426a7640f843ce0675b2a7ea82684e792bf466a#code) and [ALpause](https://etherscan.io/address/0x7426a7640f843ce0675b2a7ea82684e792bf466a#code).
- The address recovered in its latest signature check on record is [0x0cec…6f86](https://etherscan.io/address/0x0cecd96249ba92fb8fd2f25898818b58c66c6f86), an account without code.

## Reviewer notes

### Mechanism

isMessageValid (EIGHTHANABI.sol, line 1947) recovers a signer on line 1953 and tests it on line 1956 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. ethSigner is written on line 1828 of EIGHTHANABI.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _paused() and _allowlistPaused() are true at the block, so allowlistMint reverts (lines 1850 and 1851). The owner, an account without code that has sent transactions, can reopen it with pause (line 1909) and ALpause (line 1920); the path is not closed for good. Noted: unpausing alone, with the allowlist sale still paused, opens the unsigned mint (line 1885 requires _allowlistPaused; its sale start is set and past).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-09: a second reading of the #391 wording adds _allowlistPaused, the second flag allowlistMint needs; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
