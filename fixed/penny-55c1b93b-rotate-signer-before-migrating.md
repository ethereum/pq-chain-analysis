---
id: penny-55c1b93b-rotate-signer-before-migrating
format: 2
title: PENNY's validator must replace its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves its account to real code; it can store another key by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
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
action: Have the validator store a new signing key with protocolUpdate before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 516
  has: v, r, s) == account, "Not Authorized");
  says: the address recovered with ecrecover must equal the trusted account, with no other way to approve
  for:
  - evidence-1
  - justification
  - what
- id: stake-key
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 394
  has: _general._validatorAdd);
  says: staking requires the stored validator's signature
  for:
  - evidence-1
  - what
- id: swapin-key
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 556
  has: _general._validatorAdd);
  says: a swap in requires the stored validator's signature
  for:
  - evidence-1
  - what
- id: stake-user
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 386
  - 389
  has: _stakeProcess(_msgSender(), info, sig);
  says: any caller submits the validator's signature to stake for itself
  for:
  - what
- id: swapin-user
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 548
  - 551
  has: _tokenIn(_msgSender(), txid, swapNonce, amount, fees, fromId, sig);
  says: any caller submits the validator's signature to swap in for itself
  for:
  - what
- id: unstake
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 429
  - 439
  has: _transfer(address(0), staker, _user[staker].collateral, 0, address(0));
  says: returning staked tokens and paying rewards run in the same signed stake function
  for:
  - what
- id: gate
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 567
  has: require(_msgSender() == _general._validatorAdd, "Only Validator Allowed");
  says: protocolUpdate checks only that the caller is the stored validator
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: replace
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  lines:
  - 580
  - 583
  has: _general._validatorAdd = account[0];
  says: protocolUpdate stores a new validator, with no signature
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: validator
  storage: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  slot: 17
  is: '0x0000000000000000000000005193a37ecec93aa96041e38acb4dc76afeff5b60'
  says: the stored validator at the block
  for:
  - action
  - admin
  - evidence-3
- id: validator-eoa
  code: '0x5193a37ecec93aa96041e38acb4dc76afeff5b60'
  is: empty
  says: the validator's account has no code
  for:
  - evidence-3
  - justification
- id: validator-nonce
  nonce: '0x5193a37ecec93aa96041e38acb4dc76afeff5b60'
  is: 0
  says: the validator's account has sent no transaction up to the block
  for:
  - evidence-3
- id: validator-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5193a37ecec93aa96041e38acb4dc76afeff5b60'
  is: 0
  says: the validator's account holds no ETH at the block
  for:
  - notes
- id: replace-runs
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: protocolUpdate(uint256[],address[2],string,uint256)(bool)
  args:
  - []
  - - '0x000000000000000000000000000000000000dead'
    - '0x0000000000000000000000000000000000000000'
  - ''
  - 0
  is: true
  from: '0x5193a37ecec93aa96041e38acb4dc76afeff5b60'
  says: the validator's direct call to store another validator succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replace-others
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: protocolUpdate(uint256[],address[2],string,uint256)(bool)
  args:
  - []
  - - '0x000000000000000000000000000000000000dead'
    - '0x0000000000000000000000000000000000000000'
  - ''
  - 0
  reverts_with: Only Validator Allowed
  from: '0x83d44eb4103bcb82305ecf56ef6a944e84f7e5b3'
  says: a token holder's call to protocolUpdate is refused
  for:
  - evidence-2
