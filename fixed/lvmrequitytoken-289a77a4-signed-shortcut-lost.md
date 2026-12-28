---
id: lvmrequitytoken-289a77a4-signed-shortcut-lost
format: 2
title: LVMR equity token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit checks only an ECDSA signature; a holder with real code loses it but can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  name: LVMREquityToken
  code: verified
  code_url: https://etherscan.io/address/0x289a77a4efe1d93df5b0bca379bc20fedf501b97#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give allowances with a direct approve call from any holder account that moves to real code; permit stops
  working for it.
evidence_level: source
checks:
- id: permit
  source: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: the token has the EIP-2612 permit function
  for:
  - what
- id: recover
  source: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpaused
  call: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000'
  says: the supply is 100,000 tokens
  for:
  - what
- id: bal-safe
  call: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  is: '50000000000000000000000'
  says: the admin Safe holds 50,000 tokens
  for:
  - what
- id: bal-treasury
  call: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd33eeaa14aada367c2e54b2da510c4bff530f570'
  is: '50000000000000000000000'
  says: the second deployment recipient holds 50,000 tokens
  for:
  - what
- id: admin-role
  call: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  is: true
  says: the Safe holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: safe-version
  call: '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin is a Safe 1.4.1
  for:
  - notes
- id: treasury-7702
  code: '0xd33eeaa14aada367c2e54b2da510c4bff530f570'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the second holder is an account with an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - notes
- id: mint-logs
  logs: '0x289a77a4efe1d93df5b0bca379bc20fedf501b97'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23313253
  to: 23313253
  count: 2
  says: the deployment minted to the two holders
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-289a77a4, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LVMREquityToken, an ERC-20 token with an ECDSA-only permit. PQ-19, INFORMATIONAL. Its two holders
    are a Safe and an account with an EIP-7702 delegation. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. Both holders' balances are read."
  claims: "237f411ca90ad183d79456cb2ff0e366eb0e0c96fd95ecbf9717fd27bc87b14c"
related: []
---

## What happens

Holders approve a spender by a signed permit or by calling approve themselves. Permit accepts only an ECDSA signature of the holder, so it fails once the holder's account has real code; an EIP-7702 delegation keeps working. The token is not paused; two addresses hold all 100,000 tokens.

## Evidence

- [permit](https://etherscan.io/address/0x289a77a4efe1d93df5b0bca379bc20fedf501b97#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x289a77a4efe1d93df5b0bca379bc20fedf501b97#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

LVMREquityToken inherits OpenZeppelin 5.0.2 ERC20Permit. permit (ERC20Permit.sol lines 44-67) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 61), reverts unless it equals the owner (line 62) and then sets the allowance (line 66). There is no ERC-1271 branch. ERC20.approve (lines 132-136) sets the caller's own allowance without a signature, so the act stays open by a direct call. Under EIP-8151 a holder whose account has real code no longer recovers, so only the signed path is lost. At the block the token is not paused, compliance enforcement is off, total supply is 100,000 tokens and the two deployment recipients hold 50,000 each: 0xfab8...7cc9, a Safe 1.4.1 that holds DEFAULT_ADMIN_ROLE, and 0xd33e...f570, an account with an EIP-7702 delegation. Neither has used permit (nonces 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: ERC20Permit.permit has none (lines 44-67).
- Ruled out: a rated finding: no gas amount is fixed (ECDSA.recover uses the precompile with all gas), and no signature another party holds is rechecked later; a permit is used once and the holder can always approve directly.
- Ruled out: the current holders breaking: the admin Safe is already a contract that cannot sign permit with ECDSA, and the treasury account holds an EIP-7702 delegation, which still recovers.
- Ruled out: a closed path: the token is not paused and permit is open to any holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
