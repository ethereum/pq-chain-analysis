---
id: contract-09d61484-signed-shortcut-lost
format: 2
title: DooarSwap V2 pool shares lose signed approval for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only signed approval is lost; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09d614845450c1002d04213b68c386a747d0a65a'
  code: bytecode
  code_url: https://etherscan.io/address/0x09d614845450c1002d04213b68c386a747d0a65a#code
  copies: 9
  family: b31ea3093057e36e3a9c0931c91c020d
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Use approve directly instead of signed permits once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x09d614845450c1002d04213b68c386a747d0a65a'
  fn: name()(string)
  is: DooarSwap V2
  says: the token's name is DooarSwap V2
  for:
  - what
- id: permit-sel
  selector: '0x09d614845450c1002d04213b68c386a747d0a65a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x09d614845450c1002d04213b68c386a747d0a65a'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - evidence-1
- id: no1271
  selector: '0x09d614845450c1002d04213b68c386a747d0a65a'
  absent: true
  says: no ERC-1271 selector in the code
  fn: isValidSignature(bytes32,bytes)
  for:
  - notes
- id: badsig
  call: '0x09d614845450c1002d04213b68c386a747d0a65a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'DooarSwapV2: INVALID_SIGNATURE'
  says: permit refuses a signature that does not recover the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x09d614845450c1002d04213b68c386a747d0a65a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  is: 'true'
  says: a holder can approve directly, with no signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09d61484-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pair-style token (name DooarSwap V2, symbol DOOAR) with token0 and token1, a DOMAIN_SEPARATOR
    and nonces. permit (0xd505accf) recovers a signer and reverts ''DooarSwapV2: INVALID_SIGNATURE'' when it does
    not match; a call with a random signature reverts with that text. approve (0x095ea7b3) from any holder returns
    true without a signature. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode evidence, as the author found
    and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block back every claim: the permit and approve selectors are present, permit reverts INVALID_SIGNATURE on a bad signature, and approve works with no signature. This is a PQ-19 migration notice, INFORMATIONAL, and the action follows the rules; the open question correctly keeps the card a candidate."
  claims: "7777e74b6e33abe6ecf9f92d7213c195d6489c7ffe260655f61a4be05134f537"
related: []
---

## What happens

This DooarSwap V2 pool share token accepts a signed permit that approves a spender, and refuses a signature that does not check out. A holder whose account takes real code loses that signed path; a direct approve call still works.

## Evidence

- The [contract code](https://etherscan.io/address/0x09d614845450c1002d04213b68c386a747d0a65a#code) has permit and approve, and permit rejects a bad signature.

## Reviewer notes

### Mechanism

Unverified pair-style token (name DooarSwap V2, symbol DOOAR) with token0 and token1, a DOMAIN_SEPARATOR and nonces. permit (0xd505accf) recovers a signer and reverts 'DooarSwapV2: INVALID_SIGNATURE' when it does not match; a call with a random signature reverts with that text. approve (0x095ea7b3) from any holder returns true without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds no 0x1626ba7e selector.
- Ruled out: a fixed gas amount for the recovery: the scanner found no constant gas.
- Ruled out: an upgrade path: the tool read the contract as not upgradeable.

### Questions

- Decompilation failed, so it is not shown from the code that permit compares the recovered address with the owner argument; the revert text is the lead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
