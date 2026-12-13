---
id: erc20asset-b5a0ac4d-signed-shortcut-lost
format: 2
title: MUSLIMCOIN permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5a0ac4dcf22010213989258cb08c50f0f56c605'
  name: ERC20Asset
  code: verified
  code_url: https://etherscan.io/address/0xb5a0ac4dcf22010213989258cb08c50f0f56c605#code
  copies: 1598
  family: 195f669c5dec8824bfeb1275245dd53f
  upgradeable: 'no'
  admin: '0xfb81eda739cd4ca429becadf5282fbf085e69fa9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: source
checks:
- id: permit-recover
  source: '0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: the permit requires ecrecover to return the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-foreign
  call: '0xb5a0ac4dcf22010213989258cb08c50f0f56c605'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xddafbaef'
  says: a permit with a foreign signature is refused with InvalidPermit
  for:
  - evidence-2
  - what
- id: approve
  call: '0xb5a0ac4dcf22010213989258cb08c50f0f56c605'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-upgrade
  code: '0xb5a0ac4dcf22010213989258cb08c50f0f56c605'
  is: contract
  bytes: 44
  says: the address's whole code is the 44-byte fixed-target clone, with no upgrade function
  for:
  - upgradeable
- id: no-impl-slot
  storage: '0xb5a0ac4dcf22010213989258cb08c50f0f56c605'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: clone-target
  bytecode: '0xb5a0ac4dcf22010213989258cb08c50f0f56c605'
  has: 3d3d3d3d363d3d37363d732bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac
  says: the clone fixes this implementation as its delegate target
  for:
  - upgradeable
  - what
- id: contract-name
  source: '0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac'
  file: src/assets/ERC20Asset.sol
  line: 8
  has: contract ERC20Asset is Initializable, ERC20Base {
  says: the implementation's verified source declares contract ERC20Asset
  for:
  - name
- id: token-name
  call: '0xb5a0ac4dcf22010213989258cb08c50f0f56c605'
  fn: name()(string)
  is: MUSLIMCOIN
  says: the clone is initialized as the MUSLIMCOIN token
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5a0ac4d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MUSLIMCOIN, a 44-byte clone of the verified ERC20Asset code 0x2bb625da: permit accepts only the holder''s
    ECDSA signature (ERC20.sol line 454) with no ERC-1271 path; approve still works. Kept as an INFORMATIONAL PQ-19
    migration notice; the clone target is backed by a bytecode check (a clone has no slot or call naming it); whose
    stays empty. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit needs ecrecover to return the named owner with no ERC-1271 branch (ERC20.sol:389, no 1626ba7e) while approve works unsigned: PQ-19's permit-beside-approve, migration-notice"
  claims: "fd3c35ff6a3574a88e801766c16635970239017dd1fb95be84decb56727bbed5"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the solady permit's owner-bound recovery with its InvalidPermit refusal, the absent ERC-1271 selector, the direct approve and the fixed clone are all checked"
  claims: "a2f98a3e529b693794414253522912cf657fabdd190c563814991ec7f24d138b"
related: []
---

## What happens

This token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and a direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac#code) recovers the holder's signature with ecrecover; the code has no ERC-1271 check.
- [The token](https://etherscan.io/address/0xb5a0ac4dcf22010213989258cb08c50f0f56c605#code) at the block: a permit with a foreign signature reverts; a direct approve returns true.

## Reviewer notes

### Mechanism

The address is a 44-byte clone that delegates every call to the fixed ERC20Asset implementation 0x2bb625da; it has no upgrade function and an empty EIP-1967 slot. It is initialized: name() returns MUSLIMCOIN and totalSupply 1e27. permit (Solady ERC20) builds the EIP-712 digest, calls ecrecover and requires the recovered address to equal the owner named, else reverts InvalidPermit. There is no ERC-1271 branch. approve sets the caller's allowance with no signature. Under EIP-8151 a holder whose account takes real code is not recovered, so only that holder's permits stop.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,598 addresses run this code.
- Ruled out: ERC-1271 path: the implementation's code holds no 0x1626ba7e selector.
- Ruled out: unused implementation: this address is an initialized token (name MUSLIMCOIN, supply 1e27), not the bare implementation.
- Ruled out: breaks by itself: the family's one replay (a settlement through 0x13d79a0b on another copy) succeeds under EIP-8151 alone and fails only when the signer has code; it bundles other signed steps, so it is not cited.
- Ruled out: upgrade: the clone fixes its target in code and the EIP-1967 slot is empty; the owner 0xfb81eda7 cannot change the permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
