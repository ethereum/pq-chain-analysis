---
id: pixelfriends-ea3570e6-rotate-signer-before-migrating
format: 2
title: 'PixelFriends: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No signed sale is on. If the owner sets one up, a signer with real code breaks its mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  name: PixelFriends
  code: verified
  code_url: https://etherscan.io/address/0xea3570e698afa377b3f0c0955f76e782218034a5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6fc01503f3c7805d26ceb02309bd3010f99f703'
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
  source: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  file: contracts/PixelFriends.sol
  line: 166
  has: return signer == _messageHash.toEthSignedMessageHash().recover(_signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  file: contracts/PixelFriends.sol
  line: 77
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  file: 'contracts/PixelFriends.sol'
  line: 132
  has: 'if (_sale.requireSignature) {'
  says: 'saleMint, the signed entry, checks a signature only for a sale configured to require one'
  for:
  - what
  - justification
  - notes
- id: guard-window
  source: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  file: 'contracts/PixelFriends.sol'
  line: 137
  has: 'require(block.timestamp > _sale.startTime && block.timestamp < _sale.endTime, "Sale is not active.");'
  says: 'saleMint reverts outside the sale window'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  fn: 'sales(uint32)(string,uint256,uint64,uint64,uint64,uint32,bool)'
  args:
  - 0
  is:
  - 'Free Mint'
  - 0
  - 1654102643
  - 1659373043
  - 9800
  - 50
  - false
  says: 'At the block sale 0 needs no signature and its window ended in 2022'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-2
  call: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  fn: 'sales(uint32)(string,uint256,uint64,uint64,uint64,uint32,bool)'
  args:
  - 1
  is:
  - ''
  - 0
  - 0
  - 0
  - 0
  - 0
  - false
  says: 'At the block no sale 1 is configured'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  file: 'contracts/PixelFriends.sol'
  lines:
  - 82
  - 91
  has: 'function configureSale( uint32 _id, string memory _name, uint256 _price, uint64 _startTime, uint64 _endTime, uint64 _supply, uint32 _claimable, bool _requireSignature ) external onlyOwner {'
  says: 'The owner can configure a sale that requires a signature with configureSale'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xea3570e698afa377b3f0c0955f76e782218034a5'
  fn: 'owner()(address)'
  is: '0xa6fc01503f3c7805d26ceb02309bd3010f99f703'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xa6fc01503f3c7805d26ceb02309bd3010f99f703'
  is: empty
  says: 'The owner has no code'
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
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: saleMint checks the signer only for a requireSignature sale (PixelFriends.sol:132); sales(0) ended 2022 unsigned, ids 1-5 empty; owner EOA can reopen via configureSale/setSignerAddress"
  claims: "5eef5ab8c44098d5457a63cb644fe54b5e0da3c78444c207c40f3a0bf5327d8c"
related: []
---

## What happens

PixelFriends checks the signer's ECDSA signature for sales that require one, but no such sale is on. The owner can set one up; then a signer that takes real code breaks its mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0xea3570e698afa377b3f0c0955f76e782218034a5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and configureSale](https://etherscan.io/address/0xea3570e698afa377b3f0c0955f76e782218034a5#code) change the signer and set up a signed sale, of which none is on; only the owner can call them.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/PixelFriends.sol, line 165) recovers a signer on line 166 and tests it on line 166 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/PixelFriends.sol, line 77) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleMint, the signed entry, checks a signature only for a sale that requires one (line 132) and reverts outside its window (line 137). Sale 0 needs no signature and ended in 2022; sale 1 is not configured. The owner, an account without code, can set up a signed sale with configureSale (lines 82 to 91); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
