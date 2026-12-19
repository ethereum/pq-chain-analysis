---
id: gvault-1402c1ca-signed-shortcut-lost
format: 2
title: Gro 3Crv vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  name: GVault
  code: verified
  code_url: https://etherscan.io/address/0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3#code
  copies: 2
  family: 01bbe0887d3a5c40162472b751033631
  upgradeable: 'no'
  admin: '0x359f4fe841f246a095a82cb26f5819e10a91fe0d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  file: ERC20.sol
  line: 134
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  file: ERC20.sol
  line: 165
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  file: ERC20.sol
  line: 77
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  file: ERC20.sol
  line: 168
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  fn: totalSupply()(uint256)
  is: 1982601890913171494730576
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3'
  fn: symbol()(string)
  is: gro3Crv
  says: the token's symbol is gro3Crv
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner match (ERC20.sol:165,168), no ERC-1271 anywhere in source; direct approve (line 77) remains, which is PQ-19."
  claims: "22b61a6ec41babd8ec5bb7bfc228e9d2620e6353fd666d488f8da5b09412bdaf"
related: []
---

## What happens

The Gro 3Crv vault token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x1402c1caa002354fc2c4a4cd2b4045a5b9625ef3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20.sol, line 134) builds its digest and recovers the signer on line 165; the recovered address must equal the holder (line 168) before the allowance is set. approve (line 77) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an unused copy: totalSupply() is nonzero at the block and at block 20,000,000, so this deployment is in use (its own supply and name differ from the parent card's token).
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: the deployed code hash differs from the parent's (0x8178... vs 0x1a73...); the family match rests on the same verified source lines read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
