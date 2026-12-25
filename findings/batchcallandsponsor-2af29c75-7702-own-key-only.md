---
id: batchcallandsponsor-2af29c75-7702-own-key-only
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
  address: '0x2af29c75b24c04fef5f0b79164f44e30fe77ca08'
  name: BatchCallAndSponsor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa04977ab36ed4083fec5f41208c3b4275c9c7a1c#code
  proxy_of: null
  copies: 7
  family: '0x9ce667c5b0871f65e00286c04574abe9e3707b924c12b4593683a10d9b566ffd'
  upgradeable: null
  admin: null
value:
  usd: 805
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
  code: '0x2af29c75b24c04fef5f0b79164f44e30fe77ca08'
  is: delegation
  target: '0xa04977ab36ed4083fec5f41208c3b4275c9c7a1c'
  says: the account's code is an EIP-7702 delegation to 0xa04977ab
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x2af29c75b24c04fef5f0b79164f44e30fe77ca08'
  is: 2
  says: the account's nonce is 2
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2af29c75b24c04fef5f0b79164f44e30fe77ca08'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2af29c75b24c04fef5f0b79164f44e30fe77ca08'
  is: '805000000'
  says: the account holds 805 USDT
  for:
  - evidence-2
- id: name
  source: '0xa04977ab36ed4083fec5f41208c3b4275c9c7a1c'
  file: BatchCallAndSponsor.sol
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
  line: 26
- id: rec
  source: '0xa04977ab36ed4083fec5f41208c3b4275c9c7a1c'
  file: BatchCallAndSponsor.sol
  has: (address recovered, ECDSA.RecoverError err) = ECDSA.tryRecover(digest, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
  line: 80
- id: own
  source: '0xa04977ab36ed4083fec5f41208c3b4275c9c7a1c'
  file: BatchCallAndSponsor.sol
  has: if (err != ECDSA.RecoverError.NoError || recovered != address(this)) revert InvalidSignature();
  says: the recovered signer must be the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 81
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
  note: "tools/verify_card.py, another model, from --prepare: the only entry point, execute with deadline, requires tryRecover == address(this) (BatchCallAndSponsor.sol:80-81); no other mover; delegation and 805 USDT confirmed"
  claims: "c461988c01045c977ccd13ba1bba28cba94eb4ce04b4d6e195ae0a22bf11be98"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xa04977ab36ed4083fec5f41208c3b4275c9c7a1c#code) runs a signed batch only when ECDSA recovers the account's own address; no unsigned path, owner or stored key stands beside it.
- The [account](https://etherscan.io/address/0x2af29c75b24c04fef5f0b79164f44e30fe77ca08) delegates to this logic, has nonce 2 and holds 0 ETH and 805 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xa04977ab36ed4083fec5f41208c3b4275c9c7a1c (verified). execute(calls, signature) hashes the calls with the account's nonce and requires ECDSA.recover of the result to equal address(this) (lines 80-81). No stored key, owner or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 7 new accounts delegating to 0xa04977ab36ed4083fec5f41208c3b4275c9c7a1c; type-4 authorizations since 2026-10-20 show 7 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: the logic keeps only a nonce and compares the recovered address with address(this) only.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile.
- Ruled out (#722): another key, owner or fallback: the logic stores only a nonce and has only receive beside execute.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 89 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): its one execute path needs a recovery equal to address(this); the account holds USDT.
- 2026-12-24: copies stay 7, every account on the delegate at block 26,590,000 (#3670).
