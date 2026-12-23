---
id: assetofferloan-9f10d706-signed-loan-offer
format: 2
title: NFTfi asset loans start on lenders' forgeable ECDSA offer signatures
status: confirmed
severity: MEDIUM
justification: Lenders' approvals stay forgeable after they migrate; paused, but its Safe can unpause, and only a redeploy fixes it.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  name: "AssetOfferLoan"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the contract paused for good; any new loan contract should verify offers through the signer's account code.
evidence_level: source
checks:
- id: accept
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/loanTypes/AssetOfferLoan.sol
  lines: [90, 93]
  has: "external virtual whenNotPaused nonReentrant returns (uint32) {"
  says: acceptOffer takes the lender's offer and signature and runs only when not paused
  for: [what, notes]
- id: lender-check
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/loanTypes/AssetOfferLoan.sol
  lines: [159, 163]
  has: "if (!NFTfiSigningUtils.isValidLenderSignature(_offer, _signature, offerType)) {"
  says: the lender's signature is checked before the loan is created for the caller
  for: [what, evidence-1, notes]
- id: nonce
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/loanTypes/AssetOfferLoan.sol
  lines: [152, 155]
  has: "checkAndInvalidateNonce( _signature.signer, _signature.nonce"
  says: the coordinator uses up the nonce named in the signature
  for: [notes]
- id: caller-borrows
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/loanTypes/AssetOfferLoan.sol
  line: 163
  has: "uint32 loanId = _createLoan(_loanTerms, msg.sender);"
  says: the caller is the borrower who receives the principal
  for: [what, notes]
- id: nftfi
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/loanTypes/AssetOfferLoan.sol
  line: 17
  has: "Main contract for NFTfi Loans Type."
  says: the verified source names the contract as an NFTfi loan contract
  for: [what]
- id: lib-linked
  bytecode: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  has: "d7220cbe711aa5cc6dc15dc9dd0bf6e5fbfe96b1"
  says: the signing library's address is fixed in the code, so its calls cannot be repointed
  for: [upgradeable, notes]
- id: checker
  source: "0xd7220cbe711aa5cc6dc15dc9dd0bf6e5fbfe96b1"
  file: contracts/utils/NFTfiSigningUtils.sol
  lines: [95, 99]
  has: "SignatureChecker.isValidSignatureNow( _signature.signer,"
  says: the linked signing library checks the lender's offer signature with SignatureChecker
  for: [what, evidence-1]
- id: ecdsa-first
  source: "0xd7220cbe711aa5cc6dc15dc9dd0bf6e5fbfe96b1"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  lines: [25, 28]
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); return (error == ECDSA.RecoverError.NoError && recovered == signer) || isValidERC1271SignatureNow(signer, hash, signature);"
  says: SignatureChecker accepts an ECDSA recovery before trying ERC-1271, so a migrated lender stays forgeable
  for: [what, evidence-1, justification]
- id: pull
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/loanTypes/LoanBaseMinimal.sol
  lines: [894, 897]
  has: "_loanTerms.lender,"
  says: starting a loan has the hub's ERC-20 transfer manager move the principal from the lender to the borrower
  for: [what, evidence-1, whose]
- id: tm
  call: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  fn: getERC20TransferManagerAddress()(address)
  is: "0x6730697f33d6d2490029b32899e7865c0d902ca0"
  says: the contract's hub names this ERC-20 transfer manager
  for: [what, whose]
- id: tm-pull
  source: "0x6730697f33d6d2490029b32899e7865c0d902ca0"
  file: contracts/ERC20TransferManager.sol
  lines: [76, 77]
  has: "IERC20(_token).safeTransferFrom(_sender, _recipient, _amount);"
  says: the transfer manager pulls the tokens with transferFrom, so it spends the lender's allowance to it
  for: [what, justification, whose]
- id: renegotiate
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/loanTypes/LoanBaseMinimal.sol
  lines: [502, 511]
  has: "external whenNotPaused nonReentrant {"
  says: renegotiateLoan, the other lender-signed path, also runs only when not paused
  for: [notes]
- id: reneg-check
  source: "0xd7220cbe711aa5cc6dc15dc9dd0bf6e5fbfe96b1"
  file: contracts/utils/NFTfiSigningUtils.sol
  lines: [194, 198]
  has: "SignatureChecker.isValidSignatureNow( _signature.signer,"
  says: the renegotiation signature goes through the same SignatureChecker
  for: [notes]
- id: escrow
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/loanTypes/LoanBaseMinimal.sol
  lines: [862, 867]
  has: "IEscrow(_loanTerms.escrow).lockCollateral("
  says: a new loan locks the borrower's collateral NFT in the escrow named in the loan terms
  for: [notes]
- id: escrow-addr
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/loanTypes/AssetOfferLoan.sol
  line: 198
  has: "escrow: getEscrowAddress(msg.sender),"
  says: that escrow is the borrower's personal escrow or the hub's escrow
  for: [notes]
- id: hub
  call: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  fn: hub()(address)
  is: "0xa7c134e0ba7295ebbd396a7c6b03a0abfd3bf417"
  says: the contract's NFTfi hub
  for: [notes]
- id: coordinator
  call: "0xa7c134e0ba7295ebbd396a7c6b03a0abfd3bf417"
  fn: getContract(bytes32)(address)
  args: ["0x4c4f414e5f434f4f5244494e41544f5200000000000000000000000000000000"]
  is: "0xa6d93abc54268cf849a93e867c129786f04fd2e6"
  says: the hub names this loan coordinator
  for: [notes]
