---
id: simplecustodysponsorv2-8ca0cb77-7702-own-key-only
format: 2
title: SimpleCustodySponsorV2 account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x8ca0cb7730dff3a345f2d6fa285cb77a685ec1a9'
  name: SimpleCustodySponsorV2
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe73d866b2acc6f93476a722ad2d26c89104d360b#code
  proxy_of: null
  copies: 354
  family: '0x83b1dda1da5e683041745f53f8198918297b2a9dd1defe53759c0779be679646'
  upgradeable: null
  admin: null
value:
  usd: 992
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
  code: '0x8ca0cb7730dff3a345f2d6fa285cb77a685ec1a9'
  is: delegation
  target: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  says: the account's code is an EIP-7702 delegation to 0xe73d866b
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x8ca0cb7730dff3a345f2d6fa285cb77a685ec1a9'
  is: 3
  says: the account's nonce is 3
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8ca0cb7730dff3a345f2d6fa285cb77a685ec1a9'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8ca0cb7730dff3a345f2d6fa285cb77a685ec1a9'
  is: '992393212'
  says: the account holds 992 USDT
  for:
  - evidence-3
- id: name
  source: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  file: SimpleCustodySponsorV2.sol
  has: contract SimpleCustodySponsorV2 is ISimpleCustodySponsorV2 {
  says: the verified logic is SimpleCustodySponsorV2
  for:
  - name
  - what
  line: 12
- id: own
  source: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  file: SimpleCustodySponsorV2.sol
  has: require(recovered == address(this), "Invalid signature");
  says: a batch needs a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 99
- id: erc1271
  source: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  file: SimpleCustodySponsorV2.sol
  has: if (MessageHashUtils.toEthSignedMessageHash(hash).recover(signature) == address(this)) {
  says: its ERC-1271 answer uses the same own-key check
  for:
  - evidence-2
  - what
  line: 106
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
- id: gas
  source: '0xe73d866b2acc6f93476a722ad2d26c89104d360b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  line: 148
  says: OpenZeppelin ECDSA calls ecrecover with no fixed gas budget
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
  note: "tools/verify_card.py, another model, from --prepare: execute requires _verifySignature recovering address(this) (SimpleCustodySponsorV2.sol:99), ERC-1271 likewise (106); no other value path; 992 USDT on node"
  claims: "fcca6f464ea0e100744ac97b45040534b8eabe240c3f8f4776d7844d50682104"
related: []
---

## What happens

This account runs SimpleCustodySponsorV2 through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe73d866b2acc6f93476a722ad2d26c89104d360b#code) runs a batch only when ECDSA recovers the account's own address.
- Its [ERC-1271 answer](https://etherscan.io/address/0xe73d866b2acc6f93476a722ad2d26c89104d360b#code) accepts only the account's own key; no owner or unsigned path exists.
- The [account](https://etherscan.io/address/0x8ca0cb7730dff3a345f2d6fa285cb77a685ec1a9) delegates to this logic, has nonce 3 and holds 0 ETH and 992 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to SimpleCustodySponsorV2 0xe73d866b2acc6f93476a722ad2d26c89104d360b (verified). execute (lines 40-64) runs a batch only after _verifySignature, which requires the recovered signer to equal address(this) (line 99); isValidSignature compares with address(this) too (line 106). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 93 new accounts delegating to 0xe73d866b2acc6f93476a722ad2d26c89104d360b; type-4 authorizations since 2026-10-20 show 234 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only; execute has no unsigned path.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover forwards all gas to the precompile.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 71 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every path that moves value needs a signature recovering the account itself.
- 2026-12-24: copies 93 -> 354, every account on the delegate at block 26,590,000 (#3670).
