---
id: nekoclans-e404f158-rotate-signer-before-migrating
format: 2
title: 'NekoClans: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist allowance is zero at the block. If the owner raises it, a signer with real code breaks whitelist mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  name: NekoClans
  code: verified
  code_url: https://etherscan.io/address/0xe404f158ca4e267d9e5cddd0e193d6190b49501b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc3ea414dc06eef10dae81eaacfd04a35ce3e22c5'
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
  source: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  file: contracts/NekoClans.sol
  line: 125
  has: return (_recover(hash, signature) == signerAddress);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  file: contracts/NekoClans.sol
  line: 41
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  file: 'contracts/NekoClans.sol'
  lines: [54, 56]
  has: 'mintedCount[phase][msg.sender] + quantity <= maxMintWl, "maxMintWl:Too many nft to adopt."'
  says: 'whiteListAdopt allows at most maxMintWl per address'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  fn: 'maxMintWl()(uint256)'
  is: 0
  says: 'the whitelist allowance is zero at the block'
  for: [what, evidence-2, notes]
- id: shut-zero
  source: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  file: 'erc721a/contracts/ERC721A.sol'
  line: 444
  has: 'if (quantity == 0) revert MintZeroQuantity();'
  says: 'a mint of zero reverts, so every whiteListAdopt fails'
  for: [what, notes]
- id: shut-setter
  source: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  file: 'contracts/NekoClans.sol'
  lines: [197, 202]
  has: 'function setWhitelistInfo(uint64 _priceWl, uint64 _maxMintWl) external onlyOwner { priceWl = _priceWl; maxMintWl = _maxMintWl;'
  says: 'the owner can raise the allowance'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe404f158ca4e267d9e5cddd0e193d6190b49501b'
  fn: 'owner()(address)'
  is: '0xc3ea414dc06eef10dae81eaacfd04a35ce3e22c5'
  says: 'the owner can call the setter'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0xc3ea414dc06eef10dae81eaacfd04a35ce3e22c5'
  is: empty
  says: 'the owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0xc3ea414dc06eef10dae81eaacfd04a35ce3e22c5'
  min: 1
  says: 'the owner has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (NekoClans.sol:125) compares the recovered address with stored signerAddress, no 1271 selector is in the code, and onlyOwner setSignerAddress (line 41) can replace it; the owner EOA is live"
  claims: "108e10f458cb58eb44868a0ce7d3d98490c3a91fa039c5d00685f82a58e89147"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: maxMintWl() is 0 so whiteListAdopt fails (line 55, MintZeroQuantity for zero); setWhitelistInfo (line 197) lets the codeless owner raise it"
  claims: "3039759f8010cbbd80a585dd6efc54677aa4e7c7b737720acaf2ee88951f3ac3"
related: []
---

## What happens

NekoClans's whiteListAdopt checks the stored signer's ECDSA signature and is shut at the block: the whitelist allowance is zero, so every quantity fails. If the owner raises it, a signer with real code breaks whitelist mints; EIP-7702 delegations still work.

## Evidence

- [_verify](https://etherscan.io/address/0xe404f158ca4e267d9e5cddd0e193d6190b49501b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setWhitelistInfo](https://etherscan.io/address/0xe404f158ca4e267d9e5cddd0e193d6190b49501b#code) change the signer and reopen whiteListAdopt, which is shut at the block.

## Reviewer notes

### Mechanism

_verify (contracts/NekoClans.sol, line 120) recovers a signer on line 125 and tests it on line 125 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/NekoClans.sol, line 41) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: maxMintWl() is 0, so whiteListAdopt fails for any quantity (line 55, or MintZeroQuantity for zero). The owner, an account without code that has sent transactions, can raise it with setWhitelistInfo (line 197) or setSaleInfo; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
