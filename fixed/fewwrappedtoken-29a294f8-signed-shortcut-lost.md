---
id: fewwrappedtoken-29a294f8-signed-shortcut-lost
format: 2
title: fwUSDR holders whose accounts take real code lose permit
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
  address: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  name: FewWrappedToken
  code: verified
  code_url: https://etherscan.io/address/0x29a294f8fe285dfb259705213e375ecb7fcf9d9b#code
  copies: 84
  family: c4951830efa7c69e363474d0cb69227b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  says: the code holds no ERC-1271 isValidSignature selector
  bytecode: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  has: 1626ba7e
  absent: true
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  says: the code holds no legacy isValidSignature selector
  bytecode: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  has: 20c13b0b
  absent: true
  for:
  - evidence-1
  - what
- id: permit-fn
  says: the code has the permit function
  selector: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - what
- id: approve-fn
  says: the code has a direct approve
  selector: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  fn: approve(address,uint256)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  says: permit is defined here
  source: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  file: contracts/FewWrappedToken.sol
  line: 115
  has: permit
  for:
  - evidence-1
- id: recover
  says: permit recovers the signer with ECDSA
  source: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  file: contracts/FewWrappedToken.sol
  line: 124
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  says: approve is a direct call of the holder
  source: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  file: contracts/FewWrappedToken.sol
  line: 97
  has: approve
  for:
  - action
  - evidence-2
- id: match
  says: the recovered address must be the holder
  source: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  file: contracts/FewWrappedToken.sol
  line: 125
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Few: INVALID_SIGNATURE'');'
  for:
  - evidence-1
  - what
- id: supply
  says: the token has a supply at the block
  call: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  fn: totalSupply()(uint256)
  is: '99996716822127767189046504'
  for:
  - what
- id: supply-before
  says: the supply was different at block 26,000,000, so the token moved since
  call: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '99997524820208795406203615'
  for:
  - notes
- id: symbol
  says: the token's symbol is fwUSDR
  call: '0x29a294f8fe285dfb259705213e375ecb7fcf9d9b'
  fn: symbol()(string)
  is: fwUSDR
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner match (FewWrappedToken.sol:124-125), no ERC-1271 path, and direct approve (line 97) remains; fits PQ-19."
  claims: "d5b4d151eae778388d33c811e34b4df9ca29f32f5a34a7e1099bdd82367a7c44"
related: []
---

## What happens

The fwUSDR token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x29a294f8fe285dfb259705213e375ecb7fcf9d9b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x29a294f8fe285dfb259705213e375ecb7fcf9d9b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/FewWrappedToken.sol, line 115) recovers the signer on line 124; it must equal the holder (line 125) before the allowance is set. approve (line 97) sets the caller's own allowance. Neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. Same code hash as the parent card's contract (0xbe63f68c...acf5), read here.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in the code, and permit has no such branch.
- Ruled out: another signed function: ecrecover appears once in the source, at line 124.
- Ruled out: an unused copy: the supply differs between block 26,000,000 and the pinned block.
- Ruled out: a different product: this one is fwUSDR (Few Wrapped Ring USD), not fwSOL; supply and symbol read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
