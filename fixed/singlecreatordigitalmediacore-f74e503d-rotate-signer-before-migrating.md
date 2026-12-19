---
id: singlecreatordigitalmediacore-f74e503d-rotate-signer-before-migrating
format: 2
title: 'This contract: no signer is set; replace a later one before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'External minting is off. If the owner, through an approved operator, reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  name: SingleCreatorDigitalMediaCore
  code: verified
  code_url: https://etherscan.io/address/0xf74e503d3c67b941242fc08d59718fd68a3357c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2a0a9e9433ca36df4dfff14b2a5d42003b4e5d27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: If a signer is set again, replace it with setSignerAddress before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  file: SingleCreatorDigitalMediaCore.sol
  line: 2310
  has: address addressWhoSigned = encodedRequest.recover(signature);
  says: _verifyReleaseRequestSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  file: SingleCreatorDigitalMediaCore.sol
  line: 2311
  has: require(addressWhoSigned == signerAddress, "sig error");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  file: SingleCreatorDigitalMediaCore.sol
  line: 1706
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  file: 'SingleCreatorDigitalMediaCore.sol'
  line: 2308
  has: 'require(enableExternalMinting == true, "ext minting disabled");'
  says: 'createDigitalMediaAndReleases reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  fn: 'enableExternalMinting()(bool)'
  is: false
  says: 'enableExternalMinting at the block: createDigitalMediaAndReleases is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  file: 'SingleCreatorDigitalMediaCore.sol'
  lines: [1706, 1710]
  has: 'function setSignerAddress(address _signerAddress, bool _enableExternalMinting) external whenNotPaused isApprovedOBO { require(_signerAddress != address(0), "cant be zero"); signerAddress = _signerAddress; enableExternalMinting ='
  says: 'the owner, through an approved operator, can set a signer and turn external minting on with setSignerAddress'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  fn: 'owner()(address)'
  is: '0x2a0a9e9433ca36df4dfff14b2a5d42003b4e5d27'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-no-signer
  call: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  fn: 'signerAddress()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'no signer is set at the block'
  for: [what, notes]
- id: shut-obo-admin
  source: '0xf74e503d3c67b941242fc08d59718fd68a3357c0'
  file: 'SingleCreatorDigitalMediaCore.sol'
  line: 511
  has: 'function setOBOAdmin(address _oboAdmin) external onlyOwner {'
  says: 'the owner appoints the OBO admin, which approves operators'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: createDigitalMediaAndReleases is shut at the block (SingleCreatorDigitalMediaCore.sol:2308); the owner, through an approved operator, can reopen it with setSignerAddress (line 1706)."
  claims: "d2bd3fa4e366688df8ee1cf3144025806b8698da935e7ad34c80756e4b5122ad"
related: []
---

## What happens

SingleCreatorDigitalMediaCore's createDigitalMediaAndReleases checks the stored signer's ECDSA signature and is shut at the block: external minting is off and no signer is set. If the owner, through an approved operator, reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verifyReleaseRequestSignature](https://etherscan.io/address/0xf74e503d3c67b941242fc08d59718fd68a3357c0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xf74e503d3c67b941242fc08d59718fd68a3357c0#code) sets a signer and reenables external minting; an operator approved by the owner's admin calls it.
- No signer is set at the block: [signerAddress()](https://etherscan.io/address/0xf74e503d3c67b941242fc08d59718fd68a3357c0#readContract) returns the zero address.

## Reviewer notes

### Mechanism

_verifyReleaseRequestSignature (SingleCreatorDigitalMediaCore.sol, line 2305) recovers a signer on line 2310 and tests it on line 2311 against the signer it keeps in storage (signerAddress() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (SingleCreatorDigitalMediaCore.sol, line 1706) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: enableExternalMinting() is false and signerAddress() is zero, so createDigitalMediaAndReleases reverts at line 2308. An approved operator can set a signer and turn it on with setSignerAddress (line 1706); the owner, an account without code that has sent transactions, appoints the admin that approves operators (lines 511 and 519). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
