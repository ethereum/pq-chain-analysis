---
id: contract-fe21d745-7702-own-key-only
format: 2
title: Batch-call account's funds lock if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation keeps
  it working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe21d745f0ba1aaec3fd15766dc03a04c3045408'
  code: verified
  code_url: https://etherscan.io/address/0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988#code
  copies: 322
  family: '0x4f1f84b3d68168b8f943f61bd39114001f7107674ab7921892b8c072e1f118e3'
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds out, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xfe21d745f0ba1aaec3fd15766dc03a04c3045408'
  is: delegation
  target: '0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988'
  says: the account's code is an EIP-7702 delegation to the verified ProviderBatchCallAndSponsor logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: self
  source: '0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988'
  file: contracts/ProviderBatchCallAndSponsor.sol
  lines:
  - 56
  - 57
  has: require(recovered == address(this)
  says: a batch runs only when the recovered signer is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988'
  file: contracts/ProviderBatchCallAndSponsor.sol
  lines:
  - 67
  - 69
  has: revert("Not implemented")
  says: the unsigned execute always reverts
  for:
  - action
  - evidence-1
  - what
- id: nonce
  nonce: '0xfe21d745f0ba1aaec3fd15766dc03a04c3045408'
  is: 4
  says: 'the account has sent transactions: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe21d745f0ba1aaec3fd15766dc03a04c3045408'
  is: '2578894454767443'
  says: the account's ETH balance
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe21d745, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (delegate ProviderBatchCallAndSponsor, 0x25054a2b, verified): a batch runs only
    on a signature that recovers to the account itself; the unsigned execute always reverts and there is no ERC-1271
    path or other key, so as real code its 0.0026 ETH locks. Nothing breaks while delegated (replay under EIP-8151
    passes; recovery gets all gas). Re-rated from LOW to INFORMATIONAL PQ-20. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegation, the self-only recovery (lines 56-57), the always-reverting unsigned execute (67-69), the nonce and the balance all check out at the block. INFORMATIONAL PQ-20 migration notice with impact funds-locked for an account holding value, as the pattern says."
  claims: "ba24f754cf2cd142071611dea79cad44540bd868fe62a7d721aefb42e69783de"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 322, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "119f5070d1e7b452b7dd81402db3e1417e7b47b8a3be7fb0ec389601dde1a4f7"
related: []
---

## What happens

This account runs batch-call logic through an EIP-7702 delegation. A batch runs only when the account's own key signs it. If the account takes this logic as real code, its signatures stop counting and the direct batch call always reverts, so its funds lock.

## Evidence

- [execute](https://etherscan.io/address/0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988#code) runs a batch only when the recovered signer is the account itself; the unsigned execute reverts.
- [The account](https://etherscan.io/address/0xfe21d745f0ba1aaec3fd15766dc03a04c3045408) delegates to this logic and holds about 0.0026 ETH.

## Reviewer notes

### Mechanism

execute(Call[],bytes) hashes the nonce and calls, recovers the signer with OpenZeppelin ECDSA.recover over the eth-signed hash (line 56) and requires it to equal address(this) (line 57) before _executeBatch makes each call. execute(Call[]) reverts with 'Not implemented' (lines 67-69). There is no owner, no other key and no ERC-1271 path. Under EIP-8151 a recovery of an account with real code returns nothing, so with this logic as real code no batch can run; a delegation keeps recovering.

### Checks

- Header facts: this address alone, at block 26,438,999; 322 accounts delegate to this code.
- Ruled out: an ERC-1271 or second-key path: the contract has none (lines 45-98).
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses the ecrecover builtin with all gas.
- Ruled out: breaking by itself: the family's replayed execute transaction succeeds under EIP-8151 as a delegation.
- Ruled out: copies: 323 other addresses delegate to the same logic; this card is this account's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 324 -> 322, every account on the delegate at block 26,438,999 (#3670); 1 left out, in another delegate's list.
