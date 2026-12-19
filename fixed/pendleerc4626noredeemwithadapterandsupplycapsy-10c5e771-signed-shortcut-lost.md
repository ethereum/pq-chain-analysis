---
id: pendleerc4626noredeemwithadapterandsupplycapsy-10c5e771-signed-shortcut-lost
format: 2
title: SY-sNUSD holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10c5e7711eaddc1b6b64e40ef1976fc462666409'
  name: PendleERC4626NoRedeemWithAdapterAndSupplyCapSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x3afcfc40d40a21bfb9964787ae8a408c9feab1b3#code
  proxy_of: '0x3afcfc40d40a21bfb9964787ae8a408c9feab1b3'
  copies: 2
  family: df911827bc7947c1439dfddd2fe03f2a
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 384
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: recover
  source: '0x3afcfc40d40a21bfb9964787ae8a408c9feab1b3'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to be the owner, then approves
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x3afcfc40d40a21bfb9964787ae8a408c9feab1b3'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x3afcfc40d40a21bfb9964787ae8a408c9feab1b3'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Adapter/extensions/PendleERC4626NoRedeemWithAdapterAndSupplyCapSY.sol
  line: 7
  has: contract PendleERC4626NoRedeemWithAdapterAndSupplyCapSY
  says: the verified contract is Pendle's SY token
  for:
  - project
  - what
- id: symbol
  call: '0x10c5e7711eaddc1b6b64e40ef1976fc462666409'
  fn: symbol()(string)
  is: SY-sNUSD
  says: the token at this address is SY-sNUSD
  for:
  - what
- id: supply
  call: '0x10c5e7711eaddc1b6b64e40ef1976fc462666409'
  fn: totalSupply()(uint256)
  is: '62338260794045322079864'
  says: holders own about 62,338 SY tokens at the block
  for:
  - whose
- id: paused
  call: '0x10c5e7711eaddc1b6b64e40ef1976fc462666409'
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
- who: r-10c5e771, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY-sNUSD proxy: permit recovers with ecrecover (all gas), no ERC-1271; approve sets the same
    allowance and is not paused. Holds 62,338 sNUSD matching the SY supply, so users'' money. INFORMATIONAL PQ-19.
    Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner with no ERC-1271 path (PendleERC20PermitUpg.sol:51-52); approve sets the same allowance directly (PendleERC20Upg.sol:144-147)"
  claims: "cc6169e3038a80320c3f7bb7749dbb1199cb81b5834174d2a5b6e62b739bd4a3"
related: []
---

## What happens

Pendle's SY-sNUSD token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x3afcfc40d40a21bfb9964787ae8a408c9feab1b3#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x3afcfc40d40a21bfb9964787ae8a408c9feab1b3#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

The proxy runs PendleERC4626NoRedeemWithAdapterAndSupplyCapSY, which inherits PendleERC20PermitUpg. permit (lines 36-55) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 51), requires signer == owner (line 52) and calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner. approve (PendleERC20Upg lines 144-147) sets the same allowance for msg.sender with no signature and no pause guard. At the block the token is live: totalSupply is about 62,338 SY and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 51-52).
- Ruled out: a pause that closes the path: paused() is false at the block, and neither permit nor approve has a pause guard.
- Ruled out: an unused address: totalSupply is above zero at the block, so holders use it.
- Ruled out: a rated issue beside the notice: the dossier lists no replays, and the recovery goes through OpenZeppelin ECDSA with all gas forwarded, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
