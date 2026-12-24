---
id: providerbatchcallandsponsor-fca0cec6-7702-own-key-only
format: 2
title: ProviderBatchCallAndSponsor account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xfca0cec676280c7758683d44338bc58cd95e6724'
  name: ProviderBatchCallAndSponsor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988#code
  proxy_of: null
  copies: 322
  family: '0x4f1f84b3d68168b8f943f61bd39114001f7107674ab7921892b8c072e1f118e3'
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
  code: '0xfca0cec676280c7758683d44338bc58cd95e6724'
  is: delegation
  target: '0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988'
  says: the account's code is an EIP-7702 delegation to 0x25054a2b
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xfca0cec676280c7758683d44338bc58cd95e6724'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfca0cec676280c7758683d44338bc58cd95e6724'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988'
  file: ProviderBatchCallAndSponsor.sol
  has: contract ProviderBatchCallAndSponsor {
  says: the verified logic is ProviderBatchCallAndSponsor
  for:
  - name
  - what
  line: 19
- id: rec
  source: '0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988'
  file: ProviderBatchCallAndSponsor.sol
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
  line: 56
- id: own
  source: '0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988'
  file: ProviderBatchCallAndSponsor.sol
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 57
- id: self
  source: '0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988'
  file: ProviderBatchCallAndSponsor.sol
  has: revert("Not implemented"); // we don't expect this to be called directly
  says: the unsigned batch always reverts
  for:
  - evidence-2
  - what
  line: 68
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
  nonce: '0xfca0cec676280c7758683d44338bc58cd95e6724'
  at: 25942000
  is: 0
  says: the account's nonce was 0, 90 days before the block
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
  note: "tools/verify_card.py, another model, from --prepare: signed execute requires ECDSA.recover == address(this) (ProviderBatchCallAndSponsor.sol:57); unsigned execute always reverts (line 68); delegation and balances ok"
  claims: "3fef2a4d177bc725c374b1ef8243f7d00b51387e0825d99713aeee0511bc5973"
related: []
---

## What happens

This account runs ProviderBatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988#code) always reverts; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0xfca0cec676280c7758683d44338bc58cd95e6724) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to ProviderBatchCallAndSponsor 0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988 (verified). execute(calls, signature) hashes the calls with the account's nonce and requires ECDSA.recover of the result to equal address(this) (lines 56-57). execute(calls) (line 68) always reverts. No stored key, owner or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 13 new accounts delegating to 0x25054a2b9d4544ed292dc1a74e8bf1f6f449d988; type-4 authorizations since 2026-10-20 show 74 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: the logic keeps only a nonce and compares the recovered address with address(this) only.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile.
- Ruled out: other entry points. The selectors are execute(calls, signature) (own-key signature), execute(calls) (always reverts), nonce (view), fallback and receive (accept funds, no auth); none bypasses the own-key check.
- In use: the nonce moved from 0 to 1 between 90 days before the block and the block (checks nonce90, nonce).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: confirmed on a second reading (#722): the only batch path needs the own key and the unsigned path always reverts; the account's nonce moved in the last 90 days.
- 2026-12-09: judged from the verified source (task #557, row 64 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 13 -> 322, every account on the delegate at block 26,438,999 (#3670); 1 left out, in another delegate's list.
