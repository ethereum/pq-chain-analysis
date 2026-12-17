---
id: governormills-beccb6bb-forged-delegation-treasury
format: 2
title: Forged Inverse delegate keys pass proposals that run the DAO timelock
status: confirmed
severity: MEDIUM
justification: A forged delegate key passes any proposal and mints DOLA through the timelock; the fix is a new governor by vote.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  name: "GovernorMills"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 19409
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move votes and delegations to post-quantum signatures in a new governor the timelock adopts, before a CRQC can forge delegate keys.
evidence_level: source
checks:
- id: sigvote
  source: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  file: contracts/token/GovernorMills.sol
  lines:
  - 381
  - 388
  has: address signatory = ecrecover(digest, v, r, s);
  says: a signed ballot is counted for the address ecrecover returns, with no ERC-1271 step
  for:
  - what
  - evidence-1
  - justification
  - action
- id: directvote
  source: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  file: contracts/token/GovernorMills.sol
  line: 378
  has: return _castVote(msg.sender, proposalId, support);
  says: the same vote works by a direct call from the voter
  for:
  - what
- id: govname
  source: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  file: contracts/token/GovernorMills.sol
  line: 29
  has: string public constant name = "Inverse Governor Mills";
  says: the verified source names the governor Inverse Governor Mills
  for:
  - notes
- id: delegateby
  source: "0x41d5d79431a913c4ae7d69a668ecdfe5ff9dfb68"
  file: contracts/token/INV.sol
  lines:
  - 283
  - 291
  has: address signatory = ecrecover(digest, v, r, s);
  says: the INV token's signed delegation recovers the holder with ecrecover and moves their votes to the delegatee the signature names
  for:
  - what
  - evidence-1
- id: votesum
  source: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  file: contracts/token/GovernorMills.sol
  lines:
  - 181
  - 191
  has: xinv.getPriorVotes(_proposer, _blockNumber)
  says: a voter's weight is its INV votes plus its xINV votes times the xINV exchange rate
  for:
  - notes
- id: xinvsync
  source: "0x1637e4e9941d55703a7a5e7807d6ada3f7dcd61b"
  file: contracts/XINV.sol
  lines:
  - 1017
  - 1019
  has: address invDelegate = IINV(underlying).delegates(user);
  says: an xINV holder's votes follow the delegate the holder named on INV, once synced
  for:
  - notes
- id: passrule
  source: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  file: contracts/token/GovernorMills.sol
  line: 364
  has: proposal.forVotes <= proposal.againstVotes || proposal.forVotes < quorumVotes
  says: a proposal fails unless its votes for reach the quorum and exceed the votes against
  for:
  - what
- id: qvotes
  call: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  fn: quorumVotes()(uint256)
  is: 24000000000000000000000
  says: the quorum is 24,000 votes for
  for:
  - what
  - notes
- id: pthresh
  call: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  fn: proposalThreshold()(uint256)
  is: 7270000000000000000000
  says: proposing needs more than 7,270 votes
  for:
  - notes
- id: xrate
  call: "0x1637e4e9941d55703a7a5e7807d6ada3f7dcd61b"
  fn: exchangeRateCurrent()(uint256)
  is: 7829257361229428580
  says: the xINV exchange rate a new proposal records is 7.829 INV per xINV
  for:
  - notes
- id: top-inv
  call: "0x41d5d79431a913c4ae7d69a668ecdfe5ff9dfb68"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x3fcb35a1cbfb6007f9bc638d388958bc4550cb28"
  is: 300833718094499016359
  says: one delegate held 300.83 INV of votes at the block
  for:
  - what
  - notes
- id: top-xinv
  call: "0x1637e4e9941d55703a7a5e7807d6ada3f7dcd61b"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x3fcb35a1cbfb6007f9bc638d388958bc4550cb28"
  is: 6412866053323290480490
  says: the same delegate held 6,412.87 xINV of votes at the block
  for:
  - what
  - notes
- id: top-code
  code: "0x3fcb35a1cbfb6007f9bc638d388958bc4550cb28"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: top-nonce
  nonce: "0x3fcb35a1cbfb6007f9bc638d388958bc4550cb28"
  min: 1
  says: that delegate has sent a transaction, so its public key is on chain
  for:
  - what
  - notes
