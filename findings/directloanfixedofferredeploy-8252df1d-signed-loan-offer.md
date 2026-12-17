---
id: directloanfixedofferredeploy-8252df1d-signed-loan-offer
format: 2
title: NFTfi loan contract starts loans on forgeable ECDSA lender signatures
status: confirmed
severity: MEDIUM
justification: Paused, but a live owner can unpause; a forged lender signature then spends the lender's allowance. Code is fixed.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  name: "DirectLoanFixedOfferRedeploy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8252df1d8b29057d1afe3062bf5a64d503152bc8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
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
- id: accept-offer
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedOffer.sol
  line: 166
  has: "require(NFTfiSigningUtils.isValidLenderSignature(_offer, _signature), \"Lender signature is invalid\");"
  says: acceptOffer starts a loan only if the lender's offer signature checks out
  for: [what, evidence-1, notes]
- id: checker
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/utils/NFTfiSigningUtils.sol
  lines: [314, 318]
  has: "SignatureChecker.isValidSignatureNow("
  says: isValidLenderSignature checks the lender's signature with OpenZeppelin SignatureChecker
  for: [what, evidence-1, notes]
- id: ecdsa-first
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  lines: [30, 33]
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: SignatureChecker returns true on an ECDSA recovery of the signer before it calls ERC-1271
  for: [what, evidence-1, justification, notes]
- id: pull
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 854
  has: "safeTransferFrom(_lender, _borrower, principalAmount)"
  says: this contract pulls the principal from the lender to the borrower, so it spends the lender's allowance to it
  for: [what, evidence-1, justification, notes]
- id: renegotiate
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 750
  has: "NFTfiSigningUtils.isValidLenderRenegotiationSignature("
  says: renegotiateLoan also takes a lender signature, through the same checker
  for: [notes]
- id: renegotiate-paused
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 466
  has: ") external whenNotPaused nonReentrant {"
  says: renegotiateLoan cannot run while the contract is paused
  for: [notes]
- id: renegotiate-checker
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/utils/NFTfiSigningUtils.sol
  line: 504
  has: "SignatureChecker.isValidSignatureNow("
  says: isValidLenderRenegotiationSignature uses the same SignatureChecker
  for: [notes]
- id: when-not-paused
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/loans/direct/loanTypes/DirectLoanFixedOffer.sol
  line: 99
  has: ") external whenNotPaused nonReentrant {"
  says: acceptOffer cannot run while the contract is paused
  for: [what, notes]
- id: paused
  call: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for: [what, evidence-2, justification, notes]
- id: unpause
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/loans/BaseLoan.sol
  line: 53
  has: "function unpause() external onlyOwner {"
  says: the owner can unpause
  for: [what, justification, action, notes]
- id: owner
  call: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  fn: owner()(address)
  is: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the owner is 0xdca1...4c31
  for: [evidence-2, action, notes]
- id: owner-threshold
  call: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for: [evidence-2, notes]
- id: owner-owners
  call: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  fn: getOwners()(address[])
  is:
  - '0x230d920fff07c0dc7ebe5afcde50e23a44556850'
  - '0x47842f8b1263d880c43743fbd33d9e8dcde43a91'
  - '0xbd7585cdae16993cfece049e561d68e2ee574ec2'
  - '0x44ddf3e35cd2d629d78674ff6bf5b953e2b069fe'
  - '0x763646028d588abc64fd3cacad4f7c8d7df50b72'
  says: the Safe has 5 owners
  for: [evidence-2, notes]
- id: owner-nonce-before
  call: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  fn: nonce()(uint256)
  is: 876
  at: 26400000
  says: the Safe had executed 876 transactions at block 26,400,000
  for: [justification, notes]
- id: owner-nonce
  call: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  fn: nonce()(uint256)
  is: 880
  says: the Safe executed 4 more by the block, so its owners are live
  for: [justification, notes]
- id: coordinator
  call: "0x0c90c8b4aa8549656851964d5fb787f0e4f54082"
  fn: getContractFromType(bytes32)(address)
  args:
  - "0x4449524543545f4c4f414e5f46495845445f52454445504c4f59000000000000"
  says: the loan coordinator still maps this loan type to this contract, so unpausing is enough to start loans
  is: "0x8252Df1d8b29057d1Afe3062bf5a64D503152BC8"
  for: [notes]
