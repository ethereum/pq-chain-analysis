---
id: batchcallandsponsor-015a7fac-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x015a7fac5406933c5d66451de52b741a2b041e84'
  name: BatchCallAndSponsor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xad9cca330a131cd3bf3886db21d734ec60ab3076#code
  proxy_of: null
  copies: 10123
  family: '0xc08e5ab7caaea8939a82af0e655ca1098d111efbf89bd84d0a71b4a18afd77a4'
  upgradeable: null
  admin: null
value:
  usd: 26180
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
  code: '0x015a7fac5406933c5d66451de52b741a2b041e84'
  is: delegation
  target: '0xad9cca330a131cd3bf3886db21d734ec60ab3076'
  says: the account's code is an EIP-7702 delegation to 0xad9cca33
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x015a7fac5406933c5d66451de52b741a2b041e84'
  is: 135
  says: the account's nonce is 135
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x015a7fac5406933c5d66451de52b741a2b041e84'
  is: '899451751296040'
  says: the account holds 0.0009 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x015a7fac5406933c5d66451de52b741a2b041e84'
  is: '26182020000'
  says: the account holds 26,182 USDC
  for:
  - evidence-3
- id: name
  source: '0xad9cca330a131cd3bf3886db21d734ec60ab3076'
  file: BatchCallAndSponsor.sol
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
  line: 23
- id: rec
  source: '0xad9cca330a131cd3bf3886db21d734ec60ab3076'
  file: BatchCallAndSponsor.sol
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
  line: 63
- id: own
  source: '0xad9cca330a131cd3bf3886db21d734ec60ab3076'
  file: BatchCallAndSponsor.sol
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 64
- id: self
  source: '0xad9cca330a131cd3bf3886db21d734ec60ab3076'
  file: BatchCallAndSponsor.sol
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - evidence-2
  - what
  line: 76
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
  note: "tools/verify_card.py, another model, from --prepare: signed execute requires recovery == address(this) (BatchCallAndSponsor.sol:63-64), unsigned execute only self-call (line 76); no other function; delegation and 26,182 USDC confirmed"
  claims: "27be70d56b85064a552533168f80398fc398a9c7d26e134bf6549b3d9f399819"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (340 to 10,123) and family (now keyed by the delegate) changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "f90976cd4ceec0bba8022ecc01a677237e94c275af93b1a6e32c74788d93a8e7"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xad9cca330a131cd3bf3886db21d734ec60ab3076#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xad9cca330a131cd3bf3886db21d734ec60ab3076#code) runs only when the account calls itself; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0x015a7fac5406933c5d66451de52b741a2b041e84) delegates to this logic, has nonce 135 and holds 0.0009 ETH and 26,182 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xad9cca330a131cd3bf3886db21d734ec60ab3076 (verified). execute(calls, signature) hashes the calls with the account's nonce and requires ECDSA.recover of the result to equal address(this) (lines 63-64). execute(calls) (line 76) requires msg.sender == address(this): the account's own transaction. No stored key, owner or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 340 new accounts delegating to 0xad9cca330a131cd3bf3886db21d734ec60ab3076; XATU's code changes show 10,123 accounts on it at the block.
- Ruled out: another key, owner or module: the logic keeps only a nonce and compares the recovered address with address(this) only.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile.
- Ruled out (#722): another key or owner: the logic stores only a nonce and has no fallback.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 83 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): both execute paths need a recovery equal to address(this) or the account itself; the account holds ETH and USDC.
- 2026-12-24: copies 340 -> 10,123, every account on the delegate at block 26,590,000 (#3670).
