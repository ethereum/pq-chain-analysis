---
id: astrasponsoredtransferaccount-0dc2aa18-7702-own-key-only
format: 2
title: AstraSponsoredTransferAccount account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x0dc2aa18287020f821b26a8c05ab1eca2dc87590'
  name: AstraSponsoredTransferAccount
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x1c760de50c09686232c71e1dfc5ce8557608b53b#code
  proxy_of: null
  copies: 1
  family: '0x0dece9890e0f136e8d2208f979ea4965d4920644f505bb9b8dba5fcb258917f0'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x0dc2aa18287020f821b26a8c05ab1eca2dc87590'
  is: delegation
  target: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  says: the account's code is an EIP-7702 delegation to 0x1c760de5
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x0dc2aa18287020f821b26a8c05ab1eca2dc87590'
  is: 11
  says: the account's nonce is 11
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0dc2aa18287020f821b26a8c05ab1eca2dc87590'
  is: '18161783790596'
  says: the account holds 0.00002 ETH
  for:
  - evidence-2
- id: name
  source: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  file: AstraSponsoredTransferAccount.sol
  has: contract AstraSponsoredTransferAccount {
  says: the verified logic is AstraSponsoredTransferAccount
  for:
  - name
  - what
  line: 4
- id: own
  source: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  file: AstraSponsoredTransferAccount.sol
  has: if (_recover(_digest(op), signature) != address(this)) revert InvalidSignature();
  says: a sponsored transfer needs a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 82
- id: rec
  source: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  file: AstraSponsoredTransferAccount.sol
  has: address recovered = ecrecover(digest, v, r, s);
  says: the recovery calls ecrecover
  for:
  - evidence-1
  - what
  line: 198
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
  note: "tools/verify_card.py, another model, from --prepare: sponsoredTransfer needs ecrecover == address(this) (src/AstraSponsoredTransferAccount.sol:82); no other value path"
  claims: "ccdc0f6dc8b3a3fcc4b107aedc1555779cb4e249a3f70a1edef6e31b22b6cb42"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (6 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "645fc9ca46bb194317302b3729a3e4750377fdb56e4b10c6f40d701774d9fdfe"
related: []
---

## What happens

This account runs AstraSponsoredTransferAccount through an EIP-7702 delegation, which keeps working. Its only transfer path needs a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x1c760de50c09686232c71e1dfc5ce8557608b53b#code) moves tokens only when ecrecover returns the account's own address; no owner, stored key or unsigned path moves anything else.
- The [account](https://etherscan.io/address/0x0dc2aa18287020f821b26a8c05ab1eca2dc87590) delegates to this logic, has nonce 11 and holds 0.00002 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to AstraSponsoredTransferAccount 0x1c760de50c09686232c71e1dfc5ce8557608b53b (verified). sponsoredTransfer (lines 64-108) moves the account's tokens only with a signature whose ecrecover result equals address(this) (line 82); no other function moves value, and none sends ETH. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: the ETH and tokens it holds lock.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x1c760de50c09686232c71e1dfc5ce8557608b53b; type-4 authorizations since 2026-10-20 show 1 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out (#722): another signer or sender: the executor field only limits who relays a transfer the account signed; no function sends ETH, so the ETH it holds leaves only by its own transaction.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 6 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): sponsoredTransfer is the only path that moves value and needs a recovery equal to address(this); the account holds ETH.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
