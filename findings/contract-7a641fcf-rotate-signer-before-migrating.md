---
id: contract-7a641fcf-rotate-signer-before-migrating
format: 2
title: Lucky draw stops granting tickets if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can replace the key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  code: bytecode
  code_url: https://etherscan.io/address/0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a#code
  copies: 2
  family: 36a3877bf7c38116f65faf47c77c9ace
  upgradeable: 'no'
  admin: '0x47b880e48c4de12423891777b87d66aa5a236995'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: gen-sel
  selector: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  fn: generateLuckyDrawTickets(address,uint256,uint256,bytes)
  says: the code has the signed ticket function
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  has: 5b8060025416911614
  says: the recovered address is masked and compared for equality with the signer stored in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  fn: signer()(address)
  is: '0xaf8e103ead67c0afcfa85dfa5d8b4f29016fda05'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0xaf8e103ead67c0afcfa85dfa5d8b4f29016fda05'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: badsig
  call: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  data: '0xc1fa3598000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041e5ddc160e4c8f92de507c7db9b982d4f9b7197bfa421864aeadc586bc96b09ae0ba0c5b131650ae4994cff1839341d00f3735ef5abc62ac8fe2cf50f65208e2a1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a well-formed signature from another key is refused with Invalid signature
  for:
  - evidence-1
  - what
- id: tickets
  call: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  fn: getTickets(address)(uint256)
  args:
  - '0x026a91e2c5849793488800d374c59322ad90cbbe'
  is: 10
  says: a user holds 10 tickets at the block
  for:
  - what
- id: setsig-owner
  call: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x47b880e48c4de12423891777b87d66aa5a236995'
  is: 0x
  says: setSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsig-other
  call: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner is owner-only
  for:
  - action
  - evidence-2
- id: owner
  call: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  fn: owner()(address)
  is: '0x47b880e48c4de12423891777b87d66aa5a236995'
  says: the owner who can replace the signer
  for:
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x47b880e48c4de12423891777b87d66aa5a236995'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x47b880e48c4de12423891777b87d66aa5a236995'
  is: 6
  says: the owner has sent transactions
  for:
  - notes
- id: allgas
  bytecode: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  has: 60015afa
  says: the call to the ecrecover precompile forwards all remaining gas
  for:
  - notes
- id: no1271
  selector: '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a'
  is: 0
  says: the contract holds no ETH
  for:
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
- who: r-7a641fcf, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the lucky-draw contract grants
    tickets only on an ECDSA signature from the signer in slot 2 (no code); the live owner replaces it with setSigner.
    whose and recent use open. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: tickets need an ECDSA signature equal to the signer in slot 2, a wrong signature reverts, and setSigner works only for the live owner. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "d64349aa0a7af1abe62bf9772dedd3aa56b7ec21ab68512e96514fbe5fe06213"
related: []
---

## What happens

This lucky-draw contract gives a user tickets when the request carries an ECDSA signature from one stored signer key. If that key's account moves to real code, ticket requests fail until the owner sets a new key; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- [generateLuckyDrawTickets](https://etherscan.io/address/0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a#code) compares the recovered address with the stored signer and reverts with "Invalid signature" otherwise.
- [setSigner](https://etherscan.io/address/0x7a641fcf7c97c7b23e06a64a06d41e0c9a1f125a#code) lets the owner, an account without code, replace the signer key.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler. generateLuckyDrawTickets(address,uint256,uint256,bytes) refuses a query id already used, hashes the request with the Ethereum signed-message prefix, recovers the signer through the ecrecover precompile (all gas forwarded) and compares it with storage slot 2 (signer(), 0xaf8e...da05) in the internal check at 0x2069; on a mismatch it reverts with 'Invalid signature', otherwise it adds the tickets to the user and marks the query id used. The same check is exposed as the view isValidSignature(address,uint256,uint256,bytes). Users then spend tickets with enterTickets. setSigner(address) is owner-only (Ownable) and writes slot 2. The owner 0x47b8...6995 has no code and has sent 6 transactions; the signer has no code and has sent none, so it is presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent; isValidSignature here is the contract's own view of the same ECDSA check.
- Ruled out: a closed path: the owner is a live account and can set a new signer and create new draws.
- Ruled out: another way to get tickets: no other function in the selector table grants tickets (read from the decompiler, a lead).
- Ruled out: copies: the study counts one more address running this code; the dossier does not name it, and it is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
