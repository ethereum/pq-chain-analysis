---
id: synthax-wsynth-v0-2-test-0959f401-signed-shortcut-lost
format: 2
title: wSYNTH test wrapper permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval is lost for a holder that moves to real code; approve by direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0959f401540dfbcc7d88ec04ca44143f37fd06ec'
  name: Synthax_wSYNTH_V0_2_Test
  project: synthaxai
  code: verified
  code_url: https://etherscan.io/address/0x0959f401540dfbcc7d88ec04ca44143f37fd06ec#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct call, not a permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x0959f401540dfbcc7d88ec04ca44143f37fd06ec'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner, then approves
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0959f401540dfbcc7d88ec04ca44143f37fd06ec'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x0959f401540dfbcc7d88ec04ca44143f37fd06ec'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Wrapper.sol'
  lines:
  - 55
  - 66
  has: SafeERC20.safeTransferFrom(_underlying, sender, address(this), value);
  says: depositFor takes the user's underlying tokens and mints the same amount of wrapped tokens
  for:
  - what
  - whose
- id: withdraw
  source: '0x0959f401540dfbcc7d88ec04ca44143f37fd06ec'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Wrapper.sol'
  lines:
  - 71
  - 78
  has: _burn(_msgSender(), value);
  says: withdrawTo burns the caller's wrapped tokens and returns the underlying, so deposits belong to users
  for:
  - whose
- id: underlying
  call: '0x0959f401540dfbcc7d88ec04ca44143f37fd06ec'
  fn: underlying()(address)
  is: '0x4f0dbcf2fbf7be3db71e4b8a9a6bb9cf5aaac4a5'
  says: the wrapped token is 0x4f0d…c4a5
  for:
  - what
- id: underlying-name
  call: '0x4f0dbcf2fbf7be3db71e4b8a9a6bb9cf5aaac4a5'
  fn: name()(string)
  is: SynthaxAI Test
  says: the underlying token is SynthaxAI Test
  for:
  - what
- id: supply
  call: '0x0959f401540dfbcc7d88ec04ca44143f37fd06ec'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wSYNTH exist at the block
  for:
  - what
- id: held
  call: '0x4f0dbcf2fbf7be3db71e4b8a9a6bb9cf5aaac4a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0959f401540dfbcc7d88ec04ca44143f37fd06ec'
  is: '0'
  says: the wrapper holds none of the underlying token
  for:
  - what
- id: team
  source: '0x0959f401540dfbcc7d88ec04ca44143f37fd06ec'
  file: contracts/Synthax_wSYNTAX_V0_2_Test.sol
  line: 13
  has: https://synthaxai.xyz/
  says: the verified source names SynthaxAI's website as its project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0959f401, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Synthax wSYNTH test wrapper, ECDSA-only permit, no supply, but anyone can deposit. PQ-19, INFORMATIONAL.
    The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. Zero supply is read."
  claims: "3293dba0cdc0d1f7199804cfcd8a6fcd50506ca967f88d0ec2432a9b7fdf53eb"
related: []
---

## What happens

This test wrapper mints wSYNTH 1:1 for deposited SynthaxAI Test tokens and has no supply at this block. Its permit sets an allowance only when the ECDSA signer equals the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0959f401540dfbcc7d88ec04ca44143f37fd06ec#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes a direct call.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 59-64) recovers the EIP-712 signer with ECDSA.recover, reverts unless it equals owner, then sets the allowance. ECDSA.recover calls the ecrecover precompile and has no ERC-1271 branch. approve (ERC20.sol, lines 120-123) sets the caller's allowance with no signature, so a holder with real code keeps the same act. depositFor and withdrawTo (ERC20Wrapper.sol) mint and burn against the underlying token 0x4f0dbcf2fbf7be3db71e4b8a9a6bb9cf5aaac4a5 without any signature. At block 26,438,999 totalSupply is 0 and the wrapper holds none of the underlying, so no holder exists today; anyone can still deposit, so the path is not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit calls only ECDSA.recover (lines 59-64), which has no code-size branch.
- Ruled out: a closed path: no owner, pause or admin in the source (contract lines 34-46), and depositFor stays open to anyone.
- Ruled out: a rated issue: no fixed gas is given to the precompile (ECDSA.recover uses the high-level ecrecover) and no signature is checked later on another party's behalf.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
