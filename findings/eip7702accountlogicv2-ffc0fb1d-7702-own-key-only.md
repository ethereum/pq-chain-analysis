---
id: eip7702accountlogicv2-ffc0fb1d-7702-own-key-only
format: 2
title: EIP7702AccountLogicV2 account's signatures stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xffc0fb1d4b250f62a1096da7f3929e110b594fd3'
  name: EIP7702AccountLogicV2
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x9ed18ba902951c16c2299ac234921380743a0a67#code
  proxy_of: null
  copies: 11897
  family: '0x873bf0465206c25cd764de1ff50d624855b38ef38e25b9fb13c04c612fa04e08'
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
  code: '0xffc0fb1d4b250f62a1096da7f3929e110b594fd3'
  is: delegation
  target: '0x9ed18ba902951c16c2299ac234921380743a0a67'
  says: the account's code is an EIP-7702 delegation to 0x9ed18ba9
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xffc0fb1d4b250f62a1096da7f3929e110b594fd3'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xffc0fb1d4b250f62a1096da7f3929e110b594fd3'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x9ed18ba902951c16c2299ac234921380743a0a67'
  file: EIP7702AccountLogicV2.sol
  has: contract EIP7702AccountLogicV2 {
  says: the verified logic is EIP7702AccountLogicV2
  for:
  - name
  - what
  line: 680
- id: own
  source: '0x9ed18ba902951c16c2299ac234921380743a0a67'
  file: EIP7702AccountLogicV2.sol
  has: require(recovered == address(this), "Invalid signer");
  says: a token transfer needs a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 700
- id: owneth
  source: '0x9ed18ba902951c16c2299ac234921380743a0a67'
  file: EIP7702AccountLogicV2.sol
  has: require(recovered == address(this), "Invalid signer");
  says: an ETH transfer needs the same
  for:
  - evidence-2
  - what
  line: 730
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
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed as the checker of another model family (Zhipu GLM vs Claude finder). All checks re-ran ok at block 26590000: delegation, own-key ERC-1271 acceptance and refusal, nonce and balance. INFORMATIONAL migration notice, no open questions."
  claims: "3cf80c82e45cc10041874006c27c68e5fbe421cc5fa113f4def115432d2aa6c5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (310 to 11,897) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node. It stays a candidate."
  claims: "cb0ad2eef6a703f71f98d8ebbcf80dc3ccc94a7e5044673532d61bbbf053c752"
related: []
---

## What happens

This account runs EIP7702AccountLogicV2 through an EIP-7702 delegation, which keeps working. Its transfers run only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x9ed18ba902951c16c2299ac234921380743a0a67#code) moves tokens only when ECDSA recovers the account's own address.
- Its [ETH transfer](https://etherscan.io/address/0x9ed18ba902951c16c2299ac234921380743a0a67#code) needs the same; no owner, stored key or unsigned path exists.
- The [account](https://etherscan.io/address/0xffc0fb1d4b250f62a1096da7f3929e110b594fd3) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to EIP7702AccountLogicV2 0x9ed18ba902951c16c2299ac234921380743a0a67 (verified). approveAndSend and sendNative (lines 690-738) move tokens or ETH only when the recovered signer equals address(this) (lines 700, 730); no other function moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 310 new accounts delegating to 0x9ed18ba902951c16c2299ac234921380743a0a67; XATU's code changes show 11,897 accounts on it at the block.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 52 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 310 -> 11,897, every account on the delegate at block 26,590,000 (#3670).
