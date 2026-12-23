---
id: contract-3466c900-signed-shortcut-lost
format: 2
title: yvsUSD holders whose accounts take real code lose permit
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
  address: '0x3466c90017f82dda939b01e8dbd9b0f97aef8dfc'
  code: bytecode
  code_url: https://etherscan.io/address/0x3466c90017f82dda939b01e8dbd9b0f97aef8dfc#code
  copies: 4
  family: bb818be013cb4707dc2a06c5e3d5f6a6
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: forwarder
  bytecode: '0x3466c90017f82dda939b01e8dbd9b0f97aef8dfc'
  has: 73cb550a6d4c8e3517a939bc79d0c7093eb7cf56b55af4
  says: the code at this address is a delegatecall to the constant address of the verified vault code
  for:
  - what
- id: no-1271
  bytecode: '0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5'
  has: 1626ba7e
  absent: true
  says: the vault code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5'
  has: 20c13b0b
  absent: true
  says: the vault code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the vault code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5'
  fn: approve(address,uint256)
  says: the vault code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5'
  file: Vyper_contract.vy
  line: 657
  has: 'def permit(owner: address, spender: address, amount: uint256, expiry: uint256, signature: Bytes[65])'
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: match
  source: '0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5'
  file: Vyper_contract.vy
  line: 693
  has: assert ecrecover(digest, v, r, s) == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5'
  file: Vyper_contract.vy
  line: 621
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
- id: version-src
  source: '0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5'
  file: Vyper_contract.vy
  line: 38
  has: 'API_VERSION: constant(String[28]) = "0.3.1"'
  says: the source is vault version 0.3.1
  for:
  - notes
- id: version
  call: '0x3466c90017f82dda939b01e8dbd9b0f97aef8dfc'
  fn: apiVersion()(string)
  is: 0.3.1
  says: this address runs vault version 0.3.1
  for:
  - notes
- id: symbol
  call: '0x3466c90017f82dda939b01e8dbd9b0f97aef8dfc'
  fn: symbol()(string)
  is: yvsUSD
  says: the token's symbol is yvsUSD
  for:
  - what
- id: supply
  call: '0x3466c90017f82dda939b01e8dbd9b0f97aef8dfc'
  fn: totalSupply()(uint256)
  is: 26147073174677997127
  says: 'the vault has a share supply at this address: it is in use here'
  for:
  - what
- id: supply-24m
  call: '0x3466c90017f82dda939b01e8dbd9b0f97aef8dfc'
  fn: totalSupply()(uint256)
  at: 24000000
  is: 26147073174677997127
  says: the share supply at block 24,000,000 equals the supply at the pin
  for:
  - what
- id: supply-26m
  call: '0x3466c90017f82dda939b01e8dbd9b0f97aef8dfc'
  fn: totalSupply()(uint256)
  at: 26000000
  is: 26147073174677997127
  says: the share supply at block 26,000,000 equals the supply at the pin
  for:
  - notes
- id: supply-pinned
  call: '0x3466c90017f82dda939b01e8dbd9b0f97aef8dfc'
  fn: totalSupply()(uint256)
  is: 26147073174677997127
  says: the share supply at the pin
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3466c900, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card does not say the vault is idle (supply unchanged since block 24M, 0 calls in
    90 days) yet restartable by governance, with the two supply checks supply-24m and supply-26m (the card was edited
    after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: yvsUSD holders whose accounts take real code lose permit. The yvsUSD vault forwards every call to
    shared Yearn vault code. A holder approves a spender with an ECDSA-signed permit or a direct approve call. A
    holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply
    is unchanged since block 24M. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None.
    Refuter: disagree. Refuter''s objection applied.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vault code permit requires ecrecover == owner (Vyper_contract.vy:693), direct approve at line 621 stays; no isValidSignature selector; supply live at the address."
  claims: "84eabd479a26be2dbcf1efd2fcb5aa79ce510bd0f2822498b7ded93e68820cd3"
related: []
---

## What happens

The yvsUSD vault forwards every call to shared Yearn vault code. A holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply is unchanged since block 24M.

## Evidence

- [permit](https://etherscan.io/address/0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xcb550a6d4c8e3517a939bc79d0c7093eb7cf56b5#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code at the address is a 51-byte forwarder that delegatecalls every call to the constant address 0xcb55...56b5, Yearn vault 0.3.1 code. permit (Vyper_contract.vy, line 657) builds its digest and requires ecrecover(digest, v, r, s) == owner (line 693) before it sets the allowance. approve (line 621) sets the caller's own allowance. Neither ERC-1271 selector is in the vault code, so a holder's account is never asked. Under EIP-8151 the recovery returns nothing for an account with real code, so its signed permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the vault code, and permit has no such branch.
- Ruled out: another signed function: permit is the only function in the source that recovers a signature.
- Ruled out: an unused address: the share supply and total assets at this address are nonzero at the block.
- Ruled out: source that is not this deployment: this address reports apiVersion 0.3.1, the source's API_VERSION, and its symbol is yvsUSD.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
