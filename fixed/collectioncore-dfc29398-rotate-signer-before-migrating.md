---
id: collectioncore-dfc29398-rotate-signer-before-migrating
format: 2
title: 'CollectionCore: no signer is set; replace a later one before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'External minting is disabled at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  name: CollectionCore
  code: verified
  code_url: https://etherscan.io/address/0xdfc29398419b0719c2478b382bb642a7936e326f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x91e6a1209d6abd0757649aea024a17d2a2143982'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: If a signer is set again, replace it with setSignerAddress before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  file: CollectionCore.sol
  line: 1892
  has: address addressWhoSigned = encodedRequest.recover(request.signature);
  says: mintTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  file: CollectionCore.sol
  line: 1893
  has: require(addressWhoSigned == signerAddress, "sig error");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  file: CollectionCore.sol
  line: 1840
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  file: 'CollectionCore.sol'
  line: 1883
  has: 'require(enableExternalMinting == true, "minting disabled");'
  says: 'mintTokens reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  fn: 'enableExternalMinting()(bool)'
  is: false
  says: 'enableExternalMinting at the block: mintTokens is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  file: 'CollectionCore.sol'
  lines: [1840, 1844]
  has: 'function setSignerAddress(address _signerAddress, bool _enableExternalMinting) external whenNotPaused isApprovedOBO { require(_signerAddress != address(0), "cant be zero"); signerAddress = _signerAddress; enableExternalMinting ='
  says: 'the owner can enable it, after approving itself as an operator with setSignerAddress'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  fn: 'owner()(address)'
  is: '0x91e6a1209d6abd0757649aea024a17d2a2143982'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-obo-admin
  source: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  file: 'CollectionCore.sol'
  line: 484
  has: 'require(owner() == _msgSender() || oboAdmin == _msgSender(), "not oboAdmin");'
  says: 'the owner passes the operator-admin check'
  for: [what, notes]
- id: shut-obo-add
  source: '0xdfc29398419b0719c2478b382bb642a7936e326f'
  file: 'CollectionCore.sol'
  line: 496
  has: 'function addApprovedOBO(address _oboAddress) external onlyOBOAdmin {'
  says: 'the operator admin approves operators'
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
  note: "tools/verify_card.py, another model, from --prepare: mintTokens is shut at the block (enableExternalMinting() read; CollectionCore.sol:1883); the owner can reopen it with setSignerAddress (line 1840); recovery against the signer, no 1271 selector."
  claims: "2a3e7e2222f9b3dccfb3d9f13c7c58955ac2442c6e4df71456e844d9bd8c531c"
related: []
---

## What happens

CollectionCore's mintTokens checks the stored signer's ECDSA signature and is shut at the block: external minting is disabled. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [mintTokens](https://etherscan.io/address/0xdfc29398419b0719c2478b382bb642a7936e326f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setSignerAddress](https://etherscan.io/address/0xdfc29398419b0719c2478b382bb642a7936e326f#code) change the signer and reopen mintTokens, which is shut at the block.
- No signer is set at the block: [signerAddress()](https://etherscan.io/address/0xdfc29398419b0719c2478b382bb642a7936e326f#readContract) returns the zero address.

## Reviewer notes

### Mechanism

mintTokens (CollectionCore.sol, line 1882) recovers a signer on line 1892 and tests it on line 1893 against the signer it keeps in storage (signerAddress() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (CollectionCore.sol, line 1840) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: enableExternalMinting() is false, so mintTokens reverts at line 1883. setSignerAddress (line 1840) re-enables it for an approved operator; the owner, an account without code that has sent transactions, can approve one with addApprovedOBO (line 496, onlyOBOAdmin admits the owner at line 484), so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
