---
id: pendleerc4626sy-0a26e7ab-signed-shortcut-lost
format: 2
title: SY-oETH holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders whose accounts take real code; they can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a26e7ab5c554232314a8d459eff0ede72333f08'
  name: PendleERC4626SY
  code: verified
  code_url: https://etherscan.io/address/0x0a26e7ab5c554232314a8d459eff0ede72333f08#code
  copies: 2
  family: cbd7292d7a58b0e3e4c89d30e48bb425
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders to approve with a direct approve call, not a permit signature, once their accounts take real
  code.
evidence_level: source
checks:
- id: name
  call: '0x0a26e7ab5c554232314a8d459eff0ede72333f08'
  fn: symbol()(string)
  is: SY-oETH
  says: the token at this address is SY-oETH
  for:
  - what
- id: recover
  source: '0x0a26e7ab5c554232314a8d459eff0ede72333f08'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0a26e7ab5c554232314a8d459eff0ede72333f08'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: set-allowance
  source: '0x0a26e7ab5c554232314a8d459eff0ede72333f08'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 56
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's own allowance
  for:
  - evidence-1
  - what
  - whose
- id: approve
  source: '0x0a26e7ab5c554232314a8d459eff0ede72333f08'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 135
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x0a26e7ab5c554232314a8d459eff0ede72333f08'
  fn: paused()(bool)
  is: false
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
- who: r-0a26e7ab, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: permit recovers with ECDSA, requires the named owner and sets that owner's allowance; approve sets the caller's allowance with no signature; symbol() reads SY-oETH and the token is not paused."
  claims: "68a44158f005b7a1d6e180e8b4d2b37911987affcdf039de63367dcff1add830"
related: []
---

## What happens

This SY-oETH token lets a holder grant an allowance by an ECDSA-signed permit, checked against the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x0a26e7ab5c554232314a8d459eff0ede72333f08#code) recovers the signer with ECDSA and requires it to equal the owner before setting the allowance.
- [approve](https://etherscan.io/address/0x0a26e7ab5c554232314a8d459eff0ede72333f08#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 53), requires signer == owner (line 54) and calls _approve(owner, spender, value) (line 56). There is no ERC-1271 branch. approve (PendleERC20.sol, lines 135-138) calls the same _approve for msg.sender. The pause in SYBase guards token transfers (_beforeTokenTransfer whenNotPaused), not approvals; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-57), so a holder with real code loses permit.
- Ruled out: a break with nobody migrating: ECDSA.recover uses the ecrecover builtin, which forwards all gas, and the dossier lists no replays for this code.
- Ruled out: a paused or dead token: paused() is false and totalSupply is about 18.97 tokens at the block; the dossier counts 10 calls in the last 90 days.
- Ruled out: the other copy of this code: it is a separate address with its own state and is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
