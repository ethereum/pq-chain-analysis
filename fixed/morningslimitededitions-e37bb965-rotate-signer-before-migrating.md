---
id: morningslimitededitions-e37bb965-rotate-signer-before-migrating
format: 2
title: 'MorningsLimitedEditions: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is off. If an admin turns it back on, a signer with real code breaks signed mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  name: MorningsLimitedEditions
  code: verified
  code_url: https://etherscan.io/address/0xe37bb96500478285ace5f9f13f9d96dcbb10f263#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  file: packages/contracts/src/ERC721Base.sol
  line: 166
  has: address addr = ECDSA.recover(digest, data.signature);
  says: _verifyMintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  file: packages/contracts/src/ERC721Base.sol
  line: 167
  has: return approvedSigners[addr] && addr != address(0);
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  file: packages/contracts/src/ERC721Base.sol
  line: 181
  has: function setSigner
  says: setSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-condition
  source: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  file: 'packages/contracts/src/MorningsLimitedEditions.sol'
  line: 77
  has: 'if (!_isSaleLive) revert SaleNotLive();'
  says: 'Every bid and collect, the signed ones included, needs the sale to be live'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signed-bid
  source: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  file: 'packages/contracts/src/MorningsLimitedEditions.sol'
  lines:
  - 210
  - 213
  has: 'function placeBid( uint256 baseId, bytes calldata signature ) external payable onlyWhenSaleIsLive {'
  says: 'The signed placeBid needs the sale to be live'
  for:
  - what
  - evidence-1
- id: payments
  call: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  fn: 'payments()(address)'
  is: '0x85056ddc1b6e64e9afb6e662b503b1b5c3cdecad'
  says: 'The payments address fills the low bytes of the slot it shares with the sale flag'
  for:
  - notes
- id: sale-off
  storage: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  slot: '0x15'
  is: '0x00000000000000000000000085056ddc1b6e64e9afb6e662b503b1b5c3cdecad'
  says: 'The byte after the payments address, the sale flag, is zero: the sale is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-setter
  source: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  file: 'packages/contracts/src/MorningsLimitedEditions.sol'
  lines:
  - 763
  - 764
  has: 'function setSaleLiveState(bool isLive) external onlyOwnerOrAdmin { _isSaleLive = isLive;'
  says: 'The owner or an admin can turn the sale back on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xe37bb96500478285ace5f9f13f9d96dcbb10f263'
  fn: 'owner()(address)'
  is: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  min: 1
  says: 'The owner has sent transactions'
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
  note: "tools/verify_card.py, another model, from --prepare: _verifyMintSignature (ERC721Base.sol:166-167) checks approved signers, no 1271; _isSaleLive byte after payments in slot 0x15 is 0; owner/admin can setSaleLiveState and setSigner"
  claims: "99731fa4155543e1ab1b1d842ba3d6c673e4c12671fd3e89689880e8e741fe80"
related: []
---

## What happens

MorningsLimitedEditions' sale is off, so its signed bids and collects cannot run. The owner or an admin can turn it on; then a token that needs a signature takes the approved signer's ECDSA signature, which fails if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [placeBid and collectEdition](https://etherscan.io/address/0xe37bb96500478285ace5f9f13f9d96dcbb10f263#code) need the sale live and, where a token asks, an ECDSA signature from an approved signer.
- [setSigner and setSaleLiveState](https://etherscan.io/address/0xe37bb96500478285ace5f9f13f9d96dcbb10f263#code) change the signers and turn the sale on; only the owner or an admin can call them.
- The sale flag is off; the owner is [0x3b1b…0d4d](https://etherscan.io/address/0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d), an account without code.

## Reviewer notes

### Mechanism

_verifyMintSignature (packages/contracts/src/ERC721Base.sol, line 148) recovers a signer on line 166 and tests it on line 167 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (packages/contracts/src/ERC721Base.sol, line 181) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the sale flag (slot 21, the byte after the payments address) is zero and every bid and collect checks it (line 77). The owner, an account without code that has sent transactions, can turn it back on with setSaleLiveState (line 763); admins can too (not listed: a mapping). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sale flag that is off and the owner or admin setter that turns it back on; migration notice and rating stand.
