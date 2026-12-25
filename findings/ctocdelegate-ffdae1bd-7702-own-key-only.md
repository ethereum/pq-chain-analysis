---
id: ctocdelegate-ffdae1bd-7702-own-key-only
format: 2
title: CTOCDelegate account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xffdae1bd168725dea779eabb2d24c406ae36fd02'
  name: CTOCDelegate
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x31c934f4db134d3110e963044836d7a89609b783#code
  proxy_of: null
  copies: 1167
  family: '0xdb9aa48dd6bfb6cdbb3072f7c6dbca6c988d348fdbf8aaadac135d904f4aaabc'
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
  code: '0xffdae1bd168725dea779eabb2d24c406ae36fd02'
  is: delegation
  target: '0x31c934f4db134d3110e963044836d7a89609b783'
  says: the account's code is an EIP-7702 delegation to 0x31c934f4
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xffdae1bd168725dea779eabb2d24c406ae36fd02'
  is: 5
  says: the account's nonce is 5
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xffdae1bd168725dea779eabb2d24c406ae36fd02'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x31c934f4db134d3110e963044836d7a89609b783'
  file: CTOCDelegate.sol
  has: contract CTOCDelegate {
  says: the verified logic is CTOCDelegate
  for:
  - name
  - what
  line: 29
- id: rec
  source: '0x31c934f4db134d3110e963044836d7a89609b783'
  file: CTOCDelegate.sol
  has: address signer = ecrecover(digest, v, r, s);
  says: a transfer recovers its signer with ecrecover
  for:
  - evidence-1
  - what
  line: 104
- id: own
  source: '0x31c934f4db134d3110e963044836d7a89609b783'
  file: CTOCDelegate.sol
  has: if (signer == address(0) || signer != address(this))
  says: the signer must be the account itself
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - action
  line: 107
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
- id: nonce90
  nonce: '0xffdae1bd168725dea779eabb2d24c406ae36fd02'
  at: 25942000
  is: 3
  says: the account's nonce was 3, 90 days before the block
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: executeTransfer, the only mover, requires ecrecover == address(this) (CTOCDelegate.sol:104-107); no owner or unsigned path; holds 0 ETH"
  claims: "dcc7e528a06a2af09989643355040633471aa8a698ed66e6497a016df0d26692"
related: []
---

## What happens

This account runs CTOCDelegate through an EIP-7702 delegation, which keeps working. Its only transfer path needs a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x31c934f4db134d3110e963044836d7a89609b783#code) moves tokens only when ecrecover returns the account's own address.
- The [logic](https://etherscan.io/address/0x31c934f4db134d3110e963044836d7a89609b783#code) has no owner, stored key or unsigned path that moves what the account holds.
- The [account](https://etherscan.io/address/0xffdae1bd168725dea779eabb2d24c406ae36fd02) delegates to this logic, has nonce 5 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to CTOCDelegate 0x31c934f4db134d3110e963044836d7a89609b783 (verified). executeTransfer (lines 73-127) moves a token only when ecrecover returns address(this) (lines 104-107); it is the only function that moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1,028 new accounts delegating to 0x31c934f4db134d3110e963044836d7a89609b783; type-4 authorizations since 2026-10-20 show 2,195 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: other entry points. The selectors are executeTransfer (own-key only), receive (accepts ETH, moves nothing) and the view functions DOMAIN_SEPARATOR and nonce; none bypasses the own-key check.
- In use: the nonce moved from 3 to 5 between 90 days before the block and the block (checks nonce90, nonce).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: confirmed on a second reading (#722): only executeTransfer moves value and needs the own key; the account's nonce moved in the last 90 days.
- 2026-12-09: judged from the verified source (task #557, row 68 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 1,028 -> 1,167, every account on the delegate at block 26,438,999 (#3670).
