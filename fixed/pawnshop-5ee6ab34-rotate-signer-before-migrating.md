---
id: pawnshop-5ee6ab34-rotate-signer-before-migrating
format: 2
title: 'PawnShop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'openALoan reverts at the block, as USDT returns no value. If the owner swaps the token, a real-code signer breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  name: PawnShop
  code: verified
  code_url: https://etherscan.io/address/0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9b8948daf904e3c8b9ed16a8f1b5449485a9495'
value:
  usd: 150
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with adminSetSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  file: contracts/PawnShop.sol
  line: 94
  has: address signer = getSigner(_tokenAddress, _tokenId, _amount, _message);
  says: openALoan recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  file: contracts/PawnShop.sol
  line: 95
  has: require(signer == signerAddress, "Permission denied.");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  file: contracts/PawnShop.sol
  line: 70
  has: function adminSetSignerAddress
  says: adminSetSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  file: 'contracts/PawnShop.sol'
  line: 98
  has: 'ERC20(usdtAddress).transfer(msg.sender, _amount * 10**ERC20(usdtAddress).decimals());'
  says: 'openALoan pays the loan through the ERC20 interface, after the signature check'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 113
  has: 'function transfer(address to, uint256 amount) public virtual override returns (bool) {'
  says: 'that interface expects transfer to return a bool, so a token that returns nothing makes the call revert'
  for: [what, justification, notes]
- id: shut-flag
  storage: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  slot: 2
  is: '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'usdtAddress is USDT at the block'
  for: [what, evidence-3, notes]
- id: shut-flag-2
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  is: '0x'
  says: 'USDT transfer called by this contract succeeds but returns no data: openALoan is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  file: 'contracts/PawnShop.sol'
  lines: [66, 67]
  has: 'function adminSetUSDTAddress(address _addr) public onlyOwner { usdtAddress = _addr;'
  says: 'the owner can set another payout token with adminSetUSDTAddress'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa'
  fn: 'owner()(address)'
  is: '0xe9b8948daf904e3c8b9ed16a8f1b5449485a9495'
  says: 'the owner is 0xe9b8948daf904e3c8b9ed16a8f1b5449485a9495'
  for: [what, evidence-3, notes]
- id: shut-owner-code
  code: '0xe9b8948daf904e3c8b9ed16a8f1b5449485a9495'
  is: empty
  says: 'the owner is an account without code: a live key'
  for: [what, evidence-3, notes]
- id: shut-owner-nonce
  nonce: '0xe9b8948daf904e3c8b9ed16a8f1b5449485a9495'
  min: 1
  says: 'the owner has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: openALoan (94-95) checks ECDSA against signerAddress, no 1271; adminSetSignerAddress onlyOwner; USDT payout returns no data so it reverts, and the live owner (nonce 121) can swap the token"
  claims: "ea83b5927d01c6bd6c023b8dbe9cff9f391941728c5cb2d8be45405373009da2"
related: []
---

## What happens

PawnShop's openALoan checks the stored signer's ECDSA signature; at the block it is shut, as its payout call expects a return value USDT does not give. The owner can set another token; then a signer with real code breaks openALoan. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [openALoan](https://etherscan.io/address/0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [adminSetSignerAddress](https://etherscan.io/address/0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa#code) changes the signer; only the owner can call it.
- At the block [openALoan](https://etherscan.io/address/0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa#code) reverts: its USDT payout expects a return value that USDT does not give. The owner can set another token with [adminSetUSDTAddress](https://etherscan.io/address/0x5ee6ab348c852436f3353c21b32b85f2b06ce8aa#code).

## Reviewer notes

### Mechanism

openALoan (contracts/PawnShop.sol, line 88) recovers a signer on line 94 and tests it on line 95 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. adminSetSignerAddress (contracts/PawnShop.sol, line 70) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: openALoan pays the loan with ERC20(usdtAddress).transfer (line 98), whose interface expects a bool, and usdtAddress (slot 2) is USDT, whose transfer returns no data (a simulated transfer from this contract returns 0x). Every openALoan therefore reverts after the signature check. The owner, an account without code that has sent transactions, can set another token with adminSetUSDTAddress (line 66); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
