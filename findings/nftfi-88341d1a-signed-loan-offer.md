---
id: nftfi-88341d1a-signed-loan-offer
format: 2
title: NFTfi V1 starts loans on forgeable ECDSA lender signatures
status: confirmed
severity: MEDIUM
justification: Paused; the ECDSA-only check cannot change, so only a new deployment fixes it, and the pauser keeps it shut.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  name: "NFTfi"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88341d1a8f672d2780c8dc725902aae72f143b0c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the contract paused and move lenders to a contract that verifies offers through the signer's account code.
evidence_level: source
checks:
- id: ecrecover
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  line: 458
  has: "return ecrecover(hash, v, r, s);"
  says: signatures are recovered with ecrecover only, with no ERC-1271 path
  for: [what, evidence-1, justification]
- id: lender-sig
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  line: 664
  has: "return (messageWithEthSignPrefix.recover(_lenderSignature) == _lender);"
  says: the lender's offer counts when the ECDSA signer equals the lender named in the call
  for: [what, evidence-1]
- id: pull
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  line: 1662
  has: "IERC20(loan.loanERC20Denomination).transferFrom(_lender, msg.sender, loan.loanPrincipalAmount);"
  says: the principal is moved from the lender's allowance to the caller, the borrower
  for: [what, evidence-1, justification]
- id: not-paused-guard
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  line: 1583
  has: "public whenNotPaused nonReentrant"
  says: beginLoan runs only while the contract is not paused
  for: [what, justification, action]
- id: whitelists
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  lines: [1611, 1612]
  has: "require(erc20CurrencyIsWhitelisted[loan.loanERC20Denomination]"
  says: the currency and the NFT collection of a loan must be on the owner's whitelists
  for: [what, action, notes]
- id: whitelist-setter
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  line: 363
  has: "function whitelistERC20Currency(address _erc20Currency, bool _setAsWhitelisted) external onlyOwner"
  says: the owner can take a currency off the whitelist
  for: [justification, action, evidence-3]
- id: paused
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for: [what, evidence-2, justification, notes]
- id: weth-allowed
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: erc20CurrencyIsWhitelisted(address)(bool)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: true
  says: WETH is an allowed loan currency
  for: [evidence-2, action]
- id: dai-allowed
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: erc20CurrencyIsWhitelisted(address)(bool)
  args: ["0x6b175474e89094c44da98b954eedeac495271d0f"]
  is: true
  says: DAI is an allowed loan currency
  for: [evidence-2, action]
- id: nft-allowed
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: nftContractIsWhitelisted(address)(bool)
  args: ["0x1b829b926a14634d36625e60165c0770c09d02b2"]
  is: true
  says: the Treeverse collection is still an allowed collateral
  for: [what, notes]
- id: lender-log
  logs: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  topic: "0x7a9a95acdaec2726663658ce76ffb4b960ce244a001b3252a5bb3db586e28c1b"
  from: 14489860
  to: 14489860
  has: "e376b4cc6daff66731a15c64967cbbf31747735a"
  says: account 0xe376…735a lent through this contract (LoanStarted, loan 6,300)
  for: [evidence-2, notes]
- id: lender-allowance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: allowance(address,address)(uint256)
  args: ["0xe376b4cc6daff66731a15c64967cbbf31747735a", "0x88341d1a8f672d2780c8dc725902aae72f143b0c"]
  is: "115792089237316195423570985008687907853269984665640564039457584007913129639935"
  says: that lender still lets this contract pull any amount of its WETH
  for: [evidence-2, notes]
- id: lender-balance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xe376b4cc6daff66731a15c64967cbbf31747735a"]
  is: "12266982310128308529"
  says: that lender holds 12.27 WETH at the block
  for: [evidence-2, notes]
- id: lender-signed
  nonce: "0xe376b4cc6daff66731a15c64967cbbf31747735a"
  min: 723
  says: that lender has sent transactions, so its public key is on chain
  for: [notes]
- id: pauser
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: isPauser(address)(bool)
  args: ["0x44ddf3e35cd2d629d78674ff6bf5b953e2b069fe"]
  is: true
  says: 0x44dd…69fe is a pauser at the block
  for: [evidence-3, justification, notes]
- id: paused-by
  logs: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 25838553
  to: 25838553
  has: "44ddf3e35cd2d629d78674ff6bf5b953e2b069fe"
  says: that pauser paused the contract on 2026-08-26 (block 25,838,553)
  for: [evidence-3, notes]
- id: not-paused-before
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: paused()(bool)
  is: false
  at: 25838552
  says: the contract was not paused the block before
  for: [notes]
- id: pauser-eoa
  code: "0x44ddf3e35cd2d629d78674ff6bf5b953e2b069fe"
  is: empty
  says: the pauser is an account without code
  for: [evidence-3, notes]
- id: pauser-live
  nonce: "0x44ddf3e35cd2d629d78674ff6bf5b953e2b069fe"
  is: 961
  says: the pauser has sent 961 transactions by the block
  for: [evidence-3, notes]
