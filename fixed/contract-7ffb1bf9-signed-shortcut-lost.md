---
id: contract-7ffb1bf9-signed-shortcut-lost
format: 2
title: Account's signed execute stops if its authority key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authority moves to real code; it can still call executeCall directly.
category: migration-notice
pattern: PQ-19
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xc5d518b46ee2cf5ebdd328777b0e4987b55ffaa9#code
  proxy_of: null
  copies: 1
  family: null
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
action: The authority 0x000e...0000 can keep calling executeCall directly; use that instead of signed calls if it takes code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930'
  is: delegation
  target: '0xc5d518b46ee2cf5ebdd328777b0e4987b55ffaa9'
  says: the account's code is an EIP-7702 delegation to 0xc5d518b4
  for:
  - what
  - evidence-3
- id: nonce
  nonce: '0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930'
  is: 5028
  says: the account's nonce is 5,028
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: authority
  call: '0xc5d518b46ee2cf5ebdd328777b0e4987b55ffaa9'
  fn: AUTHORITY()(address)
  is: '0x000e2aa47ad74a972c2b90d3f3071f8c733b0000'
  says: the authority is a constant
  for:
  - what
  - evidence-1
- id: cmp
  bytecode: '0xc5d518b46ee2cf5ebdd328777b0e4987b55ffaa9'
  has: 720e2aa47ad74a972c2b90d3f3071f8c733b000073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461079d57
  says: the recovered signer is compared with AUTHORITY
  for:
  - what
  - evidence-1
  - justification
- id: ec
  bytecode: '0xc5d518b46ee2cf5ebdd328777b0e4987b55ffaa9'
  has: 6020604051602081039080840390855afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: bad-sig
  call: '0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930'
  data: '0x9bca3d9eabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000001babababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab'
  says: a signature from any other key is refused
  for:
  - evidence-1
  reverts_with: Invalid signature
- id: direct-au
  call: '0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930'
  data: '0xbca8c7b5000000000000000000000000000e2aa47ad74a972c2b90d3f3071f8c733b000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: executeCall runs when the authority calls
  for:
  - what
  - evidence-2
  - justification
  - action
  from: '0x000e2aa47ad74a972c2b90d3f3071f8c733b0000'
  is: 0x
- id: direct-other
  call: '0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930'
  data: '0xbca8c7b5000000000000000000000000000e2aa47ad74a972c2b90d3f3071f8c733b000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: and refuses another caller
  for:
  - evidence-2
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid authority
- id: direct-self
  call: '0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930'
  data: '0xbca8c7b5000000000000000000000000000e2aa47ad74a972c2b90d3f3071f8c733b000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: and the account itself
  for:
  - evidence-2
  - notes
  from: '0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930'
  reverts_with: Invalid authority
- id: au-code
  code: '0x000e2aa47ad74a972c2b90d3f3071f8c733b0000'
  is: empty
  says: the authority has no code
  for:
  - what
- id: au-nonce
  nonce: '0x000e2aa47ad74a972c2b90d3f3071f8c733b0000'
  is: 55
  says: the authority has sent 55 transactions
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed route requires ecrecover against constant AUTHORITY; direct executeCall for the authority verified live, others refused. Claims match checks."
  claims: "4bcf02827e69ffb09c46d529bef15e6ceb7157f1fa6fe4ac722c00f7f047983e"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation. A fixed authority key controls it: by a signature (executeWithSignature) or by calling it directly. If the authority's account takes real code, the signed route stops; the direct one keeps working.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xc5d518b46ee2cf5ebdd328777b0e4987b55ffaa9#code) recovers a signature in executeWithSignature and compares it with the constant AUTHORITY.
- executeCall runs for the [authority](https://etherscan.io/address/0x000e2aa47ad74a972c2b90d3f3071f8c733b0000) and refuses anyone else, the account included.
- The [account](https://etherscan.io/address/0x7ffb1bf9c481e23f76893ad5c55ed8e13ab6e930) delegates to this code, has nonce 5,028 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xc5d518b46ee2cf5ebdd328777b0e4987b55ffaa9 (unverified). executeWithSignature(hash, v, r, s) recovers the signer (precompile at 0x701) and requires it to be the constant AUTHORITY 0x000e2aa47ad74a972c2b90d3f3071f8c733b0000 (0x71d), else "Invalid signature". executeCall and executeBatch require CALLER == AUTHORITY ("Invalid authority"). So the authority keeps a direct route if its signature stops counting.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new account delegating to it; this is the one.
- Ruled out: an own-key reading (PQ-20): the account's own call is refused; only the authority counts.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and on-chain calls (task #557, row 94 of the post-snapshot proxy rows of #524).
