---
id: pendlelytpoolsy-9845bbb5-signed-shortcut-lost
format: 2
title: SY Sierra permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9845bbb51d326fe4d5e7cbd47ce157a33d7936ef'
  name: PendleLytPoolSY
  code: verified
  code_url: https://etherscan.io/address/0xd3fef749e256289998b2afd03ab512b1dcdac1ff#code
  proxy_of: '0xd3fef749e256289998b2afd03ab512b1dcdac1ff'
  copies: 2
  family: b5ec25c8c92b70a243a69cfc8f99ae97
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3817
impact: liveness
action: Tell holders to use approve directly, not permit, once their account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x9845bbb51d326fe4d5e7cbd47ce157a33d7936ef'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d3fef749e256289998b2afd03ab512b1dcdac1ff'
  says: the proxy runs the PendleLytPoolSY implementation
  for:
  - what
- id: supply
  call: '0x9845bbb51d326fe4d5e7cbd47ce157a33d7936ef'
  fn: totalSupply()(uint256)
  is: '56536340576'
  says: the token is initialized and held
  for:
  - what
- id: permit-recover
  source: '0xd3fef749e256289998b2afd03ab512b1dcdac1ff'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xd3fef749e256289998b2afd03ab512b1dcdac1ff'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance over the holder's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0xd3fef749e256289998b2afd03ab512b1dcdac1ff'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9845bbb5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x9845bbb5 is the Pendle-named SY Sierra proxy (verified implementation, unpaused, nonzero supply):
    permit requires the ECDSA-recovered signer to equal the owner, with no ERC-1271 path, so a holder whose account
    takes real code loses permit; approve stays open. Its SIERRA balance equals the SY supply, so the money is the
    holders''. PQ-19, INFORMATIONAL (re-rated from LOW); project left empty. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA and requires signer==owner with no ERC-1271 branch (PendleERC20PermitUpg.sol:51-52) while approve sets the caller's allowance unsigned (PendleERC20Upg.sol:144-147): PQ-19 fits"
  claims: "2eb421a5d9bf287d9f2df9061f2a63e062911aef46a0554b561c8fec2c4496d4"
related: []
---

## What happens

SY Sierra, a Pendle yield token wrapper, lets a holder grant an allowance with an ECDSA-signed permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0xd3fef749e256289998b2afd03ab512b1dcdac1ff#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy to PendleLytPoolSY. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 Permit hash, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile with all gas forwarded) and requires signer == owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's own allowance without a signature, so the same act stays open by a direct call. At block 26,438,999 the token is unpaused and has a supply of 56,536,340,576 base units.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: unused implementation: this address is the proxy itself, initialized (name SY Sierra, non-zero supply, unpaused).
- Ruled out: a rechecked signature: a permit is consumed when submitted (nonce incremented), nobody relies on it later.
- Ruled out: copies: the family has a second address; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
