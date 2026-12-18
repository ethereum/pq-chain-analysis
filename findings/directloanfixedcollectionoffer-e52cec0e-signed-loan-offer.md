---
id: directloanfixedcollectionoffer-e52cec0e-signed-loan-offer
format: 2
title: NFTfi collection-offer loans start on forgeable ECDSA lender signatures
status: confirmed
severity: MEDIUM
justification: Paused; if its owner unpauses it, a forged lender signature spends that lender's allowance, and the code cannot change.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  name: "DirectLoanFixedCollectionOffer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe52cec0e90115abeb3304baa36bc2655731f7934#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
value:
  usd: 42
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the contract paused for good; any new loan contract should verify offers through the signer's account code.
evidence_level: source
checks:
- id: checker
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedCollectionOffer.sol
  line: 108
  has: "require(NFTfiSigningUtils.isValidLenderSignature(offerToCheck, _signature), \"Lender signature is invalid\");"
  says: a collection-offer loan starts only if the lender's signature on the offer is valid
  for: [what, evidence-1, notes]
- id: lender-checker
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: contracts/utils/NFTfiSigningUtils.sol
  line: 314
  has: "SignatureChecker.isValidSignatureNow("
  says: the lender's offer signature is checked with OpenZeppelin SignatureChecker
  for: [what, evidence-1, notes]
- id: ecdsa-first
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  lines: [30, 33]
  has: "if (error == ECDSA.RecoverError.NoError && recovered == signer) {"
  says: SignatureChecker returns true on an ECDSA recovery of the signer before it asks the account's ERC-1271 code
  for: [what, evidence-1, justification, notes]
- id: nonce-kept
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedCollectionOffer.sol
  lines: [100, 102]
  has: "we are not invalidating the nonce as part of acceptOffer"
  says: a collection offer's nonce is checked but not used up, so one signed offer can start several loans
  for: [notes]
- id: pull
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 854
  has: "safeTransferFrom(_lender, _borrower, principalAmount)"
  says: the contract itself pulls the principal from the lender to the borrower, so it spends the lender's allowance to this contract
  for: [what, evidence-1, justification, notes]
- id: accept-paused
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedOffer.sol
  lines: [95, 99]
  has: "external whenNotPaused nonReentrant {"
  says: acceptOffer does not run while the contract is paused
  for: [what, notes]
- id: renegotiate-paused
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  lines: [458, 466]
  has: "external whenNotPaused nonReentrant {"
  says: renegotiateLoan, the other path that checks a lender signature, does not run while paused either
  for: [notes]
- id: paused
  call: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for: [what, evidence-2, justification, notes]
- id: pause-log
  logs: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 20570482
  to: 20570482
  count: 1
  says: the contract emitted Paused at block 20,570,482
  for: [evidence-2, notes]
- id: pause-tx
  tx: "0x89ba3861d7244a4fd445acbc38303a5365bb8abb844667991f52d91da8fafad7"
  to: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  ok: true
  says: the pausing transaction went through the owner Safe
  for: [evidence-2, notes]
- id: unpause
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: contracts/loans/BaseLoan.sol
  line: 53
  has: "function unpause() external onlyOwner {"
  says: the owner can unpause
  for: [what, justification, notes]
- id: owner
  call: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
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
  storage: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, notes]
- id: no-upgrade
  selector: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for: [justification, notes]
- id: registered
  call: "0x0c90c8b4aa8549656851964d5fb787f0e4f54082"
  fn: getContractFromType(bytes32)(address)
  args: ["0x4449524543545f4c4f414e5f46495845445f434f4c4c454354494f4e00000000"]
  is: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  says: the loan coordinator still names this address for collection-offer loans
  for: [notes]
- id: weth-permitted
  call: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  fn: getERC20Permit(address)(bool)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: true
  says: WETH is still a permitted loan currency
  for: [notes]
- id: lender-allowance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: allowance(address,address)(uint256)
  args: ["0x8685c4fb3938862d26ce93ec7dccbef5140064a4", "0xe52cec0e90115abeb3304baa36bc2655731f7934"]
  is: "115792089237316195423570985008687907853269984665640564039457584007913129639935"
  says: a past lender still has an unlimited WETH allowance to this contract
  for: [what, evidence-2, notes]
- id: lender-eoa
  code: "0x8685c4fb3938862d26ce93ec7dccbef5140064a4"
  is: empty
  says: that lender is a plain key account
  for: [evidence-2, notes]
- id: lender-loan
  logs: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  topic: "0x42cc7f53ef7b494c5dd6f0095175f7d07b5d3d7b2a03f34389fea445ba4a3a8b"
  from: 18678232
  to: 18678232
  topics: [null, null, "0x0000000000000000000000008685c4fb3938862d26ce93ec7dccbef5140064a4"]
  count: 1
  says: that account lent through this contract (LoanStarted with it as lender) at block 18,678,232
  for: [evidence-2, notes]
- id: ape-held
  call: "0x4d224452801aced8b2f0aebe155379bb5d594381"
  fn: balanceOf(address)(uint256)
  args: ["0xe52cec0e90115abeb3304baa36bc2655731f7934"]
  is: "856000000000000000000"
  says: the contract holds 856 APE
  for: [whose, notes]