- id: hub
  call: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  fn: hub()(address)
  is: "0xd99b8075Cb583FdE8F60A2C3aC84eE37c701a578"
  says: the contract's hub is 0xd99b...a578
  for: [notes]
- id: hub-coordinator
  call: "0xd99b8075cb583fde8f60a2c3ac84ee37c701a578"
  fn: getContract(bytes32)(address)
  args:
  - "0x4449524543545f4c4f414e5f434f4f5244494e41544f52000000000000000000"
  is: "0x0C90C8B4aa8549656851964d5fB787F0e4F54082"
  says: the hub names 0x0c90...4082 as the loan coordinator
  for: [notes]
- id: weth-permitted
  call: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  fn: getERC20Permit(address)(bool)
  args:
  - "0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2"
  is: true
  says: WETH is still a permitted loan currency
  for: [notes]
- id: no-proxy
  storage: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, justification, notes]
- id: no-upgrade
  selector: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [upgradeable, justification, notes]
- id: ape-held
  call: "0x4d224452801aced8b2f0aebe155379bb5d594381"
  fn: balanceOf(address)(uint256)
  args:
  - "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  is: 869878090441398907132
  says: the contract holds 869.878 APE, the priced token behind value.usd
  for: [whose, notes]
- id: ape-none-before
  call: "0x4d224452801aced8b2f0aebe155379bb5d594381"
  fn: balanceOf(address)(uint256)
  args:
  - "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  is: 0
  at: 16269227
  says: it held no APE before block 16,269,228
  for: [whose, notes]
- id: ape-in-1
  logs: "0x4d224452801aced8b2f0aebe155379bb5d594381"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x0000000000000000000000005954ab967bc958940b7eb73ee84797dc8a2afbb9"
  - "0x0000000000000000000000008252df1d8b29057d1afe3062bf5a64d503152bc8"
  from: 16269228
  to: 16269228
  has: "c098e1ba285370fc"
  says: ApeCoin staking (0x5954...fbb9) sent it 13.878 APE in block 16,269,228
  for: [whose, notes]
- id: ape-tx-1
  tx: "0xc8a73dd558ec546fab37d2d64db6fd825a1b30571089239ecbcc5af1284e8457"
  to: "0x5954ab967bc958940b7eb73ee84797dc8a2afbb9"
  ok: true
  says: that transfer came from a withdrawBAKC call to ApeCoin staking by 0x5620...9881, not by NFTfi
  for: [whose, notes]
- id: bakc-escrowed
  call: "0xba30e5f9bb24caa003e9f2f0497ad287fdf95623"
  fn: ownerOf(uint256)(address)
  args:
  - 5406
  is: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  at: 16269228
  says: BAKC 5406, the pair of that withdrawal, was held here as loan collateral
  for: [whose, notes]
- id: ape-before-2
  call: "0x4d224452801aced8b2f0aebe155379bb5d594381"
  fn: balanceOf(address)(uint256)
  args:
  - "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  is: 13878090441398907132
  at: 16697665
  says: it held only those 13.878 APE until block 16,697,665
  for: [whose, notes]
- id: ape-in-2
  logs: "0x4d224452801aced8b2f0aebe155379bb5d594381"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x0000000000000000000000005954ab967bc958940b7eb73ee84797dc8a2afbb9"
  - "0x0000000000000000000000008252df1d8b29057d1afe3062bf5a64d503152bc8"
  from: 16697666
  to: 16697666
  has: "2e6762e8b7b6600000"
  says: ApeCoin staking sent it 856 APE in block 16,697,666, the rest of the balance
  for: [whose, notes]
- id: ape-tx-2
  tx: "0xc67721b1db529aaf7b174af8500c6072ba5f5701782a5e6772495e3b8d68e942"
  to: "0x5954ab967bc958940b7eb73ee84797dc8a2afbb9"
  ok: true
  says: that transfer came from a withdrawBAKC call to ApeCoin staking by 0xa713...8830, not by NFTfi
  for: [whose, notes]
