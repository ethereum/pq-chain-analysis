---
id: veedao-7cc78084-rotate-signer-before-migrating
format: 2
title: 'VeeDAO: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off. If the owner turns it on, an owner key with real code stops it; ownership can move first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  name: VeeDAO
  code: verified
  code_url: https://etherscan.io/address/0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x288ff589a4d40c0d8bea1ba89c1172731fbc84bc'
value:
  usd: 271
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  file: contracts/VeeDAO.sol
  line: 92
  has: address signerOwner = signatureWallet(wallet,_timestamp,_signature);
  says: mintWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  file: contracts/VeeDAO.sol
  line: 93
  has: require(signerOwner == owner(), "Not authorized to mint");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  fn: owner()(address)
  is: '0x288ff589a4d40c0d8bea1ba89c1172731fbc84bc'
  says: Its owner is 0x288ff589a4d40c0d8bea1ba89c1172731fbc84bc at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x288ff589a4d40c0d8bea1ba89c1172731fbc84bc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  file: 'contracts/VeeDAO.sol'
  line: 85
  has: 'require(pre_sale_active, "Pre-Sale is not active" );'
  says: 'mintWhitelist needs the presale active before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  fn: 'pre_sale_active()(bool)'
  is: 'false'
  says: 'The presale is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  file: 'contracts/VeeDAO.sol'
  line: 55
  has: 'function setPreSaleStatus(bool _start) public onlyOwner {'
  says: 'The owner can turn the presale on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  fn: 'owner()(address)'
  is: '0x288ff589a4d40c0d8bea1ba89c1172731fbc84bc'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x288ff589a4d40c0d8bea1ba89c1172731fbc84bc'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x288ff589a4d40c0d8bea1ba89c1172731fbc84bc'
  min: 40
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: wl-cap
  source: '0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4'
  file: 'contracts/VeeDAO.sol'
  line: 86
  has: 'require(wl_mintedNFTs[msg.sender] + _count <= max_wl_wallet'
  says: 'The presale has its own per-wallet allocation, unlike the public mint'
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: mintWhitelist needs pre_sale_active (VeeDAO.sol:85), false; owner (signer, no code) can setPreSaleStatus and transferOwnership"
  claims: "0f153671e4c5a467e0e214f088a2bb03ceafd19739f6c2bb533faa5196748abc"
related: []
---

## What happens

VeeDAO's mintWhitelist is dormant: the presale is off. The owner can turn it on; then mints need the owner's ECDSA signature, and fail if the owner's account takes real code. EIP-7702 delegations still work. The owner can transfer ownership to another key first.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4#code) needs the presale active, then checks an ECDSA signature against the owner.
- [setPreSaleStatus](https://etherscan.io/address/0x7cc78084e8d7b2be045fd23d0cdf749599db6eb4#code) turns the presale on; only the owner can call it.
- The presale is off; the owner and signer is [0x288f…84bc](https://etherscan.io/address/0x288ff589a4d40c0d8bea1ba89c1172731fbc84bc), an account without code.

## Reviewer notes

### Mechanism

mintWhitelist (contracts/VeeDAO.sol, line 82) recovers a signer on line 92 and tests it on line 93 against its owner (owner() returns 0x288ff589a4d40c0d8bea1ba89c1172731fbc84bc). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: pre_sale_active is false and mintWhitelist (line 85) needs it; the public mint is a different allocation (line 86). The owner, an account without code that has sent transactions, can call setPreSaleStatus (line 55); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale that is off and the owner's setPreSaleStatus that reopens it; migration notice and rating stand.
