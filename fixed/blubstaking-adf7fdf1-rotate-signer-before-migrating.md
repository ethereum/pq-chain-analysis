---
id: blubstaking-adf7fdf1-rotate-signer-before-migrating
format: 2
title: 'BlubStaking: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08'
  name: BlubStaking
  code: verified
  code_url: https://etherscan.io/address/0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08#code
  copies: 1
  admin: '0xa971c91043c0a3080ec8622ebda41d721656dc5e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setParams before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08'
  file: BlubStakingV3.sol
  line: 51
  has: address recoveredAddress = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hashedMessage)).reco
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08'
  file: BlubStakingV3.sol
  line: 52
  has: require(recoveredAddress == deployer, "Unauthorized signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08'
  file: BlubStakingV3.sol
  line: 40
  has: function setParams
  says: setParams changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08'
  fn: deployer()(address)
  is: '0xf169dd483939c41fa33fdd32b0398bd1126f7529'
  says: The signer it keeps in storage is 0xf169dd483939c41fa33fdd32b0398bd1126f7529 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf169dd483939c41fa33fdd32b0398bd1126f7529'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (BlubStakingV3.sol:51-52) accepts only an ECDSA signature from the stored deployer, 0xf169\u2026 with no code. The owner, a live EOA, can replace it through setParams (line 40). No ERC-1271 path exists."
  claims: "ebe226558db9cc7738d44005e3ef6a0a3e6920bcb574168776415edfd4640875"
related: []
---

## What happens

BlubStaking accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setParams changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setParams](https://etherscan.io/address/0xadf7fdf1d127f4145a7ab091899750dcfb9c7d08#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf169…7529](https://etherscan.io/address/0xf169dd483939c41fa33fdd32b0398bd1126f7529), an account without code.

## Reviewer notes

### Mechanism

claim (BlubStakingV3.sol, line 48) recovers a signer on line 51 and tests it on line 52 against the signer it keeps in storage (deployer() returns 0xf169dd483939c41fa33fdd32b0398bd1126f7529). Neither isValidSignature selector is in the code, so that account is never asked. setParams (BlubStakingV3.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