- id: ape-in
  logs: "0x4d224452801aced8b2f0aebe155379bb5d594381"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 16436757
  to: 16436757
  topics: ["0x0000000000000000000000005954ab967bc958940b7eb73ee84797dc8a2afbb9", "0x000000000000000000000000e52cec0e90115abeb3304baa36bc2655731f7934"]
  count: 1
  has: "2e6762e8b7b6600000"
  says: the 856 APE came in one transfer from the ApeCoin staking contract at block 16,436,757
  for: [whose, notes]
- id: ape-in-tx
  tx: "0xd94e8802584775b1b3b0b2c0846c2e1aa369fef9a5c6d0599be2e5350919eb28"
  to: "0x5954ab967bc958940b7eb73ee84797dc8a2afbb9"
  ok: true
  says: that transfer came from a successful call to the ApeCoin staking contract
  for: [whose, notes]
- id: ape-pair-withdraw
  logs: "0x5954ab967bc958940b7eb73ee84797dc8a2afbb9"
  topic: "0x63a13470c4507d4f2c9d1bad1b7d603229456f8ebe7d3048d5cd8a02cf8d1ee6"
  from: 16436757
  to: 16436757
  topics: ["0x00000000000000000000000044d26e5dff3296bc1fe6526f0bc75a2f209f9594"]
  count: 1
  has: "00000000000000000000000000000000000000000000002e6762e8b7b660000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000146"
  says: a user withdrew 856 APE of a pair stake (WithdrawPairNft) on BAYC 326 in that transaction
  for: [whose, notes]
- id: bayc-collateral
  call: "0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d"
  fn: ownerOf(uint256)(address)
  args: ["326"]
  at: 16436756
  is: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  says: BAYC 326 was held by this contract as loan collateral, so the stake's APE was paid to it
  for: [whose, notes]
- id: fee-to-owner
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 938
  has: "safeTransferFrom(msg.sender, owner(), adminFee)"
  says: admin fees go straight to the owner and never sit in the contract
  for: [whose, notes]
- id: drain
  source: "0xe52cec0e90115abeb3304baa36bc2655731f7934"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  lines: [346, 350]
  has: "function drainERC20Airdrop(address _tokenAddress, address _receiver) external onlyOwner {"
  says: only the owner can move ERC-20 tokens out of the contract
  for: [whose, notes]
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
  claims: "42d11882f63cc7d4f56bf6529170e5e53469353be69989bc35d551e29e531865"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lender ECDSA check, what it moves, the pause or in-use state, whose the held value is and who can change it all rest on passing checks at the block."
  claims: "90d2f5be61727d01e0c6e48c0853c8d70e8bb403c44e3760530301fbba6c1318"
related: []
---

## What happens

This NFTfi loan contract starts a loan on a lender's signed collection offer, accepting ECDSA before the lender's account code. It is paused at the block, so no loan starts; if its owner unpauses it, a forged lender signature takes that lender's approved tokens as a loan.

## Evidence

- [The verified source](https://etherscan.io/address/0xe52cec0e90115abeb3304baa36bc2655731f7934#code) checks the lender's offer with SignatureChecker, ECDSA first, then pulls the principal from the lender.
- [The contract](https://etherscan.io/address/0xe52cec0e90115abeb3304baa36bc2655731f7934) is paused at block 26,641,000 by its owner, a Safe; a past lender still allows it to spend unlimited WETH.

## Reviewer notes

### Mechanism

acceptOffer (DirectLoanFixedOffer.sol 95-99, whenNotPaused) calls the collection _acceptOffer (DirectLoanFixedCollectionOffer.sol 100-108): it checks the lender nonce without using it up, zeroes the NFT id and verifies the lender signature through NFTfiSigningUtils.isValidLenderSignature (line 314), whose SignatureChecker returns on an ECDSA recovery of the signer before ERC-1271 (lines 30-33). _createLoanNoNftTransfer then pulls the principal from the lender to the caller as borrower (DirectLoanBaseMinimal.sol 854). A lender who moves to account code stays forgeable through the old key. renegotiateLoan (458-466) checks a lender signature too and is also whenNotPaused.

### Checks

- paused() is true at block 26,641,000; Paused was emitted at block 20,570,482 by a transaction sent through the owner Safe. The owner can unpause (BaseLoan.sol 53), so the path is dormant, not closed.
- Owner: a Safe with threshold 2 and nonce 880. EIP-1967 implementation slot empty; no upgradeTo or upgradeToAndCall selector, so the verification cannot change.
- The loan coordinator 0x0c90…4082 still names this address for collection-offer loans, and WETH is still permitted.
- Lender 0x8685…64a4, a plain key account that lent here at block 18,678,232, still has an unlimited WETH allowance to this contract.
- Held value: 856 APE. It arrived at block 16,436,757 when a user withdrew an ApeCoin pair stake on BAYC 326, then collateral here, so the stake's principal was paid to this contract. Fees go straight to the owner, so it is a user's stake, not fees; only the owner can move it (drainERC20Airdrop).

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; lender-signature line corrected (122 was the borrower one), "wound down" and "V2" dropped for lack of a check, pause history, upgradeability, coordinator registration and a live lender allowance added as checks.
- 2026-12-17: whose set to users: the $42 is 856 APE from a user's ApeCoin pair stake on collateral BAYC 326.
