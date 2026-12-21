---
id: strykernft-62092ef1-rotate-signer-before-migrating
format: 2
title: 'StrykerNft: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window closed. If the owner reopens it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  name: StrykerNft
  code: verified
  code_url: https://etherscan.io/address/0x62092ef12d248dd681d631443a2d675e1d7be3b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fef41a413808d62275bdc2c2af8ce4362e92844'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  file: contracts/StrykerNft.sol
  line: 51
  has: return signerAddress == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),
    v, r,
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  file: contracts/StrykerNft.sol
  line: 29
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window-condition
  source: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  file: contracts/StrykerNft.sol
  line: 73
  has: 'require(preSaleIsActive(), "Pre-sale is not active.");'
  says: preSaleMint needs the presale window before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-def
  source: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  file: contracts/StrykerNft.sol
  line: 42
  has: 'return preSaleStartTimestamp <= block.timestamp && publicSaleStartTimestamp > block.timestamp;'
  says: The presale window ends when the public sale starts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-off
  call: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  fn: preSaleIsActive()(bool)
  is: 'false'
  says: the presale window is closed at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  file: contracts/StrykerNft.sol
  lines:
  - 37
  - 38
  has: 'function setPublicSaleStartTimestamp(uint32 timestamp) public onlyOwner { publicSaleStartTimestamp = timestamp;'
  says: The owner can move the window's end
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x62092ef12d248dd681d631443a2d675e1d7be3b8'
  fn: owner()(address)
  is: '0x3fef41a413808d62275bdc2c2af8ce4362e92844'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x3fef41a413808d62275bdc2c2af8ce4362e92844'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x3fef41a413808d62275bdc2c2af8ce4362e92844'
  min: 1
  says: The owner's transaction count at the block
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidAccessMessage (StrykerNft.sol:51) checks ecrecover against stored signerAddress, has no 1271 selector, and owner-only setSignerAddress (line 29) is callable by a live owner account with no code."
  claims: "9b48b71ec0cccf007c70d4980c3cc38166c07299b21eb20f951ac3b7a6f600b2"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint needs window (closed, StrykerNft.sol:42,73) then signerAddress ecrecover (51); owner codeless can move window and setSignerAddress"
  claims: "601c397d2b63718988c040eab7a92e7444d9e8400283eaa4380b605bb2906d30"
related: []
---

## What happens

StrykerNft's signed preSaleMint is dormant: the presale window has closed. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setSignerAddress can replace the signer first.

## Evidence

- [preSaleMint](https://etherscan.io/address/0x62092ef12d248dd681d631443a2d675e1d7be3b8#code) needs the presale window open before its ECDSA signature against the stored signer is accepted.
- [setPublicSaleStartTimestamp](https://etherscan.io/address/0x62092ef12d248dd681d631443a2d675e1d7be3b8#code) reopens the path; only the owner can call it. setSignerAddress replaces the signer.
- The presale window is closed; the owner is [0x3fef…2844](https://etherscan.io/address/0x3fef41a413808d62275bdc2c2af8ce4362e92844), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (contracts/StrykerNft.sol, line 49) recovers a signer on line 51 and tests it on line 51 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/StrykerNft.sol, line 29) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the presale window (line 42) is closed and preSaleMint (line 73) needs it before the signature is checked. The owner, an account without code that has sent transactions, can reopen it with setPublicSaleStartTimestamp (line 37); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed presale window and the owner's timestamp setters that reopen it; migration notice and rating stand.
