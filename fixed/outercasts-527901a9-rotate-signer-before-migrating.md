---
id: outercasts-527901a9-rotate-signer-before-migrating
format: 2
title: 'Outercasts: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'All tokens are minted at the block. If the owner reopens minting by an upgrade, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x527901a9549e1cedaeb74809fd8ecc3a96ff7ecb'
  name: Outercasts
  code: verified
  code_url: https://etherscan.io/address/0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419#code
  proxy_of: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  copies: 2
  family: 0e2b2707300b575fd820113fd2836a31
  upgradeable: 'yes'
  admin: '0xddc3a364260e619316e0a5de60ef00326e8f164d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 35
impact: liveness
action: Replace the signer with setSignatureVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  file: Outercasts.sol
  line: 2894
  has: if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizeableHash();
  says: _outercastsMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  file: Outercasts.sol
  line: 3005
  has: function setSignatureVerifier
  says: setSignatureVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x527901a9549e1cedaeb74809fd8ecc3a96ff7ecb'
  fn: signatureVerifier()(address)
  is: '0x7e7c14a0707f8b17a9838066c897997d43cdf843'
  says: The signer it keeps in storage is 0x7e7c14a0707f8b17a9838066c897997d43cdf843 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x7e7c14a0707f8b17a9838066c897997d43cdf843'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  file: 'Outercasts.sol'
  line: 2842
  has: 'if(!(_totalMinted() + _quantity < TOTAL_MAX_SUPPLY)) revert PurchaseWouldExceedMaxSupply();'
  says: 'freeMint reverts once 5,555 tokens are minted'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  file: 'Outercasts.sol'
  line: 2837
  has: 'if(!(_totalMinted() + _quantity < TOTAL_MAX_SUPPLY - TOTAL_MAX_FREEMINTS)) revert PurchaseWouldExceedMaxSupply();'
  says: 'preSaleMint and publicMint stop at a lower cap still'
  for: [what, justification, notes]
- id: shut-condition-3
  source: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  file: 'Outercasts.sol'
  line: 2770
  has: 'uint256 public constant TOTAL_MAX_SUPPLY = 5555 + 1;'
  says: 'the cap is a constant: no setter changes it'
  for: [what, notes]
- id: shut-flag
  call: '0x527901a9549e1cedaeb74809fd8ecc3a96ff7ecb'
  fn: 'totalSupply()(uint256)'
  is: 5555
  says: '5,555 tokens exist at the block, so at least 5,555 were minted: every mint is shut'
  for: [what, evidence-3, notes]
- id: shut-flag-2
  call: '0x527901a9549e1cedaeb74809fd8ecc3a96ff7ecb'
  data: '0xd1cbffd40000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e7c14a0707f8b17a9838066c897997d43cdf843'
  reverts_with: '0x3c63ed6d'
  says: 'a simulated freeMint reverts with PurchaseWouldExceedMaxSupply before the signature check'
  for: [what, notes]
- id: shut-setter
  source: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  file: 'Outercasts.sol'
  line: 3024
  has: 'function _authorizeUpgrade(address) internal override onlyOwner {}'
  says: 'only the owner can upgrade the contract, the one way to reopen minting'
  for: [what, evidence-3, notes]
- id: shut-setter-2
  source: '0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419'
  file: 'Outercasts.sol'
  line: 2728
  has: 'function upgradeToAndCall(address newImplementation, bytes memory data) external payable virtual onlyProxy {'
  says: 'upgradeToAndCall replaces the code behind the proxy'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x527901a9549e1cedaeb74809fd8ecc3a96ff7ecb'
  fn: 'owner()(address)'
  is: '0xddc3a364260e619316e0a5de60ef00326e8f164d'
  says: 'the owner who can upgrade the contract'
  for: [what, evidence-3, notes]
- id: shut-owner-code
  code: '0xddc3a364260e619316e0a5de60ef00326e8f164d'
  is: empty
  says: 'the owner is an account without code'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0xddc3a364260e619316e0a5de60ef00326e8f164d'
  min: 46
  says: 'the owner has sent transactions'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover vs stored signatureVerifier (Outercasts.sol:2894, signer 0x7e7c\u2026f843 without code), owner setter at :3005; totalSupply 5555 and freeMint revert 0x3c63ed6d show the cap, owner upgrade reopens"
  claims: "5001028eaa13a546432a7038bd0d34ec7bfc3d58dffe35b6312839b17ab41b74"
related: []
---

## What happens

Outercasts' mints check the stored signer's ECDSA signature, and at the block they are shut: all 5,555 tokens are minted. The owner can reopen minting only by upgrading the contract; then a signer that takes real code breaks it. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_outercastsMint](https://etherscan.io/address/0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureVerifier](https://etherscan.io/address/0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7e7c…f843](https://etherscan.io/address/0x7e7c14a0707f8b17a9838066c897997d43cdf843), an account without code. All tokens are minted at the block; only the owner's [upgrade](https://etherscan.io/address/0x7bf4b9f57a8c5cf164ce4cacde6007f6d648a419#code) can reopen minting.

## Reviewer notes

### Mechanism

_outercastsMint (Outercasts.sol, line 2888) recovers a signer on line 2894 and tests it on line 2894 against the signer it keeps in storage (signatureVerifier() returns 0x7e7c14a0707f8b17a9838066c897997d43cdf843). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureVerifier (Outercasts.sol, line 3005) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() is 5,555 at the block, so freeMint reverts at the constant cap (line 2842; a simulated call reverts with PurchaseWouldExceedMaxSupply) and preSaleMint and publicMint at a lower one (line 2837), although saleState is the presale. No setter changes the cap; the owner 0xddc3…164d, an account without code that has sent transactions, can reopen it only by an upgrade (_authorizeUpgrade, line 3024); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
