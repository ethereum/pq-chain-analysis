---
id: gaslessdelegate-ba1fb3b9-7702-own-key-only
format: 2
title: JPYSC blacklister account stops acting if it takes its relay logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes real code; it can keep the delegation, or the owner can name another
  blacklister.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba1fb3b95cdea5c62dc7c83a9ac8c704160d2356'
  name: GaslessDelegate
  project: jpysc
  label: 'deployed by JPYSC Global: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x3427a6911210aac809e6d0bfeea6dea570c9bb58#code
  copies: 8
  family: '0x8f7f23763d031ed1063466ef0aae78a3de96727a3f8d699d22f31efc244a7fc9'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Keep this account's EIP-7702 delegation, or have the token owner name a new blacklister, before it takes
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xba1fb3b95cdea5c62dc7c83a9ac8c704160d2356'
  is: delegation
  target: '0x3427a6911210aac809e6d0bfeea6dea570c9bb58'
  says: the account's code is an EIP-7702 delegation to the verified GaslessDelegate logic
  for:
  - action
  - justification
  - name
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba1fb3b95cdea5c62dc7c83a9ac8c704160d2356'
  is: '0'
  says: the account holds no ETH
  for:
  - notes
- id: bl
  call: '0x6781d5631bfe47432b089e64e3eab3b6edd26177'
  fn: blacklister()(address)
  is: '0xba1FB3B95cDea5c62dC7C83A9aC8C704160d2356'
  says: the JPYSC token's blacklister is this account
  for:
  - what
  - whose
- id: target
  call: '0xba1fb3b95cdea5c62dc7c83a9ac8c704160d2356'
  fn: ALLOWED_TARGET()(address)
  is: '0x6781d5631BFe47432b089e64e3EaB3b6eDd26177'
  says: the only target the account's logic calls is the JPYSC token
  for:
  - evidence-1
  - what
- id: owner
  call: '0x6781d5631bfe47432b089e64e3eab3b6edd26177'
  fn: owner()(address)
  is: '0xD55bE56fA8a4aDcf92fA81454439327eF9d362E2'
  says: the token's owner is a Safe
  for:
  - action
  - justification
- id: thresh
  call: '0xd55be56fa8a4adcf92fa81454439327ef9d362e2'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe is live with a threshold of 3
  for:
  - justification
- id: updbl
  call: '0x6781d5631bfe47432b089e64e3eab3b6edd26177'
  data: '0xad38bf220000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd55be56fa8a4adcf92fa81454439327ef9d362e2'
  is: 0x
  says: the owner can call updateBlacklister to name a new blacklister
  for:
  - action
  - justification
  - what
- id: own
  source: '0x3427a6911210aac809e6d0bfeea6dea570c9bb58'
  file: src/eip7702/GaslessDelegate.sol
  line: 302
  has: if (digest.recover(signature) != address(this)) revert InvalidSignature();
  says: execute accepts only a signature that recovers to the account itself
  for:
  - evidence-1
  - justification
  - what
- id: tgt
  source: '0x3427a6911210aac809e6d0bfeea6dea570c9bb58'
  file: src/eip7702/GaslessDelegate.sol
  line: 311
  has: if (calls[i].target != ALLOWED_TARGET) revert UnauthorizedTarget(calls[i].target);
  says: every call in the batch must target ALLOWED_TARGET
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x3427a6911210aac809e6d0bfeea6dea570c9bb58'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: team
  source: '0x3427a6911210aac809e6d0bfeea6dea570c9bb58'
  file: src/eip7702/GaslessDelegate.sol
  line: 8
  has: Production EIP-7702 delegation target for JPYSC operator accounts.
  says: the verified source names this logic JPYSC's, for its operator accounts
  for:
  - project
  - whose
- id: tx
  tx: '0xd6bed936b2a2a44d8f4e554a5d9fe124049ba99e9b7b5ba557f54347fd1bc332'
  to: '0xba1fb3b95cdea5c62dc7c83a9ac8c704160d2356'
  ok: true
  says: a relayer's execute call to this account succeeded
  for:
  - evidence-2
- id: name
  source: '0x3427a6911210aac809e6d0bfeea6dea570c9bb58'
  file: src/eip7702/GaslessDelegate.sol
  line: 88
  has: contract GaslessDelegate {
  says: the verified logic the account runs is GaslessDelegate
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba1fb3b9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: JPYSC blacklister account, EIP-7702 delegated to GaslessDelegate, whose execute accepts only
    the account''s own signature; 0 ETH, so liveness. The token owner (3-of-4 Safe) can name another blacklister
    with updateBlacklister. PQ-20, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute accepts only a signature recovering to address(this) (GaslessDelegate.sol:302), targets only JPYSC (311); node: delegation, blacklister is this account, owner Safe can updateBlacklister"
  claims: "c23c0c2a25ba295bed2f32bc9cedbe877b70c50d1154e9e9d8e412a009182bde"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 8, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "8f934ae26c3fcc178f3a4f5eaab3ba97f0dab676b3f00ceaa0a5afc6aa9c7491"
related: []
---

## What happens

This account is the JPYSC token's blacklister. Through its EIP-7702 delegation, a relayer calls execute, which runs calls to the token only when the account's own key signed them. If the account takes this logic as real code, its signatures stop counting; the owner can then name another blacklister.

## Evidence

- [execute](https://etherscan.io/address/0x3427a6911210aac809e6d0bfeea6dea570c9bb58#code) requires the recovered signer to be the account itself, and every call to target the JPYSC token.
- A relayer's [call to this account](https://etherscan.io/tx/0xd6bed936b2a2a44d8f4e554a5d9fe124049ba99e9b7b5ba557f54347fd1bc332) succeeded at block 26,296,818.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to GaslessDelegate. execute (GaslessDelegate.sol, lines 283-326) checks the deadline and the account's sequential nonce, hashes the batch with EIP-712, recovers the signer with OpenZeppelin ECDSA (ecrecover) and reverts unless it equals address(this), the account (line 302). Every call must target ALLOWED_TARGET, the JPYSC token proxy (line 311). There is no stored key, no ERC-1271 path and no other function that executes calls. JPYSC's blacklister() returns this account at the block. As a delegation, EIP-8151 still recovers the account. With real code at the account, ecrecover returns nothing, execute reverts, and the account cannot send transactions itself (EIP-3607), so it can no longer use its blacklister role. The token's owner, a Safe 1.4.1 with threshold 3, can call updateBlacklister (an eth_call from it succeeds; from another address it reverts OwnableUnauthorizedAccount).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: execute compares the recovered address only with address(this) (line 302), and the logic stores only a nonce.
- Ruled out: a failure under EIP-8151 alone: OpenZeppelin ECDSA calls ecrecover with all gas, and the family's replay (another account, 0x97b5…) succeeds under the eip8151 run and fails only with the logic as real code; it is not this address, so it is not cited.
- Ruled out: funds at stake: the account holds 0 ETH and 0 JPYSC at the block; what it loses is the blacklister role, which the owner can reassign.
- Ruled out: other copies of this code (8 more addresses, e.g. the pauser 0xf30a72ba…, also delegated here) are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 9 -> 8, every account on the delegate at block 26,438,999 (#3670).
