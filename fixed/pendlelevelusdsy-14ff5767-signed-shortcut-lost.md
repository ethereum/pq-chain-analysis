---
id: pendlelevelusdsy-14ff5767-signed-shortcut-lost
format: 2
title: SY-lvlUSD holders whose accounts take real code lose permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14ff57675c9c34eeb9e1516ffda7cac6ed1b9748'
  name: PendleLevelUSDSY
  code: verified
  code_url: https://etherscan.io/address/0xd987fb1357a80b50620af31515ef6b18e74d50b4#code
  proxy_of: '0xd987fb1357a80b50620af31515ef6b18e74d50b4'
  copies: 2
  family: 98cb46d7d5bbb87c243e4c6dc61c22e5
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to use approve, not permit signatures, once their account takes real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0xd987fb1357a80b50620af31515ef6b18e74d50b4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to be the owner, and then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-only
  source: '0xd987fb1357a80b50620af31515ef6b18e74d50b4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, with no ERC-1271 fallback
  for:
  - action
  - evidence-1
  - what
- id: approve-direct
  source: '0xd987fb1357a80b50620af31515ef6b18e74d50b4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-not-on-approve
  source: '0xd987fb1357a80b50620af31515ef6b18e74d50b4'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause guards token movements, not approvals, so it does not close approve or permit
  for:
  - what
- id: in-use
  call: '0x14ff57675c9c34eeb9e1516ffda7cac6ed1b9748'
  fn: name()(string)
  is: SY Level USD
  says: the proxy is initialized as the SY Level USD token and answers through its implementation
  for:
  - what
- id: paused
  call: '0x14ff57675c9c34eeb9e1516ffda7cac6ed1b9748'
  fn: paused()(bool)
  is: false
  says: token movements are not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14ff5767, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY Level USD proxy: permit recovers with ECDSA only, beside approve for the caller; the
    pause guards transfers only, and transfers are not paused. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; confirmed. The refuter agreed after two reads; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only (permit-recover, ecdsa-only); approve direct and not paused by the pause (approve-direct, pause-not-on-approve); proxy in use (in-use)"
  claims: "b2c09635e86f86fac193263b363b7d7c52449004f950289967bea94727100b77"
related: []
---

## What happens

PendleLevelUSDSY, a yield token, lets a holder approve a spender by ECDSA signature (permit) or by calling approve. Once a holder's account takes real code, its permit signatures fail; approve still works, and an EIP-7702 delegation keeps permit. Transfers are not paused, and nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xd987fb1357a80b50620af31515ef6b18e74d50b4#code) requires the ECDSA-recovered address to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0xd987fb1357a80b50620af31515ef6b18e74d50b4#code) sets the caller's allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running PendleLevelUSDSY. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 139) and requires it to equal owner, then calls _approve. approve (PendleERC20Upg.sol, lines 144-148) calls _approve for msg.sender with no signature. _approve (lines 272-278) has no pause guard; the owner's pause (SYBaseUpg.sol, lines 170-178) guards only transfers, mints and burns through _beforeTokenTransfer, so it affects permit and approve alike.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit calls ECDSA.recover only (PendleERC20PermitUpg.sol line 51), and OpenZeppelin ECDSA has none.
- Ruled out: a lock: approve (PendleERC20Upg.sol lines 144-148) gives the same allowance by a direct call, so an owner with real code keeps the act.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 139).
- Ruled out: a pause that closes only the signed path: whenNotPaused sits on _beforeTokenTransfer (SYBaseUpg.sol line 178), not on _approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
