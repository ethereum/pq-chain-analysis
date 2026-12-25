---
id: glowguardedlaunch-f4fbc617-signed-shortcut-lost
format: 2
title: "GLW-BETA blocks accounts that have code"
status: confirmed
severity: INFORMATIONAL
justification: "The block is a code-size check. Vouching for permit does not make a transfer succeed."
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
unfixed: no-signature
action: "Move the tokens out before the account takes code: code cannot send or receive them."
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
  for: [justification, what, action, notes]
- id: guard
  source: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  file: src/GuardedLaunch/Glow.GuardedLaunch.sol
  lines:
  - 154
  - 163
  has: _revertIfNotAllowlistedContract(from);
  says: every transfer that is not a mint checks sender and receiver against the contract rule
  for: [action, evidence-2, what, justification, notes]
- id: iscontract
  source: '0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6'
  file: src/GuardedLaunch/Glow.GuardedLaunch.sol
  lines:
  - 187
  - 204
  has: isContract := gt(extcodesize(_address), 0)
  says: an address with any code that is not allowlisted makes the transfer revert
  for: [action, evidence-2, what, justification, notes]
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
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published code-size check blocks a transfer even if permit recovers."
  claims: "1216ca918960a7b1209fa2699a6ff870184f840f80b8fac1ca9eee6258fd3ea9"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "1216ca918960a7b1209fa2699a6ff870184f840f80b8fac1ca9eee6258fd3ea9"
related: []
---

## What happens

A permit can be vouched for, but every transfer still reverts when either side has code and is not on the deployment allowlist. Approving the token does not bypass that code-size check.

## Evidence

- [permit](https://etherscan.io/address/0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [_update](https://etherscan.io/address/0xf4fbc617a5733eaaf9af08e1ab816b103388d8b6#code) reverts a transfer whose sender or receiver has code and is not on the allowlist set at deployment.

## Reviewer notes

### Mechanism

permit recovers the owner with ECDSA. _update then checks extcodesize for both sides. The allowlist is set in the constructor and has no setter. Warm or cold recovery does not change that check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the code-size check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the transfer restriction against the amended EIP-8151.
- 2026-12-19: Read again under the #3455 ruling: the lock is the transfer's code-size check, not a 2,300-gas transfer; kept in findings/ with unfixed: no-signature.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

