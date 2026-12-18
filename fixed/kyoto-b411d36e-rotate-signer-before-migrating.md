---
id: kyoto-b411d36e-rotate-signer-before-migrating
format: 2
title: 'KYOTO: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintWhitelisted is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  name: KYOTO
  code: verified
  code_url: https://etherscan.io/address/0xb411d36e034d87558c3f96636dd7f7b62e093a1e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x64d2da652fef05f55a61c91d7d4b14f4f7963033'
value:
  usd: 1588
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  file: contracts/NFT.sol
  line: 141
  has: return whitelistSigner == ecrecover(message, v, r, s);
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  file: contracts/NFT.sol
  line: 62
  has: function setWhitelistSigner
  says: setWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  fn: whitelistSigner()(address)
  is: '0x10a6925ac87740a001cf807436891462460d7c94'
  says: The signer it keeps in storage is 0x10a6925ac87740a001cf807436891462460d7c94 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x10a6925ac87740a001cf807436891462460d7c94'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  file: 'NFT.sol'
  line: 95
  has: 'require(whitelistMintingEnabled, "Whitelist minting has not been enabled");'
  says: 'mintWhitelisted reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  fn: 'whitelistMintingEnabled()(bool)'
  is: false
  says: 'whitelistMintingEnabled at the block: mintWhitelisted is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  file: 'NFT.sol'
  lines: [70, 71]
  has: 'function toggleWhitelistMinting() external onlyOwner { whitelistMintingEnabled = !whitelistMintingEnabled;'
  says: 'the owner can turn it on with toggleWhitelistMinting'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb411d36e034d87558c3f96636dd7f7b62e093a1e'
  fn: 'owner()(address)'
  is: '0x64d2da652fef05f55a61c91d7d4b14f4f7963033'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelisted is shut at the block (whitelistMintingEnabled() read; NFT.sol:95); the owner can reopen it with toggleWhitelistMinting (line 70); recovery against the signer, no 1271 selector."
  claims: "e4b2ea5af386c5eb75c34de9d91cedae17b127e52e0c3870b3be92a073f9bf09"
related: []
---

## What happens

KYOTO's mintWhitelisted checks the stored signer's ECDSA signature, and at the block mintWhitelisted is shut: whitelistMintingEnabled is off. The owner can turn it on; then a signer that takes real code breaks mintWhitelisted. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0xb411d36e034d87558c3f96636dd7f7b62e093a1e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigner and toggleWhitelistMinting](https://etherscan.io/address/0xb411d36e034d87558c3f96636dd7f7b62e093a1e#code) change the signer and reopen mintWhitelisted, which is shut at the block.
- The signer at the block is [0x10a6…7c94](https://etherscan.io/address/0x10a6925ac87740a001cf807436891462460d7c94), an account without code.

## Reviewer notes

### Mechanism

isWhitelisted (contracts/NFT.sol, line 127) recovers a signer on line 141 and tests it on line 141 against the signer it keeps in storage (whitelistSigner() returns 0x10a6925ac87740a001cf807436891462460d7c94). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigner (contracts/NFT.sol, line 62) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMintingEnabled() is false at the block, so mintWhitelisted reverts (line 95). The owner, an account without code that has sent transactions, can turn it on with toggleWhitelistMinting (line 70); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
