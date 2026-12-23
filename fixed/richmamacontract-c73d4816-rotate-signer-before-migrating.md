---
id: richmamacontract-c73d4816-rotate-signer-before-migrating
format: 2
title: 'RichMamaContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Supply is at its cap at the block. If the owner raises it, a signer with real code breaks mint.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc73d48167123430958049ca698137927b3c9441c'
  name: RichMamaContract
  code: verified
  code_url: https://etherscan.io/address/0xc73d48167123430958049ca698137927b3c9441c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x272422f38181f3887da85a7c886619a83ba9feee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc73d48167123430958049ca698137927b3c9441c'
  file: contracts/RichMamaContract.sol
  line: 105
  has: return signerAddress == _messageHash.toEthSignedMessageHash().recover(_signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc73d48167123430958049ca698137927b3c9441c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc73d48167123430958049ca698137927b3c9441c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc73d48167123430958049ca698137927b3c9441c'
  file: contracts/RichMamaContract.sol
  line: 99
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0xc73d48167123430958049ca698137927b3c9441c'
  slot: 15
  is: '0x000000000000000000000000272422f38181f3887da85a7c886619a83ba9feee'
  says: 'the stored signerAddress (slot 15 in the declared layout; price is slot 13, maxSupply 14) is 0x2724…feee'
  for: [evidence-3, notes]
- id: signer-code
  code: '0x272422f38181f3887da85a7c886619a83ba9feee'
  is: empty
  says: the stored signer has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc73d48167123430958049ca698137927b3c9441c'
  file: 'contracts/RichMamaContract.sol'
  line: 131
  has: 'require(totalSupply() + _mintAmount <= maxSupply, "NOT_ENOUGH_MINTS_AVAILABLE");'
  says: 'mint reverts unless the supply stays within maxSupply'
  for: [what, justification, notes]
- id: shut-amount
  source: '0xc73d48167123430958049ca698137927b3c9441c'
  file: 'contracts/RichMamaContract.sol'
  line: 124
  has: 'require(_mintAmount > 0 && _mintAmount <= _maxAllowedMints, "INVALID_MINT_AMOUNT");'
  says: 'a zero mint is refused, so a full supply stops every mint'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc73d48167123430958049ca698137927b3c9441c'
  fn: 'maxSupply()(uint256)'
  is: 4000
  says: 'the cap is 4,000 at the block'
  for: [what, evidence-3, justification, notes]
- id: shut-supply
  call: '0xc73d48167123430958049ca698137927b3c9441c'
  fn: 'totalSupply()(uint256)'
  is: 4000
  says: 'all 4,000 tokens are minted at the block: mint is shut'
  for: [what, evidence-3, justification, notes]
- id: shut-sale
  call: '0xc73d48167123430958049ca698137927b3c9441c'
  fn: 'isSaleActive()(bool)'
  is: true
  says: 'the sale switch is on: only the cap stops mint'
  for: [what, notes]
- id: shut-pause
  call: '0xc73d48167123430958049ca698137927b3c9441c'
  fn: 'paused()(bool)'
  is: false
  says: 'the contract is not paused'
  for: [what, notes]
- id: shut-setter
  source: '0xc73d48167123430958049ca698137927b3c9441c'
  file: 'contracts/RichMamaContract.sol'
  lines: [84, 86]
  has: 'function setMaxSupply(uint256 _maxSupply) public onlyOwner {'
  says: 'the owner can raise the cap with setMaxSupply; nothing locks it'
  for: [what, evidence-3, justification, notes]
- id: shut-owner
  call: '0xc73d48167123430958049ca698137927b3c9441c'
  fn: 'owner()(address)'
  is: '0x272422f38181f3887da85a7c886619a83ba9feee'
  says: 'the owner is 0x272422f38181f3887da85a7c886619a83ba9feee, the same account as the stored signer'
  for: [what, evidence-3, justification, notes]
- id: shut-owner-code
  code: '0x272422f38181f3887da85a7c886619a83ba9feee'
  is: empty
  says: 'the owner is an account without code'
  for: [what, evidence-3, justification, notes]
- id: shut-owner-nonce
  nonce: '0x272422f38181f3887da85a7c886619a83ba9feee'
  is: 44
  says: 'the owner has sent 44 transactions: a live key'
  for: [what, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mint accepts only the stored signer (RichMamaContract.sol:105; slot 15 = 0x2724\u2026feee, no code, no 1271); that owner (live, nonce 44) rotates via setSignerAddress:99, lifts the cap via setMaxSupply:84"
  claims: "d699b0c90957feb04203d1886b2cbfe8a20a417764a0e8af19eb246ba2251f53"
related: []
---

## What happens

RichMamaContract's mint checks the stored signer's ECDSA signature, and at the block mint is shut: all 4,000 tokens its cap allows are minted. The owner can raise the cap; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0xc73d48167123430958049ca698137927b3c9441c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xc73d48167123430958049ca698137927b3c9441c#code) changes the signer; only the owner can call it.
- The stored signer is [0x2724…feee](https://etherscan.io/address/0x272422f38181f3887da85a7c886619a83ba9feee), an account without code that is also the owner. Supply is at its 4,000 cap; the owner can raise it with [setMaxSupply](https://etherscan.io/address/0xc73d48167123430958049ca698137927b3c9441c#code).

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/RichMamaContract.sol, line 104) recovers a signer on line 105 and tests it on line 105 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/RichMamaContract.sol, line 99) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() equals maxSupply() (4,000) at the block, so mint reverts on line 131, and line 124 refuses a zero mint. The owner 0x2724…feee, an account without code that has sent 44 transactions, can raise the cap with setMaxSupply (line 84); isSaleActive is true, paused is false and nothing locks the cap, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#513) states the shut signed path and how it reopens; migration notice and rating stand.