- id: registered
  call: "0xa6d93abc54268cf849a93e867c129786f04fd2e6"
  fn: getTypeOfLoanContract(address)(bytes32)
  args: ["0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"]
  is: "0x41535345545f4f464645525f4c4f414e00000000000000000000000000000000"
  says: the coordinator registers this contract as the ASSET_OFFER_LOAN type, which the transfer manager requires of its caller
  for: [what, notes]
- id: not-disabled
  call: "0xa6d93abc54268cf849a93e867c129786f04fd2e6"
  fn: isLoanContractDisabled(address)(bool)
  args: ["0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"]
  is: false
  says: the coordinator has not disabled this loan contract, so it could register new loans once unpaused
  for: [what, notes]
- id: weth-permitted
  call: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  fn: getERC20Permit(address)(bool)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: true
  says: WETH is an allowed loan currency
  for: [notes]
- id: default
  call: "0xa6d93abc54268cf849a93e867c129786f04fd2e6"
  fn: getDefaultLoanContractForOfferType(bytes32)(address)
  args: ["0x41535345545f4f464645525f4c4f414e00000000000000000000000000000000"]
  is: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  says: NFTfi's loan coordinator still names this address its asset offer loan contract
  for: [notes]
- id: loans-total
  call: "0xa6d93abc54268cf849a93e867c129786f04fd2e6"
  fn: totalNumLoans()(uint32)
  is: "17226"
  says: the coordinator has registered 17,226 loans in all
  for: [notes]
- id: last-loan
  logs: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  topic: "0x4d3634f72248e203ec6eab4996f443daca55feea347f82ff609b2d0f5bbaae5a"
  topics: ["0x000000000000000000000000000000000000000000000000000000000000434a"]
  from: 25656855
  to: 25656855
  count: 1
  says: loan 17,226, the coordinator's last, started through this contract in block 25,656,855
  for: [notes]
- id: paused-log
  logs: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 25838597
  to: 25838597
  has: "000000000000000000000000dca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the owner Safe paused the contract in block 25,838,597
  for: [notes]
- id: no-1967
  storage: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: no EIP-1967 implementation is set
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for: [upgradeable, justification]
- id: unpause
  source: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  file: contracts/loans/BaseLoan.sol
  line: 53
  has: "function unpause() external onlyOwner {"
  says: the owner can unpause
  for: [notes, justification, evidence-2]
- id: paused
  call: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for: [what, evidence-2, notes]
- id: owner
  call: "0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6"
  fn: owner()(address)
  is: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the owner is the Safe read below
  for: [notes, action, evidence-2]
- id: owner-code
  code: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  is: contract
  says: the owner is a contract account (a Safe proxy)
  for: [notes]
- id: owner-threshold
  call: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  fn: getThreshold()(uint256)
  is: "2"
  says: the owner Safe needs two signatures
  for: [notes, evidence-2]
- id: owner-nonce
  call: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  fn: nonce()(uint256)
  is: "880"
  says: the owner Safe has executed 880 transactions, so its signers act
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
  claims: "97d249cd6c3ebdede217bee3133477ae85d2c4eafb9fb15bfc1c6e49712864de"
related: []
---

## What happens

This NFTfi loan contract starts a loan when the lender's signed offer checks out with ECDSA, tried before the account's own code. It is paused, so no loan starts today; if its owner unpauses it, a forged lender signature lends that lender's approved tokens to the forger.

## Evidence

- [The verified source](https://etherscan.io/address/0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6#code) checks the lender's offer signature with OpenZeppelin SignatureChecker, ECDSA first, then moves the principal from the lender.
- [The contract](https://etherscan.io/address/0x9f10d706d789e4c76a1a6434cd1a9841c875c0a6) is paused; its owner, a Safe that needs two signatures, can unpause it.

## Reviewer notes

### Mechanism

acceptOffer (AssetOfferLoan.sol line 90, whenNotPaused) uses up the signer's chosen nonce (line 152), then checks the lender's signature (line 159) in the linked library 0xd7220cbe (NFTfiSigningUtils.sol line 96), whose SignatureChecker tries ECDSA.tryRecover first (line 25). The caller becomes the borrower and posts a permitted collateral NFT (line 163); the hub's ERC20TransferManager then pulls the principal from the lender with transferFrom (LoanBaseMinimal.sol line 894; ERC20TransferManager.sol line 77), so a forged offer spends the lender's allowance to the transfer manager. WETH is an allowed currency. The expiry and nonce sit inside the signed offer, so a forger picks fresh ones. renegotiateLoan (line 511) checks a lender signature the same way and is also paused. A lender who migrated is still forged through the old key. The owner Safe can unpause (BaseLoan.sol line 53). No proxy slot or upgrade function, and the library address is fixed in the code, so only a new deployment changes the check.

### Checks

- Header facts at block 26,641,000: 21,093 bytes of code, EIP-1967 slots empty, verified as AssetOfferLoan, $0 in ETH and priced tokens. New loans lock the collateral in an NFTfi escrow (LoanBaseMinimal.sol line 863), not here.
- owner() is a Safe with threshold 2 and nonce 880. The hub's coordinator registers this address as ASSET_OFFER_LOAN, names it the default for that type and has not disabled it. Its last loan, 17,226, started here in block 25,656,855; the Safe paused the contract in block 25,838,597.
- Lenders' allowances to the transfer manager were not read; whose is users because the principal comes from the lender's own balance.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; dropped the unbacked wind-down claim and "V3", pointed the signature checks at the linked library, set upgradeable to no and whose to users with checks, added the transfer manager, coordinator, escrow, last-loan, pause and Safe checks.
