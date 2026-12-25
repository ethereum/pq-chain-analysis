---
id: stakingmanager-a1c4d914-fixed-signer
format: 2
title: StakingManager users cannot withdraw if its fixed signer key takes code
status: candidate
severity: CRITICAL
justification: 'Users submit signOwner_''s signature; it cannot vouch in their transactions, and the signer is fixed.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  name: StakingManager
  code: verified
  code_url: https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 20080
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Before 0xb76ccb35c7bf6526966c65ec248930d8efed0db2 takes real code, sign withdrawals for every balance owed.
evidence_level: source
checks:
- id: ctor
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  lines:
  - 102
  - 105
  has: signOwner_ = _signOwner;
  says: the signer is set in the constructor
  for:
  - justification
  - what
- id: wd
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  line: 129
  has: _verify(message, _signature);
  says: withdraw checks the signature before paying
  for:
  - action
  - evidence-1
  - what
- id: pay
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  line: 133
  has: _asset.safeTransfer(msg.sender, _amount);
  says: withdraw pays the caller from this contract's tokens
  for:
  - action
  - evidence-1
  - what
- id: rec
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  line: 178
  has: return ecrecover(_hash, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: StakingManager.sol
  line: 156
  has: require(messageSigner == signOwner_, "ERR_VERIFICATION_FAILED");
  says: the recovered address must be signOwner_
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  fn: signOwner_()(address)
  is: '0xb76ccb35c7bf6526966c65ec248930d8efed0db2'
  says: the signer at the block
  for:
  - action
  - evidence-2
  - what
- id: scode
  code: '0xb76ccb35c7bf6526966c65ec248930d8efed0db2'
  is: empty
  says: the signer holds no code
  for:
  - evidence-2
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  is: '20100000000'
  says: the contract holds 20,100 USDT
  for:
  - evidence-2
  - what
- id: open-wd
  source: '0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b'
  file: 'StakingManager.sol'
  line: 118
  has: 'bytes calldata _signature) external {'
  says: withdraw is external with no sender check
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-a1c4d914, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakingManager: withdraw trusts only the immutable signOwner_ (set in the constructor, no setter,
    no rescue), so its 20,100 USDT lock once that key takes real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Candidate:
    whose deposits these are and the last use need logs (questions on the card). Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "6b15784153cf301b4af8075aeb0f1977e03dc7505f2a4799519eb3c8b2cb1810"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 9 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "ea5745c6ae2e74847588aec4df31b8e55b0518a641feedd019ac537caba277c8"
related: []
---

## What happens

Withdrawals pay the caller this contract's tokens only with an ECDSA signature from signOwner_, a key set at deployment. If that key's account takes real code, it recovers nothing in the user's transaction (EIP-7702 still works), so withdrawals stop and the 20,100 USDT held lock.

## Evidence

- [withdraw](https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b#code) recovers one ECDSA signature and requires signOwner_ before paying the caller.
- [The contract](https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b) holds 20,100 USDT; its signer holds no code.

## Reviewer notes

### Mechanism

The constructor (lines 102-105) stores custodian_ and signOwner_; no function writes them again. deposit (lines 107-111) sends the caller's tokens to custodian_, not to this contract. withdraw (lines 113-136) builds a message from the caller, token, block, bit and amount, calls _verify (lines 152-157), which recovers one signature with ecrecover in _recover (line 178) and requires it to equal signOwner_ (line 156); it then marks the bit used and transfers the amount to the caller (line 133). That transfer is the contract's only way to send tokens out. Amended text: withdraw takes any caller and pays msg.sender (open-wd, pay); the signer's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or caller path for a signer with code: _verify only compares the recovered address with signOwner_ (lines 152-157).
- Ruled out: a setter or upgrade: the contract has no function that writes signOwner_ and is not a proxy (tool: upgradeable no).
- Ruled out: another exit for the tokens: the only outgoing transfer is in withdraw (line 133); deposit sends to the custodian (line 108).
- Ruled out: breaks under the change alone: the recovery uses Solidity's ecrecover, which forwards all remaining gas.

### Questions

- Whose are the 20,100 USDT: which addresses sent USDT to 0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b (USDT Transfer logs, topic 0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef, with topic 2 = this address, up to block 26,438,999)?
- Is it still in use: when was the last Withdraw event from 0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b before block 26,438,999?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
