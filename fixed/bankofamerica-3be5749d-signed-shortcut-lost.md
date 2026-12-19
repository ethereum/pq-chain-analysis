---
id: bankofamerica-3be5749d-signed-shortcut-lost
format: 2
title: BOA token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only once a holder's account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3be5749db8e61316e114547e0333f9a251da7013'
  name: BankOfAmerica
  code: verified
  code_url: https://etherscan.io/address/0x3be5749db8e61316e114547e0333f9a251da7013#code
  copies: 4
  family: 61572b43c549ff33eeccb6717583aa4c
  upgradeable: 'no'
  admin: '0xc7933783b9e9edd373a50e8b543dd0f33c83557b'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x3be5749db8e61316e114547e0333f9a251da7013'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  source: '0x3be5749db8e61316e114547e0333f9a251da7013'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address is the holder, then approves
  for:
  - evidence-1
- id: approve
  source: '0x3be5749db8e61316e114547e0333f9a251da7013'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x3be5749db8e61316e114547e0333f9a251da7013'
  fn: symbol()(string)
  args: []
  is: BOA
  says: the token's symbol is BOA
  for:
  - what
- id: decimals
  call: '0x3be5749db8e61316e114547e0333f9a251da7013'
  fn: decimals()(uint8)
  args: []
  is: 2
  says: the token has 2 decimals
  for:
  - what
- id: supply
  call: '0x3be5749db8e61316e114547e0333f9a251da7013'
  fn: totalSupply()(uint256)
  args: []
  is: 1000000
  says: the supply is 1,000,000 base units, 10,000 BOA
  for:
  - what
  - whose
- id: owner
  call: '0x3be5749db8e61316e114547e0333f9a251da7013'
  fn: owner()(address)
  args: []
  is: '0xc7933783b9e9edd373a50e8b543dd0f33c83557b'
  says: the owner of the token
  for:
  - what
  - whose
- id: owner-balance
  call: '0x3be5749db8e61316e114547e0333f9a251da7013'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7933783b9e9edd373a50e8b543dd0f33c83557b'
  is: 1000000
  says: the owner holds the whole supply
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3be5749d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BankOfAmerica (BOA) token: permit accepts only ECDSA from the holder, no ERC-1271 path; approve
    works directly. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose operator:
    the owner holds the whole 10,000 supply. Refuter agreed. Three copies not read.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6d86c9f9afb53bdc21585235484c325ab5a1bb9536ae234bb1ab750896a493fa"
related: []
---

## What happens

The Bank of America (BOA) token lets holders approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; approve still works. Its owner holds the whole supply of 10,000 BOA.

## Evidence

- [permit](https://etherscan.io/address/0x3be5749db8e61316e114547e0333f9a251da7013#code) recovers the signer with ECDSA and reverts unless it is the holder; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x3be5749db8e61316e114547e0333f9a251da7013#code) sets the allowance for the caller with no signature.

## Reviewer notes

### Mechanism

BankOfAmerica is a plain OpenZeppelin 5.6.0 ERC20 with ERC20Permit and Ownable. ERC20Permit.permit (lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless it equals owner, then calls _approve. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for such holders; an EIP-7702 delegation still recovers. ERC20.approve (lines 120-124) sets the caller's allowance directly, so the same act stays open. The owner-only mint takes no signature. At the block the owner, an EOA, holds the whole supply of 1,000,000 base units (2 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: permit calls only ECDSA.recover (ERC20Permit.sol line 59) and compares with owner (line 60).
- Ruled out: a break with nobody migrating: the recovery uses OpenZeppelin ECDSA through staticcall with all gas, no fixed gas amount; the dossier lists no replays.
- Ruled out: copies: the dossier says 4 addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
