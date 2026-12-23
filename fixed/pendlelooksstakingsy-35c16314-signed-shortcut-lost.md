---
id: pendlelooksstakingsy-35c16314-signed-shortcut-lost
format: 2
title: SY LOOKS Staking holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder moving its account to real code loses permit only; a direct approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  name: PendleLooksStakingSY
  code: verified
  code_url: https://etherscan.io/address/0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of permit before moving a holder's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 145
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pausegate
  source: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 200
  - 204
  has: whenNotPaused
  says: the pause guards only the token-transfer hook, not permit
  for:
  - what
- id: paused
  call: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: nolegacy
  selector: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: mint
  source: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 58
  has: _mint(receiver, amountSharesOut);
  says: a deposit mints SY shares to the depositor's receiver
  for:
  - whose
- id: shares
  call: '0x3ab16af1315dc6c95f83cbf522fecf98d00fd9ba'
  fn: userInfo(address)(uint256)
  args:
  - '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  is: '9063948606560875663511'
  says: the SY holds 9,063.95 shares in the LOOKS staking contract
  for:
  - whose
- id: supply
  call: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  fn: totalSupply()(uint256)
  is: '9063948606560875663511'
  says: holders own 9,063.95 SY shares in total
  for:
  - whose
- id: lastuse
  logs: '0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26124289
  to: 26126288
  count: 1
  says: the token emitted one Transfer in blocks 26,124,289 to 26,126,288
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35c16314, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f0bc61c7c80f283280044e56e6cc856aca3825905b5480c9c52c871eb0fa47a1"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA permit signature or by calling approve itself. Permit is live: no pause guards it, and the pause, off at the block, stops only transfers. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes a direct call.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 53) and requires it to equal owner (line 54) before _approve. No ERC-1271 branch exists. approve (PendleERC20.sol, lines 145-149) sets the allowance of msg.sender with no signature. The Pausable flag gates only _beforeTokenTransfer (SYBase.sol, lines 200-204: transfers, mints and burns), not permit or approve; paused() is false at the block. Deposits mint SY shares to the receiver (SYBase.sol line 58); the SY's share balance in the LOOKS staking contract equals its total supply at the block. A Transfer was emitted at block 26,125,288.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (PendleERC20Permit.sol, lines 47-56), and the runtime code has no isValidSignature selector.
- Ruled out: a closed path: permit has only a deadline check, and the pause (false at the block) does not reach it.
- Ruled out: a rated issue: the recovery forwards all gas through OpenZeppelin ECDSA, and the dossier lists no replay that fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
