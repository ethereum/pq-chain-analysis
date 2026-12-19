---
id: founderfigtdpass-6742f888-rotate-signer-before-migrating
format: 2
title: 'FounderFiGTDPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  name: FounderFiGTDPass
  code: verified
  code_url: https://etherscan.io/address/0x6742f88896fec234c4305a2b19dd48fe6f92026b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x23b16fc7a99b5e29f9bd0c8bf2fbfce9817bc152'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  file: src/FounderFiGTDPass.sol
  line: 102
  has: address recovered = ECDSA.recover(digest, signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  file: src/FounderFiGTDPass.sol
  line: 103
  has: if (recovered == address(0) || recovered != expectedSigner) revert BadSigner(recovered, expectedSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  file: src/FounderFiGTDPass.sol
  line: 153
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  fn: signerAddress()(address)
  is: '0x2278b224d7df0d83ee428820c598cfbf53d01b3c'
  says: The signer it keeps in storage is 0x2278b224d7df0d83ee428820c598cfbf53d01b3c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2278b224d7df0d83ee428820c598cfbf53d01b3c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  file: 'FounderFiGTDPass.sol'
  line: 87
  has: 'if (!mintingEnabled) revert NotEnabled();'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  fn: 'mintingEnabled()(bool)'
  is: false
  says: 'mintingEnabled at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  file: 'FounderFiGTDPass.sol'
  lines: [160, 161]
  has: 'function setMintingEnabled(bool enabled) external onlyOwner nonReentrant { mintingEnabled = enabled;'
  says: 'the owner can turn it on with setMintingEnabled'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x6742f88896fec234c4305a2b19dd48fe6f92026b'
  fn: 'owner()(address)'
  is: '0x23b16fc7a99b5e29f9bd0c8bf2fbfce9817bc152'
  says: 'the owner is a Safe with a threshold of 1'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0x23b16fc7a99b5e29f9bd0c8bf2fbfce9817bc152'
  fn: 'getThreshold()(uint256)'
  is: 1
  says: 'the owner is a Safe with a threshold of 1'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint compares ECDSA.recover with stored signerAddress (lines 102-103), no 1271 selector; owner-only setSigner (line 153) replaces it; signer 0x2278\u20261b3c has no code."
  claims: "58b3dacb119aca483ef6d23a337ad8925d7277448685a794eb32d371dcc536cc"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (mintingEnabled() read; FounderFiGTDPass.sol:87); the owner can reopen it with setMintingEnabled (line 160); recovery against the signer, no 1271 selector."
  claims: "4f0541bb48eed2599e559b67f30100458e48fb07811cef79b365e35f4acb260f"
related: []
---

## What happens

FounderFiGTDPass's mint checks the stored signer's ECDSA signature, and at the block mint is shut: mintingEnabled is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x6742f88896fec234c4305a2b19dd48fe6f92026b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setMintingEnabled](https://etherscan.io/address/0x6742f88896fec234c4305a2b19dd48fe6f92026b#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0x2278…1b3c](https://etherscan.io/address/0x2278b224d7df0d83ee428820c598cfbf53d01b3c), an account without code.

## Reviewer notes

### Mechanism

mint (src/FounderFiGTDPass.sol, line 79) recovers a signer on line 102 and tests it on line 103 against the signer it keeps in storage (signerAddress() returns 0x2278b224d7df0d83ee428820c598cfbf53d01b3c). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/FounderFiGTDPass.sol, line 153) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintingEnabled() is false at the block, so mint reverts (line 87). The owner, a Safe with a threshold of 1, can turn it on with setMintingEnabled (line 160); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
