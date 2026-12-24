---
id: batchcallandsponsor-f76c1018-7702-own-key-only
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
  address: '0xf76c1018309fbcb2df54aeec46a2f73841d7a2e3'
  name: BatchCallAndSponsor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7#code
  proxy_of: null
  copies: 1178
  family: '0x2ac7266739da8b55ecaad65db8d7f2f22f10ade34a21cb47b888689e857987e0'
  upgradeable: null
  admin: null
value:
  usd: 3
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
  code: '0xf76c1018309fbcb2df54aeec46a2f73841d7a2e3'
  is: delegation
  target: '0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7'
  says: the account's code is an EIP-7702 delegation to 0xe2aad4ae
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xf76c1018309fbcb2df54aeec46a2f73841d7a2e3'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf76c1018309fbcb2df54aeec46a2f73841d7a2e3'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf76c1018309fbcb2df54aeec46a2f73841d7a2e3'
  is: '3023600'
  says: the account holds 3.02 USDC
  for:
  - evidence-3
- id: name
  source: '0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7'
  file: BatchCallAndSponsor.sol
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
  line: 22
- id: rec
  source: '0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7'
  file: BatchCallAndSponsor.sol
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
  line: 66
- id: own
  source: '0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7'
  file: BatchCallAndSponsor.sol
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 67
- id: self
  source: '0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7'
  file: BatchCallAndSponsor.sol
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - evidence-2
  - what
  line: 79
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
  note: "tools/verify_card.py, another model, from --prepare: signed execute requires recovery == address(this) (BatchCallAndSponsor.sol:66-67), unsigned execute only self-call (line 79); delegation and 3.02 USDC confirmed"
  claims: "fa27be68f0d405bb1a8575cf06317f46639bf68ca14834cc6100a15aea1b35f5"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7#code) runs only when the account calls itself; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0xf76c1018309fbcb2df54aeec46a2f73841d7a2e3) delegates to this logic, has nonce 1 and holds 0 ETH and 3.02 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7 (verified). execute(calls, signature) hashes the calls with the account's nonce and requires ECDSA.recover of the result to equal address(this) (lines 66-67). execute(calls) (line 79) requires msg.sender == address(this): the account's own transaction. No stored key, owner or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 181 new accounts delegating to 0xe2aad4ae4eda149d9eb8bc885529ef2ee04f62d7; type-4 authorizations since 2026-10-20 show 459 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: the logic keeps only a nonce and compares the recovered address with address(this) only.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile.
- Ruled out (#722): another key or owner: the logic stores only a nonce and has no fallback.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 42 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): both execute paths need a recovery equal to address(this) or the account itself; the account holds USDC.
- 2026-12-24: copies 181 -> 1,178, every account on the delegate at block 26,438,999 (#3670).
