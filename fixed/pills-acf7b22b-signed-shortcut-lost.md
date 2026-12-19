---
id: pills-acf7b22b-signed-shortcut-lost
format: 2
title: Pills holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  name: Pills
  code: verified
  code_url: https://etherscan.io/address/0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8220fa0cc00fc1effdf357a437ca159269e133e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - justification
  - what
- id: permit-body
  source: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  file: src/pills/ERC4D.sol
  line: 1191
  has: function permit(
  says: permit is defined in the token's source
  for:
  - evidence-1
  - justification
  - what
- id: permit-recover
  source: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  file: src/pills/ERC4D.sol
  line: 1213
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  file: src/pills/ERC4D.sol
  line: 1237
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: the recovered address must be nonzero and equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  file: src/pills/ERC4D.sol
  line: 1029
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  fn: erc20Approve(address,uint256)(bool)
  args:
  - '0xa8220fa0cc00fc1effdf357a437ca159269e133e'
  - 1
  from: '0xa8220fa0cc00fc1effdf357a437ca159269e133e'
  is: true
  says: a direct erc20Approve call by a holder succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xa8220fa0cc00fc1effdf357a437ca159269e133e'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x815e1d64'
  says: a permit call at the block with a fresh deadline reaches the signer check and reverts InvalidSigner
  for:
  - action
  - justification
  - what
- id: symbol
  call: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  fn: symbol()(string)
  is: PILLS
  says: the token's symbol is PILLS
  for:
  - what
- id: supply
  call: '0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000
  says: the token has a supply at this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-acf7b22b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pills (ERC4D token, verified source): permit recovers the signer with ecrecover and reverts InvalidSigner
    unless it is nonzero and equals the holder, while erc20Approve (and approve for ERC-20 amounts) sets the caller''s
    own allowance directly; under EIP-8151 permit stops for holders whose accounts take real code (an EIP-7702 delegation
    keeps working). Migration notice, PQ-19, INFORMATIONAL: nothing is locked. Neither ERC-1271 selector is in the
    code; a fresh-deadline permit reaches the signer check and reverts InvalidSigner, and a direct approve succeeds
    at the block. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pills' permit recovers the holder with ecrecover and reverts unless it equals the owner, with direct approve and erc20Approve beside it; no ERC-1271 selector is in the code."
  claims: "383ca844a293bf1c836d00dd588a7653510c055ecd5858490dbf42a6b1d8187f"
related: []
---

## What happens

The Pills token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xacf7b22b515d4716e1d1ae0487bbf6ac6c252557#code) and erc20Approve set the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (src/pills/ERC4D.sol, lines 1191-1245) builds the EIP-2612 digest, calls ecrecover on line 1213 and reverts InvalidSigner unless the recovered address is nonzero and equals owner_ (line 1237); only then does it set allowance[recoveredAddress][spender_] (line 1241). erc20Approve (lines 1019-1034) sets allowance[msg.sender][spender_] with no signature, and approve (line 981) routes ERC-20 amounts to it. Nothing in the code asks the holder's account for a signature: neither ERC-1271 selector is present. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts InvalidSigner for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and permit has no branch that calls the holder's account.
- Ruled out: a second signed path at this address: permit is the only function of the Pills contract that recovers a signature (ERC4D.sol line 1213); the ERC6551Account contract in the same file is a separate contract and is not code at this address.
- Ruled out: the signed path being disabled: a permit call at the block with a fresh deadline reaches the signer check and reverts InvalidSigner.
- Ruled out: a direct path that also needs a signature: erc20Approve called by the holder at the block returns true.
- Ruled out: an unused token: symbol() is PILLS and totalSupply() is 10,000 PILLS at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
