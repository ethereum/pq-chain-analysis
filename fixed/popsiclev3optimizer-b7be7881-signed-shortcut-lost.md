---
id: popsiclev3optimizer-b7be7881-signed-shortcut-lost
format: 2
title: Vault share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder with real code still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7be788116cab88a40db198c295c2b9390aee566'
  name: PopsicleV3Optimizer
  code: verified
  code_url: https://etherscan.io/address/0xb7be788116cab88a40db198c295c2b9390aee566#code
  copies: 27
  family: d44dd8cfb0160894ef9194481805eff1
  upgradeable: 'no'
value:
  usd: 100
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell share holders who move their accounts to real code to approve by a direct call; permit stops for them.
evidence_level: source
checks:
- id: permit
  source: '0xb7be788116cab88a40db198c295c2b9390aee566'
  file: PopsicleV3Optimizer.sol
  lines:
  - 1579
  - 1580
  has: require(signer == owner, "IS");
  says: permit recovers the signer with ECDSA and requires it to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb7be788116cab88a40db198c295c2b9390aee566'
  file: PopsicleV3Optimizer.sol
  lines:
  - 1359
  - 1360
  has: _approve(_msgSender(), spender, amount);
  says: a holder can approve by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb7be788116cab88a40db198c295c2b9390aee566'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: supply-before
  call: '0xb7be788116cab88a40db198c295c2b9390aee566'
  fn: totalSupply()(uint256)
  args: []
  is: '5295541626269975000000'
  at: 18000000
  says: shares existed earlier
  for:
  - what
- id: not-paused
  storage: '0xb7be788116cab88a40db198c295c2b9390aee566'
  slot: '0x10'
  is: '0x00000000000105dfe805b9a0cef328a63a9553801c156749fdfade99fea40264'
  says: the pause byte is 0 and initialized is 1, so deposit is open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7be7881, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PopsicleV3Optimizer (verified, its own code): permit recovers with the ecrecover builtin and
    requires the owner (lines 1579-1580), with no ERC-1271 path, while approve and increaseAllowance need no signature.
    A holder whose account takes real code loses only permit: a migration notice (PQ-19), re-rated from the old
    LOW to INFORMATIONAL. Dormant: no shares exist at the block (about 5,295 at block 18,000,000), though deposits
    are still open (initialized, not paused); the RecoverLib.sol00 of WBTC held equals its protocol fees, so whose
    stays empty. This address only, not its 26 copies. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner with no ERC-1271 branch (PopsicleV3Optimizer.sol:1579-1580) and approve stays a direct call (1359-1360); supply and pause byte read as stated"
  claims: "3625f8fc759eea6d169d517e460c768a87c5ed64fb17b4291109ed105bbf68b0"
related: []
---

## What happens

This vault's shares can be approved by an ECDSA-signed permit, which must recover the holder named in the call. A holder whose account takes real code loses permit but can still approve directly; an EIP-7702 delegation keeps working. No shares exist at this block, though deposits are open.

## Evidence

- [permit](https://etherscan.io/address/0xb7be788116cab88a40db198c295c2b9390aee566#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes a direct call.

## Reviewer notes

### Mechanism

permit (lines 1562-1583) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and requires signer == owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (lines 1359-1361) sets the caller's allowance directly, so the act stays open by a direct call. totalSupply is 0 at block 26,438,999 (it was about 5,295 shares at block 18,000,000); the pause flag (byte 27 of slot 16) is 0 and initialized is set, so deposit is open and new shares can be minted. Governance is an EOA with nonce 773.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: an ERC-1271 path in permit: none (lines 1562-1583).
- Ruled out: a locked deposit or withdrawal: neither needs a signature (withdraw at line 2297 burns the caller's shares).
- Ruled out: the vault paused: slot 16's pause byte is 0 at the block.
- Ruled out: 26 other addresses run this code; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
