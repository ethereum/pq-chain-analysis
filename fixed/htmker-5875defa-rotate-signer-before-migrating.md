---
id: htmker-5875defa-rotate-signer-before-migrating
format: 2
title: 'HTMKER: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The playlist mint is paused and closed. If reopened, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  name: HTMKER
  code: verified
  code_url: https://etherscan.io/address/0x5875defac79f871f25f1335f8048a3ceb023ca17#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb42ff61473ccfdafcc0eda4bc76abab24740a633'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  file: src/HTMKER.sol
  line: 153
  has: .recover(_sig);
  says: playlistMintOwner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  file: src/HTMKER.sol
  line: 155
  has: if(sig_recover != signer) revert InvalidSignatureError();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  file: src/HTMKER.sol
  line: 191
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  fn: signer()(address)
  is: '0xe8166b2728f29956fbae6601ebceb9e81195fb2c'
  says: The signer it keeps in storage is 0xe8166b2728f29956fbae6601ebceb9e81195fb2c at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe8166b2728f29956fbae6601ebceb9e81195fb2c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  file: src/HTMKER.sol
  lines:
  - 163
  - 164
  has: if(!whitelistminting) revert PlaylistMintClosedError();
  says: playlistMint reverts while the contract is paused or the playlist mint is closed
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: paused
  call: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  fn: paused()(bool)
  is: 'true'
  says: The contract is paused at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: playlist-closed
  call: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  fn: whitelistminting()(bool)
  is: 'false'
  says: The playlist mint is closed at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: owner-only-twin
  source: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  file: src/HTMKER.sol
  line: 145
  has: bytes calldata _sig) public payable callerIsUser onlyOwner {
  says: The other signed function, playlistMintOwner, only the owner can call
  for:
  - what
  - evidence-1
  - notes
- id: pause-setter
  source: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  file: src/HTMKER.sol
  lines:
  - 103
  - 104
  has: paused = !paused;
  says: The owner can unpause
  for:
  - what
  - action
  - evidence-2
  - notes
- id: playlist-setter
  source: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  file: src/HTMKER.sol
  lines:
  - 109
  - 110
  has: whitelistminting = !whitelistminting;
  says: The owner can open the playlist mint
  for:
  - what
  - action
  - evidence-2
  - notes

- id: owner
  call: '0x5875defac79f871f25f1335f8048a3ceb023ca17'
  fn: owner()(address)
  is: '0xb42ff61473ccfdafcc0eda4bc76abab24740a633'
  says: The owner can reopen the sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xb42ff61473ccfdafcc0eda4bc76abab24740a633'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xb42ff61473ccfdafcc0eda4bc76abab24740a633'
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
  note: "tools/verify_card.py, another model, from --prepare: paused=true and whitelistminting=false; playlistMint (HTMKER.sol:160-169) reverts then recovers vs signer; owner flipPause/flipPlaylistMint/setSigner"
  claims: "e953776c433ae7b5da1f47eed0d641d188694fa44b2a767f26da43e1893ff27a"
related: []
---

## What happens

HTMKER's playlist mint is dormant: the contract is paused and the playlist mint closed; its other signed mint is owner-only. The owner can reopen it; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [playlistMint](https://etherscan.io/address/0x5875defac79f871f25f1335f8048a3ceb023ca17#code) reverts while paused or closed, then checks an ECDSA signature against the stored signer; playlistMintOwner is owner-only.
- [flipPause, flipPlaylistMint and setSigner](https://etherscan.io/address/0x5875defac79f871f25f1335f8048a3ceb023ca17#code) unpause, open the playlist mint and replace the signer; only the owner can call them.
- It is paused with the playlist mint closed; the owner is [0xb42f…a633](https://etherscan.io/address/0xb42ff61473ccfdafcc0eda4bc76abab24740a633), an account without code.

## Reviewer notes

### Mechanism

playlistMintOwner (src/HTMKER.sol, line 145) recovers a signer on line 153 and tests it on line 155 against the signer it keeps in storage (signer() returns 0xe8166b2728f29956fbae6601ebceb9e81195fb2c). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/HTMKER.sol, line 191) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signature path is dormant: playlistMint reverts because paused() is true and whitelistminting() is false; playlistMintOwner is owner-only. The owner (no code, 139 transactions) can flip both with flipPause and flipPlaylistMint.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the pause and the closed playlist mint and how it reopens; migration notice and rating stand.
