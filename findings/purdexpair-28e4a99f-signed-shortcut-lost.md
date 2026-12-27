---
id: purdexpair-28e4a99f-signed-shortcut-lost
format: 2
title: PurDex LP holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works for
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28e4a99f69f82dc3623d3f22bd2c0858436a5385'
  name: PurDexPair
  code: verified
  code_url: https://etherscan.io/address/0xfb44e3c8e91f7d2021cdfca1de6fe9402e517411#code
  proxy_of: '0xfb44e3c8e91f7d2021cdfca1de6fe9402e517411'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts take real code to approve directly, or to have their wallet vouch for a permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfb44e3c8e91f7d2021cdfca1de6fe9402e517411'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the token holder
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xfb44e3c8e91f7d2021cdfca1de6fe9402e517411'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x28e4a99f69f82dc3623d3f22bd2c0858436a5385'
  fn: name()(string)
  is: PurDex LP
  says: the pair is initialized as the PurDex LP token
  for:
  - what
- id: supply
  call: '0x28e4a99f69f82dc3623d3f22bd2c0858436a5385'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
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
- who: r-28e4a99f, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The one live PurDex pair, a beacon proxy of 0xfb44e3c8: permit is ECDSA-only, approve stays open.
    No LP supply. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the pair's permit is ECDSA-only through the beacon's implementation; approve stays open; no LP supply at the block: PQ-19, INFORMATIONAL."
  claims: "f94961ce2f259a67c8571741f727ab7eed33e3606c3c0245395a85328b6bda92"
related: []
---

## What happens

This PurDex pair's LP token lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code no longer passes that check; an EIP-7702 delegation keeps working, and a direct approve stays open. No LP tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0xfb44e3c8e91f7d2021cdfca1de6fe9402e517411#code) recovers the signer with ECDSA and requires it to equal the holder; approve needs no signature.

## Reviewer notes

### Mechanism

The address is a beacon proxy; the beacon names the PurDexPair implementation. PurDexPair inherits ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover (line 71), requires signer == owner (line 72) and approves. There is no ERC-1271 branch. ERC20Upgradeable.approve (lines 141-145) sets the same allowance for msg.sender with no signature. At the block the pair is initialized (name() answers PurDex LP) and totalSupply() is 0, reserves 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 56-75 of ERC20PermitUpgradeable.sol).
- Ruled out: a fixed gas amount for the recovery: ECDSAUpgradeable.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: an unused implementation: this address is the proxy, initialized with name PurDex LP; the implementation itself is not the subject.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
