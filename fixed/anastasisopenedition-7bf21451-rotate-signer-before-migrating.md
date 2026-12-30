---
id: anastasisopenedition-7bf21451-rotate-signer-before-migrating
format: 2
title: 'AnastasisOpenEdition: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Minting is closed. If an admin reopens it, a signer with real code breaks free mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  name: AnastasisOpenEdition
  code: verified
  code_url: https://etherscan.io/address/0x7bf214516e5222af140de66d1869c73d6e9fd01d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signer's account moves to real code, have an admin name another key with setSigner.
evidence_level: source
checks:
- id: recover
  source: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  file: AnastasisAct2Mint.sol
  line: 70
  has: ecrecover(
  says: mintAllowed recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  file: AnastasisAct2Mint.sol
  line: 79
  has: _biddersHasMinted[msg.sender]
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  file: AnastasisAct2Mint.sol
  lines: [62, 64]
  has: '_signer = signer;'
  says: setSigner, admin only, writes the signer
  for:
  - action
  - justification
  - what
- id: holder-rotates
  call: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  data: '0x6c19e7830000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0x48cb02f24a829f87e57de61f052040dbafa5cb60'
  is: '0x'
  says: the deployer, an admin, names a new signer by a direct call at the block
  for:
  - action
  - justification
- id: stranger-refused
  call: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  data: '0x6c19e7830000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0x7777777777777777777777777777777777777713'
  reverts_with: 'Only Admins can set signer'
  says: another account's call is refused
  for:
  - action
  - justification
- id: signer-code
  code: '0x66806e42191e65968cd520d2615566e24368ef12'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  file: 'AnastasisAct2Mint.sol'
  line: 118
  has: 'require(_mintOpened, "Mint closed");'
  says: getFreeMint, the signed entry, reverts unless minting is open
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  fn: '_mintOpened()(bool)'
  is: false
  says: At the block _mintOpened() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  file: 'AnastasisAct2Mint.sol'
  lines:
  - 57
  - 59
  has: 'require(_isAdmin[msg.sender]);'
  says: toggleMintOpened reopens minting and needs an admin
  for:
  - what
  - evidence-2
  - notes
- id: admin-mapping
  source: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  file: 'AnastasisAct2Mint.sol'
  line: 24
  has: 'mapping (address => bool) _isAdmin;'
  says: admins are kept in the _isAdmin mapping, the ninth state slot (8)
  for:
  - notes
- id: admin-deployer
  storage: '0x7bf214516e5222af140de66d1869c73d6e9fd01d'
  slot: '0x0bf992fd9ac532b86ac9b1d05d6b992079f71a7f4bae95d4c2bfea5eaefb9767'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the deployer 0x48cb...cb60 is still an admin, since its _isAdmin entry is 1
  for:
  - what
  - evidence-2
  - notes
- id: deployer-code
  code: '0x48cb02f24a829f87e57de61f052040dbafa5cb60'
  is: 'empty'
  says: the deployer is an account without code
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
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getFreeMint requires _mintOpened (line 118), which is false; toggleMintOpened needs an admin (lines 57-59), and the deployer's _isAdmin entry (mapping at slot 8) is 1 at the block; the deployer has no code. Every claim is backed."
  claims: "257e29e5d91671debf9b33cfc93874aaeebf81202e140e60e7baf7d82e3db20c"
related: []
---

## What happens

AnastasisOpenEdition checks the signer's ECDSA signature for free mints, but minting is closed. An admin can reopen it; then a signer that takes real code breaks free mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintAllowed](https://etherscan.io/address/0x7bf214516e5222af140de66d1869c73d6e9fd01d#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setSigner and toggleMintOpened](https://etherscan.io/address/0x7bf214516e5222af140de66d1869c73d6e9fd01d#code) change the signer and reopen minting, which is closed; only an admin can call them.
- The address recovered in its latest signature check on record is [0x6680…ef12](https://etherscan.io/address/0x66806e42191e65968cd520d2615566e24368ef12), an account without code.

## Reviewer notes

### Mechanism

mintAllowed (AnastasisAct2Mint.sol, line 67) recovers a signer on line 70 and tests it on line 79 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (AnastasisAct2Mint.sol, lines 62-64, admin only) writes it; the deployer, an admin, calls it directly at the block and another account is refused. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _mintOpened() is false, so getFreeMint, the signed entry, reverts at line 118. toggleMintOpened (lines 57-59) needs an admin; the deployer 0x48cb...cb60, an account without code that has sent transactions, is still one (its _isAdmin entry, slot 8 of the mapping, is 1); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: back from fixed/ (#6053): its action names a function that checks the signature, not one that replaces the signer.
- 2026-12-28: re-read: the action named the mint, not the setter; an admin's setSigner replaces the signer by a direct call, so the card is covered and returns to fixed/.
