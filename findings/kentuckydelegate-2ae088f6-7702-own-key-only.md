---
id: kentuckydelegate-2ae088f6-7702-own-key-only
format: 2
title: KentuckyDelegate account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x2ae088f6c6612bd3721ee9d9266c92e38f95d4c3'
  name: KentuckyDelegate
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa34995732725b87aa889a31af23dac5029ec019a#code
  proxy_of: null
  copies: 36
  family: '0xaa82ac61891de0485d90843d9c734538eab1ce9f9ac641720e023d17854b425e'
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
  code: '0x2ae088f6c6612bd3721ee9d9266c92e38f95d4c3'
  is: delegation
  target: '0xa34995732725b87aa889a31af23dac5029ec019a'
  says: the account's code is an EIP-7702 delegation to 0xa3499573
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x2ae088f6c6612bd3721ee9d9266c92e38f95d4c3'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2ae088f6c6612bd3721ee9d9266c92e38f95d4c3'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0xa34995732725b87aa889a31af23dac5029ec019a'
  file: KentuckyDelegate.sol
  has: contract KentuckyDelegate is IKentuckyDelegate {
  says: the verified logic is KentuckyDelegate
  for:
  - name
  - what
  line: 19
- id: own
  source: '0xa34995732725b87aa889a31af23dac5029ec019a'
  file: KentuckyDelegate.sol
  has: if (signer != address(this)) revert InvalidOwnerSignature();
  says: a signed intent runs only when its signature recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  lines:
  - 298
  - 299
- id: self
  source: '0xa34995732725b87aa889a31af23dac5029ec019a'
  file: KentuckyDelegate.sol
  has: if (msg.sender != address(this)) revert OnlySelf();
  says: execute, executeBatch and the transfer functions answer only the account itself
  for:
  - evidence-2
  - what
  line: 146
- id: exec
  source: '0xa34995732725b87aa889a31af23dac5029ec019a'
  file: KentuckyDelegate.sol
  has: ) external payable onlySelf returns (bytes memory result) {
  says: execute is onlySelf
  for:
  - evidence-2
  - what
  line: 159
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
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the delegate's writing entry points all need the account's own signature or call, as the stranger and self probes show."
  claims: "a48680d998e0c9f441e00bd4111f743b8fd191a028d615746f7ffeeff0a2be55"
related: []
---

## What happens

This account runs KentuckyDelegate through an EIP-7702 delegation, which keeps working. Its signed intents run only on a signature by the account's own key, and its execute functions only when it calls itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0xa34995732725b87aa889a31af23dac5029ec019a#code) runs a signed intent only when its signature recovers the account itself.
- Its [execute and transfer functions](https://etherscan.io/address/0xa34995732725b87aa889a31af23dac5029ec019a#code) answer only the account itself.
- The [account](https://etherscan.io/address/0x2ae088f6c6612bd3721ee9d9266c92e38f95d4c3) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to KentuckyDelegate 0xa34995732725b87aa889a31af23dac5029ec019a (verified). smartExecute and smartExecuteBatch run an intent only when the owner signature over it recovers to address(this) (lines 298-299). execute, executeBatch, transferC2F, transferWithFee and recordFee are onlySelf (line 146): the account's own transaction. No stored owner or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0xa34995732725b87aa889a31af23dac5029ec019a; type-4 authorizations since 2026-10-20 show 2 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 16 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): read in full against the verified source.
- 2026-12-24: copies 1 -> 36, every account on the delegate at block 26,438,999 (#3670).