- id: safe-xinv
  call: "0x1637e4e9941d55703a7a5e7807d6ada3f7dcd61b"
  fn: getCurrentVotes(address)(uint96)
  args:
  - "0x0591926d5d3b9cc48ae6efb8db68025ddc3adfa5"
  is: 13663120915534125448871
  says: the largest delegate, a contract, held 13,663.12 xINV of votes at the block
  for:
  - notes
- id: safe-threshold
  call: "0x0591926d5d3b9cc48ae6efb8db68025ddc3adfa5"
  fn: getThreshold()(uint256)
  is: 2
  says: that delegate is a Safe that acts on two owner signatures
  for:
  - notes
- id: queue
  source: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  file: contracts/token/GovernorMills.sol
  line: 270
  has: timelock.queueTransaction(target, value, signature, data, eta);
  says: a passed proposal is queued on the timelock by the governor
  for:
  - what
- id: execute
  source: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  file: contracts/token/GovernorMills.sol
  line: 278
  has: timelock.executeTransaction(proposal.targets[i], proposal.values[i], proposal.signatures[i], proposal.calldatas[i], proposal.eta);
  says: the governor executes the queued proposal through the timelock
  for:
  - what
- id: tlexec
  source: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  file: contracts/token/Timelock.sol
  line: 99
  has: (bool success, bytes memory returnData) = target.call.value(value)(callData);
  says: the timelock calls a proposal's target with its value
  for:
  - what
- id: tladmin
  call: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  fn: admin()(address)
  is: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  says: the timelock's admin is the governor, so it runs what passed proposals ask
  for:
  - what
  - whose
  - evidence-2
- id: tldelay
  call: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  fn: delay()(uint256)
  is: 172800
  says: the timelock's delay is 48 hours
  for:
  - notes
- id: tlsetadmin
  source: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  file: contracts/token/Timelock.sol
  line: 54
  has: 'require(msg.sender == address(this), "Timelock::setPendingAdmin: Call must come from Timelock.");'
  says: only the timelock itself, through a passed proposal, names a new admin
  for:
  - justification
  - action
  - notes
- id: dola-op
  call: "0x865377367054516e17014ccded1e7d814edc9ce4"
  fn: operator()(address)
  is: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  says: the timelock is DOLA's operator
  for:
  - what
  - justification
  - evidence-2
- id: dola-mint
  source: "0x865377367054516e17014ccded1e7d814edc9ce4"
  file: contracts/ERC20.sol
  line: 76
  has: 'require(minters[msg.sender] == true || msg.sender == operator, "ONLY MINTERS OR OPERATOR");'
  says: DOLA's operator mints DOLA
  for:
  - what
  - justification
  - evidence-2
- id: inv-owner
  call: "0x41d5d79431a913c4ae7d69a668ecdfe5ff9dfb68"
  fn: owner()(address)
  is: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  says: the timelock is INV's owner
  for:
  - notes
- id: inv-mint
  source: "0x41d5d79431a913c4ae7d69a668ecdfe5ff9dfb68"
  file: contracts/token/INV.sol
  line: 144
  has: 'require(msg.sender == owner, "INV::mint: only the owner can mint");'
  says: INV's owner mints INV
  for:
  - notes
- id: guardian
  call: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  fn: guardian()(address)
  is: "0x941c2699ec7e55a50bde030d8e1e70649839259d"
  says: the governor's guardian, which can cancel any proposal, is a contract
  for:
  - notes