- id: swapin-open
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: swapIn(bytes32,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - 1
  - 1
  - 0
  - 56
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  reverts_with: Not Authorized
  from: '0x83d44eb4103bcb82305ecf56ef6a944e84f7e5b3'
  says: a holder's swap in passes the pause check and stops only at the signature check
  for:
  - what
- id: stake-open
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: stake(uint256[],bytes)(bool)
  args:
  - - 1
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  reverts_with: Not Authorized
  from: '0x83d44eb4103bcb82305ecf56ef6a944e84f7e5b3'
  says: a holder's stake passes the pause check and stops only at the signature check
  for:
  - what
- id: not-paused
  call: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  fn: isPaused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: swapped
  storage: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  slot: 9
  is: '0x00000000000000000000000000000000000000000000002086ac351052600000'
  says: the swapped-in total is 600 PENNY
  for:
  - notes
- id: swapped-code
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 561
  has: _general._swapIn += amount;
  says: a swap in, after its signature check, adds to the swapped-in total
  for:
  - notes
- id: stakers
  storage: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  slot: 5
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: nobody is staking at the block
  for:
  - notes
- id: vote
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 492
  has: _general._validatorAdd = _vote[cycle][config].account;
  says: a vote of the stakers can also replace the validator
  for:
  - notes
- id: site
  source: '0x55c1b93b3d16861f9a6fd3a805ccba03323b2557'
  file: PENNY.sol
  line: 154
  has: https://validator.pennytoken.org/
  says: the source names the team's site, pennytoken.org
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55c1b93b, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PENNY: a validator key signs what users submit to stake and swapIn; the validator replaces it with
    protocolUpdate, a direct call, so covered. The refuter agreed.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. PENNY: a validator key signs what users submit to stake and swapIn; the validator replaces it with protocolUpdate, a direct call, so covered. The refut"
  claims: "542fcb205e15018f7e76f154fcd928ec82d18e1922362a6e6d0097bbb45da184"
related: [penny-55c1b93b-signed-shortcut-lost]
---

## What happens

PENNY users submit its validator's signature to stake, unstake or swap tokens in. This path is open. If the validator's account takes real code, its signatures are refused. It can still store another key by a direct call; an EIP-7702 delegation keeps working.

## Evidence

- [stake and swapIn](https://etherscan.io/address/0x55c1b93b3d16861f9a6fd3a805ccba03323b2557#code) accept only a signature that recovers to the stored validator.
- [protocolUpdate](https://etherscan.io/address/0x55c1b93b3d16861f9a6fd3a805ccba03323b2557#code) lets the validator store another one by a direct call, with no signature.
- The validator is [0x5193…5b60](https://etherscan.io/address/0x5193a37ecec93aa96041e38acb4dc76afeff5b60), an account without code that has sent no transaction yet.

## Reviewer notes

### Mechanism

stake (386-389) and swapIn (548-551) take the validator's signature from any caller and act for that caller. _stakeProcess (394) and _tokenIn (556) pass it to _sigValidate (514-517), which recovers with ecrecover and requires the stored validator (slot 17). Once that account has real code, ecrecover returns nothing and the call reverts with Not Authorized. Unstaking and reward claims run in _stakeProcess too, so they need the same signature; nobody stakes at the block. The path is open: the contract is not paused, and calls with a wrong signature stop at the signature check. The swapped-in total is 600 PENNY, which only a swap in that passed the check adds to. protocolUpdate (566-592) has a plain caller check (567) and stores a new validator (581). It works before or after the validator's account takes real code, because it checks the caller and no signature. An eth_call of it from the validator returns true; from a holder it reverts. The validator has no code, nonce 0 and no ETH, so it needs ETH, or a sponsor, to send that call. Users submit the signatures, but the key is replaced by a direct call, so the amended text covers this contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: _sigValidate (514-517) has none.
- Ruled out: a key fixed in the code or replaced only by signatures: protocolUpdate checks only the caller (567).
- Ruled out: a vote as the way to replace the key: stakers can vote in another validator (492), but nobody stakes at the block.
- Ruled out: a path without the validator's signature: byToken reaches the same two functions, so it needs that signature too.
- Ruled out: a signature someone relied on earlier: the validator can already void its unused signatures without migrating, by storing another key with protocolUpdate, and can sign again with the new key.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: the holder's own signature in byToken: a separate issue with its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
