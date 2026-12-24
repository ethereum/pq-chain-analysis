---
id: atlas-ff8e203d-7702-own-key-only
format: 2
title: Atlas account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xff8e203d89f12de52d156336ca640434013e1a06'
  name: Atlas
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3d965cfdda791589ccab955498d509f2f7e30b79#code
  proxy_of: null
  copies: 222
  family: '0xbc2fabfd04378da39d86f931899bd9d222bf7f0129f7c5e571c82039813f2429'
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
  code: '0xff8e203d89f12de52d156336ca640434013e1a06'
  is: delegation
  target: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  says: the account's code is an EIP-7702 delegation to 0x3d965cfd
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xff8e203d89f12de52d156336ca640434013e1a06'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xff8e203d89f12de52d156336ca640434013e1a06'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: Atlas.sol
  has: contract Atlas is Receiver, IAtlas {
  says: the verified logic is Atlas
  for:
  - name
  - what
  line: 47
- id: own
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: Atlas.sol
  has: require(recoveredAddress == address(this), InvalidSigner());
  says: a signed call must recover to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 100
- id: ownb
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: Atlas.sol
  has: require(recoveredAddress == address(this), InvalidSigner());
  says: signed batches use the same check
  for:
  - evidence-1
  - what
  line: 135
- id: self
  source: '0x3d965cfdda791589ccab955498d509f2f7e30b79'
  file: Atlas.sol
  has: require(msg.sender == address(this), Unauthorized());
  says: the unsigned call runs only when the account calls itself
  for:
  - evidence-2
  - what
  line: 145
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
  nonce: '0xff8e203d89f12de52d156336ca640434013e1a06'
  is: 0
  at: 25942000
  says: the account's nonce was 0 at the start of the 90 days to the block
  for:
  - notes
- id: nonce90b
  nonce: '0xff8e203d89f12de52d156336ca640434013e1a06'
  is: 1
  says: its nonce is 1 at the block, so it sent in the 90 days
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
  note: "tools/verify_card.py, another model, from --prepare: signed calls recover to address(this) (src/Atlas.sol:100,135); unsigned need msg.sender == address(this) (:145)"
  claims: "f37a157f90fe8ecbabbe4b55d515169d2693b809f140e5d210dcec31985acf3d"
related: []
---

## What happens

This account runs Atlas through an EIP-7702 delegation, which keeps working. A call runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x3d965cfdda791589ccab955498d509f2f7e30b79#code) runs signed calls only when ECDSA recovers the account's own address.
- Its [unsigned calls](https://etherscan.io/address/0x3d965cfdda791589ccab955498d509f2f7e30b79#code) run only when the account calls itself; no owner or stored key exists.
- The [account](https://etherscan.io/address/0xff8e203d89f12de52d156336ca640434013e1a06) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Atlas 0x3d965cfdda791589ccab955498d509f2f7e30b79 (verified). executeCall and executeCalls with a signature require ECDSA.recover to equal address(this) (lines 100, 135); without one they require msg.sender == address(this) (lines 145, 151); isValidSignature compares with address(this) (line 158). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 16 new accounts delegating to 0x3d965cfdda791589ccab955498d509f2f7e30b79; type-4 authorizations since 2026-10-20 show 26 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out (#722): an idle address: its nonce went from 0 at block 25,942,000 to 1 at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 72 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): signed calls recover address(this), unsigned calls need the account itself; nonce 0 to 1 in the 90 days.
- 2026-12-24: copies 16 -> 222, every account on the delegate at block 26,590,000 (#3670).
