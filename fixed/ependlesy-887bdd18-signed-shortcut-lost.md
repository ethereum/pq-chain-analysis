---
id: ependlesy-887bdd18-signed-shortcut-lost
format: 2
title: SY-ePendle holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder who moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x887bdd18d042a85b9c702698efe71e1c38d5c868'
  name: EPendleSY
  code: verified
  code_url: https://etherscan.io/address/0x887bdd18d042a85b9c702698efe71e1c38d5c868#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell SY-ePendle holders to approve spenders by direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x887bdd18d042a85b9c702698efe71e1c38d5c868'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20Permit.sol'
  lines:
  - 53
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x887bdd18d042a85b9c702698efe71e1c38d5c868'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20.sol'
  lines:
  - 135
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-mint
  source: '0x887bdd18d042a85b9c702698efe71e1c38d5c868'
  file: '@pendle/core-v2/contracts/core/StandardizedYield/SYBase.sol'
  lines:
  - 52
  - 59
  has: _mint(receiver, amountSharesOut);
  says: deposit takes the user's tokens and mints shares to the receiver
  for:
  - what
  - whose
- id: supply
  call: '0x887bdd18d042a85b9c702698efe71e1c38d5c868'
  fn: totalSupply()(uint256)
  is: '12884169408711543845301'
  says: 12,884 shares are outstanding at the block
  for:
  - whose
- id: permit-sel
  selector: '0x887bdd18d042a85b9c702698efe71e1c38d5c868'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - evidence-1
- id: approve-sel
  selector: '0x887bdd18d042a85b9c702698efe71e1c38d5c868'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - evidence-2
- id: not-paused
  call: '0x887bdd18d042a85b9c702698efe71e1c38d5c868'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-887bdd18, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SY-ePendle token: permit (PendleERC20Permit.sol 53-54) accepts only the owner''s ECDSA signature
    with no ERC-1271 path; approve (PendleERC20.sol 135-138) sets the same allowance by direct call. A holder whose
    account takes real code loses permit only. Re-rated LOW to INFORMATIONAL PQ-19. Not upgradeable (EIP-1967 slot
    empty, no upgrade function); not paused, 12,884 shares outstanding. Project left empty: the Pendle SY base does
    not name the team. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: permit recovers with ECDSA and requires the holder, approve is direct, deposits mint shares. INFORMATIONAL PQ-19 fits."
  claims: "84358f02cb61876881a5aa5b56f87d30e9e95e7e1c71a0963bc9b1c0d4e2ca41"
related: []
---

## What happens

SY-ePendle is a share token for deposited ePendle. Its permit sets an allowance only when an ECDSA signature recovers the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x887bdd18d042a85b9c702698efe71e1c38d5c868#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x887bdd18d042a85b9c702698efe71e1c38d5c868#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

SYBase inherits PendleERC20Permit. permit (PendleERC20Permit.sol lines 36-57) builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile, all gas forwarded) and requires signer == owner, then calls _approve. approve (PendleERC20.sol lines 135-138) calls _approve for msg.sender. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts with an invalid signature; a direct approve from the same account sets the allowance. Nothing is locked: deposit, redeem and transfer take no signature. At the block the token is not paused and has 12,884 shares outstanding; the owner is a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 36-57).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a pause that closes the path: paused() is false at the block, and the pause hook guards transfers, not approvals.
- Ruled out: a rechecked signature: a permit is consumed when it is submitted; nobody holds it to check later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
