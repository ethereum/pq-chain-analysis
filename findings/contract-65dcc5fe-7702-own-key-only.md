---
id: contract-65dcc5fe-7702-own-key-only
format: 2
title: SNPad withdraw account stops accepting its own key once it has real code
status: confirmed
severity: INFORMATIONAL
justification: Works while delegated; breaks only if the key holder gives the account real code running this logic.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65dcc5fe338e3e4661eebda464de812a3dab0f5e'
  code: verified
  code_url: https://etherscan.io/address/0x19506be08bf4829dd14fd4aad716a61776b04fed#code
  copies: 34
  family: '0x6cbf409b167141282bec5655636a364d4041d4ed3379f6c221821af3a9fffcb1'
value:
  usd: 28
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: funds-locked
action: Tell users to keep the EIP-7702 delegation, or move their funds out, before giving the account real code.
evidence_level: source
checks:
- id: delegated
  code: '0x65dcc5fe338e3e4661eebda464de812a3dab0f5e'
  is: delegation
  target: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  says: the account holds an EIP-7702 delegation to the SNPadWithdrawAccount logic
  for:
  - action
  - justification
  - what
  - whose
- id: user-account
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: contracts/eth/SNPadWithdrawAccount.sol
  line: 16
  has: EIP-7702 delegate of a user's Ethereum address
  says: the logic is meant as the delegate of a user's own address
  for:
  - what
  - whose
- id: verify-call
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: contracts/eth/SNPadWithdrawAccount.sol
  line: 372
  has: if (!_signedBySelf(digest, sig)) revert BadSignature();
  says: a withdrawal reverts unless the intent is signed by the account itself
  for:
  - evidence-1
  - what
- id: self-recover
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: contracts/eth/SNPadWithdrawAccount.sol
  line: 382
  has: return ecrecover(digest, v, r, s) == address(this);
  says: the recovered address must be the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth-explicit
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: contracts/eth/SNPadWithdrawAccount.sol
  lines:
  - 30
  - 33
  has: ETH is moved by explicit amounts only
  says: the logic moves no ETH other than a withdrawal's swap output, and has no owner, admin or upgrade
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65dcc5fe338e3e4661eebda464de812a3dab0f5e'
  is: '15606632617138416'
  says: the account holds about 0.0156 ETH
  for:
  - what
- id: used
  tx: '0xcfd0dde94fc72e308155ba8dbbc3a00c25a0aa8f04a74ddee1f090e88af369e0'
  to: '0x65dcc5fe338e3e4661eebda464de812a3dab0f5e'
  ok: true
  says: an executor's withdraw call to this account succeeded at block 26,285,218
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65dcc5fe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to SNPadWithdrawAccount (verified): withdraw, cancelWithSig
    and isValidSignature accept only signatures whose ecrecover result is the account itself; no stored key, owner
    or upgrade. As real code its key would recover nothing and EIP-3607 stops its transactions, so its ETH would
    lock; as a delegation all keeps working. PQ-20, INFORMATIONAL (was LOW), funds-locked. The family''s replay
    belongs to another account and is not cited. Refuter agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw, cancelWithSig and isValidSignature accept only ecrecover(...) == address(this) (SNPadWithdrawAccount.sol:372, 382), with no owner, admin or other key"
  claims: "8b93c08bc530684b9b94b85f3560a16c1e3f081e722a285d8339bf8e02715216"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 34, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "2eed672067d8ca97db76733adf51444c2870253b3fec4b96877e6ad631cfa840"
related: []
---

## What happens

This user account runs SNPad withdraw logic by EIP-7702 delegation; a withdrawal needs the account's own ECDSA signature. As real code, that signature stops counting and the account's ETH is locked; the delegation keeps working.

## Evidence

- [The account logic](https://etherscan.io/address/0x19506be08bf4829dd14fd4aad716a61776b04fed#code) accepts a signature only when ecrecover returns the account's own address.
- [A withdrawal](https://etherscan.io/tx/0xcfd0dde94fc72e308155ba8dbbc3a00c25a0aa8f04a74ddee1f090e88af369e0) that an executor sent to this account succeeded.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to SNPadWithdrawAccount. withdraw (lines 252-279) calls _verify (line 260), which requires _signedBySelf(intentDigest(i), sig) (line 372); _signedBySelf returns ecrecover(digest, v, r, s) == address(this) (line 382), the account itself. cancelWithSig (line 292) and isValidSignature (lines 220-222) use the same self-only check. The logic moves ETH only by explicit amounts from the swap output (lines 30-31, 273-274) and has no owner, admin, upgrade or generic call (line 33). Under EIP-8151 ecrecover returns nothing for an account with real code, so if this account took this logic as real code no signature of its key would count, and its ETH (0.0156 at the block) would have no way out. As a delegation it keeps recovering.

### Checks

- Header facts: this address alone, at block 26,438,999; 34 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: isValidSignature itself recovers only the account's own address (lines 220-222, 382); no other signer is stored.
- Ruled out: a direct path for withdraw: withdraw always calls _verify (line 260); cancel (lines 282-284) is the only self-call without a signature and it only marks a deposit used.
- Ruled out: a break with nobody migrating: the recovery is a Solidity ecrecover with no fixed gas; the family replay tx 0xec94619f...dccee belongs to another account (0xfeaa8b0a...137e), passes under EIP-8151 alone, and is not cited.
- Ruled out: 34 other accounts delegate to the same code; this card is about this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 35 -> 34, every account on the delegate at block 26,438,999 (#3670).
