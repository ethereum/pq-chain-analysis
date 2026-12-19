---
id: holynephalem-2a131ecd-rotate-signer-before-migrating
format: 2
title: 'HolyNephalem: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'privateMint is paused; the owner can unpause it with setPrivatePaused before a signer takes code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a131ecd363cc21f80da02ac048943229f0e95c4'
  name: HolyNephalem
  code: verified
  code_url: https://etherscan.io/address/0x2a131ecd363cc21f80da02ac048943229f0e95c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9910b1ade2eaf56aa318495ea0c6551765b2bd13'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the signer with setAuthority before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2a131ecd363cc21f80da02ac048943229f0e95c4'
  file: contracts/HolyNephalem.sol
  line: 111
  has: return _authority == ECDSA.recover(messageHash, signature);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2a131ecd363cc21f80da02ac048943229f0e95c4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2a131ecd363cc21f80da02ac048943229f0e95c4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2a131ecd363cc21f80da02ac048943229f0e95c4'
  file: contracts/HolyNephalem.sol
  line: 199
  has: function setAuthority
  says: setAuthority changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-condition
  source: '0x2a131ecd363cc21f80da02ac048943229f0e95c4'
  file: 'contracts/HolyNephalem.sol'
  line: 78
  has: 'require(_privatePaused == false, "Cannot mint while paused");'
  says: 'privateMint, the signed entry, requires the private pause off'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pause-closed
  call: '0x2a131ecd363cc21f80da02ac048943229f0e95c4'
  fn: 'config()(uint256,uint128,uint128,uint256,bool,bool)'
  is:
  - 50000000000000000
  - 2
  - 2000
  - 2000
  - False
  - True
  says: 'The private pause is on at the block (the last value)'
  for:
  - what
  - evidence-3
  - notes
- id: pause-setter
  source: '0x2a131ecd363cc21f80da02ac048943229f0e95c4'
  file: 'contracts/HolyNephalem.sol'
  lines:
  - 194
  - 195
  has: 'function setPrivatePaused(bool pause) external onlyOwner {'
  says: 'The owner can turn the private pause off'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x2a131ecd363cc21f80da02ac048943229f0e95c4'
  fn: 'owner()(address)'
  is: '0x9910b1ade2eaf56aa318495ea0c6551765b2bd13'
  says: 'Its owner is 0x9910b1ad…65b2bd13 at the block'
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
  - what
- id: owner-code
  code: '0x9910b1ade2eaf56aa318495ea0c6551765b2bd13'
  is: 'empty'
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: privateMint paused; owner has no code and nonce 44 on node, can setPrivatePaused and setAuthority"
  claims: "163834164f532e908d857407f082e98182a32a35df7a654839f9790d860a6000"
related: []
---

## What happens

HolyNephalem checks an ECDSA signature in isValidAccessMessage and accepts only the signer it keeps in storage. privateMint, the only function that checks it, is paused. The owner can unpause it and replace the signer first; an EIP-7702 delegation would still recover.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x2a131ecd363cc21f80da02ac048943229f0e95c4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPrivatePaused and setAuthority](https://etherscan.io/address/0x2a131ecd363cc21f80da02ac048943229f0e95c4#code) unpause privateMint and replace the signer; only the owner can call them.
- privateMint is paused; the owner is [0x9910…bd13](https://etherscan.io/address/0x9910b1ade2eaf56aa318495ea0c6551765b2bd13), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (contracts/HolyNephalem.sol, line 108) recovers a signer on line 111 and tests it on line 111 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAuthority (contracts/HolyNephalem.sol, line 199) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: config() returns privatePaused = true and privateMint (line 78) needs it false. The owner, an account without code, can reopen it with setPrivatePaused (line 194); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states privateMint is paused and the owner can unpause it and how it reopens; migration notice and rating stand.
