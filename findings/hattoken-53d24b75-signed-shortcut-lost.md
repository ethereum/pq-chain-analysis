---
id: hattoken-53d24b75-signed-shortcut-lost
format: 2
title: HATToken permit and signed delegation stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed paths only by moving its account to real code; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53d24b75536fa7527158088107fa9d995d79773f'
  name: HATToken
  code: verified
  code_url: https://etherscan.io/address/0x53d24b75536fa7527158088107fa9d995d79773f#code
  copies: 2
  family: 9a47d6226311e536af678d58fb4ac910
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code, and to call approve
  or delegate.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x53d24b75536fa7527158088107fa9d995d79773f'
  file: contracts/HATToken.sol
  lines:
  - 233
  - 235
  has: 'require(signatory == owner, "HAT::permit: unauthorized");'
  says: permit calls ecrecover and requires the recovered address to equal owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-ecdsa
  source: '0x53d24b75536fa7527158088107fa9d995d79773f'
  file: contracts/HATToken.sol
  lines:
  - 308
  - 312
  has: return _delegate(signatory, delegatee);
  says: delegateBySig recovers the signer with ecrecover and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x53d24b75536fa7527158088107fa9d995d79773f'
  file: contracts/HATToken.sol
  lines:
  - 154
  - 166
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x53d24b75536fa7527158088107fa9d995d79773f'
  file: contracts/HATToken.sol
  lines:
  - 291
  - 293
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x53d24b75536fa7527158088107fa9d995d79773f'
  fn: name()(string)
  is: HATToken
  says: the token's name is HATToken
  for:
  - what
- id: supply
  call: '0x53d24b75536fa7527158088107fa9d995d79773f'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply is 0 at the block
  for:
  - what
- id: gov
  call: '0x53d24b75536fa7527158088107fa9d995d79773f'
  fn: governance()(address)
  is: '0x8854593674a3d8730450d9547e123da08c757542'
  says: governance is set to a non-zero address
  for:
  - what
- id: gov-threshold
  call: '0x8854593674a3d8730450d9547e123da08c757542'
  fn: getThreshold()(uint256)
  is: '3'
  says: the governance address is a contract with a threshold of 3
  for:
  - what
- id: gov-nonce
  call: '0x8854593674a3d8730450d9547e123da08c757542'
  fn: nonce()(uint256)
  is: '186'
  says: the governance contract has executed 186 transactions
  for:
  - what
- id: set-minter
  source: '0x53d24b75536fa7527158088107fa9d995d79773f'
  file: contracts/HATToken.sol
  lines:
  - 111
  - 124
  has: minters[_minter] = pendingMinters[_minter].seedAmount;
  says: governance sets a pending minter and confirms it after the timelock
  for:
  - what
- id: mint
  source: '0x53d24b75536fa7527158088107fa9d995d79773f'
  file: contracts/HATToken.sol
  lines:
  - 130
  - 134
  has: _mint(_account, _amount);
  says: a confirmed minter mints tokens up to its allowance
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-53d24b75, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: HATToken permit and delegateBySig ECDSA-only; approve and delegate open; supply
    0, governance Safe can add a minter. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hattoken-53d24b75-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "91c356ef874bc2713b77d46b0f2e9f6ec50e59faa530420e3f162b87cb4ea972"
related: []
---

## What happens

HATToken lets a holder set an allowance or delegate votes by an ECDSA signature, or directly with approve and delegate. No tokens exist at this date; its governance can still add a minter. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x53d24b75536fa7527158088107fa9d995d79773f#code) accept only an ECDSA signature; approve and delegate need none.

## Reviewer notes

### Mechanism

permit (HATToken.sol, lines 222-241) builds the EIP-712 digest with the owner's nonce, calls ecrecover, requires the result to be non-zero and equal to owner and the deadline not passed, then sets the allowance. delegateBySig (lines 304-313) recovers the signer, checks its nonce and the expiry, and delegates the signer's votes. Neither has an ERC-1271 branch. approve (lines 154-166) and delegate (lines 291-293) do the same acts for the caller with no signature. There is no pause flag or role check on either signed path; the only guards are the signature, the nonce and the deadline. At the block totalSupply is 0, so no holder exists; governance is 0x8854593674a3d8730450d9547e123da08c757542, a contract whose getThreshold returns 3 and nonce returns 186; setPendingMinter and confirmMinter (lines 111-124) let governance add a minter after the 12,000-block timelock, and mint (lines 130-134) then creates tokens up to the 500,000 cap.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: permit and delegateBySig have none (lines 222-241, 304-313).
- Ruled out: a fixed gas amount: both call ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a signature held and relied on later by another party: both use the signature in the same call.
- Ruled out: a path closed for good: totalSupply is 0 at the block, but governance, a live contract with nonce 186, can still set and confirm a minter, so holders can appear.
- Ruled out: a proxy or upgrade: the scaffold read no proxy slots and no upgrade selector; the code is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
