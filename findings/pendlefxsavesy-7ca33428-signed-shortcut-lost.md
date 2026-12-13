---
id: pendlefxsavesy-7ca33428-signed-shortcut-lost
format: 2
title: SY-fxSAVE holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ca334286e9519de99703ab49d4eff6e5559499f'
  name: PendleFXSaveSY
  code: verified
  code_url: https://etherscan.io/address/0xb99f2bfbbf3ffe8bc871f953146ea3dd306d067f#code
  proxy_of: '0xb99f2bfbbf3ffe8bc871f953146ea3dd306d067f'
  copies: 2
  family: f1d15d31508f97910661f97e82331253
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 751
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb99f2bfbbf3ffe8bc871f953146ea3dd306d067f'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0xb99f2bfbbf3ffe8bc871f953146ea3dd306d067f'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb99f2bfbbf3ffe8bc871f953146ea3dd306d067f'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-receiver
  source: '0xb99f2bfbbf3ffe8bc871f953146ea3dd306d067f'
  file: lib/pendle-sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the depositor's receiver
  for:
  - whose
- id: approve-call
  call: '0x7ca334286e9519de99703ab49d4eff6e5559499f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a direct approve succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-revert
  call: '0x7ca334286e9519de99703ab49d4eff6e5559499f'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature does not recover to the owner reverts
  for:
  - what
- id: no-1271
  bytecode: '0xb99f2bfbbf3ffe8bc871f953146ea3dd306d067f'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb99f2bfbbf3ffe8bc871f953146ea3dd306d067f'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: symbol
  call: '0x7ca334286e9519de99703ab49d4eff6e5559499f'
  fn: symbol()(string)
  is: SY-fxSAVE
  says: the token's symbol is SY-fxSAVE
  for:
  - what
- id: yield-token
  call: '0x7ca334286e9519de99703ab49d4eff6e5559499f'
  fn: yieldToken()(address)
  is: '0x7743e50f534a7f9f1791dde7dcd89f7783eefc39'
  says: the SY wraps fxSAVE
  for:
  - what
- id: held
  call: '0x7743e50f534a7f9f1791dde7dcd89f7783eefc39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7ca334286e9519de99703ab49d4eff6e5559499f'
  is: '4362634013686727199850217'
  says: the SY holds 4,362,634 fxSAVE
  for:
  - whose
- id: supply
  call: '0x7ca334286e9519de99703ab49d4eff6e5559499f'
  fn: totalSupply()(uint256)
  is: '4362634013686727199850217'
  says: 4,362,634 SY shares are outstanding, equal to the fxSAVE held
  for:
  - whose
- id: paused
  call: '0x7ca334286e9519de99703ab49d4eff6e5559499f'
  fn: paused()(bool)
  is: 'false'
  says: the SY is not paused
  for:
  - notes
- id: owner
  call: '0x7ca334286e9519de99703ab49d4eff6e5559499f'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the SY's owner
  for:
  - notes
- id: owner-nonce
  nonce: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: 1
  says: the owner has sent a transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ca33428, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-fxSAVE proxy (4,362,634 fxSAVE backing its shares): permit accepts only an ECDSA signature
    from the owner, no ERC-1271 path, and approve stays open by direct call; the owner''s pause stops transfers,
    not permit. A holder that takes real code loses only permit: INFORMATIONAL PQ-19 (re-rated from LOW). Author
    and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-recover and permit-cmp show an ECDSA check against the owner; approve takes the caller, so a direct approve stays open"
  claims: "a72cbe60cca2d71843e0b69ea3271895d8e9a5a1ef8d20382b5bdbee103206ab"
related: []
---

## What happens

This Pendle yield token (SY-fxSAVE) wraps fxSAVE for its holders and accepts a permit only when an ECDSA signature recovers to the owner named in the call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0xb99f2bfbbf3ffe8bc871f953146ea3dd306d067f#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes the caller.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy to PendleFXSaveSY 0xb99f2bfb. permit (PendleERC20PermitUpg.sol lines 36-55) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls ECDSA.recover and requires the result to equal owner, then sets the allowance. Neither SYBaseUpg, PendleERC4626UpgSYV2 nor PendleFXSaveSY overrides permit or approve, so these are the functions that run. approve (PendleERC20Upg.sol lines 144-148) sets the caller's own allowance with no signature. No path asks an owner with code through ERC-1271. Guards on the signed path at block 26,438,999: deadline and nonce only. The owner's pause (SYBaseUpg lines 170-178) blocks token transfers, not permit or approve; paused() is false. The supply cap is the maximum uint256. The SY holds 4,362,634 fxSAVE, equal to its total supply of shares, which deposit mints to each depositor's receiver. Owner 0x2ad631f7 and proxy admin owner 0x8119ec16 are contracts that have each sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls the precompile in Solidity with all remaining gas; the family lists no replay.
- Ruled out: the path closed: paused() is false and permit and approve do not go through the pause; a call to approve succeeds at the block, and a permit with a wrong signature reverts with ERC20Permit: invalid signature, so the check runs.
- Ruled out: an unused address: it holds 4,362,634 fxSAVE backing 4,362,634 SY shares, and 751 transactions called it in the 90 days to the block.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: copies: the study counts 2 addresses running this code; the dossier names no other, and I read none.
- Ruled out: project: no @author or copyright line in the verified source names a team; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
