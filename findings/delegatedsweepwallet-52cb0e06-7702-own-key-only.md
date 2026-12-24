---
id: delegatedsweepwallet-52cb0e06-7702-own-key-only
format: 2
title: DelegatedSweepWallet account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x52cb0e06f2ed3c6c35899ac968b389e257988a84'
  name: DelegatedSweepWallet
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe0758d9549b8072505292fb5a3df5d654b25b13f#code
  proxy_of: null
  copies: 1520
  family: '0x6b8ea8f6a27209430608c6c6cf29c6766f28f3c921ae395b0cbd7f600601c230'
  upgradeable: null
  admin: null
value:
  usd: 99
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x52cb0e06f2ed3c6c35899ac968b389e257988a84'
  is: delegation
  target: '0xe0758d9549b8072505292fb5a3df5d654b25b13f'
  says: the account's code is an EIP-7702 delegation to 0xe0758d95
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x52cb0e06f2ed3c6c35899ac968b389e257988a84'
  is: 2
  says: the account's nonce is 2
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x52cb0e06f2ed3c6c35899ac968b389e257988a84'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52cb0e06f2ed3c6c35899ac968b389e257988a84'
  is: '99000000'
  says: the account holds 99 USDC
  for:
  - evidence-3
- id: name
  source: '0xe0758d9549b8072505292fb5a3df5d654b25b13f'
  file: DelegatedSweepWallet.sol
  has: contract DelegatedSweepWallet {
  says: the verified logic is DelegatedSweepWallet
  for:
  - name
  - what
  line: 7
- id: own
  source: '0xe0758d9549b8072505292fb5a3df5d654b25b13f'
  file: DelegatedSweepWallet.sol
  has: require(signer == address(this), "BAD_SIG");
  says: a sweep needs a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 61
- id: hub
  source: '0xe0758d9549b8072505292fb5a3df5d654b25b13f'
  file: DelegatedSweepWallet.sol
  has: require(msg.sender == HUB, "ONLY_HUB");
  says: only a fixed hub may submit a sweep
  for:
  - evidence-2
  - what
  line: 27
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sweepTokenToCollector, the only mover, needs the account's own signature over collector and amount (DelegatedSweepWallet.sol:46-61); HUB only submits; 99 USDC confirmed"
  claims: "3543cdd6fc977c976e9e96c3e33b77bc1d5dfa280180f31a35506d9d70db849a"
related: []
---

## What happens

This account runs DelegatedSweepWallet through an EIP-7702 delegation, which keeps working. A sweep runs only when a fixed hub submits a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe0758d9549b8072505292fb5a3df5d654b25b13f#code) sweeps funds only when ECDSA recovers the account's own address.
- Its [sweep](https://etherscan.io/address/0xe0758d9549b8072505292fb5a3df5d654b25b13f#code) is open only to a fixed hub; no owner, stored key or unsigned path exists.
- The [account](https://etherscan.io/address/0x52cb0e06f2ed3c6c35899ac968b389e257988a84) delegates to this logic, has nonce 2 and holds 0 ETH and 99 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to DelegatedSweepWallet 0xe0758d9549b8072505292fb5a3df5d654b25b13f (verified). sweepTokenToCollector (lines 33-80) runs only for the fixed HUB (line 27) and only when the signature recovers to address(this) (line 61); it is the only function that moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1,464 new accounts delegating to 0xe0758d9549b8072505292fb5a3df5d654b25b13f; type-4 authorizations since 2026-10-20 show 1,464 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: other entry points. The selectors are sweepTokenToCollector (only HUB may call it, and every term it moves — token, collector, amount, deadline — is bound into the digest the account's own key must sign, so HUB can only relay what the account already signed, never choose terms itself), nonce, HUB (views) and receive (accepts funds, no auth); none bypasses the own-key check.
- In use: it holds 99 USDC.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: confirmed on a second reading (#722): HUB only relays a sweep whose token, collector and amount are bound into the account's own signed digest; it holds USDC.
- 2026-12-09: judged from the verified source (task #557, row 84 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 1,464 -> 1,520, every account on the delegate at block 26,590,000 (#3670).
