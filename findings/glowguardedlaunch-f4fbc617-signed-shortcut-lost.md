---
id: glowguardedlaunch-f4fbc617-signed-shortcut-lost
format: 2
title: GLW-BETA holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops only if a holder moves its own account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  name: GlowGuardedLaunch
  code: verified
  code_url: https://etherscan.io/address/0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a57a85b5162136026874aef76249af1f5149e5e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3146
impact: funds-locked
action: 'Tell holders to move their GLW-BETA out before their account takes any code: transfers then revert, and
  permit stops for real code.'
evidence_level: source
checks:
- id: recover
  source: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 141
  - 145
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: a holder can set the same allowance directly with approve
  for:
  - justification
  - what
- id: guard
  source: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  file: src/GuardedLaunch/Glow.GuardedLaunch.sol
  lines:
  - 154
  - 163
  has: _revertIfNotAllowlistedContract(from);
  says: every transfer that is not a mint checks sender and receiver against the contract rule
  for:
  - action
  - evidence-2
  - what
- id: iscontract
  source: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  file: src/GuardedLaunch/Glow.GuardedLaunch.sol
  lines:
  - 187
  - 204
  has: isContract := gt(extcodesize(_address), 0)
  says: an address with any code that is not allowlisted makes the transfer revert
  for:
  - action
  - evidence-2
  - what
- id: allowlist
  source: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  file: src/GuardedLaunch/Glow.GuardedLaunch.sol
  lines:
  - 113
  - 124
  has: allowlistedContracts[address(this)] = true;
  says: the allowlist is written in the constructor
  for:
  - action
  - evidence-2
  - what
- id: frozen
  call: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  fn: permanentlyFreezeTransfers()(bool)
  args: []
  is: 'false'
  says: transfers are not frozen at the block
  for:
  - what
- id: supply
  call: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  fn: totalSupply()(uint256)
  args: []
  is: '50835452496693121627603954'
  says: about 50.8 million GLW-BETA are held by holders at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4fbc617, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xf4fbc617 is GLW-BETA (GlowGuardedLaunch, verified): permit is ECDSA-only with no ERC-1271 path,
    so a holder whose account takes real code loses permit; approve stays open. Its guarded-launch transfer check
    already blocks any non-allowlisted account with code, a 7702 delegation included, and only the constructor writes
    the allowlist, so a holder that takes code is stuck: impact funds-locked, and the action says move tokens out
    first. PQ-19, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers by ECDSA only, no ERC-1271 (ERC20Permit.sol:62-67), approve remains (ERC20.sol:141-145), guard/allowlist/frozen checks ok: PQ-19 fits"
  claims: "6618f3c306b621be0f5adf4b2dfceeaaae2c3ed9437aae8bcf31a533884619d2"
related: []
---

## What happens

GLW-BETA lets a holder approve a spender by an ECDSA permit signature, or by calling approve itself. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Transfers to or from an account with any code, a delegation included, already revert unless it is allowlisted.

## Evidence

- [permit](https://etherscan.io/address/0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [_update](https://etherscan.io/address/0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6#code) reverts a transfer whose sender or receiver has code and is not on the allowlist set at deployment.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 45-68) hashes the EIP-712 message, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve. There is no ERC-1271 branch, so under EIP-8151 an owner whose account has real code cannot pass it; approve (ERC20, lines 141-145) sets the same allowance from msg.sender. GlowGuardedLaunch overrides _update (lines 154-163): unless transfers are permanently frozen (false at the block) or it is a mint, both from and to must be EOAs (extcodesize 0, lines 200-204) or allowlisted (lines 187-193). The allowlist is written only in the constructor (lines 113-124); no function changes it. So an account with any code, an EIP-7702 delegation included (its extcodesize is 23), cannot send or receive GLW-BETA today, whether or not EIP-8151 activates; an allowance it grants by approve cannot be spent with transferFrom either.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20Permit lines 45-68).
- Ruled out: a closed path: permanentlyFreezeTransfers is false at the block, and the address had about 3,100 calling transactions in the 90 days before it (dossier lead).
- Ruled out: a rated issue: permit is checked in the same call that uses it, and no fixed gas amount is given to the precompile; no replay fails for this code.
- Ruled out: an allowlist setter: allowlistedContracts is assigned only in the constructor (lines 113-124); Ownable adds only ownership transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
