---
id: arborswappair-1eae4737-signed-shortcut-lost
format: 2
title: 'Unstarted Arbor LP pair: permit stops for holders who take real code'
status: confirmed
severity: INFORMATIONAL
justification: A holder would lose only the signed way, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1eae47372dff32a843b341ad964b13477a77668d'
  name: ArborSwapPair
  code: verified
  code_url: https://etherscan.io/address/0x1eae47372dff32a843b341ad964b13477a77668d#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders, if the pair is ever started, that permit stops once their account takes real code; approve
  keeps working.
evidence_level: source
checks:
- id: supply
  call: '0x1eae47372dff32a843b341ad964b13477a77668d'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the pair''s LP token has no supply at the block: nobody holds it'
  for:
  - what
- id: token0
  call: '0x1eae47372dff32a843b341ad964b13477a77668d'
  fn: token0()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pair's first token is unset
  for:
  - what
- id: token1
  call: '0x1eae47372dff32a843b341ad964b13477a77668d'
  fn: token1()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pair's second token is unset
  for:
  - what
- id: factory
  call: '0x1eae47372dff32a843b341ad964b13477a77668d'
  fn: factory()(address)
  is: '0xbbfa8d04a8ac96613189f12fff810e706075a9a3'
  says: the pair's factory is the account that deployed it
  for:
  - evidence-3
  - what
- id: deployer-code
  code: '0xbbfa8d04a8ac96613189f12fff810e706075a9a3'
  is: empty
  says: the deployer account holds no code at the block
  for:
  - what
- id: deployer-nonce
  nonce: '0xbbfa8d04a8ac96613189f12fff810e706075a9a3'
  is: 19
  says: 'the deployer account has sent transactions: a live key'
  for:
  - what
- id: init
  source: '0x1eae47372dff32a843b341ad964b13477a77668d'
  file: contracts/exchange/ArborSwapPair.sol
  lines:
  - 84
  - 85
  has: 'require(msg.sender == factory, ''ArborSwap: FORBIDDEN'');'
  says: only the factory can set the pair's tokens
  for:
  - evidence-3
  - what
- id: init-call
  call: '0x1eae47372dff32a843b341ad964b13477a77668d'
  fn: initialize(address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  from: '0xbbfa8d04a8ac96613189f12fff810e706075a9a3'
  is: ''
  says: a call of initialize from the deployer does not revert at the block
  for:
  - evidence-3
  - what
- id: feeto
  source: '0x1eae47372dff32a843b341ad964b13477a77668d'
  file: contracts/exchange/ArborSwapPair.sol
  line: 113
  has: address feeTo = IArborSwapFactory(factory).feeTo();
  says: minting asks the factory account for its fee setting
  for:
  - what
- id: mint-fee
  source: '0x1eae47372dff32a843b341ad964b13477a77668d'
  file: contracts/exchange/ArborSwapPair.sol
  line: 140
  has: bool feeOn = _mintFee(_reserve0, _reserve1);
  says: mint calls the fee-setting read before creating LP tokens
  for:
  - what
- id: permit-match
  source: '0x1eae47372dff32a843b341ad964b13477a77668d'
  file: contracts/exchange/ArborSwapERC20.sol
  lines:
  - 111
  - 112
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''ArborSwap: INVALID_SIGNATURE'');'
  says: permit recovers the signer with ecrecover and requires it to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1eae47372dff32a843b341ad964b13477a77668d'
  file: contracts/exchange/ArborSwapERC20.sol
  lines:
  - 72
  - 73
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x1eae47372dff32a843b341ad964b13477a77668d'
  fn: approve(address,uint256)
  says: the deployed code has the direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x1eae47372dff32a843b341ad964b13477a77668d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1eae4737-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ArborSwapPair: permit accepts only an ECDSA signature, beside a direct approve: PQ-19, INFORMATIONAL,
    as a dormant notice. Never initialized (tokens unset, no LP supply, no holders); only its deployer, a live account
    without code, can start it, and minting also needs that account to answer feeTo, e.g. through an EIP-7702 delegation.
    The first refuter''s objection (dormant, not closed) was accepted and the author rewrote the card; a fresh refuter
    agreed.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ArborSwapERC20.sol:111-112) is ecrecover-only beside direct approve (72-73); dormant state settled by supply, token0/1, factory code, nonce and init-call checks"
  claims: "b6292d050bbccf6880eff5dce5e59b56fdeaea7ca3e8fd1a52d69f651eadc9b5"
related: []
---

## What happens

This Arbor LP pair was never initialized: its two tokens are unset and it has no LP supply, so it has no holders. Only its deployer account can start it. Once started, a holder whose account takes real code loses permit; approve and an EIP-7702 delegation keep working.

## Evidence

- [permit](https://etherscan.io/address/0x1eae47372dff32a843b341ad964b13477a77668d#code) recovers the signer with ECDSA and requires it to be the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x1eae47372dff32a843b341ad964b13477a77668d#code) lets the holder set the same allowance by a direct call.
- [initialize](https://etherscan.io/address/0x1eae47372dff32a843b341ad964b13477a77668d#code) accepts only the factory, which is the deployer's account.

## Reviewer notes

### Mechanism

permit (ArborSwapERC20, lines 94-114) builds the EIP-712 digest, recovers the signer with ecrecover and requires it to equal the named owner before setting the allowance; approve (line 72) sets the same allowance by a direct call. At the block the pair is dormant: token0 and token1 are zero and totalSupply is 0. factory() is the deploying account, which holds no code and has sent 19 transactions. initialize (ArborSwapPair, lines 84-88) accepts only that account, and a call of it from that account does not revert at the block. Adding liquidity (mint, line 140) first calls factory.feeTo() (line 113) and, at zero supply, factory.migrator(); while the deployer holds no code these calls revert, so LP tokens can be minted only after the deployer gives its account code that answers both (for example an EIP-7702 delegation). Only then can holders exist who would lose permit by moving to real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or copy that runs this code: the study's run tables list no proxy, clone, delegate or EIP-7702 runner for this address and no other address with its code, so this card covers this address alone.
- Ruled out: closed for good: the deployer account is live and can still call initialize, so the pair is dormant, not closed.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither isValidSignature selector.
- Ruled out: recoveries by this address: the dossier holds no traced recoveries, replays or calls in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
