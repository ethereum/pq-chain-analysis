---
id: directloanfixedcollectionoffer-d0c6e59b-signed-loan-offer
format: 2
title: Paused NFTfi collection-offer loans trust lenders' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: If unpaused, a forged offer spends a lender's allowance; the check is fixed in code, so a new deployment is the fix.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  name: "DirectLoanFixedCollectionOffer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0c6e59b50c32530c627107f50acc71958c4341f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: config-only
  admin: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep this contract paused for good, and ask lenders to revoke token approvals they gave it.
evidence_level: source
checks:
- id: entry
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedCollectionOffer.sol
  line: 186
  has: "if (!NFTfiSigningUtils.isValidLenderSignature(offerToCheck, _signature)) {"
  says: acceptCollectionOffer starts a loan only if the lender's offer signature is valid
  for: [what, evidence-1]
- id: entry-range
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedCollectionOffer.sol
  line: 239
  has: "NFTfiCollectionOfferSigningUtils.isValidLenderSignatureWithIdRange("
  says: acceptCollectionOfferWithIdRange checks the lender's signature over an id range
  for: [notes]
- id: range-checker
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/utils/NFTfiCollectionOfferSigningUtils.sol
  line: 124
  has: "SignatureChecker.isValidSignatureNow("
  says: the id-range path also goes through SignatureChecker
  for: [notes]
- id: signed-nonce
  source: "0x199e38f5ed54bc56c4dc7fdd0c5c64eae923673f"
  file: contracts/utils/NFTfiSigningUtils.sol
  line: 233
  has: "abi.encodePacked(_signature.signer, _signature.nonce, _signature.expiry)"
  says: the nonce and expiry are part of what the lender signs, so whoever forges the signature picks them
  for: [notes]
- id: library-linked
  bytecode: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  has: "199e38f5ed54bc56c4dc7fdd0c5c64eae923673f"
  says: the contract calls the NFTfiSigningUtils library deployed at 0x199e38f5
  for: [notes]
- id: oz-version
  source: "0x199e38f5ed54bc56c4dc7fdd0c5c64eae923673f"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  line: 2
  has: "last updated v4.9.0"
  says: the library uses OpenZeppelin SignatureChecker 4.9
  for: [notes]
- id: checker
  source: "0x199e38f5ed54bc56c4dc7fdd0c5c64eae923673f"
  file: contracts/utils/NFTfiSigningUtils.sol
  line: 113
  has: "SignatureChecker.isValidSignatureNow("
  says: the linked library checks the lender signature with SignatureChecker
  for: [what, evidence-1]
- id: ecdsa-first
  source: "0x199e38f5ed54bc56c4dc7fdd0c5c64eae923673f"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  line: 25
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: SignatureChecker 4.9 accepts an ECDSA recovery before it asks the signer's code (ERC-1271)
  for: [what, evidence-1, justification]
- id: erc1271-full
  source: "0x199e38f5ed54bc56c4dc7fdd0c5c64eae923673f"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  line: 44
  has: "abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)"
  says: a signer with code gets the full signature through ERC-1271, so accounts with code can sign offers
  for: [notes]
- id: pull
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 902
  has: "safeTransferFrom(_lender, _borrower, principalAmount)"
  says: the principal moves from the lender to the borrower by transferFrom, spending the lender's allowance to this contract
  for: [what, evidence-1, justification]
- id: escrow
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 865
  has: "_transferNFT(_loanTerms, _borrower, address(this));"
  says: the borrower's collateral NFT is escrowed in this contract when the loan starts
  for: [notes]
- id: nft-guard
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  lines: [1161, 1162]
  has: "revert NFTCollateralContractNotPermitted();"
  says: the collateral must come from a collection the registry permits
  for: [notes]
- id: currency-guard
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 1158
  has: "if (!getERC20Permit(_offer.loanERC20Denomination)) {"
  says: only currencies the owner permits can be lent
  for: [notes]
- id: set-currency
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 407
  has: "function setERC20Permit(address _erc20, bool _permit) external onlyOwner {"
  says: the owner sets which currencies are permitted
  for: [notes, upgradeable]
- id: weth-permitted
  call: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  fn: getERC20Permit(address)(bool)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: true
  says: WETH is a permitted loan currency at the block
  for: [notes]
- id: cancel
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 678
  has: "_nonceHasBeenUsedForUser[msg.sender][_nonce] = true;"
  says: a lender cancels an offer by marking its nonce used from its own account
  for: [notes]
- id: renegotiate
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 791
  has: "!NFTfiSigningUtils.isValidLenderRenegotiationSignature("
  says: renegotiating a loan checks the lender's signature through the same library
  for: [notes]
- id: pause-gate
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedCollectionOffer.sol
  line: 113
  has: "external whenNotPaused nonReentrant {"
  says: acceptCollectionOffer cannot run while the contract is paused
  for: [what, notes]
- id: pause-gate-range
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedCollectionOffer.sol
  line: 141
  has: "external whenNotPaused nonReentrant {"
  says: acceptCollectionOfferWithIdRange cannot run while the contract is paused
  for: [notes]
