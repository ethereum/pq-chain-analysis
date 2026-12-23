---
id: originationcontroller-4c52ca29-signed-loan-offer
format: 2
title: Arcade v2 loan controller starts loans on forgeable ECDSA lender signatures
status: confirmed
severity: MEDIUM
justification: A forged lender signature spends that lender's allowance to it; a live 3-of-4 Safe can upgrade the check.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x4c52ca29388a8a854095fd2beb83191d68dc840b"
  name: "OriginationController"
  project: arcade
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4c52ca29388a8a854095fd2beb83191d68dc840b#code
  proxy_of: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the controller to ask ERC-1271 before ECDSA, or revoke its originator role.
evidence_level: source
checks:
- id: recover
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 529
  has: "signer = ECDSA.recover(sighash, sig.v, sig.r, sig.s);"
  says: the signed loan terms are recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ecdsa-first
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 698
  has: "if (!isSelfOrApproved(shouldBeSigner, signer) && !isApprovedForContract(shouldBeSigner, sig, sighash)) {"
  says: a recovered ECDSA signer passes before ERC-1271 is asked, so a migrated account stays forgeable
  for: [what, evidence-1, justification]
- id: pull
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 719
  has: "IERC20Upgradeable(loanTerms.payableCurrency).safeTransferFrom(lender, address(this), loanTerms.principal);"
  says: the controller pulls the principal from the lender's allowance to it
  for: [what, evidence-2]
- id: collateral
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 722
  has: "IERC721(loanTerms.collateralAddress).transferFrom(borrower, address(this), loanTerms.collateralId);"
  says: the collateral comes from the borrower, any ERC-721 the signed terms name
  for: [notes]
- id: terms-guards
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  lines: [626, 643]
  has: "if (terms.deadline < block.timestamp) revert OC_SignatureIsExpired(terms.deadline);"
  says: the terms are checked for principal, duration, rate, installments and deadline only, with no list of currencies or collections
  for: [notes]
- id: project
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 49
  has: "in the Arcade.xyz lending protocol"
  says: the verified source names the Arcade.xyz lending protocol
  for: [notes, project]
- id: upgrade
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 142
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyRole(ADMIN_ROLE) {}"
  says: the admin role can upgrade the controller
  for: [justification, action]
- id: admin
  call: "0x4c52ca29388a8a854095fd2beb83191d68dc840b"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", 0]
  is: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
  says: the admin role holder
  for: [admin, justification, action]
- id: admin-count
  call: "0x4c52ca29388a8a854095fd2beb83191d68dc840b"
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775"]
  is: 1
  says: the admin role has one holder
  for: [admin, justification]
- id: admin-code
  code: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
  is: contract
  says: the admin's account type
  for: [notes]
- id: admin-safe
  storage: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
  slot: 0
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: the admin is a proxy of the Safe 1.3.0 singleton
  for: [justification, notes]
- id: admin-threshold
  call: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs three signatures
  for: [justification, notes]
- id: admin-owners
  call: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
  fn: getOwners()(address[])
  is: ["0x21adafaa34d250a4fa0f8a4d2e2424aba0cee563", "0xcf0f83558a4faafcf2c1e03f6e3dc707183e190b", "0x80f12ff7d295a1c5f2f772804793b01f54d2c598", "0x23b8ad0f4728061ef46e7047dbbaea80a47ae3cd"]
  says: the Safe has four owners
  for: [justification, notes]
- id: admin-live
  call: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
  fn: nonce()(uint256)
  is: 145
  says: the Safe has executed 145 transactions, so it is live
  for: [justification, notes]
- id: loancore
  call: "0x4c52ca29388a8a854095fd2beb83191d68dc840b"
  fn: loanCore()(address)
  is: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  says: the LoanCore this controller originates on
  for: [what, notes]
- id: originator
  call: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x59abfac6520ec36a6556b2a4dd949cc40007459bcd5cd2507f1e5cc77b6bc97e", "0x4c52ca29388a8a854095fd2beb83191d68dc840b"]
  is: true
  says: this controller holds the originator role on its LoanCore
  for: [what, notes]
- id: originator-count
  call: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ["0x59abfac6520ec36a6556b2a4dd949cc40007459bcd5cd2507f1e5cc77b6bc97e"]
  is: 1
  says: it is LoanCore's only originator
  for: [notes]
- id: lc-admin
  call: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", 0]
  is: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
  says: the same Safe holds LoanCore's admin role, which can pause LoanCore and revoke the originator role
  for: [notes]
- id: lc-lock
  storage: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  slot: 358
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: LoanCore's reentrancy lock is set and free, so startLoan can run
  for: [notes]
- id: loans-now
  storage: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  slot: 354
  is: "0x0000000000000000000000000000000000000000000000000000000000000aef"
  says: LoanCore's loan counter stands at 2,799 at the block
  for: [notes]
- id: loans-then
  storage: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  slot: 354
  at: 18074778
  is: "0x0000000000000000000000000000000000000000000000000000000000000aee"
  says: the counter stood one lower just before block 18,074,779
  for: [notes]
- id: loans-last
  storage: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  slot: 354
  at: 18074779
  is: "0x0000000000000000000000000000000000000000000000000000000000000aef"
  says: the last loan started at block 18,074,779 (2023-09-06); the counter has not moved since
  for: [notes]
- id: lc-impl
  storage: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006ddb57101a17854109c3b9feb80ae19662ea950f"
  says: LoanCore is a proxy of implementation 0x6ddb5710
  for: [notes]
