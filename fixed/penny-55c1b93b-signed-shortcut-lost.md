---
id: penny-55c1b93b-signed-shortcut-lost
format: 2
title: PENNY holders whose accounts take real code lose relayed token actions
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the holder moves to real code; the validator earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  name: PENNY
  project: pennytoken
  code: verified
  code_url: https://etherscan.io/address/0x55c1b93b3d16861f9a6fd3a805ccba03323b2557#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5193a37ecec93aa96041e38acb4dc76afeff5b60'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to send transfers, approvals, stakes and swaps themselves once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 516
  has: v, r, s) == account, "Not Authorized");
  says: the address recovered with ecrecover must equal the named account, with no other way to approve
  for:
  - evidence-1
  - justification
  - what
- id: user-sig
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 346
  - 356
  has: _sigValidate(sig[0], keccak256(abi.encodePacked(accounts[0], details[0], details[1], _user[accounts[0]].nonce
    + 1)), accounts[0]);
  says: byToken checks the signature of the holder it acts for, accounts[0]
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 355
  has: require(_msgSender() == _general._validatorAdd, "Only Validator Allowed");
  says: only the stored validator can send byToken
  for:
  - evidence-2
  - justification
  - what
- id: fee-to-validator
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 358
  has: _transfer(accounts[0], _general._validatorAdd, details[1], 0, address(0));
  says: byToken pays the fee details[1] from the holder to the validator, the sender
  for:
  - what
  - justification
- id: acts
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 359
  - 381
  has: _voteProcess(accounts[0], info[0]);
  says: byToken transfers, approves, stakes, proposes, votes or swaps for the holder
  for:
  - evidence-3
  - what
- id: validator
  storage: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  slot: 17
  is: '0x0000000000000000000000005193a37ecec93aa96041e38acb4dc76afeff5b60'
  says: the stored validator at the block
  for:
  - admin
  - evidence-2
  - what
- id: validator-eoa
  code: '0x5193a37ecec93aa96041e38acb4dc76afeff5b60'
  is: empty
  says: the validator is an ordinary account with no code
  for:
  - notes
- id: validator-nonce
  nonce: '0x5193a37ecec93aa96041e38acb4dc76afeff5b60'
  is: 0
  says: the validator's account has sent no transaction up to the block
  for:
  - evidence-2
- id: holder-refused
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  data: '0xaf29935d00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000002e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041a99bd8c088b9b878e76e6e8a0fa1a21b65b63c85bdf27280d61a8d9f19e295d4254e152662a2c941e1d7d3272eb3bf8c4b99c7213db630b8e1b834b741f1e5a21b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000020000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000005193a37ecec93aa96041e38acb4dc76afeff5b600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x83d44eb4103bcb82305ecf56ef6a944e84f7e5b3'
  reverts_with: Only Validator Allowed
  says: a token holder that sends byToken itself is refused
  for:
  - evidence-2
  - what
- id: open
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  data: '0xaf29935d00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000002e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041a99bd8c088b9b878e76e6e8a0fa1a21b65b63c85bdf27280d61a8d9f19e295d4254e152662a2c941e1d7d3272eb3bf8c4b99c7213db630b8e1b834b741f1e5a21b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000020000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000005193a37ecec93aa96041e38acb4dc76afeff5b600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5193a37ecec93aa96041e38acb4dc76afeff5b60'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same signed approval passes when the validator sends it, so the path is open
  for:
  - what
- id: not-paused
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: isPaused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: d-transfer
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 319
  - 328
  has: _approve(_msgSender(), spender, amount);
  says: transfer and approve act for the caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: d-stake
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 386
  - 389
  has: _stakeProcess(_msgSender(), info, sig);
  says: stake acts for the caller
  for:
  - action
  - evidence-3
  - justification
  - what
- id: stake-key
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 394
  has: _general._validatorAdd);
  says: staking checks the validator's signature, on the direct path and the signed one
  for:
  - evidence-3
- id: d-propose
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 449
  - 452
  has: _propose(_msgSender(), config, info, value, account);
  says: propose acts for the caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: d-vote
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 474
  - 477
  has: _voteProcess(_msgSender(), config);
  says: vote acts for the caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: d-swapout
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 532
  - 536
  has: _tokenOut(_msgSender(), amount, swapNonce, chainId);
  says: swapOut acts for the caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: d-swapin
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 548
  - 551
  has: _tokenIn(_msgSender(), txid, swapNonce, amount, fees, fromId, sig);
  says: swapIn acts for the caller
  for:
  - action
  - evidence-3
  - justification
  - what
- id: swapin-key
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 556
  has: _general._validatorAdd);
  says: a swap in checks the validator's signature, on the direct path and the signed one
  for:
  - evidence-3
- id: direct-runs
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x5193a37ecec93aa96041e38acb4dc76afeff5b60'
  - 1
  from: '0x83d44eb4103bcb82305ecf56ef6a944e84f7e5b3'
  is: true
  says: a holder's direct transfer succeeds at the block
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: totalSupply()(uint256)
  is: 600000000000000000000
  says: 600 PENNY exist
  for:
  - notes
- id: holder-balance
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: balanceOf(address)(uint256)
  args:
  - '0x83d44eb4103bcb82305ecf56ef6a944e84f7e5b3'
  is: 399200000000000000000
  says: an account other than the validator holds 399.2 PENNY
  for:
  - what
- id: replace
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 566
  - 583
  has: _general._validatorAdd = account[0];
  says: the validator can replace itself and change the settings by a direct call
  for:
  - admin
