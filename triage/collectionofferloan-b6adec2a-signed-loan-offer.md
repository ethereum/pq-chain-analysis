---
id: collectionofferloan-b6adec2a-signed-loan-offer
format: 2
title: NFTfi V3 collection offers starts loans on forgeable ECDSA lender signatures
status: candidate
severity: MEDIUM
justification: Paused; if unpaused, a forged lender signature spends that lender's allowance, and only a new deployment fixes it.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  name: "CollectionOfferLoan"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the contract paused for good; any new loan contract should verify offers through the signer's account code.
evidence_level: source
checks:
- id: checker
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: contracts/utils/NFTfiSigningUtils.sol
  line: 96
  has: "SignatureChecker.isValidSignatureNow("
  says: the lender signature goes through SignatureChecker
  for: [what, evidence-1]
- id: ecdsa-first
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  line: 25
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: SignatureChecker accepts an ECDSA recovery before trying ERC-1271, so a migrated lender stays forgeable
  for: [what, evidence-1, justification]
- id: pull
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: contracts/loans/loanTypes/LoanBaseMinimal.sol
  lines: [894, 897]
  has: "_loanTerms.lender,"
  says: the principal is moved from the lender's allowance to the borrower
  for: [what, evidence-2]
- id: unpause
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: contracts/loans/BaseLoan.sol
  line: 53
  has: "function unpause() external onlyOwner {"
  says: the owner can unpause
  for: [notes, justification]
- id: paused
  call: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for: [what, notes]
- id: owner
  call: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  fn: owner()(address)
  is: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the owner is NFTfi's Safe
  for: [notes, action]
- id: owner-code
  code: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  is: contract
  says: the owner is a contract account (a Safe proxy)
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This NFTfi loan contract starts a loan when the lender's signed offer checks out with ECDSA, tried before the account's own code. NFTfi wound down and the contract is paused at the block, so no loan starts today; if it is unpaused, a forged lender signature borrows that lender's approved tokens.

## Evidence

- [The verified source](https://etherscan.io/address/0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d#code) checks the lender's offer signature with OpenZeppelin SignatureChecker, ECDSA first, then moves the principal from the lender.
- [The contract](https://etherscan.io/address/0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d) is paused at block 26,641,000; its owner is NFTfi's Safe.

## Reviewer notes

### Mechanism

Starting a loan checks the lender's signature (contracts/utils/NFTfiSigningUtils.sol line 96, whose SignatureChecker tries ECDSA.tryRecover first, line 25) and then moves the principal from the lender (contracts/loans/loanTypes/LoanBaseMinimal.sol line 894). A lender who migrated is still forged through the old key. The contract is paused at the block, so the path is dormant. The owner Safe can unpause it (BaseLoan.sol lines 41 and 53). The code cannot be upgraded. Lenders' allowances sit with the contract or its transfer manager; they were not read.

### Checks

- eth_getCode at block 26,641,000: 23,383 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,641,000: 0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31
- Sourcify/Blockscout/Routescan for 0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d: verified, name CollectionOfferLoan
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Dormant: paused at block 26,641,000.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
