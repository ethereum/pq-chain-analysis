---
id: mrnavaccines-10fc81dd-signed-shortcut-lost
format: 2
title: MRNAVaccines holders whose accounts take real code lose permit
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
  address: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  name: MRNAVaccines
  code: verified
  code_url: https://etherscan.io/address/0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa#code
  copies: 2
  family: 3ee372726a5963f743852791e766f516
  upgradeable: 'no'
  admin: '0xb2eebf08f986571f0776559253eec5b87d8f3f8e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - what
- id: approve-fn
  selector: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  file: '@openzeppelin/contracts@4.2.0/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 40
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  file: '@openzeppelin/contracts@4.2.0/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  file: '@openzeppelin/contracts@4.2.0/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  file: '@openzeppelin/contracts@4.2.0/utils/cryptography/ECDSA.sol'
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  file: '@openzeppelin/contracts@4.2.0/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 132
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  fn: totalSupply()(uint256)
  is: 666666666648000000000000000000
  says: the token has a supply at this address
  for:
  - notes
- id: symbol
  call: '0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa'
  fn: symbol()(string)
  is: MRNA
  says: the token's symbol is MRNA
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-10fc81dd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: MRNAVaccines token permit recovers with ECDSA and requires signer
    == owner (no ERC-1271 path); direct approve sets the caller''s allowance; non-zero supply and symbol MRNA at
    block'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: OZ 4.2.0 permit recovers with ECDSA and compares to the holder with no ERC-1271 path, approve is direct, and all 11 checks pass."
  claims: "806af0c3b851792a18391b77cc9a2d33ce2d94189c7ebd1fc317dbbde1eeb1ee"
related: []
---

## What happens

The MRNAVaccines token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x10fc81dda8eb6675c3c6a8cd7e797f54ecd6e5aa#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts@4.2.0/token/ERC20/extensions/draft-ERC20Permit.sol, lines 40-58) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 55 (ECDSA.sol line 107 calls the ecrecover precompile) and requires it to equal the holder on line 56 before setting the allowance with _approve(owner, spender, value). approve (@openzeppelin/contracts@4.2.0/token/ERC20/ERC20.sol, line 130) sets the caller's own allowance through _approve(_msgSender(), spender, amount). Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch.
- Ruled out: another signed function left out of this card: the only signature recovery in the source is permit's call to ECDSA.recover.
- Ruled out: an unused address: totalSupply() at this address is non-zero and symbol() is MRNA.
- Ruled out: a signature another party already acted on: permit checks the signature and sets the allowance in the same call, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