- id: bayc-escrowed
  call: "0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d"
  fn: ownerOf(uint256)(address)
  args:
  - 376
  is: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  at: 16697666
  says: BAYC 376, the main token of that withdrawal, was held here as loan collateral
  for: [whose, notes]
- id: drain-only
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  lines: [341, 346]
  has: "function drainERC20Airdrop(address _tokenAddress, address _receiver) external onlyOwner"
  says: tokens received for the locked collateral leave only by the owner's drainERC20Airdrop
  for: [whose, notes]
- id: fee-to-owner
  source: "0x8252df1d8b29057d1afe3062bf5a64d503152bc8"
  file: contracts/loans/direct/loanTypes/DirectLoanBaseMinimal.sol
  line: 938
  has: "safeTransferFrom(msg.sender, owner(), adminFee)"
  says: admin fees go straight to the owner, so the balance is not fees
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
  claims: "919fd4022a33f9ce5b14ffcfbc701c1c3f59beb7b9f09b7d0928abbee40726a6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lender ECDSA check, what it moves, the pause or in-use state, whose the held value is and who can change it all rest on passing checks at the block."
  claims: "d278c7d745f8791df707f37d92ee3079b59189ebd56a4221577ac5db9c0ec33d"
related: []
---

## What happens

This NFTfi loan contract starts a loan when the lender's signed offer passes a checker that tries ECDSA before the lender's account code. It is paused, so no loan starts today; its owner can unpause it, and then a forged lender signature lends that lender's approved tokens to the forger.

## Evidence

- [The verified source](https://etherscan.io/address/0x8252df1d8b29057d1afe3062bf5a64d503152bc8#code) checks the lender's offer with ECDSA first, then pulls the principal from the lender.
- [The contract](https://etherscan.io/address/0x8252df1d8b29057d1afe3062bf5a64d503152bc8) is paused at block 26,641,000; its owner is a 2-of-5 Safe that can unpause it.

## Reviewer notes

### Mechanism

acceptOffer (DirectLoanFixedOffer.sol line 99, whenNotPaused) checks the lender's nonce and then isValidLenderSignature (line 166). That calls SignatureChecker.isValidSignatureNow (NFTfiSigningUtils.sol lines 314-318), which accepts an ECDSA recovery of the signer (SignatureChecker.sol lines 30-33) before trying ERC-1271. _createLoanNoNftTransfer then pulls the principal from the lender with this contract's own transferFrom (DirectLoanBaseMinimal.sol line 854), so a forged offer spends the lender's allowance to this contract, against collateral of a permitted collection that the forger supplies. A lender who migrated is still forged through the old key. renegotiateLoan (DirectLoanBaseMinimal.sol lines 466 and 750) takes a lender signature through the same checker and is also whenNotPaused.

### Checks

- Paused at the block; unpause() is onlyOwner (BaseLoan.sol line 53). The owner 0xdca1...4c31 is a Safe with threshold 2 and 5 owners; its nonce went from 876 at block 26,400,000 to 880, so it is live: the path is dormant, not closed.
- The hub (0xd99b...a578) names the coordinator 0x0c90...4082, which still maps the loan type DIRECT_LOAN_FIXED_REDEPLOY to this contract; WETH is still a permitted currency.
- EIP-1967 implementation slot empty and no upgradeTo selector; the DELEGATECALLs in the code go to linked libraries, so the verification cannot change.
- Header facts: this address alone, at block 26,641,000; code 19,344 bytes; verified as DirectLoanFixedOfferRedeploy; 0.00 ETH + 1 priced token = $42.
- The $42 is 869.878 APE, paid in by ApeCoin staking through two withdrawBAKC calls by outside accounts (13.878 APE in block 16,269,228, 856 APE in block 16,697,666) for BAKC/BAYC pairs whose token was held here as collateral. It is users' staked APE and rewards, not fees (fees go straight to the owner); only the owner's drainERC20Airdrop moves it out.
- Not read: which lenders still have allowances to this contract.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; signature check cited at the lender function (line 314, not the borrower one), call site, pause guard, live Safe owner, coordinator mapping and no-upgrade checks added, upgradeable set to no, "NFTfi wound down" and "V2.1" dropped (no check), MEDIUM kept.
- 2026-12-17: value.whose set to users: the $42 is APE that ApeCoin staking paid in for collateral held here.
