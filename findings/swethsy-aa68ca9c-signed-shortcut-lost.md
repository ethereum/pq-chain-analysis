---
id: swethsy-aa68ca9c-signed-shortcut-lost
format: 2
title: SY swETH holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves its own account to real code; a direct approve call still grants
  the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  name: SwETHSY
  code: verified
  code_url: https://etherscan.io/address/0xaa68ca9c69a4ff22203ce189ce4448d7401875e8#code
  copies: 1
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 76
impact: liveness
action: Tell holders to call approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20Permit.sol'
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 message with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20Permit.sol'
  lines:
  - 54
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call, then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20.sol'
  lines:
  - 135
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notpaused
  call: '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: mint
  source: '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  file: '@pendle/core-v2/contracts/core/StandardizedYield/SYBase.sol'
  line: 58
  has: _mint(receiver, amountSharesOut);
  says: a deposit mints shares to the depositor's receiver
  for:
  - what
  - whose
- id: burn
  source: '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  file: '@pendle/core-v2/contracts/core/StandardizedYield/SYBase.sol'
  line: 78
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the caller's own shares
  for:
  - whose
- id: payout
  source: '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  file: contracts/SwETHSY.sol
  line: 42
  has: _transferOut(swETH, receiver, amountSharesToRedeem);
  says: redeem pays out one swETH per share burned
  for:
  - what
  - whose
- id: swbal
  call: '0xf951e335afb289353dc249e82926178eac7ded78'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  is: '197437254231088978076'
  says: the contract holds 197.44 swETH
  for:
  - what
  - whose
- id: supply
  call: '0xaa68ca9c69a4ff22203ce189ce4448d7401875e8'
  fn: totalSupply()(uint256)
  is: '197437254231088978076'
  says: 197.44 SY shares are outstanding, equal to the swETH held
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aa68ca9c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY swETH: permit accepts only the holder''s ECDSA signature, with no ERC-1271 path, guarded
    by deadline and nonce; pausing blocks only transfers and paused() is false; approve still works directly. Confirmed
    INFORMATIONAL PQ-19, live. whose users: it holds 197.437 swETH, exactly its SY share supply. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (PendleERC20Permit.sol:53-54), approve (PendleERC20.sol:135) does the same act directly; path live, paused() false"
  claims: "d2b58ece8efbe5fc62ed838ba516bce6d35f9c3547ef841f4e22c076aebda444"
related: []
---

## What happens

SY swETH holds 197.44 swETH for 197.44 shares owed to depositors. Its permit is live (the token is not paused) and grants an allowance only on the holder's ECDSA signature. A holder whose account takes real code loses permit; a direct approve still works, as does permit with an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xaa68ca9c69a4ff22203ce189ce4448d7401875e8#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0xaa68ca9c69a4ff22203ce189ce4448d7401875e8#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline, hashes the EIP-712 Permit struct with the owner's next nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 53), requires signer == owner (line 54) and calls _approve. Its guards are the deadline, the nonce and the signature; the pause of SYBase acts only on transfers (_beforeTokenTransfer, lines 196-200) and is off at the block. approve (PendleERC20.sol, line 135) sets the caller's own allowance with no signature. The contract holds swETH equal to its share supply: deposit mints shares to the receiver (SYBase line 58), redeem burns the caller's shares (line 78) and pays swETH out (SwETHSY line 42).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 53-54); a signer with code is not asked, ECDSA only.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery and the dossier lists no replays for this code.
- Ruled out: a closed path: paused() is false at the block, and the pause does not gate permit or approve in any case.
- Ruled out: unused implementation: the address is not a proxy and has 197.44 SY shares outstanding and 76 calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
