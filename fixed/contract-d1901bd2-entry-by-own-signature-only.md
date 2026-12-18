---
id: contract-d1901bd2-entry-by-own-signature-only
format: 2
title: Instant Markets bettors whose accounts take real code can no longer place bets
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a bettor moves its own account to real code; a bet's tokens are pulled when it is
  placed.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  code: decompiled
  code_url: code/0x7d0b3d79e8278f6bad4a53163b85f85f502eb73c3322d6a57b4a9ca195b68804.sol
  copies: 4
  family: 6b096f928057c3d21c39f86646c1068b
  upgradeable: 'no'
  admin: '0x012e7a0747e56ebb1bb56464306d4db5e622adf3'
value:
  usd: 34588
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell bettors to keep an EIP-7702 delegation or place bets before their accounts take real code; the owner
  needs to do nothing.
evidence_level: bytecode
checks:
- id: bet1
  bytecode: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  has: 6306aec506
  says: signed bet entry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bet2
  bytecode: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  has: 634e0d6e18
  says: second signed bet entry
  for:
  - evidence-1
  - justification
  - what
- id: wl
  bytecode: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  has: 63d1f8ad91
  says: owner-only whitelist setter
  for:
  - what
- id: paused
  call: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - what
- id: no1271
  bytecode: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  has: 1626ba7e
  absent: true
  says: no ERC-1271
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  is: '19166747156245453925'
  says: holds 19.17 WETH
  for:
  - whose
- id: bankroll
  storage: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000012f0bb5d7b2081c65'
  says: owner bankroll 21.84 WETH
  for:
  - whose
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  is: '0'
  says: no ETH held
  for:
  - justification
- id: no-stipend
  bytecode: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  has: 6108fc
  absent: true
  says: 'no 2,300-gas stipend push: no transfer/send ETH exit'
  for:
  - justification
- id: owner-wd
  call: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  data: '0xfbfb122c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x012e7a0747e56ebb1bb56464306d4db5e622adf3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner withdraws bankroll by a direct call
  for:
  - action
  - whose
- id: owner-wd-other
  call: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  data: '0xfbfb122c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: nobody else can
  for:
  - whose
- id: owner-live
  nonce: '0x012e7a0747e56ebb1bb56464306d4db5e622adf3'
  min: 431
  says: owner EOA is live
  for:
  - action
- id: owner
  call: '0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3'
  fn: owner()(address)
  is: '0x012e7a0747e56ebb1bb56464306d4db5e622adf3'
  says: the owner
  for:
  - notes
- id: tx
  tx: '0xaee3ad003bd2efa0b8f8140dbd9db8ffcff941317d1cd37f9417e412ccae96a1'
  ok: true
  says: a signed bet transaction succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d1901bd2-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified betting contract: a bet enters only with the bettor''s own ECDSA signature, submitted
    by a whitelisted operator; no direct way to bet. The 19.17 WETH is the owner''s bankroll, withdrawn by the owner
    directly; payouts are operator WETH transfers with no signature. Moved to entry-by-own-signature-only, PQ-21,
    INFORMATIONAL. The first refuter''s objections (action, whose) were applied by the author; a second round agreed.'
related: []
---

## What happens

Instant Markets takes a bet only when a whitelisted operator submits it with the bettor's ECDSA signature. A bettor whose account takes real code can place no bet; an EIP-7702 delegation keeps working. The contract is not paused.

## Evidence

- [Bets](https://etherscan.io/address/0xd1901bd2063d2c8f649bf31b6df6d0f853a6bda3#code) (0x06aec506, 0x4e0d6e18) require the signature to recover the bettor, then pull its tokens.

## Reviewer notes

### Mechanism

0x06aec506 and 0x4e0d6e18 require msg.sender to be whitelisted (map set by owner-only 0xd1f8ad91) and the contract unpaused, recover the bet hash with ecrecover, require it to equal the named bettor, then transferFrom the bettor's tokens to the contract. No function lets a bettor place a bet by its own call. The owner 0x012e7a07 (an EOA) funds and withdraws the bankroll directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a direct bet path: no function places a bet without the bettor's signature.
- Ruled out: an ERC-1271 path: no 0x1626ba7e selector.
- Ruled out: locked funds: the 19.17 WETH is the owner's bankroll, withdrawn by the live owner; no ETH is held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