- id: site
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 154
  has: https://validator.pennytoken.org/
  says: the source names the team's site, pennytoken.org
  for:
  - project
- id: r-propstake
  storage: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  slot: '0xbbbabb95a0d3c1ea3983e19ff65197a95ea727a415dcbf83dcb5c699eb1c0b6d'
  is: '0x0000000000000000000000000000000000000001431e0fae6d7217caa0000000'
  says: a proposer must have staked 100,000,000,000 PENNY
  for:
  - what
- id: r-stakers
  storage: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  slot: 5
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: nobody is staking at the block
  for:
  - what
- id: r-vote-shut
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: vote(string)(bool)
  args:
  - stakeTax
  from: '0x83d44eb4103bcb82305ecf56ef6a944e84f7e5b3'
  reverts_with: Can't Vote
  says: a holder's vote is refused at the block
  for:
  - what
- id: r-propose-shut
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: propose(string,string,uint256,address)(bool)
  args:
  - stakeTax
  - ''
  - 1
  - '0x0000000000000000000000000000000000000000'
  from: '0x83d44eb4103bcb82305ecf56ef6a944e84f7e5b3'
  reverts_with: Can't Propose
  says: a holder's proposal is refused at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55c1b93b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''this open path'' is not true of votes. At the block nobody stakes and a proposal needs
    100,000,000,000 PENNY staked while 600 exist, so no vote can pass on either path. Drop the vote from what-1,
    or say that votes are dormant, with a check. (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PENNY: a holder signs a token action, only the stored validator can send it, and each act has a direct
    call: PQ-19, INFORMATIONAL, liveness, no-vouch. The path is open, though the validator has never sent a transaction.
    Mine after the refuter''s objection: votes and proposals are dormant on both paths, and the card says so. A
    second issue, the validator''s key whose signature users submit to stake and swap in, is replaceable by its
    own direct call and is listed on the task.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. PENNY: a holder signs a token action, only the stored validator can send it, and each act has a direct call: PQ-19, INFORMATIONAL, liveness, no-vouch."
  claims: "ba08acdee7b0c3c19a289b684ee3a3e2b055649b63ead95723ae38c1f8595569"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the validator sends the call and earns the fee paid to it in PENNY (check fee-to-validator), so it can call the holder's wallet first and the wallet vouches for the signature."
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the holder moves to real code; the validator earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "a8953434199cc3c5d4f7540c9c839aa62953fa4e4b03ef657ed913d397e1867f"
related: [penny-55c1b93b-rotate-signer-before-migrating]
---

## What happens

PENNY's validator can send a holder's signed transfer, approval, stake or swap, and takes a fee in PENNY for it. A holder whose account takes real code can have the validator call its wallet first, whose code vouches; direct calls remain. Votes are dormant.

## Evidence

- [byToken](https://etherscan.io/address/0x55c1b93b3d16861f9a6fd3a805ccba03323b2557#code) requires the recovered address to equal the holder it acts for.
- [byToken](https://etherscan.io/address/0x55c1b93b3d16861f9a6fd3a805ccba03323b2557#code) accepts calls from the validator only; its [account](https://etherscan.io/address/0x5193a37ecec93aa96041e38acb4dc76afeff5b60) has sent no transaction yet.
- [Direct functions](https://etherscan.io/address/0x55c1b93b3d16861f9a6fd3a805ccba03323b2557#code) do the same acts for the caller; staking and swaps in need the validator's signature on both paths.

## Reviewer notes

### Mechanism

byToken (PENNY.sol 346-384) requires msg.sender to be the stored validator (355), then _sigValidate (514-517) recovers sig[0] with ecrecover and requires it to equal accounts[0], the holder. It then takes the fee and does one act for the holder: transfer, approve, multi-transfer, stake, propose, vote, swap out or swap in. Once the holder's account has real code, ecrecover returns nothing and the call reverts with Not Authorized. transfer, approve, transferMulti, stake, propose, vote, swapOut and swapIn run the same internal functions for msg.sender. The paths differ in cost: byToken pays a fee in PENNY to the validator, a direct call costs the holder ETH for gas and a direct transfer applies the token's tax to accounts marked taxable. Votes and proposals are dormant on both paths: nobody stakes, and a proposer must have staked 100,000,000,000 PENNY where 600 exist; the validator can lower that. For the other acts the path is open: the contract is not paused, and an eth_call of byToken from the validator with a test account's signed approval returns true. The validator (0x5193...5b60, no code) has nonce 0, so it has sent no byToken call. 600 PENNY exist, 399.2 of them at 0x83d4...e5b3. The validator sends the call and earns the fee (byToken pays details[1] to the validator (checks sender, fee-to-validator)); under the owner's sender ruling it can call the holder's wallet first, whose code vouches: covered by the amended EIP-8151. The validator holds PENNY too and could vouch in its own call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: _sigValidate (514-517) has none.
- Covered by the amended text: the validator sends the call and earns the fee in PENNY (checks sender, fee-to-validator), so it can call the holder's wallet first, whose code vouches.
- Ruled out: a path closed for good: the contract is not paused and the signed call succeeds from the validator at the block.
- Ruled out: a signature relied on earlier and checked later: byToken checks the signature and does the act in the same call.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: the validator's own key, which stake and swapIn check: a separate issue. protocolUpdate (566-592) lets the validator replace it by a direct call.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged by the sender ruling: the validator earns the fee, so it calls the holder's wallet first; covered, moves to fixed/.
