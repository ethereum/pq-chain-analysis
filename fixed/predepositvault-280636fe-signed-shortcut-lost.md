---
id: predepositvault-280636fe-signed-shortcut-lost
format: 2
title: GAIB vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code still approves by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x280636fe6a93d9de7b58617aeceab9742f5c9b7c'
  name: PreDepositVault
  project: gaib
  code: verified
  code_url: https://etherscan.io/address/0x280636fe6a93d9de7b58617aeceab9742f5c9b7c#code
  copies: 2
  family: 5cfbdd05bc7b74ada616db3092ea3ed4
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders by a direct call, not a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x280636fe6a93d9de7b58617aeceab9742f5c9b7c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x280636fe6a93d9de7b58617aeceab9742f5c9b7c'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 131
  has: address owner = _msgSender();
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x280636fe6a93d9de7b58617aeceab9742f5c9b7c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - what
- id: deposit
  source: '0x280636fe6a93d9de7b58617aeceab9742f5c9b7c'
  file: contracts/pre-vaults/gpdUSDS.sol
  lines:
  - 94
  - 97
  has: function deposit(uint256 assets, address receiver) public override returns (uint256)
  says: anyone can deposit the asset for shares, up to the deposit limit
  for:
  - what
  - whose
- id: name
  call: '0x280636fe6a93d9de7b58617aeceab9742f5c9b7c'
  fn: name()(string)
  is: GAIB Pre Deposit USDS
  says: the share token names GAIB
  for:
  - project
  - what
- id: supply
  call: '0x280636fe6a93d9de7b58617aeceab9742f5c9b7c'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block
  for:
  - what
  - whose
- id: withdraw-off
  call: '0x280636fe6a93d9de7b58617aeceab9742f5c9b7c'
  fn: withdrawEnabled()(bool)
  is: false
  says: withdrawals are switched off at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-280636fe, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the GAIB pre-deposit vault (verified) checks share permits
    only with ECDSA against the owner and never asks ERC-1271; a holder with real code can still approve directly.
    Idle at the block (0 shares, withdrawals off). The other copy 0xc750be51 gets its own row. Refuter agreed; no
    corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: permit accepts only an ECDSA signature from the owner with no ERC-1271 path, and approve gives the same allowance by a direct call. PQ-19 at INFORMATIONAL."
  claims: "e249e9b49d2b87cc9e26577b9992bee03a8bcfc452953ce1907e4441cddad72e"
related: []
---

## What happens

GAIB's pre-deposit vault issues gpdUSDS shares for USDS, and lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it. No shares exist and withdrawals are off.

## Evidence

- [permit](https://etherscan.io/address/0x280636fe6a93d9de7b58617aeceab9742f5c9b7c#code) recovers the signer with ECDSA and requires it to be the share owner; approve takes the caller as owner.

## Reviewer notes

### Mechanism

PreDepositVault (gpdUSDS.sol) is an ERC4626 vault on USDS with OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 44-67) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 61) and reverts unless it equals owner (line 62), then sets the allowance. approve (ERC20.sol, lines 127-131) sets the same allowance for msg.sender with no signature. The permit is the only signature check in the contract. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits revert; approve still works. State at block 26,438,999: totalSupply 0, totalAssets 0, withdrawEnabled false; deposit and mint are open up to maxDepositLimit (1,000,000 USDS). The single DEFAULT_ADMIN_ROLE and MANAGER_ROLE holder is 0x6716eec26c82a8a025cef05d301e0af8cb8da33d, an account without code that can toggle withdrawals (lines 43-46).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for share owners with code: permit calls ECDSA.recover only, and the isValidSignature selector is absent from the runtime code.
- Ruled out: a rated issue: nothing here is locked by the change; the direct approve call does the same act, and no gas amount is fixed for the recovery (OpenZeppelin ECDSA uses staticcall with all gas).
- Ruled out: the copy of this code at 0xc750be51838be51e1c87d81af346875c6196d2ef is another address with its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