- id: pauser-live-before
  nonce: "0x44ddf3e35cd2d629d78674ff6bf5b953e2b069fe"
  is: 953
  at: 25993000
  says: 8 of them were sent in the last 90 days
  for: [evidence-3, notes]
- id: owner
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: owner()(address)
  is: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  says: the owner is 0xdca1…4c31
  for: [evidence-3, notes, action]
- id: owner-code
  code: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  is: contract
  says: the owner is a contract account
  for: [evidence-3, notes]
- id: owner-threshold
  call: "0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe with threshold 2
  for: [evidence-3, notes]
- id: owner-not-pauser
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: isPauser(address)(bool)
  args: ["0xdca17eedc1aa3dbb14361678566b2da5a1bb4c31"]
  is: false
  says: the owner is not a pauser
  for: [notes]
- id: loans
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: totalNumLoans()(uint256)
  is: 6928
  says: 6,928 loans were started here
  for: [notes]
- id: last-loan
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: totalNumLoans()(uint256)
  is: 6927
  at: 15444857
  says: the last loan started at block 15,444,858 (2022-08-31)
  for: [notes]
- id: active-loans
  call: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: totalActiveLoans()(uint256)
  is: 73
  says: 73 loans are open at the block
  for: [notes]
- id: payback
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  line: 1703
  has: "function payBackLoan(uint256 _loanId) external nonReentrant {"
  says: repayment is not pausable and takes no signature
  for: [notes]
- id: liquidate
  source: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  file: NFTfi.sol
  lines: [1791, 1808]
  has: "address lender = ownerOf(_loanId);"
  says: liquidation is not pausable, takes no signature and sends the NFT to the holder of the lender's note
  for: [what, notes]
- id: no-proxy
  storage: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, notes]
- id: no-upgrade
  selector: "0x88341d1a8f672d2780c8dc725902aae72f143b0c"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [justification, notes]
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
  claims: "582380ed93d37fe4cbecef93be4f7c764dbd8b4053689ee877fb9a3805f1f924"
related: []
---

## What happens

This NFTfi loan contract starts a loan when the lender's signed offer checks out with ECDSA only, then pulls the principal from the lender's approved tokens. It is paused, so no loan starts today; if a pauser unpauses it, a forged lender signature borrows those tokens against an allowed NFT.

## Evidence

- [The verified source](https://etherscan.io/address/0x88341d1a8f672d2780c8dc725902aae72f143b0c#code) checks the lender's offer with ecrecover only, then moves the principal from the lender.
- [The contract](https://etherscan.io/address/0x88341d1a8f672d2780c8dc725902aae72f143b0c#readContract) is paused; WETH and DAI stay allowed, and a past lender still lets it pull all of its 12.27 WETH.
- A [pauser](https://etherscan.io/address/0x44ddf3e35cd2d629d78674ff6bf5b953e2b069fe), an account without code active in the last 90 days, can unpause it; the owner, a Safe, sets the currencies.

## Reviewer notes

### Mechanism

beginLoan (line 1583) runs only while not paused. It sets the borrower to the caller, requires the currency and the NFT collection to be whitelisted (lines 1611-1612), checks the borrower's signature against the caller and the lender's against the named lender (line 664), both through ecrecover only (line 458), then pulls the NFT from the caller and the principal from the lender (line 1662). Nonces are free choices of the signer, so cancelling one does not stop a forged offer. A CRQC holder recovers a lender's key, signs an offer for the lender's whole allowance, and borrows it against any NFT of an allowed collection (Treeverse is still allowed); the lender is left with that NFT. A lender who migrates its account stays forgeable here until it revokes its allowance. The owner can take a currency off the whitelist (line 363); pausers pause and unpause. The code cannot be upgraded.

### Checks

- At block 26,641,000: paused; 6,928 loans started, the last at block 15,444,858 (2022-08-31); WETH and DAI whitelisted; EIP-1967 slot empty, no upgradeTo.
- Paused at block 25,838,553 (2026-08-26) by pauser 0x44dd…69fe, an account without code whose nonce went from 953 (block 25,993,000) to 961; it is still a pauser. Other pausers were not enumerated.
- Owner 0xdca1…4c31: a contract with getThreshold 2, not a pauser.
- Lender 0xe376…735a (loan 6,300, nonce at least 723): unlimited WETH allowance to this contract and 12.27 WETH at the block. The allowances of the other lenders were not all read.
- Value held: $0 in ETH and priced tokens; the collateral NFTs of the 73 open loans leave only by repayment or liquidation, which need no signature.
- Rating: the ECDSA-only check cannot be upgraded, so the fix is a new deployment that lenders move to; the pause only holds the path shut: MEDIUM.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; the pauser and an exposed lender's allowance added with checks, the question on who can unpause answered, justification and action rewritten. LOW was considered (one known operator's pause holds the path shut); MEDIUM kept, following the paused-immutable precedent (rubric step 3: the fix is a new deployment).
