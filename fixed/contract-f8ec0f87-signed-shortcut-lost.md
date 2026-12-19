---
id: contract-f8ec0f87-signed-shortcut-lost
format: 2
title: Cozy Ether holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8ec0f87036565d6b2b19780a54996c3b03e91ea'
  label: 'Cozy Finance: ETH Money Market'
  code: bytecode
  code_url: https://etherscan.io/address/0xf8ec0f87036565d6b2b19780a54996c3b03e91ea#code
  copies: 9
  family: 439e9d27964992c8f3e2521171111af2
  upgradeable: 'no'
  admin: '0x1725d89c5cf12f1e9423dc21fdadc81c491a868b'
value:
  usd: 18147
  basis: held
activity:
  txs_90d: 53
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xf8ec0f87036565d6b2b19780a54996c3b03e91ea'
  fn: name()(string)
  is: Cozy Ether
  says: the token's name read from the chain
  for:
  - what
- id: permit-fn
  selector: '0xf8ec0f87036565d6b2b19780a54996c3b03e91ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - justification
  - what
- id: approve-fn
  selector: '0xf8ec0f87036565d6b2b19780a54996c3b03e91ea'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bad-sig
  call: '0xf8ec0f87036565d6b2b19780a54996c3b03e91ea'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: permit refuses a signature that does not recover to the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf8ec0f87036565d6b2b19780a54996c3b03e91ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf8ec0f87036565d6b2b19780a54996c3b03e91ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: mint-paused
  call: '0xf8ec0f87036565d6b2b19780a54996c3b03e91ea'
  data: '0x1249c58b'
  reverts_with: mint is paused
  says: minting reverts at the block
  for:
  - what
- id: guardian
  call: '0x895879b2c1fbb6ccfcd101f2d3f3c76363664f92'
  fn: mintGuardianPaused(address)(bool)
  args:
  - '0xf8ec0f87036565d6b2b19780a54996c3b03e91ea'
  is: true
  says: the comptroller has paused minting for this market
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8ec0f87, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cozy Finance''s ETH money market token (unverified, not a proxy): permit recovers with ecrecover
    and compares strictly to the named owner (a bad signature reverts ''Invalid signature''), with no ERC-1271 selector,
    and a direct approve works. A holder whose account takes real code loses only permit: a migration notice (PQ-19),
    re-rated from the old LOW to INFORMATIONAL, a candidate on bytecode evidence. New deposits are paused at the
    block (the comptroller''s mintGuardianPaused); 53 calls in 90 days. whose stays empty. The refuter agreed. The
    model check rejected a sentence of the notes that said the code has DOMAIN_SEPARATOR (its selector is not in
    the code); the reader corrected it: permit builds its domain inside the function.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts the holder's own ECDSA signature and refuses another ('Invalid signature'), no 1271 selector in code; approve 0x095ea7b3 stays as the direct call"
  claims: "161d020e8ded376a86e6dadaa887be202c4a87dc009d99f88bad2dea50298266"
related: []
---

## What happens

The Cozy Ether market token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. New deposits are paused. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf8ec0f87036565d6b2b19780a54996c3b03e91ea#code) refuses a signature that does not recover to the holder ("Invalid signature"); the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf8ec0f87036565d6b2b19780a54996c3b03e91ea#code) is present, so a holder can set its allowance with a direct call.

## Reviewer notes

### Mechanism

Unverified code. The runtime has permit (0xd505accf), which builds its signing domain inside the function from the name, chain id and contract address, nonces and approve. A permit call with a future deadline and a signature not from the holder reverts with 'Invalid signature'; an expired one reverts with 'Permit expired'. Neither isValidSignature selector is in the code, so a holder is never asked through ERC-1271. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder's permits are refused; it can still call approve itself. Minting is paused in the comptroller (mintGuardianPaused true) and the fallback reverts 'mint is paused'.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: a constant gas given to the precompile: the scanner found none (ec_gas_const empty) for this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: an unused address: totalSupply is 52,105,243,474 base units and the address had 53 transactions in the 90 days to the block.
- Ruled out: other copies of this code (9 addresses in the family) are cards of their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
