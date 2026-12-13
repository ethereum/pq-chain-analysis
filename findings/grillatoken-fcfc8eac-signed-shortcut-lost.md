---
id: grillatoken-fcfc8eac-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  name: GrillaToken
  code: verified
  code_url: https://etherscan.io/address/0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa38a30eeaf0b1a353cb151e9522fb8d65e619a31'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: decl
  source: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  file: GrillaToken.sol
  line: 21
  has: contract GrillaToken is ERC20, Ownable {
  says: the contract is declared GrillaToken
  for:
  - name
- id: permit-fn
  selector: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  file: ERC20.sol
  line: 119
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: deadline
  source: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  file: ERC20.sol
  line: 128
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's first guard is its deadline
  for:
  - what
- id: recover
  source: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  file: ERC20.sol
  line: 141
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  file: ERC20.sol
  line: 143
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  file: ERC20.sol
  line: 72
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-whitelist
  selector: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  fn: isWhitelisted(address,bytes)
  absent: true
  says: the signature-checking function of another contract in the source bundle is not in this code
  for:
  - notes
- id: supply
  call: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  fn: totalSupply()(uint256)
  is: 90908642209837912084520903
  says: the token has a supply at this address
  for:
  - what
- id: permit-valid
  call: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5Ec9F6D059ea7791a4FDEa1ED4e8fff86caE0aF5'
  - '0x0000000000000000000000000000000000000001'
  - 1000
  - 4102444800
  - 28
  - '0x8ef8524b6fb64684ba38fe54a1435c8bad7a6400fde90ceee187808f0c90d6f3'
  - '0x488f78aa1165d14744b7869b0c5e0d148b79b5e04e5d61282ea4eb0b97f8b654'
  says: permit accepts a valid signature of a throwaway key over its own permit
  is: ''
  for:
  - what
- id: permit-wrong
  call: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5Ec9F6D059ea7791a4FDEa1ED4e8fff86caE0aF5'
  - '0x0000000000000000000000000000000000000001'
  - 1000
  - 4102444800
  - 28
  - '0x8ef8524b6fb64684ba38fe54a1435c8bad7a6400fde90ceee187808f0c90d6f3'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: the same call with a different signature is refused
  for:
  - what
- id: permit-stub
  call: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000057b1'
  - '0x0000000000000000000000000000000000000001'
  - 1000
  - 4102444800
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  override:
    '0x00000000000000000000000000000000000057b1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'an owner with code that answers yes to ERC-1271 is still refused when its ECDSA signature is not valid:
    the code is never asked'
  for:
  - evidence-1
  - what
- id: approve-stub
  call: '0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1000
  from: '0x00000000000000000000000000000000000057b1'
  override:
    '0x00000000000000000000000000000000000057b1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works when called from an account with code
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fcfc8eac, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled under the gate''s rule on confirmed cards (#2224): the draft keeps the same text and
    checks; value.whose stays empty because no check shows whose money is at stake, so the card carries that as
    a question and is a candidate; the author''s, refuter''s and reviewer''s earlier verdicts on the claims stand
    (a new reviewer verdict is recorded for the candidate).'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner (ERC20.sol:141,143), is live (permit-valid), never asks the holder's code (permit-stub); approve (ERC20.sol:72) stays open from code"
  claims: "51a2c4e147ff784a64b324f2e70bf6bbd06a5d38bedba1db8a595ab00e3027ce"
related: []
---

## What happens

Its permit is live and approves a spender on a valid ECDSA signature; a direct approve does the same without one. Permit never asks the holder's account, so a holder whose account takes real code loses it while approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25#code) recovers the signer with ecrecover and requires it to be the holder; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xfcfc8eacc436f336a80c63a7cec03d9b04c62f25#code) sets the caller's own allowance with no signature, also from an account with code.

## Reviewer notes

### Mechanism

permit-body, deadline, recover and match: permit checks its deadline, recovers the signer with ecrecover and requires it to equal the holder before it sets the allowance. permit-valid and permit-wrong: a valid signature is accepted and another is refused, so the path runs. permit-stub: an owner with code answering yes to ERC-1271 is refused, so permit never asks the holder's account. approve-body and approve-stub: approve sets the caller's own allowance, also from an account with code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code (no-1271, no-1271-legacy) and permit-stub shows it is never asked.
- Ruled out: another signed function in this code: the whitelist function of another contract in the source bundle is absent (no-whitelist).
- Ruled out: an unused token: it has a supply at this address (supply).
- Ruled out: a closed or paused permit: permit-valid shows it accepts a valid signature at the block, and its source guards are the deadline and the signer match (deadline, match).

### Questions

- Whose money is at stake is not established: no check shows who holds the token or relies on the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
