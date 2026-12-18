---
id: erc1155claim-6a59fb76-rotate-signer-before-migrating
format: 2
title: 'ERC1155Claim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed mint is closed: the period''s token allocation is used up. The owner reopens it with setCurrentPeriodAmount.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  name: ERC1155Claim
  code: verified
  code_url: https://etherscan.io/address/0x6a59fb76f9857fb8e50717f4c974e84ee8da322a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2aca43182880c9b8313bac92496c4c8a3667cbb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  file: contracts/claim/ERC1155Claim.sol
  line: 193
  has: msgHash.toEthSignedMessageHash().recover(_signature) == claimSigner,
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  file: contracts/claim/ERC1155Claim.sol
  line: 82
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  fn: claimSigner()(address)
  is: '0x18589427cc1b3c40f0adda405768437d6f63722f'
  says: The signer it keeps in storage is 0x18589427cc1b3c40f0adda405768437d6f63722f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x18589427cc1b3c40f0adda405768437d6f63722f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  file: contracts/claim/ERC1155Claim.sol
  lines: [199, 202]
  has: 'require( currentGeneralTokenId <= currentPeriodAmount, "ERC1155Token#getGeneralTokenId: no more tokens during this period" );'
  says: The general path reverts once the period allocation is used up
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  file: contracts/claim/ERC1155Claim.sol
  lines: [213, 214]
  has: '} else { return getGeneralTokenId();'
  says: An exhausted whitelist path falls to the same period guard
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  file: contracts/claim/ERC1155Claim.sol
  lines: [104, 106]
  has: function setCurrentPeriodAmount(uint256 _currentPeriodAmount) public onlyOwner
  says: Only the owner can raise the period allocation
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  file: contracts/claim/ERC1155Claim.sol
  line: 108
  has: 'require(_currentPeriodAmount > currentPeriodAmount, "invalid amount ");'
  says: A reopen can only raise the allocation
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  source: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  file: contracts/claim/ERC1155Claim.sol
  line: 110
  has: _currentPeriodAmount <= totalSupply,
  says: The new allocation cannot pass the total supply
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  fn: currentGeneralTokenId()(uint256)
  is: 301
  says: Next general token id at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  fn: currentPeriodAmount()(uint256)
  is: 300
  says: Period allocation at the block, used up
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  fn: currentWhiteTokenId()(uint256)
  is: 106
  says: Whitelist tokens handed out at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-9
  call: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  fn: initGeneralTokenId()(uint256)
  is: 106
  says: Whitelist allocation ends at 106, so that path is done
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-10
  call: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  fn: totalSupply()(uint256)
  is: 999
  says: Total supply at the block, the cap the owner can raise to
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-11
  call: '0x6a59fb76f9857fb8e50717f4c974e84ee8da322a'
  fn: owner()(address)
  is: '0xb2aca43182880c9b8313bac92496c4c8a3667cbb'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (ERC1155Claim.sol:193) compares the recovered address to stored claimSigner (code-less 0x1858\u2026722f); no 1271 selector; owner-only setSigner (line 82) can rotate it."
  claims: "55aa6096f77a06129f0511d2d18048c84ef7624066a5c5e9c4c08e3e7b64c7d3"
- who: "parithosh:01a25aa1-74eb, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both claim paths revert at the block with the period allocation used up (301 of 300, whitelist 106 of 106); the owner reopens it with setCurrentPeriodAmount"
  claims: "05d1ed9095dffdeb10f6ad825d0e5fda12eac8906123dc53b9a8adf6908ec431"
related: []
---

## What happens

ERC1155Claim's mint takes an ECDSA signature and then reverts: the whitelist allocation is done and the period's tokens are used up. The owner reopens it with setCurrentPeriodAmount. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0x6a59fb76f9857fb8e50717f4c974e84ee8da322a#code) takes a signature but reverts while the period allocation is used up; the owner raises it with setCurrentPeriodAmount.
- [setSigner](https://etherscan.io/address/0x6a59fb76f9857fb8e50717f4c974e84ee8da322a#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1858…722f](https://etherscan.io/address/0x18589427cc1b3c40f0adda405768437d6f63722f), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/claim/ERC1155Claim.sol, line 174) recovers a signer on line 193 and tests it on line 193 against the signer it keeps in storage (claimSigner() returns 0x18589427cc1b3c40f0adda405768437d6f63722f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/claim/ERC1155Claim.sol, line 82) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Dormant: every signed mint reverts at the block: the whitelist allocation is done (currentWhiteTokenId 106 of 106) and the period allocation is used up (next general token 301 of 300). The owner reopens it by raising currentPeriodAmount, up to the 999 total supply.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
