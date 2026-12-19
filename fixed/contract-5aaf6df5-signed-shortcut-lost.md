---
id: contract-5aaf6df5-signed-shortcut-lost
format: 2
title: DubaiPepe holders whose accounts take real code lose permit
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
  address: '0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db'
  code: bytecode
  code_url: https://etherscan.io/address/0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db#code
  copies: 38
  family: 07b406666926d4f7778ace453cd2d533
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: name
  call: '0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db'
  fn: name()(string)
  is: DubaiPepe
  says: the token's name is DubaiPepe
  for:
  - what
- id: supply
  call: '0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-ok
  call: '0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c1a76581d0772c8ebe4f18ba3f8e1cf6753d877f8f24ba9b476841343df607a456fcce59cd7acb55c896ab4d4cbfc0859e01b82d72761423ac2d53188ac0e56d7'
  is: 0x
  says: a permit signed with ECDSA by the holder's own key (a public test key) succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c1a76581d0772c8ebe4f18ba3f8e1cf6753d877f8f24ba9b476841343df607a456fcce59cd7acb55c896ab4d4cbfc0859e01b82d72761423ac2d53188ac0e56d7'
  reverts_with: '0x4b800e46000000000000000000000000dae1015f173cf6921341885690d187662ad6b614000000000000000000000000000000000000000000000000000000000000dead'
  says: the same signature naming another holder reverts with ERC2612InvalidSigner(recovered, owner)
  for:
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 'true'
  says: a holder sets an allowance by a direct approve call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5aaf6df5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DubaiPepe ($DubP, unverified token): permit accepts only the named holder''s ECDSA signature
    (executed good and bad permits; no ERC-1271 selector in either form; the only external call is ecrecover with
    all gas). A holder whose account takes real code loses permit but keeps approve: INFORMATIONAL migration notice
    (PQ-19), evidence bytecode, re-rated from LOW. Reader corrections after the pre-filing check: the supply is
    stated in base units as the check reads it, the unchecked domain separator claim is dropped, and whose is now
    an open question, so the card stays a candidate. Author and refuter agree.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show permit needs the owner's own recovered address, both ERC-1271 selectors are absent, approve-ok works directly; supply backs the 1e29 base units."
  claims: "b7043813d19c9d483006c1a81241fc5c9e501ef63edf02c3233d4b662fc29457"
related: []
---

## What happens

The DubaiPepe token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db#code) accepts a signature only when the recovered address is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x5aaf6df5ee57ea817684b3ee9fe33a6f7ba6d5db#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; calls at the block show an ERC20 token with an EIP-2612 permit. permit recovers the signer from (v, r, s) over the EIP-712 digest and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address is the owner named in the call. A permit signed by a public test key for its own address succeeds in a call at the block; the same signature naming another owner reverts with ERC2612InvalidSigner. approve sets the caller's allowance directly. Neither ERC-1271 selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: an unused address: totalSupply() is 1e29 base units at this address.
- Ruled out: whose money: who holds the supply was not read (it needs logs), so whose stays empty.

### Questions

- Who holds the token's supply, and so whose tokens a permit approves: only Transfer logs show it, and they were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