- id: pause-gate-renegotiate
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 523
  has: "external whenNotPaused nonReentrant {"
  says: renegotiateLoan cannot run while the contract is paused
  for: [notes]
- id: paused
  call: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for: [what, evidence-2, justification, notes]
- id: unpause
  source: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  file: contracts/loans/BaseLoan.sol
  line: 53
  has: "function unpause() external onlyOwner {"
  says: the owner can unpause
  for: [what, justification, notes, upgradeable]
- id: owner
  call: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  fn: owner()(address)
  is: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the owner is 0xdca17eed
  for: [evidence-2, notes, action]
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
  says: the owner Safe has executed 880 transactions, so its keys are in use
  for: [notes, justification]
- id: hub
  call: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  fn: hub()(address)
  is: "0x4deacddef0e6ada9a35e360126181c75fa7f8eda"
  says: this contract reads its registry from the NFTfi hub 0x4deacdde
  for: [notes]
- id: hub-coordinator
  call: "0x4deacddef0e6ada9a35e360126181c75fa7f8eda"
  fn: getContract(bytes32)(address)
  args: ["0x4449524543545f4c4f414e5f434f4f5244494e41544f52000000000000000000"]
  is: "0x329e090ace410ac8d86f1f0c2a13486884e7072a"
  says: the hub names 0x329e090a as the direct loan coordinator
  for: [notes]
- id: hub-owner
  call: "0x4deacddef0e6ada9a35e360126181c75fa7f8eda"
  fn: owner()(address)
  is: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the same Safe owns the NFTfi hub this contract reads its registry from
  for: [notes]
- id: coordinator-type
  call: "0x329e090ace410ac8d86f1f0c2a13486884e7072a"
  fn: getContractFromType(bytes32)(address)
  args: ["0x4449524543545f4c4f414e5f46495845445f434f4c4c454354494f4e00000000"]
  is: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  says: the loan coordinator still maps the collection-offer loan type to this address
  for: [notes]
- id: no-proxy
  storage: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, notes, upgradeable]
- id: no-upgrade
  selector: "0xd0c6e59b50c32530c627107f50acc71958c4341f"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [justification, notes, upgradeable]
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
  claims: "ed40562e51e591a81e612e2bb3d2382023aa62ddc647de6fc1b827ec4e1b02b2"
related: []
---

## What happens

This NFTfi contract starts a loan when a lender's signed collection offer passes ECDSA, tried before the lender's account code, and pays the borrower from the lender's approved tokens. It is paused at the block, so no loan starts today; its owner can unpause it.

## Evidence

- [The verified source](https://etherscan.io/address/0xd0c6e59b50c32530c627107f50acc71958c4341f#code) checks the lender's offer with SignatureChecker, ECDSA first, then pays the principal from the lender.
- [The contract](https://etherscan.io/address/0xd0c6e59b50c32530c627107f50acc71958c4341f#readContract) is paused at block 26,641,000; its owner is a Safe that needs 2 signatures.

## Reviewer notes

### Mechanism

acceptCollectionOffer (DirectLoanFixedCollectionOffer.sol line 186) checks the lender's offer in the linked NFTfiSigningUtils library (0x199e38f5, line 113), whose OpenZeppelin SignatureChecker 4.9 tries ECDSA.tryRecover first (line 25) and only then ERC-1271 with the full signature (line 44). The id-range variant does the same inline (line 239; NFTfiCollectionOfferSigningUtils.sol line 124). The loan then moves the principal from the lender to the borrower (DirectLoanBaseMinimal.sol line 902), in any currency the owner permits (line 1158; WETH is permitted), and escrows the borrower's NFT, which must be of a permitted collection (lines 865, 1161). The signed message includes the nonce and expiry (library line 233), so a forger picks fresh ones and cancelling nonces (line 678) does not stop it. A lender that moved to an account with code stays forgeable through its old key. Renegotiation checks the lender's signature the same way (line 791). All three entries need the contract unpaused (lines 113, 141, 523).

### Checks

- eth_getCode at block 26,641,000: 19,804 bytes; EIP-1967 implementation slot empty and no upgradeTo, so the signature check cannot change; the owner can pause, unpause and set permitted currencies (config-only).
- owner() is 0xdca17eed, a Safe with threshold 2 and nonce 880; it also owns the NFTfi hub 0x4deacdde.
- The loan coordinator 0x329e090a still maps the collection-offer loan type to this address, so an unpause restarts the path: dormant, not closed.
- Sourcify: verified, name DirectLoanFixedCollectionOffer; the library 0x199e38f5 is verified too, and its source is cited above.
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0. Lenders' allowances to this contract and escrowed NFTs were not read.
- Rated MEDIUM: the check is fixed in code, so the fix is a new deployment, or lenders revoking their approvals.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; removed the unbacked wind-down claim, cited the linked library's source, added the pause gates, owner Safe, coordinator, currency, collateral and no-upgrade checks, set upgradeable to config-only, MEDIUM kept.