- id: lc-start
  source: "0x6ddb57101a17854109c3b9feb80ae19662ea950f"
  file: contracts/LoanCore.sol
  line: 168
  has: "external override whenNotPaused onlyRole(ORIGINATOR_ROLE) nonReentrant returns (uint256 loanId)"
  says: startLoan runs only for an originator, while LoanCore is unpaused and its lock is free
  for: [notes]
- id: lc-counter
  source: "0x6ddb57101a17854109c3b9feb80ae19662ea950f"
  file: contracts/LoanCore.sol
  lines: [174, 175]
  has: "loanIdTracker.increment();"
  says: each new loan takes the next id from the loan counter
  for: [notes]
- id: lc-pay
  source: "0x6ddb57101a17854109c3b9feb80ae19662ea950f"
  file: contracts/LoanCore.sol
  line: 197
  has: "IERC20Upgradeable(terms.payableCurrency).safeTransfer(borrower, _getPrincipalLessFees(terms.principal));"
  says: LoanCore pays the principal, less fees, to the borrower
  for: [notes]
- id: lc-pause
  source: "0x6ddb57101a17854109c3b9feb80ae19662ea950f"
  file: contracts/LoanCore.sol
  line: 569
  has: "function pause() external onlyRole(ADMIN_ROLE) {"
  says: LoanCore's admin role can pause it
  for: [notes]
- id: lc-role-admin
  source: "0x6ddb57101a17854109c3b9feb80ae19662ea950f"
  file: contracts/LoanCore.sol
  line: 120
  has: "_setRoleAdmin(ORIGINATOR_ROLE, ADMIN_ROLE);"
  says: LoanCore's admin role grants and revokes the originator role
  for: [notes]
- id: lc-lock-src
  source: "0x6ddb57101a17854109c3b9feb80ae19662ea950f"
  file: contracts/LoanCore.sol
  line: 706
  has: "require(_locked == 1, \"REENTRANCY\");"
  says: the lock must read 1 for startLoan to run
  for: [notes]
- id: last-loan
  logs: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  topic: "0x80058ebfadf3969c68465e37d0ca6f1647cd2ef5b7a73f5bd388f25be77ed981"
  from: 18074779
  to: 18074779
  has: "0000000000000000000000000000000000000000000000000000000000000aee"
  says: LoanStarted for loan 2,798 is emitted at block 18,074,779
  for: [notes]
- id: lc-live
  call: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  fn: paused()(bool)
  is: false
  says: its LoanCore is not paused
  for: [notes]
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
  claims: "670ee458dee8a87d5d29efb161fb4908c5d5fc034eec805195dc84c9a23625bf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lender ECDSA check, what it moves, the pause or in-use state, whose the held value is and who can change it all rest on passing checks at the block."
  claims: "835acba961428233d229395ff277c4ef198e38f692a8c187b4bfa31fc52d6bf3"
related: []
---

## What happens

Arcade's v2 loan controller starts a loan when the other party's signed terms check out. It recovers the signer with ECDSA and accepts a match before asking the account's own code, so a migrated lender stays forgeable: a forged lender signature borrows the tokens that lender approved here.

## Evidence

- [recoverTokenSignature](https://etherscan.io/address/0xaef68c90057886a1d3f590d0cfee0597e4a89f35#code) recovers the signer with ECDSA, and _validateCounterparties accepts that match before trying ERC-1271.
- [_initialize](https://etherscan.io/address/0xaef68c90057886a1d3f590d0cfee0597e4a89f35#code) pulls the principal from the lender's allowance to the controller.

## Reviewer notes

### Mechanism

The proxy runs implementation 0xaef68c90. initializeLoan (and rolloverLoan) recover the terms' signer with ECDSA.recover (line 529); _validateCounterparties (line 698) accepts it when it is the counterparty or an approved signer, and only otherwise calls isApprovedForContract (ERC-1271). The terms are checked only for principal, duration, rate, installments and deadline (lines 626-643): no currency or collection list. A borrower with a forged lender signature names any ERC-20 the lender approved here, any principal and an NFT of its own as collateral (line 722); _initialize pulls the principal from the lender (line 719) and LoanCore pays it to the borrower. A forged borrower signature likewise pulls a borrower's approved NFT.

### Checks

- Proxy 1,363 bytes; EIP-1967 implementation slot 0xaef68c90; ADMIN_ROLE (line 142 can upgrade) has one holder, 0x398e92c8, a Safe 1.3.0 with threshold 3 of 4 owners and nonce 145 at block 26,641,000.
- loanCore() is 0x81b2f8fc, a proxy of 0x6ddb5710; this controller is its only originator; it is unpaused, its reentrancy lock (slot 358) reads 1, and the same Safe holds its admin role, which can pause it (line 569) and revoke the originator role (line 120).
- Loan counter (slot 354) 2,799 at the block, as at block 18,074,779 (2023-09-06), where LoanStarted for loan 2,798 is emitted; it read 2,798 a block earlier, so no loan has started since. The path is dormant but open.
- Value: 0.00 ETH and no priced tokens held. Not read: the size of lenders' and borrowers' standing approvals to this controller.
- Rating: the fix is an upgrade by the live Safe (MEDIUM); the Safe could also close the path by revoking the originator role or pausing LoanCore, which stops loans instead of fixing the check.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; added checks for the admin Safe, LoanCore's sole originator, lock and last loan (2023-09-06), the missing currency and collection lists, and the project; set project and admin; replaced the unbacked explorer lead; MEDIUM kept.
