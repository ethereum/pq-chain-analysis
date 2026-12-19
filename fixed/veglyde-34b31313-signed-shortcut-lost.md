---
id: veglyde-34b31313-signed-shortcut-lost
format: 2
title: veGlyde holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  name: veGlyde
  code: verified
  code_url: https://etherscan.io/address/0x34b3131310a6b83ffb0c699b6cc3a537ab51d907#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdb89a66fabe661557d4a1d27d6499479c7787b58'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  file: veGlyde.sol
  lines:
  - 769
  - 773
  has: 'require(signer != address(0) && signer == owner, "ERC20Permit: Invalid signature");'
  says: permit recovers the signer with ecrecover, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  source: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  file: veGlyde.sol
  lines:
  - 753
  - 762
  has: 'require(block.timestamp <= deadline, "Permit: expired deadline");'
  says: permit is public and its only guard before the signature is the deadline
  for:
  - what
- id: approve-body
  source: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  file: veGlyde.sol
  lines:
  - 1015
  - 1019
  has: _allowedValue[ msg.sender ][ spender ] = value;
  says: veGlyde's approve override sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  fn: name()(string)
  is: Staked Glyde
  says: the token's name on chain is Staked Glyde
  for:
  - what
- id: supply
  call: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  fn: totalSupply()(uint256)
  is: 10000000000000000
  says: the token has a supply of 10,000,000 (9 decimals)
  for:
  - what
- id: staking
  call: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  fn: stakingContract()(address)
  is: '0x49146e3e7b9113b8d1c9cb9ab2e1a376cf96d8e9'
  says: initialize was called and set the staking contract
  for:
  - what
- id: staking-bal
  call: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  fn: balanceOf(address)(uint256)
  args:
  - '0x49146e3e7b9113b8d1c9cb9ab2e1a376cf96d8e9'
  is: 10000000000000000
  says: the staking contract holds the whole supply
  for:
  - what
- id: circ
  call: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  fn: circulatingSupply()(uint256)
  is: 0
  says: no veGlyde is held outside the staking contract
  for:
  - what
- id: init
  call: '0x34b3131310a6b83ffb0c699b6cc3a537ab51d907'
  fn: initializer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: initialize has run and cannot run again
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-34b31313, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, INFORMATIONAL (was LOW); veGlyde initialized standalone token, permit ecrecover
    only, its own approve override stays; whole supply in the staking contract, none circulates; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit (veGlyde.sol:753-773) requires ecrecover == owner with only a deadline guard; approve (1015-1019) is the signature-free twin; no isValidSignature selector; owner has no code, nonce 76."
  claims: "66d73d3ad17c2f0889f6abf32c26811e40cbf374ea065d5eb28f844af755843b"
related: []
---

## What happens

The Staked Glyde (veGlyde) token lets a holder approve a spender by ECDSA-signed permit or by direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block no veGlyde circulates: its staking contract holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x34b3131310a6b83ffb0c699b6cc3a537ab51d907#code) recovers the signer with ecrecover and reverts unless it equals the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x34b3131310a6b83ffb0c699b6cc3a537ab51d907#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

veGlyde is a standalone rebasing token (an OHM-style staked token), not a proxy and not an implementation: its constructor sets the supply and initializer, and initialize (lines 893-904) was called, since initializer() reads zero and stakingContract() is set at the block. permit (ERC20Permit, lines 753-773) requires block.timestamp <= deadline, builds the EIP-712 digest with the owner's current nonce, calls ecrecover and requires the result to be non-zero and equal to owner; then it bumps the nonce and calls _approve, which veGlyde overrides (lines 1022-1025) to write _allowedValue. The approve that runs is veGlyde's override (lines 1015-1019), the most derived one, which writes _allowedValue[msg.sender][spender] with no signature; ERC20's approve at line 485 is overridden. The guards on permit are only the deadline, the nonce and the signer match; the contract has no pause and no owner gate on it, so the path is live. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the code. The owner (an account with no code, nonce 76) can only call setIndex and transfer ownership; nothing can change permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused implementation: this is not a proxy implementation; initialize was called (initializer() is zero, stakingContract() is set) and totalSupply() is 10,000,000 veGlyde at the block.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount to the precompile: permit uses Solidity's ecrecover, which passes all remaining gas.
- Ruled out: a closed path: permit has no pause or owner gate; only the signed deadline, the nonce and the signer match guard it.
- Ruled out: holders: circulatingSupply() is zero at the block, so every veGlyde sits in the staking contract; the card states it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
