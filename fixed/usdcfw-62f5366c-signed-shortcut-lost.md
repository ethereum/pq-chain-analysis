---
id: usdcfw-62f5366c-signed-shortcut-lost
format: 2
title: USDCFW holders whose accounts take real code lose permit, and keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder whose account takes real code; the holder can still call
  approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62f5366c9e21a95326c461a098a408e034e017b3'
  name: USDCFW
  code: verified
  code_url: https://etherscan.io/address/0x62f5366c9e21a95326c461a098a408e034e017b3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc375a2899017de05aab6caa812154a3624f4849'
value:
  usd: 1906
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code, and let
  integrations fall back to it.
evidence_level: source
checks:
- id: recover
  source: '0x62f5366c9e21a95326c461a098a408e034e017b3'
  file: src/fira_bonding/erc20/FiraERC20Permit.sol
  lines:
  - 77
  - 78
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x62f5366c9e21a95326c461a098a408e034e017b3'
  file: src/fira_bonding/erc20/FiraERC20.sol
  lines:
  - 128
  - 130
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x62f5366c9e21a95326c461a098a408e034e017b3'
  fn: totalSupply()(uint256)
  is: '2118194777'
  says: the token has holders at the block
  for:
  - what
- id: unpaused
  call: '0x62f5366c9e21a95326c461a098a408e034e017b3'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-62f5366c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDCFW (verified FiraERC20Permit): permit accepts only an ECDSA signature recovering to the named
    owner (lines 77-78), no ERC-1271; approve (lines 128-130, no pause modifier) does the same act directly. Re-rated
    LOW -> INFORMATIONAL PQ-19. In use: supply 2,118,194,777 base units, not paused; holds about $1,906 USDC. Refuter
    agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA signer == owner (FiraERC20Permit.sol:77-78) and approve sets the caller's allowance directly (FiraERC20.sol:128-130); unpaused, supply 2,118,194,777"
  claims: "b9b5bd98fa04e6a8e353f7a1e57a1e829bbfcec4f51663e9861e4b897b4f1b86"
related: []
---

## What happens

USDCFW is a wrapped USDC token that lets a holder approve a spender by a signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x62f5366c9e21a95326c461a098a408e034e017b3#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

permit (FiraERC20Permit.sol, lines 66-81) builds the EIP-712 hash, recovers the signer with ECDSA.recover and requires it to equal the owner named in the call, then sets the allowance. There is no ERC-1271 branch. approve (FiraERC20.sol, lines 128-132) sets the allowance of msg.sender without a signature and has no pause modifier. The contract is not paused at the block and has a supply of 2,118,194,777 base units.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the source has no isValidSignature call.
- Ruled out: a pause blocking approve: paused() is false at the block, and approve has no pause modifier (lines 128-132).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
