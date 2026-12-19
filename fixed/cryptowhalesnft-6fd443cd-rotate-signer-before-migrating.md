---
id: cryptowhalesnft-6fd443cd-rotate-signer-before-migrating
format: 2
title: 'CryptoWhalesNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  name: CryptoWhalesNFT
  code: verified
  code_url: https://etherscan.io/address/0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8053272e9236f65c57bd7eb5cee11186db10c101'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  file: contracts/CryptoWhalesNFT.sol
  line: 68
  has: return ECDSA.recover(hash, signature) == signerAddress;
  says: verifySender recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  file: contracts/CryptoWhalesNFT.sol
  line: 195
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  fn: signerAddress()(address)
  is: '0x3cbab70b8a61e3b400c7eb7b5df95add5ff349d4'
  says: The signer it keeps in storage is 0x3cbab70b8a61e3b400c7eb7b5df95add5ff349d4 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3cbab70b8a61e3b400c7eb7b5df95add5ff349d4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  file: 'CryptoWhalesNFT.sol'
  line: 77
  has: 'require(!pausedMint, "Contract is paused");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  fn: 'pausedMint()(bool)'
  is: true
  says: 'pausedMint at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  file: 'CryptoWhalesNFT.sol'
  lines: [199, 200]
  has: 'function pauseMint(bool _state) external onlyOwner { pausedMint = _state;'
  says: 'the owner can unpause it with pauseMint'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c'
  fn: 'owner()(address)'
  is: '0x8053272e9236f65c57bd7eb5cee11186db10c101'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (pausedMint() read; CryptoWhalesNFT.sol:77); the owner can reopen it with pauseMint (line 199); recovery against the signer, no 1271 selector."
  claims: "4cdb9a45f64d4e535e10c3e013292adb586b09b1dc777613207551ea13350dfc"
related: []
---

## What happens

CryptoWhalesNFT's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySender](https://etherscan.io/address/0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and pauseMint](https://etherscan.io/address/0x6fd443cda3cf2e8de62af864a0e1f4bbaae6879c#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0x3cba…49d4](https://etherscan.io/address/0x3cbab70b8a61e3b400c7eb7b5df95add5ff349d4), an account without code.

## Reviewer notes

### Mechanism

verifySender (contracts/CryptoWhalesNFT.sol, line 66) recovers a signer on line 68 and tests it on line 68 against the signer it keeps in storage (signerAddress() returns 0x3cbab70b8a61e3b400c7eb7b5df95add5ff349d4). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/CryptoWhalesNFT.sol, line 195) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: pausedMint() is true at the block, so mint reverts (line 77). The owner, an account without code that has sent transactions, can unpause it with pauseMint (line 199); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
