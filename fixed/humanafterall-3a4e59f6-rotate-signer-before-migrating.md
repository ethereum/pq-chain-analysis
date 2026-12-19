---
id: humanafterall-3a4e59f6-rotate-signer-before-migrating
format: 2
title: 'HumanAfterAll: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The mint window has closed. If the owner reopens it, a signer with real code breaks mints; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a4e59f60b43078042602c2275338fd005c34095'
  name: HumanAfterAll
  code: verified
  code_url: https://etherscan.io/address/0x3a4e59f60b43078042602c2275338fd005c34095#code
  copies: 1
  upgradeable: 'no'
  admin: '0x16e23099cca4092c6c7ea3a56506af6dcc58383a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setFaceSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3a4e59f60b43078042602c2275338fd005c34095'
  file: src/HumanAfterAll.sol
  line: 119
  has: address recovered = ECDSA.recover(digest, signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3a4e59f60b43078042602c2275338fd005c34095'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3a4e59f60b43078042602c2275338fd005c34095'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3a4e59f60b43078042602c2275338fd005c34095'
  file: src/HumanAfterAll.sol
  line: 120
  has: if (recovered == address(0) || recovered != faceSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3a4e59f60b43078042602c2275338fd005c34095'
  file: src/HumanAfterAll.sol
  line: 126
  has: function setFaceSigner
  says: setFaceSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3a4e59f60b43078042602c2275338fd005c34095'
  fn: faceSigner()(address)
  is: '0x760db70f4285600aaf20de96e45c2cc872eb622e'
  says: The signer it keeps in storage is 0x760db70f4285600aaf20de96e45c2cc872eb622e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x760db70f4285600aaf20de96e45c2cc872eb622e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x3a4e59f60b43078042602c2275338fd005c34095'
  file: src/HumanAfterAll.sol
  line: 109
  has: if (!_mintWindowActive()) revert MintNotOpen();
  says: mint runs only while the mint window is open, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-rule
  source: '0x3a4e59f60b43078042602c2275338fd005c34095'
  file: src/HumanAfterAll.sol
  line: 97
  has: return mintClosesAt != 0 && block.timestamp < mintClosesAt;
  says: The window is open only before mintClosesAt
  for:
  - what
  - evidence-1
  - notes
- id: window-closed
  call: '0x3a4e59f60b43078042602c2275338fd005c34095'
  fn: mintClosesAt()(uint256)
  is: 1777079555
  says: The window closed at 1,777,079,555, before the block's timestamp of 1,794,969,479
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0x3a4e59f60b43078042602c2275338fd005c34095'
  file: src/HumanAfterAll.sol
  lines:
  - 76
  - 80
  has: function setMintOpen() external onlyOwner {
  says: The owner can open a new 24-hour window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x3a4e59f60b43078042602c2275338fd005c34095'
  fn: owner()(address)
  is: '0x16e23099cca4092c6c7ea3a56506af6dcc58383a'
  says: The owner can reopen the window and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x16e23099cca4092c6c7ea3a56506af6dcc58383a'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: The owner is a key-held account with an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x16e23099cca4092c6c7ea3a56506af6dcc58383a'
  min: 1
  says: The owner's transaction count at the block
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
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: mintClosesAt 1777079555 is before the block time; owner (EIP-7702 delegated, nonce 286) can setMintOpen and setFaceSigner"
  claims: "fb29cf14b3fbba5fac1b3fce0a2a612f058134678b08f89b44f2ec075dd85b98"
related: []
---

## What happens

HumanAfterAll's mint, its only signed function, is closed: its 24-hour window ended. The owner can open a new one; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x3a4e59f60b43078042602c2275338fd005c34095#code) runs only while the mint window is open, then checks an ECDSA signature against the stored signer.
- [setMintOpen and setFaceSigner](https://etherscan.io/address/0x3a4e59f60b43078042602c2275338fd005c34095#code) open a new window and replace the signer; only the owner can call them.
- The window closed at 1,777,079,555; the owner is [0x16e2…383a](https://etherscan.io/address/0x16e23099cca4092c6c7ea3a56506af6dcc58383a), a key-held account with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

mint (src/HumanAfterAll.sol, line 104) recovers a signer on line 119 and tests it on line 120 against the signer it keeps in storage (faceSigner() returns 0x760db70f4285600aaf20de96e45c2cc872eb622e). Neither isValidSignature selector is in the code, so that account is never asked. setFaceSigner (src/HumanAfterAll.sol, line 126) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintClosesAt() is 1,777,079,555, before the block's timestamp of 1,794,969,479, and mint (line 109) needs the window open (line 97). The owner, a key-held account with an EIP-7702 delegation and nonce 286, can open a new window with setMintOpen (line 76); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed mint window and the owner's setMintOpen that reopens it; migration notice and rating stand.
