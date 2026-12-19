---
id: sapphirepool-d9c4d6e9-signed-shortcut-lost
format: 2
title: ARCx lending pool C LP holders whose accounts take real code lose permit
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
  address: '0xd9c4d6e97e4a2cfcc5b569ab857e75c25f58c385'
  name: SapphirePool
  code: verified
  code_url: https://etherscan.io/address/0x693c54ccd3b50a00993345bc009e20c5691a0fdf#code
  proxy_of: '0x693c54ccd3b50a00993345bc009e20c5691a0fdf'
  copies: 4
  family: 22acbb2b4c58d8e3dc0f9b3871bf0ed8
  upgradeable: 'yes'
  admin: '0xc434c28da5940462213c0057660a7132337205c1'
value:
  usd: 4995
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xd9c4d6e97e4a2cfcc5b569ab857e75c25f58c385'
  fn: name()(string)
  is: ARCx Lending Pool C
  says: the pool's LP token is named ARCx Lending Pool C
  for:
  - what
- id: symbol
  call: '0xd9c4d6e97e4a2cfcc5b569ab857e75c25f58c385'
  fn: symbol()(string)
  is: arcxLP_C
  says: the LP token's symbol is arcxLP_C
  for:
  - what
- id: supply
  call: '0xd9c4d6e97e4a2cfcc5b569ab857e75c25f58c385'
  fn: totalSupply()(uint256)
  is: 5000000000000000000000
  says: the LP token has a supply at this address at the block
  for:
  - what
- id: supply-old
  call: '0xd9c4d6e97e4a2cfcc5b569ab857e75c25f58c385'
  fn: totalSupply()(uint256)
  is: 5000000000000000000000
  at: 20000000
  says: the supply was the same at block 20,000,000
  for:
  - what
- id: no-1271
  bytecode: '0x693c54ccd3b50a00993345bc009e20c5691a0fdf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x693c54ccd3b50a00993345bc009e20c5691a0fdf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x693c54ccd3b50a00993345bc009e20c5691a0fdf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x693c54ccd3b50a00993345bc009e20c5691a0fdf'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x693c54ccd3b50a00993345bc009e20c5691a0fdf'
  file: contracts/lib/InitializablePermittable.sol
  line: 120
  has: recoveredAddress != address(0) && owner == recoveredAddress,
  says: permit's signer is recovered with ecrecover and must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x693c54ccd3b50a00993345bc009e20c5691a0fdf'
  file: contracts/token/InitializableBaseERC20.sol
  line: 171
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9c4d6e9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ARCx Lending Pool C LP token (proxy): ECDSA permit must recover the holder, direct approve open;
    dormant (supply unchanged since block 20,000,000, stated with two call checks); whose unestablished. INFORMATIONAL
    PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: no 1271 selectors, permit recovers via ecrecover requiring owner==recovered (InitializablePermittable.sol:120), approve sets msg.sender allowance (:171); supply 5000 both blocks."
  claims: "b98cf4100a7e00f3f896f8c3cddd33fd25f087cfeebcc00fc122892cf6b2c04b"
related: []
---

## What happens

The ARCx lending pool C lets an LP token holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool has 5,000 LP tokens, unchanged since block 20,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x693c54ccd3b50a00993345bc009e20c5691a0fdf#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x693c54ccd3b50a00993345bc009e20c5691a0fdf#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (InitializableBaseERC20.sol, line 214) calls _permit (InitializablePermittable.sol, line 75), which builds the EIP-712 digest and recovers the signer with ecrecover (line 112); the recovered address must be non-zero and equal the owner named in the call (lines 119-122), then permit sets the allowance (line 234). approve (line 163) sets the caller's own allowance (line 171). Neither isValidSignature selector is in the code, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so the holder's signatures are refused; a delegated account still recovers. The proxy has an admin that can upgrade the implementation, which is not needed for the notice.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with real code: neither selector is in the implementation, and _permit has no such branch (lines 112-122).
- Ruled out: an unused implementation: this address is the proxy, and the pool has a supply of 5,000 LP tokens that has not changed since block 20,000,000, so the pool is initialised and holds state here; the dossier lists no call to it in the 90 days to the block.
- Ruled out: another signed function: the only recovery in the implementation source is in _permit.
- Ruled out: three other copies run the same code; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
