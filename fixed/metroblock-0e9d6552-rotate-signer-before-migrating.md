---
id: metroblock-0e9d6552-rotate-signer-before-migrating
format: 2
title: 'MetroBlock: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mode is off. If the owner turns it on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  name: MetroBlock
  code: verified
  code_url: https://etherscan.io/address/0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f#code
  copies: 1
  admin: '0xc932d6a49d2d8b77b4075e537d142ee6cc1e416a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 87
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  file: contracts/MetroBlock.sol
  line: 146
  has: address signer = verifyHash(addressHash, signatureR, signatureVS);
  says: _mintNFT recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  file: contracts/MetroBlock.sol
  line: 147
  has: require(signer == signerAddress, "Not whitelisted");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  file: contracts/MetroBlock.sol
  line: 66
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  fn: signerAddress()(address)
  is: '0x2f6c47459a02cde6c331505db2194db6af68c332'
  says: The signer it keeps in storage is 0x2f6c47459a02cde6c331505db2194db6af68c332 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x2f6c47459a02cde6c331505db2194db6af68c332'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  file: 'contracts/MetroBlock.sol'
  line: 120
  has: 'require(checkWhitelist, "Not whitelist mode");'
  says: 'mintNFTWhitelist, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  fn: 'checkWhitelist()(bool)'
  is: false
  says: 'At the block checkWhitelist() is false, so the whitelist mint reverts and the public mint skips the signature'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  file: 'contracts/MetroBlock.sol'
  lines:
  - 86
  - 87
  has: 'function enableWhitelist() public onlyOwner {'
  says: 'The owner can turn it on with enableWhitelist'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f'
  fn: 'owner()(address)'
  is: '0xc932d6a49d2d8b77b4075e537d142ee6cc1e416a'
  says: 'The owner is a Safe multisig that can turn whitelist mode on'
  for:
  - what
  - evidence-2
  - notes
- id: owner-safe
  bytecode: '0xc932d6a49d2d8b77b4075e537d142ee6cc1e416a'
  has: 'a619486e'
  says: 'The owner''s code is a Safe proxy: it answers masterCopy()'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: checkWhitelist() is false, so mintNFTWhitelist reverts (line 120) and _mintNFT checks a signature only in whitelist mode; enableWhitelist (line 86) is onlyOwner and the owner is a Safe proxy. Every claim is backed."
  claims: "f9c5ca9ec84f14baa6a97d6c44a209954f799e23682f009cc2306bc76886f4af"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(checkWhitelist, \"Not whitelist mode\");') that fails at the block ( fn: 'checkWhitelist()(bool)'  says: 'At the block checkWhitelist() is false, so the whitelist mint reverts and the public mint skips the signature' ); the owner, a Safe proxy (its code answers masterCopy), can reopen it ('function enableWhitelist() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "8e6c433302ad56a1210287427c58effac83054e9fc1fa26ea24960e5f9c149fe"
related: []
---

## What happens

MetroBlock checks the signer's ECDSA signature for whitelist mints, but whitelist mode is off, so mints skip the signature check. The owner can turn it on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_mintNFT](https://etherscan.io/address/0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and enableWhitelist](https://etherscan.io/address/0x0e9d6552b85be180d941f1ca73ae3e318d2d4f1f#code) change the signer and turn whitelist mode on, which is off; only the owner can call them.
- The signer at the block is [0x2f6c…c332](https://etherscan.io/address/0x2f6c47459a02cde6c331505db2194db6af68c332), an account without code.

## Reviewer notes

### Mechanism

_mintNFT (contracts/MetroBlock.sol, line 137) recovers a signer on line 146 and tests it on line 147 against the signer it keeps in storage (signerAddress() returns 0x2f6c47459a02cde6c331505db2194db6af68c332). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/MetroBlock.sol, line 66) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: checkWhitelist() is false, so mintNFTWhitelist reverts at line 120 and the public mint calls _mintNFT, which checks a signature only in whitelist mode (line 144). The owner, a Safe multisig, can turn whitelist mode on with enableWhitelist (line 86); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
