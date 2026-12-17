---
id: collectionofferloan-b6adec2a-signed-loan-offer
format: 2
title: NFTfi collection loans start on lenders' forgeable ECDSA offer signatures
status: confirmed
severity: MEDIUM
justification: Lenders' approvals stay forgeable after they migrate; paused, but its Safe can unpause, and only a redeploy fixes it.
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
- id: checker
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: contracts/utils/NFTfiSigningUtils.sol
  line: 96
  has: "SignatureChecker.isValidSignatureNow("
  says: the lender signature goes through SignatureChecker
  for: [what, evidence-1]
- id: checker-range
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: contracts/utils/NFTfiCollectionOfferSigningUtils.sol
  line: 108
  has: "SignatureChecker.isValidSignatureNow("
  says: the id-range offer's lender signature also goes through SignatureChecker
  for: [what, notes]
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
  says: starting a loan has the hub's ERC-20 transfer manager move the principal from the lender to the borrower
  for: [what, evidence-1, whose]
- id: tm
  call: "0xa7c134e0ba7295ebbd396a7c6b03a0abfd3bf417"
  fn: getContract(bytes32)(address)
  args: ["0x45524332305f5452414e534645525f4d414e4147455200000000000000000000"]
  is: "0x6730697f33d6d2490029b32899e7865c0d902ca0"
  says: the hub names this ERC-20 transfer manager
  for: [what, whose]
- id: tm-pull
  source: "0x6730697f33d6d2490029b32899e7865c0d902ca0"
  file: contracts/ERC20TransferManager.sol
  lines: [76, 77]
  has: "IERC20(_token).safeTransferFrom(_sender, _recipient, _amount);"
  says: the transfer manager pulls the tokens with transferFrom, so it spends the lender's allowance to it
  for: [what, justification, whose]
- id: collection-only
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: contracts/loans/loanTypes/CollectionOfferLoan.sol
  lines: [95, 102]
  has: "function acceptCollectionOffer("
  says: acceptCollectionOffer takes the lender's offer and signature and runs only when not paused
  for: [what, notes]
- id: nonce-kept
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: contracts/loans/loanTypes/CollectionOfferLoan.sol
  lines: [151, 154]
  has: "Note that we are not invalidating the nonce as part of acceptOffer"
  says: the nonce is only checked against cancellations, not used up
  for: [notes]
- id: caller-borrows
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: contracts/loans/loanTypes/CollectionOfferLoan.sol
  line: 166
  has: "uint32 loanId = _createLoan(_loanTerms, msg.sender);"
  says: the caller is the borrower who receives the principal
  for: [what, notes]
- id: nftfi
  source: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  file: contracts/loans/loanTypes/CollectionOfferLoan.sol
  line: 11
  has: "Main contract for NFTfi Loan Collection Type."
  says: the verified source names the contract as NFTfi's collection loan
  for: [what]
- id: default
  call: "0xa6d93abc54268cf849a93e867c129786f04fd2e6"
  fn: getDefaultLoanContractForOfferType(bytes32)(address)
  args: ["0x434f4c4c454354494f4e5f4f464645525f4c4f414e0000000000000000000000"]
  is: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  says: NFTfi's loan coordinator still names this address its collection offer loan contract
  for: [notes]
- id: weth-permitted
  call: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  fn: getERC20Permit(address)(bool)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: true
  says: WETH is an allowed loan currency
  for: [notes]
- id: no-1967
  storage: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: no EIP-1967 implementation is set
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for: [upgradeable, justification]
- id: lib-linked
  bytecode: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  has: "d7220cbe711aa5cc6dc15dc9dd0bf6e5fbfe96b1"
  says: the signing library's address is fixed in the code, so its delegatecalls cannot be repointed
  for: [upgradeable, notes]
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
  for: [what, evidence-2, notes]
- id: owner
  call: "0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d"
  fn: owner()(address)
  is: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the owner is a Safe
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
  claims: "b4b9c82d9f6148a4f6e779bbd9852e134e0c251f88e6357167e83384b4656044"
related: []
---

## What happens

This NFTfi loan contract starts a loan when the lender's signed offer checks out with ECDSA, tried before the account's own code. It is paused at the block, so no loan starts today; if its owner unpauses it, a forged lender signature lends that lender's approved tokens to the forger.

## Evidence

- [The verified source](https://etherscan.io/address/0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d#code) checks the lender's offer signature with OpenZeppelin SignatureChecker, ECDSA first, then moves the principal from the lender.
- [The contract](https://etherscan.io/address/0xb6adec2acc851d30d5fb64f3137234bcdcbbad0d) is paused at block 26,641,000; its owner, a Safe that needs two signatures, can unpause it.

## Reviewer notes

### Mechanism

acceptCollectionOffer and acceptCollectionOfferWithIdRange (CollectionOfferLoan.sol lines 95 and 115, both whenNotPaused) check the lender's signature with SignatureChecker (NFTfiSigningUtils.sol line 96, a linked library; NFTfiCollectionOfferSigningUtils.sol line 108 for the id range), which tries ECDSA.tryRecover first (line 25). Then the hub's ERC20TransferManager pulls the principal from the lender with transferFrom (LoanBaseMinimal.sol line 894; ERC20TransferManager.sol line 77), so a forged offer spends the lender's allowance to the transfer manager. The caller is the borrower (line 166) and posts the collateral NFT; the currency must be allowed (WETH is). The nonce is only checked against cancellations (line 152) and the expiry is part of the signed offer, so neither stops a forged offer. A lender who migrated is still forged through the old key. The contract is paused, so the path is dormant; the owner Safe can unpause it (BaseLoan.sol line 53). The code has no proxy slot or upgrade function and the linked library's address is fixed in it, so only a new deployment changes the check.

### Checks

- Header facts read at block 26,641,000: 23,383 bytes of code, EIP-1967 slots empty, verified as CollectionOfferLoan, $0 in ETH and priced tokens.
- owner() is a Safe with threshold 2 and Safe nonce 880.
- The loan coordinator still names this address its default COLLECTION_OFFER_LOAN contract, so it is NFTfi's current copy, paused.
- Lenders' allowances to the transfer manager were not read; whose is users because the principal comes from the lender's own balance.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; dropped the unbacked wind-down claim and "V3", set upgradeable to no and whose to users with checks, added the transfer manager, coordinator, currency and Safe checks.
