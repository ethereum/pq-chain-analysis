---
id: directloanfixedoffer-d0a40eb7-signed-loan-offer
format: 2
title: NFTfi fixed-offer loans start on forgeable ECDSA lender signatures
status: confirmed
severity: MEDIUM
justification: Paused; if its owner unpauses it, a forged lender signature spends that lender's allowance, and the code cannot change.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  name: "DirectLoanFixedOffer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207#code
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
- id: author
  source: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedOffer.sol
  line: 10
  has: "@author NFTfi"
  says: the verified source names NFTfi as its author
  for: [what]
- id: accept-checks-lender
  source: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedOffer.sol
  line: 164
  has: "if (!NFTfiSigningUtils.isValidLenderSignature(_offer, _signature)) {"
  says: a loan starts through acceptOffer only if the lender's signature on the offer is valid
  for: [what, evidence-1, notes]
- id: checker
  source: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  file: contracts/utils/NFTfiSigningUtils.sol
  line: 113
  has: "SignatureChecker.isValidSignatureNow("
  says: the lender's offer signature is checked with OpenZeppelin SignatureChecker
  for: [what, evidence-1, notes]
- id: ecdsa-first
  source: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  lines: [25, 28]
  has: "(error == ECDSA.RecoverError.NoError && recovered == signer) ||"
  says: SignatureChecker accepts an ECDSA recovery of the signer before it asks the account's ERC-1271 code
  for: [what, evidence-1, justification, notes]
- id: pull
  source: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 902
  has: "IERC20(_loanTerms.loanERC20Denomination).safeTransferFrom(_lender, _borrower, principalAmount);"
  says: the contract itself pulls the principal from the lender to the borrower, so it spends the lender's allowance to this contract
  for: [what, evidence-1, justification, notes]
- id: accept-paused
  source: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedOffer.sol
  line: 94
  has: "external virtual whenNotPaused nonReentrant returns (uint32) {"
  says: acceptOffer does not run while the contract is paused
  for: [what, notes]
- id: renegotiate-paused
  source: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 523
  has: "external whenNotPaused nonReentrant {"
  says: renegotiateLoan, the other path that checks a lender signature, does not run while paused either
  for: [notes]
- id: paused
  call: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for: [what, evidence-2, justification, notes]
- id: pause-log
  logs: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 25838597
  to: 25838597
  count: 1
  says: the contract emitted Paused at block 25,838,597
  for: [evidence-2, notes]
- id: pause-tx
  tx: "0x85b062454b5301f0d30bfe33ce9183336e06e27857978b6e96a546da3a2bdece"
  to: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  ok: true
  says: the pausing transaction went through the owner Safe
  for: [evidence-2, notes]
- id: unpause
  source: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  file: contracts/loans/BaseLoan.sol
  line: 53
  has: "function unpause() external onlyOwner {"
  says: the owner can unpause
  for: [what, justification, notes]
- id: owner
  call: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  fn: owner()(address)
  is: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the owner is 0xdca1…4c31
  for: [evidence-2, action, notes]
- id: owner-code
  code: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  is: contract
  says: the owner is a contract account
  for: [evidence-2, notes]
- id: owner-threshold
  call: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for: [evidence-2, notes]
- id: owner-nonce
  call: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  fn: nonce()(uint256)
  is: 880
  says: the owner Safe has executed 880 transactions, so it is in use
  for: [notes]
- id: no-proxy
  storage: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, notes]
- id: no-upgrade
  selector: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for: [justification, notes]
- id: registered
  call: "0x329e090ace410ac8d86f1f0c2a13486884e7072a"
  fn: getContractFromType(bytes32)(address)
  args: ["0x4449524543545f4c4f414e5f46495845445f4f46464552000000000000000000"]
  is: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  says: the loan coordinator still names this address for fixed-offer loans
  for: [notes]
- id: weth-permitted
  call: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  fn: getERC20Permit(address)(bool)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: true
  says: WETH is still a permitted loan currency
  for: [notes]
- id: lender-allowance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: allowance(address,address)(uint256)
  args: ["0xa728ada3eb99f9fe120c2014d2095784bd7f6cd4", "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"]
  is: "115792089237316195423570985008687907853269984665640564039457584007913129639935"
  says: a past lender still has an unlimited WETH allowance to this contract
  for: [what, evidence-2, notes]
- id: lender-eoa
  code: "0xa728ada3eb99f9fe120c2014d2095784bd7f6cd4"
  is: empty
  says: that lender is a plain key account
  for: [evidence-2, notes]
- id: lender-sent
  nonce: "0xa728ada3eb99f9fe120c2014d2095784bd7f6cd4"
  min: 1
  says: that lender has sent transactions, so its public key is on chain
  for: [notes]
- id: lender-loan
  logs: "0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207"
  topic: "0x4fac0ff43299a330bce57d0579985305af580acf256a6d7977083ede81be1326"
  from: 25254210
  to: 25254210
  topics: [null, null, "0x000000000000000000000000a728ada3eb99f9fe120c2014d2095784bd7f6cd4"]
  count: 1
  says: that account was the lender of a loan here (LoanLiquidated with it as lender) at block 25,254,210
  for: [evidence-2, notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lender's or signer's ECDSA check, what it moves, the pause or in-use state and who can change it all rest on passing checks of the source and the node at the block."
  claims: "3333b8dd7bb6c917824700636bcdee5e76477423ae6e358e59334480e9c59722"
related: []
---

## What happens

This NFTfi loan contract starts a loan when the lender's signed offer checks out with ECDSA, tried before the account's own code. It is paused at the block, so no loan starts; if its owner unpauses it, a forged lender signature takes that lender's approved tokens as a loan.

## Evidence

- [The verified source](https://etherscan.io/address/0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207#code) checks the lender's offer with SignatureChecker, ECDSA first, then pulls the principal from the lender.
- [The contract](https://etherscan.io/address/0xd0a40eb7fd94ee97102ba8e9342243a2b2e22207) is paused at block 26,641,000 by its owner, a Safe; a past lender still allows it to spend unlimited WETH.

## Reviewer notes

### Mechanism

acceptOffer (DirectLoanFixedOffer.sol 94, whenNotPaused) uses up the lender nonce and verifies the lender signature (line 164) through NFTfiSigningUtils.isValidLenderSignature, whose SignatureChecker accepts an ECDSA recovery of the signer before ERC-1271 (NFTfiSigningUtils.sol 113; SignatureChecker.sol 25-28). _createLoanNoNftTransfer then pulls the principal from the lender to the caller as borrower (DirectLoanBaseMinimal.sol 902). A lender who moves to account code stays forgeable through the old key. renegotiateLoan (line 523) checks a lender signature too and is also whenNotPaused.

### Checks

- paused() is true at block 26,641,000; Paused was emitted at block 25,838,597 by a transaction sent through the owner Safe. The owner can unpause (BaseLoan.sol 53), so the path is dormant, not closed.
- Owner: a Safe with threshold 2 and nonce 880. EIP-1967 implementation slot empty; no upgradeTo or upgradeToAndCall selector, so the verification cannot change.
- The loan coordinator 0x329e…072a still names this address for fixed-offer loans, and WETH is still permitted.
- Lender 0xa728…6cd4, a plain key account that has sent transactions and lent here (a loan liquidated at block 25,254,210), still has an unlimited WETH allowance to this contract.
- Not read: other lenders' allowances, and NFT collateral of loans still open.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; "V2.3" and "wound down" dropped for lack of a check, pause history, upgradeability, coordinator registration and a live lender allowance added as checks; allowances are to this contract itself.