- id: govcancel
  source: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  file: contracts/token/GovernorMills.sol
  line: 288
  has: require(msg.sender == guardian ||
  says: the guardian cancels a proposal, and anyone else only once its proposer falls below the threshold
  for:
  - notes
- id: gcancel
  source: "0x941c2699ec7e55a50bde030d8e1e70649839259d"
  file: Guardian.sol
  lines:
  - 23
  - 32
  has: governorMills.cancel(proposalId);
  says: the guardian contract cancels only a proposal its deployer allowed, on a call from its rwg address, and calls nothing else on the governor
  for:
  - notes
- id: gdeployer
  call: "0x941c2699ec7e55a50bde030d8e1e70649839259d"
  fn: deployer()(address)
  is: "0x3fcb35a1cbfb6007f9bc638d388958bc4550cb28"
  says: the guardian's deployer is the same account as the delegate above
  for:
  - notes
- id: grwg
  call: "0x941c2699ec7e55a50bde030d8e1e70649839259d"
  fn: rwg()(address)
  is: "0x4b6c63e6a94ef26e2df60b89372db2d8e211f1b7"
  says: the guardian's rwg address is a contract
  for:
  - notes
- id: grwg-threshold
  call: "0x4b6c63e6a94ef26e2df60b89372db2d8e211f1b7"
  fn: getThreshold()(uint256)
  is: 3
  says: the rwg address is a Safe that acts on three owner signatures
  for:
  - notes
- id: grwg-owners
  call: "0x4b6c63e6a94ef26e2df60b89372db2d8e211f1b7"
  fn: getOwners()(address[])
  is:
  - "0x52f63971afd2a32524c859c29943f9bea38ca907"
  - "0x3fcb35a1cbfb6007f9bc638d388958bc4550cb28"
  - "0x962228a90eac69238c7d1f216d80037e61ea9255"
  - "0x9f3614afb3df9f899cadbffaa05c6c908059f726"
  - "0x6535020cceb810bdb3f3ca5e93de2460ff7989bb"
  - "0x2723723fdd3db8ba2d6f0e1b333e90a7e60a0411"
  says: the rwg Safe has six owners, one of them the guardian's deployer
  for:
  - notes
- id: grwg-owner-1-code
  code: "0x52f63971afd2a32524c859c29943f9bea38ca907"
  is: empty
  says: an rwg owner is a key with no code
  for:
  - notes
- id: grwg-owner-2-code
  code: "0x3fcb35a1cbfb6007f9bc638d388958bc4550cb28"
  is: empty
  says: the rwg owner that is the guardian's deployer is a key with no code
  for:
  - notes
- id: grwg-owner-3-code
  code: "0x962228a90eac69238c7d1f216d80037e61ea9255"
  is: empty
  says: an rwg owner is a key with no code
  for:
  - notes
- id: grwg-owner-4-code
  code: "0x9f3614afb3df9f899cadbffaa05c6c908059f726"
  is: empty
  says: an rwg owner is a key with no code
  for:
  - notes
- id: grwg-owner-5-code
  code: "0x6535020cceb810bdb3f3ca5e93de2460ff7989bb"
  is: empty
  says: an rwg owner is a key with no code
  for:
  - notes
- id: grwg-owner-6-code
  code: "0x2723723fdd3db8ba2d6f0e1b333e90a7e60a0411"
  is: empty
  says: an rwg owner is a key with no code
  for:
  - notes
- id: tl-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  is: 90943101338457096
  says: the timelock holds 0.0909 ETH
  for:
  - whose
  - notes
- id: tl-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args:
  - "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  is: 1000000000000000000
  says: the timelock holds 1 WETH
  for:
  - whose
  - notes
- id: tl-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: balanceOf(address)(uint256)
  args:
  - "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  is: 40000000
  says: the timelock holds 0.4 WBTC
  for:
  - whose
  - notes
- id: tl-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: balanceOf(address)(uint256)
  args:
  - "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  is: 1027738215231894288
  says: the timelock holds 1.03 DAI
  for:
  - notes
- id: tl-usds
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: balanceOf(address)(uint256)
  args:
  - "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  is: 647022363308188981
  says: the timelock holds 0.647 USDS
  for:
  - notes
- id: tl-dola
  call: "0x865377367054516e17014ccded1e7d814edc9ce4"
  fn: balanceOf(address)(uint256)
  args:
  - "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  is: 37277654183051661247761
  says: the timelock holds 37,277.65 DOLA, unpriced here
  for:
  - notes
- id: tl-inv
  call: "0x41d5d79431a913c4ae7d69a668ecdfe5ff9dfb68"
  fn: balanceOf(address)(uint256)
  args:
  - "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  is: 5586327612680139299558
  says: the timelock holds 5,586.33 INV, unpriced here
  for:
  - notes
- id: ethprice
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: latestAnswer()(int256)
  is: 139390635136
  says: the ETH / USD feed answers 1,393.91 at the block
  for:
  - notes
- id: btcprice
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: latestAnswer()(int256)
  is: 4469957566483
  says: the BTC / USD feed answers 44,699.58 at the block
  for:
  - notes
- id: wbtcbtc
  call: "0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23"
  fn: latestAnswer()(int256)
  is: 100037450
  says: the WBTC / BTC feed answers 1.00037 at the block
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig and INV delegateBySig use ecrecover only; one delegate key holds over twice quorum; timelock admin is the governor, DOLA operator and INV owner; guardian veto and 48h delay not counted (deployer is the top delegate, rwg Safe has six keys without code); MEDIUM as #2776's governor cards; escrow $19,409 operator."
  claims: "18890040a67c9655b9b7ec37e8bc616183eeffa2f2db67c3f3bcdae276137453"
related:
- governormills-beccb6bb-signed-shortcut-lost
---

## What happens

The governor counts a ballot the voter sends or one signed with ECDSA, and the INV token moves votes on a signed message too. One delegate's key holds over twice the quorum: forging it passes a proposal unless more votes oppose it, and the timelock then runs it, minting DOLA or moving its funds.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6#code) recovers the voter with ecrecover, and INV's [delegateBySig](https://etherscan.io/address/0x41D5D79431A913C4aE7d69a668ecdfE5fF9DFB68#code) moves votes on a signed message.
- The [timelock](https://etherscan.io/address/0x926dF14a23BE491164dCF93f4c468A50ef659D5B#readContract) answers to the governor alone and is the operator of [DOLA](https://etherscan.io/address/0x865377367054516e17014CcdED1e7d814EDC9ce4#code), whose operator mints it.

## Reviewer notes

### Mechanism

The governor, Inverse Governor Mills (govname), is not a proxy. castVoteBySig (381-388) recovers the signatory with ecrecover and counts it; castVote (378) does the same from the caller. A voter's weight is INV plus xINV votes times the xINV rate at propose (votesum, 181-191); INV's delegateBySig (283-291) moves a holder's votes with ecrecover to the named delegatee, and xINV votes follow it (xinvsync).

A proposal passes when its votes for reach 24,000 (qvotes) and exceed those against (passrule, 364); proposing needs over 7,270 votes (pthresh). One delegate, a key with no code that has sent transactions (top-code, top-nonce), held 300.83 INV and 6,412.87 xINV (top-inv, top-xinv), about 50,509 votes at the 7.829 rate (xrate): over quorum and threshold, so forging it passes a proposal fewer votes oppose. A Safe of two owners holds 13,663.12 xINV (safe-xinv, safe-threshold). Delegates named from INV's and xINV's DelegateVotesChanged history.

queue (270) and execute (278) run a passed proposal through the timelock (admin: the governor, tladmin) after 48 hours (tldelay), calling the target with its value (tlexec). The timelock is DOLA's operator (mints DOLA: dola-op, dola-mint) and INV's owner (mints INV: inv-owner, inv-mint).

Guards: the 48-hour delay (tldelay) only delays it; only the guardian can cancel (govcancel, guardian), its allowCancel the deployer's and its executeCancel the rwg Safe's (gcancel). The deployer is the top delegate (gdeployer); rwg needs three of six keys without code (grwg, grwg-threshold, grwg-owners): neither stops a forged proposal.

The escrow is the timelock's ETH and priced tokens (19,409 dollars): 0.0909 ETH and 1 WETH at 1,393.91 (tl-eth, tl-weth, ethprice), 0.4 WBTC at 44,699.58 (tl-wbtc, wbtcbtc, btcprice), 1.03 DAI and 0.647 USDS (tl-dai, tl-usds); 37,277.65 DOLA and 5,586.33 INV (tl-dola, tl-inv) unpriced.

### Checks

- Header facts: this address holds 0.00 ETH at the block.
- Ruled out: an ERC-1271 step: castVoteBySig has no isValidSignature call (381-388).
- Guards not counted: the delay (tldelay) only delays a proposal; the guardian cancels only what its deployer allowed, on a call from rwg (gcancel, govcancel, guardian). Deployer is the delegate above (gdeployer); rwg is a Safe of three of six keys without code (grwg, grwg-threshold, grwg-owners, grwg-owner-1-code..6-code): forging those lifts the veto.
- Rating, quantum-exposure rubric: (1) a forged delegate key passes any proposal, moving the timelock's funds and minting DOLA; (2) the governor has no proxy and its guardian cannot change it; only the timelock, through a proposal, names a new admin (tlsetadmin), so the fix is a new governor by vote; (3) a governance vote and a new deployment: MEDIUM, as #2776's governor cards (ENS Governor, Uniswap GovernorBravoDelegator, MEDIUM).

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: confirmed for #3273 (DeepSeek): guards not counted; MEDIUM.
