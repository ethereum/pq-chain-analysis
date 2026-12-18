---
id: acesfantasyfootballpass-37297193-rotate-signer-before-migrating
format: 2
title: 'AcesFantasyFootballPass: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Allowlist minting is off. If the owner turns it on, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  name: AcesFantasyFootballPass
  code: verified
  code_url: https://etherscan.io/address/0x37297193da5988b5db37a18f78468f368aeff7b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a42868dd71611634166fac0cc8a527f938e49f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  file: contracts/MintpassValidator.sol
  line: 34
  has: address signer = ECDSA.recover(digest, signature);
  says: validateMintpass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  file: contracts/MintpassValidator.sol
  line: 37
  has: signer == SIGNER_WALLET,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  file: contracts/AcesFantasyFootballPass.sol
  line: 256
  has: function setSignerWallet
  says: setSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  fn: SIGNER_WALLET()(address)
  is: '0x113b34712bc6eb20628d457652b8186af8df8d8b'
  says: The signer it keeps in storage is 0x113b34712bc6eb20628d457652b8186af8df8d8b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x113b34712bc6eb20628d457652b8186af8df8d8b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: allowlist-condition
  source: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  file: '/contracts/AcesFantasyFootballPass.sol'
  lines:
  - 131
  - 134
  has: 'allowlistMintEnabled == true,'
  says: allowlistMint, the only caller of validateMintpass, runs only when allowlist minting is enabled
  for:
  - what
  - justification
  - notes
- id: allowlist-flag
  call: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  fn: 'allowlistMintEnabled()(bool)'
  is: false
  says: Allowlist minting is off at the block, so signed mints revert
  for:
  - what
  - evidence-2
  - notes
- id: allowlist-setter
  source: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  file: '/contracts/AcesFantasyFootballPass.sol'
  lines:
  - 203
  - 207
  has: 'allowlistMintEnabled = _allowlistMintEnabled;'
  says: The owner can turn allowlist minting on with setMintingEnabled
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x37297193da5988b5db37a18f78468f368aeff7b4'
  fn: 'owner()(address)'
  is: '0x6a42868dd71611634166fac0cc8a527f938e49f0'
  says: The owner is an account without code that can turn it on
  for:
  - what
  - evidence-2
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateMintpass recovers via ECDSA and requires SIGNER_WALLET (MintpassValidator.sol:34,37); no 1271 selector; setSignerWallet line 256 owner-only; signer has no code."
  claims: "fb5d5e252ee3a44233b17d70d10d445c35c5c64ac98d6b6ac1bbebe81e8a5313"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMintpass recovers with ECDSA against the stored signer; its only caller allowlistMint requires allowlistMintEnabled (line 131), which is false; the owner can turn it on with setMintingEnabled (line 203). Every claim is backed."
  claims: "f7e103a2b01a272808c8ac49baf51268c6a64fbf1371133d6b7506fa546837ec"
related: []
---

## What happens

AcesFantasyFootballPass checks the stored signer's ECDSA signature for allowlist mints, but allowlist minting is off. The owner can turn it on; then a signer that takes real code breaks those mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validateMintpass](https://etherscan.io/address/0x37297193da5988b5db37a18f78468f368aeff7b4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerWallet and setMintingEnabled](https://etherscan.io/address/0x37297193da5988b5db37a18f78468f368aeff7b4#code) change the signer and turn allowlist minting on, which is off; only the owner can call them.
- The signer at the block is [0x113b…8d8b](https://etherscan.io/address/0x113b34712bc6eb20628d457652b8186af8df8d8b), an account without code.

## Reviewer notes

### Mechanism

validateMintpass (contracts/MintpassValidator.sol, line 28) recovers a signer on line 34 and tests it on line 37 against the signer it keeps in storage (SIGNER_WALLET() returns 0x113b34712bc6eb20628d457652b8186af8df8d8b). Neither isValidSignature selector is in the code, so that account is never asked. setSignerWallet (contracts/AcesFantasyFootballPass.sol, line 256) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistMintEnabled() is false, so allowlistMint, the only caller of validateMintpass (line 157), reverts at line 131. The owner, an account without code that has sent transactions, can turn it on with setMintingEnabled (line 203); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
