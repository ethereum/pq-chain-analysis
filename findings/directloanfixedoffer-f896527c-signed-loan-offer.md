---
id: directloanfixedoffer-f896527c-signed-loan-offer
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
  address: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  name: "DirectLoanFixedOffer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf896527c49b44aab3cf22ae356fa3af8e331f280#code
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
- id: accept
  source: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedOffer.sol
  line: 166
  has: "require(NFTfiSigningUtils.isValidLenderSignature(_offer, _signature), \"Lender signature is invalid\");"
  says: a fixed-offer loan starts only if the lender's signature on the offer is valid
  for: [what, evidence-1, notes]
- id: nonce-used
  source: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedOffer.sol
  lines: [162, 164]
  has: "_nonceHasBeenUsedForUser[_signature.signer][_signature.nonce] = true;"
  says: each signed offer's nonce is checked and used up, so one offer starts one loan
  for: [notes]
- id: lender-checker
  source: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  file: contracts/utils/NFTfiSigningUtils.sol
  line: 314
  has: "SignatureChecker.isValidSignatureNow("
  says: the lender's offer signature is checked with OpenZeppelin SignatureChecker
  for: [what, evidence-1, notes]
- id: ecdsa-first
  source: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  lines: [30, 33]
  has: "if (error == ECDSA.RecoverError.NoError && recovered == signer) {"
  says: SignatureChecker returns true on an ECDSA recovery of the signer before it asks the account's ERC-1271 code
  for: [what, evidence-1, justification, notes]
- id: pull
  source: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 854
  has: "safeTransferFrom(_lender, _borrower, principalAmount)"
  says: the contract itself pulls the principal from the lender to the borrower, so it spends the lender's allowance to this contract
  for: [what, evidence-1, justification, notes]
- id: accept-paused
  source: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedOffer.sol
  lines: [101, 105]
  has: "external whenNotPaused nonReentrant {"
  says: acceptOffer does not run while the contract is paused
  for: [what, notes]
- id: renegotiate-paused
  source: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  lines: [458, 466]
  has: "external whenNotPaused nonReentrant {"
  says: renegotiateLoan, the other path that checks a lender signature, does not run while paused either
  for: [notes]
- id: paused
  call: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for: [what, evidence-2, justification, notes]
- id: pause-log
  logs: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 15795320
  to: 15795320
  count: 1
  says: the contract emitted Paused at block 15,795,320
  for: [evidence-2, notes]
- id: pause-tx
  tx: "0x20cd654a647979fd653ed86cd5aa3b881c5e64f76a5d337136a75ca20d4731f1"
  to: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  ok: true
  says: the pausing transaction went through the owner Safe
  for: [evidence-2, notes]
- id: unpause
  source: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  file: contracts/loans/BaseLoan.sol
  line: 53
  has: "function unpause() external onlyOwner {"
  says: the owner can unpause
  for: [what, justification, notes]
- id: owner
  call: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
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
  storage: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, notes]
- id: no-upgrade
  selector: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for: [justification, notes]
- id: registered
  call: "0x0c90c8b4aa8549656851964d5fb787f0e4f54082"
  fn: getContractFromType(bytes32)(address)
  args: ["0x4449524543545f4c4f414e5f46495845445f4f46464552000000000000000000"]
  is: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  says: the loan coordinator still names this address for fixed-offer loans
  for: [notes]
- id: redeploy
  call: "0x0c90c8b4aa8549656851964d5fb787f0e4f54082"
  fn: getContractFromType(bytes32)(address)
  args: ["0x4449524543545f4c4f414e5f46495845445f52454445504c4f59000000000000"]
  is: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  says: the coordinator names another address for the later redeployed fixed loan type
  for: [notes]
- id: weth-permitted
  call: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  fn: getERC20Permit(address)(bool)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: true
  says: WETH is still a permitted loan currency
  for: [notes]
- id: lender-allowance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: allowance(address,address)(uint256)
  args: ["0x1de3b813d4fbc2fe394bc3d1c356f4321aff20ce", "0xf896527c49b44aab3cf22ae356fa3af8e331f280"]
  is: "115792089237316195423570985008687907853269984665640564039457584007913129639935"
  says: a past lender still has an unlimited WETH allowance to this contract
  for: [what, evidence-2, notes]
- id: lender-eoa
  code: "0x1de3b813d4fbc2fe394bc3d1c356f4321aff20ce"
  is: empty
  says: that lender is a plain key account
  for: [evidence-2, notes]
- id: lender-loan
  logs: "0xf896527c49b44aab3cf22ae356fa3af8e331f280"
  topic: "0x42cc7f53ef7b494c5dd6f0095175f7d07b5d3d7b2a03f34389fea445ba4a3a8b"
  from: 15634196
  to: 15634196
  topics: [null, null, "0x0000000000000000000000001de3b813d4fbc2fe394bc3d1c356f4321aff20ce"]
  count: 1
  says: that account lent through this contract (LoanStarted with it as lender) at block 15,634,196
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
  claims: "8924dec502689b0ae237cafbbda20dddbe3c3558e4d54f7b764e4a14fe12276a"
related: []
---

## What happens

This NFTfi loan contract starts a loan on a lender's signed offer, accepting ECDSA before the lender's account code. It is paused at the block, so no loan starts; if its owner unpauses it, a forged lender signature takes that lender's approved tokens as a loan.

## Evidence

- [The verified source](https://etherscan.io/address/0xf896527c49b44aab3cf22ae356fa3af8e331f280#code) checks the lender's offer with SignatureChecker, ECDSA first, then pulls the principal from the lender.
- [The contract](https://etherscan.io/address/0xf896527c49b44aab3cf22ae356fa3af8e331f280) is paused at block 26,641,000 by its owner, a Safe; a past lender still allows it to spend unlimited WETH.

## Reviewer notes

### Mechanism

acceptOffer (DirectLoanFixedOffer.sol 101-105, whenNotPaused) calls _acceptOffer, which uses up the lender nonce (162-164) and verifies the lender signature (166) through NFTfiSigningUtils.isValidLenderSignature (line 314), whose SignatureChecker returns on an ECDSA recovery of the signer before ERC-1271 (lines 30-33). _createLoanNoNftTransfer then pulls the principal from the lender to the caller as borrower (DirectLoanBaseMinimal.sol 854). A lender who moves to account code stays forgeable through the old key. renegotiateLoan (458-466) checks a lender signature too and is also whenNotPaused.

### Checks

- paused() is true at block 26,641,000; Paused was emitted at block 15,795,320 by a transaction sent through the owner Safe. The owner can unpause (BaseLoan.sol 53), so the path is dormant, not closed.
- Owner: a Safe with threshold 2 and nonce 880. EIP-1967 implementation slot empty; no upgradeTo or upgradeToAndCall selector, so the verification cannot change.
- The loan coordinator 0x0c90…4082 still names this address for fixed-offer loans, and WETH is still permitted. It names 0x8252…2bc8 for the later redeployed fixed loan type, which has its own entry.
- Lender 0x1de3…20ce, a plain key account that lent here at block 15,634,196, still has an unlimited WETH allowance to this contract.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; lender-signature line corrected (122 was the borrower one), "wound down" and "V2" dropped for lack of a check, pause history, upgradeability, coordinator registration and a live lender allowance added as checks.
