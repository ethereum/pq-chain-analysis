---
id: stakedasset-8bdf6a2d-signed-shortcut-lost
format: 2
title: stMXN holders whose accounts take real code lose permit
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
  address: '0x8bdf6a2dfda084bd242cd285cf75e80de3eb00ba'
  name: StakedAsset
  code: verified
  code_url: https://etherscan.io/address/0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6#code
  proxy_of: '0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6'
  copies: 12
  family: 4f4c4d6e705a8edfab05300a5188041c
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: name
  call: '0x8bdf6a2dfda084bd242cd285cf75e80de3eb00ba'
  fn: name()(string)
  is: Staked Tenbin Mexican Peso
  says: the token at this address is Staked Tenbin Mexican Peso
  for:
  - what
- id: supply
  call: '0x8bdf6a2dfda084bd242cd285cf75e80de3eb00ba'
  fn: totalSupply()(uint256)
  is: 4589071708086721630301617
  says: supply at the pinned block
  for:
  - what
- id: supply-old
  call: '0x8bdf6a2dfda084bd242cd285cf75e80de3eb00ba'
  fn: totalSupply()(uint256)
  at: 26000000
  is: 4588550644314565441486208
  says: supply at an earlier block differs, so it moved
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover (line 64) and requires signer == owner (line 65), no ERC-1271 anywhere; direct approve exists, so PQ-19 fits."
  claims: "f7ad7ca3b1797061dcff16abd741450f59f9f2561558c5bd7820add6b3b1b540"
related: []
---

## What happens

The Staked Tenbin Mexican Peso token (stMXN) lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has a supply that moved recently.

## Evidence

- [permit](https://etherscan.io/address/0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xdf5d5293ac3be84f85a6e51809ab4810ed587fa6#code) is a function of the token the holder calls directly, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, line 47) builds the digest and recovers the signer on line 64 with ECDSA; the recovered address must equal the holder (line 65) before the allowance is set. approve is the standard ERC-20 function. Neither ERC-1271 selector is in the implementation's code, so the holder's account is never asked. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers. This proxy's implementation differs from the filed stMXN card's, and its supply and name differ too.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation code.
- Ruled out: an unused copy: totalSupply() moved between blocks 26,000,000, 26,300,000 and 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
