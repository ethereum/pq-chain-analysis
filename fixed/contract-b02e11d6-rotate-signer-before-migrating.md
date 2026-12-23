---
id: contract-b02e11d6-rotate-signer-before-migrating
format: 2
title: Signed call checks the signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: The signature check passes for the stored account's signature; that account has no code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e'
  code: bytecode
  code_url: https://etherscan.io/address/0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec946376a3fe0cdea7ef41def8af4902c9007411'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: signer-read
  says: the call with selector 0x238ac933 returns the account that slot 5 holds
  call: '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e'
  data: '0x238ac933'
  is: '0x000000000000000000000000cf6807961250b8b157942fca85e5d8d5bf6647a9'
  for:
  - notes
- id: signer-slot
  says: slot 5 holds that same account
  storage: '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e'
  slot: '0x5'
  is: '0x000000000000000000000000cf6807961250b8b157942fca85e5d8d5bf6647a9'
  for:
  - justification
  - what
- id: signer-code
  says: that account has no code
  code: '0xcf6807961250b8b157942fca85e5d8d5bf6647a9'
  is: empty
  for:
  - justification
  - what
- id: signer-nonce
  says: that account has sent no transaction
  nonce: '0xcf6807961250b8b157942fca85e5d8d5bf6647a9'
  is: 0
  for:
  - what
- id: own
  says: with slot 5 set to a test account, its signature passes the signature step and a later error follows
  call: '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e'
  data: '0xcf50346000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004170bdb8b2774e50aefbd26330bd1c989de44e77ea7e16c8f55acb8d8924f091330a56a6b5aacfe392b9f1510091db7da4b151a0adce74771040799fff3bce4a521c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000837eab7b5a0bc59e28bc2a5481c63705b0f3e8d5'
  reverts_with: '0x1931ea85'
  for:
  - evidence-1
  - justification
  - what
- id: other
  says: 'same slot 5, same call signed by another account: reverts with another error'
  call: '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e'
  data: '0xcf50346000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a65b303056c677bbb4fbc736ea0e7d93d96e48ea01cdd2470e08bec0f5d0fbbf64120f4442d8cef6c326e9f506cdbcca83c0b45b5fbd032d0d502e424dac1fe61b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000837eab7b5a0bc59e28bc2a5481c63705b0f3e8d5'
  reverts_with: '0x5cd5d233'
  for:
  - evidence-1
  - justification
  - what
- id: owner-read
  says: the call with selector 0x8da5cb5b returns the owner account
  call: '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e'
  data: '0x8da5cb5b'
  is: '0x000000000000000000000000ec946376a3fe0cdea7ef41def8af4902c9007411'
  for:
  - notes
- id: owner-code
  says: the owner account has no code
  code: '0xec946376a3fe0cdea7ef41def8af4902c9007411'
  is: empty
  for:
  - notes
- id: owner-nonce
  says: the owner account has sent at least three transactions
  nonce: '0xec946376a3fe0cdea7ef41def8af4902c9007411'
  min: 3
  for:
  - notes
- id: set-own
  says: a call with selector 0x6c19e783 from the owner account does not revert
  call: '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0xec946376a3fe0cdea7ef41def8af4902c9007411'
  is: 0x
  for:
  - evidence-2
- id: set-stranger
  says: the same call from another account reverts
  call: '0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: Re92Z21xb02e11d6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signature check passes for the stored account''s signature; that account
    has no code. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: slot 5 read (signer-slot, signer-read), signer no code and nonce 0, the own/other override pair (same slot-5 diff, one variable: the signature; different revert errors), owner() read and setter non-revert vs stranger revert. The card states plainly that what follows the signature step and what 0x6c19e783 writes are not read and stays a candidate, as rule 6 allows."
  claims: "c26e28389f2c2d05d09a10436599d19fc6049bbb22bd6ed729ce3256d881447f"
related: []
---

## What happens

A call with selector 0xcf503460 takes a signature; the address recovered from it must equal the account in storage slot 5. A signature by that account passes the signature check. That account has no code and has sent no transaction.

## Evidence

- The [contract's code](https://etherscan.io/address/0xb02e11d6dfc573fe0ccc97fc11bd251cb2c6183e#code) is unverified; with slot 5 set to a test account, its signature passes and another's reverts differently.
- The [owner account](https://etherscan.io/address/0xec946376A3Fe0Cdea7EF41dEf8af4902C9007411) can call selector 0x6c19e783; another account's call reverts.

## Reviewer notes

### Mechanism

Differential changes one variable, the signature: own (signature by the account set in slot 5) reverts with a later error, other reverts with another error. signer-slot and signer-read show the current account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Whether the later error of own is a deadline, nonce or other guard is not read.

### Questions

- What 0x6c19e783 writes was not read here.
- What the function with selector 0xcf503460 does after the signature step is not read.
- Whether another function reaches the same signature check is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
