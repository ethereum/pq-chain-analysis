---
id: dmmpool-89f253ca-signed-shortcut-lost
format: 2
title: DMM-LP WETH-ORBS holders whose accounts take real code lose permit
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
  address: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  name: DMMPool
  code: verified
  code_url: https://etherscan.io/address/0x89f253cad5b2cd8737fe07e3234bd5f757fb101d#code
  copies: 73
  family: dc99b09419bdec28ac03f02c50d09012
  upgradeable: 'no'
value:
  usd: 1819
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: recover
  source: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  file: DMMPool.sol
  line: 1188
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  file: DMMPool.sol
  line: 938
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  file: DMMPool.sol
  line: 1190
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  fn: totalSupply()(uint256)
  is: '470398825466220738096'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x89f253cad5b2cd8737fe07e3234bd5f757fb101d'
  fn: symbol()(string)
  is: DMM-LP WETH-ORBS
  says: the token's symbol is DMM-LP WETH-ORBS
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (DMMPool.sol:1188) and requires recoveredAddress == owner (line 1190); no ERC-1271 selector in the code, direct approve (line 938) remains."
  claims: "c57c46caafa23cf41c8e9cd9e22d292ebc9118f2b16830ae7450cdac07e2d20b"
related: []
---

## What happens

The DMM-LP WETH-ORBS token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x89f253cad5b2cd8737fe07e3234bd5f757fb101d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x89f253cad5b2cd8737fe07e3234bd5f757fb101d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (DMMPool.sol, line 1169) builds its digest and recovers the signer on line 1188; the recovered address must equal the holder (line 1190) before the allowance is set. approve (line 938) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 73 addresses run this code.
- Ruled out: an ERC-1271 path: neither selector is in the code.
- Ruled out: an upgrade path: not a proxy per the scaffold's facts.
- Ruled out: a different deployment than the parent card's: this address has its own name, symbol and supply (the parent is USDC-EURS with 1,000 base units); the code is the same.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
