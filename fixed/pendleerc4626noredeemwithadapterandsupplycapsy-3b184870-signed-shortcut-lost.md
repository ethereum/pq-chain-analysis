---
id: pendleerc4626noredeemwithadapterandsupplycapsy-3b184870-signed-shortcut-lost
format: 2
title: SY-sUSDx holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account has real code; approve by direct call still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b184870f40ca026341593cedb37ab09e611e928'
  name: PendleERC4626NoRedeemWithAdapterAndSupplyCapSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xf8c35025635996ce1fcfb0f37984c82d486760b4#code
  proxy_of: '0xf8c35025635996ce1fcfb0f37984c82d486760b4'
  copies: 6
  family: f7afb8e18ccab3d6ae7b0a1b1c1dacd9
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4215
impact: liveness
action: Tell holders to use a direct approve call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf8c35025635996ce1fcfb0f37984c82d486760b4'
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
  source: '0xf8c35025635996ce1fcfb0f37984c82d486760b4'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's own allowance
  for:
  - whose
- id: approve
  source: '0xf8c35025635996ce1fcfb0f37984c82d486760b4'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: name
  call: '0x3b184870f40ca026341593cedb37ab09e611e928'
  fn: name()(string)
  is: SY Staked USDx
  says: the token's name at the block
  for:
  - what
- id: not-paused
  call: '0x3b184870f40ca026341593cedb37ab09e611e928'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: team
  source: '0xf8c35025635996ce1fcfb0f37984c82d486760b4'
  file: lib/pendle-sy/contracts/core/StandardizedYield/implementations/Adapter/extensions/supplyCap/PendleERC4626NoRedeemWithAdapterAndSupplyCapSY.sol
  line: 7
  has: contract PendleERC4626NoRedeemWithAdapterAndSupplyCapSY
  says: the verified implementation is Pendle's standardized-yield token code
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b184870, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x3b184870 is a Pendle SY proxy for Staked USDx (implementation 0xf8c3…60b4, verified): permit
    accepts only an ECDSA signature recovering to the owner (PendleERC20PermitUpg.sol lines 51-52), with no ERC-1271
    path, so a holder whose account takes real code loses permit. Direct approve stays open, and the token is not
    paused. PQ-19, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA only and requires signer==owner (PendleERC20PermitUpg.sol:51-52) beside direct approve (PendleERC20Upg.sol:144-146): PQ-19 holds; all checks ok, no duplicate"
  claims: "d890c13efb3825e81ed98ce66fe24e649245137449036a583e15092bb8f78204"
related: []
---

## What happens

This Pendle token, SY Staked USDx, lets a holder approve a spender with a permit signed in ECDSA, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and direct approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xf8c35025635996ce1fcfb0f37984c82d486760b4#code) recovers the signer with ECDSA and requires it to be the owner; no ERC-1271 path.
- [approve](https://etherscan.io/address/0xf8c35025635996ce1fcfb0f37984c82d486760b4#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to PendleERC4626NoRedeemWithAdapterAndSupplyCapSY. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 hash, recovers the signer with OpenZeppelin ECDSA.recover (line 51), requires signer == owner (line 52) and calls _approve(owner, spender, value). approve (PendleERC20Upg.sol, lines 144-148) calls _approve with msg.sender, no signature. Neither is gated by the pause (only _beforeTokenTransfer is whenNotPaused, SYBaseUpg.sol line 178); paused() is false at the block. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; approve is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55); this is the only ECDSA recovery in the implementation's own source.
- Ruled out: a dormant contract: paused() is false and the token has 16.0M units of supply at the block.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity, which forwards all gas.
- Ruled out: a replay failing under EIP-8151 alone: the dossier lists no replays and no recoveries for this code.
- Ruled out: other copies: the dossier says 6 addresses share this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
