---
id: apxethsy-440d08d8-signed-shortcut-lost
format: 2
title: SY-apxETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x440d08d85cb12352dabac2971de81e9be702d239'
  name: ApxETHSY
  code: verified
  code_url: https://etherscan.io/address/0x440d08d85cb12352dabac2971de81e9be702d239#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: apx
  source: '0x440d08d85cb12352dabac2971de81e9be702d239'
  file: contracts/ApxETHSY.sol
  line: 34
  has: contract ApxETHSY is SYBase {
  says: the contract at this address is ApxETHSY, built on SYBase
  for:
  - what
- id: symbol
  source: '0x440d08d85cb12352dabac2971de81e9be702d239'
  file: contracts/ApxETHSY.sol
  line: 45
  has: '"SY-apxETH"'
  says: the token's symbol is set to SY-apxETH in the constructor
  for:
  - what
- id: inherit
  source: '0x440d08d85cb12352dabac2971de81e9be702d239'
  file: '@pendle/core-v2/contracts/core/StandardizedYield/SYBase.sol'
  line: 14
  has: abstract contract SYBase is IStandardizedYield, PendleERC20Permit,
  says: SYBase inherits the permit token PendleERC20Permit
  for:
  - what
- id: permit-body
  source: '0x440d08d85cb12352dabac2971de81e9be702d239'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20Permit.sol'
  line: 34
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x440d08d85cb12352dabac2971de81e9be702d239'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20Permit.sol'
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x440d08d85cb12352dabac2971de81e9be702d239'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20Permit.sol'
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x440d08d85cb12352dabac2971de81e9be702d239'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20.sol'
  lines:
  - 129
  - 131
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x440d08d85cb12352dabac2971de81e9be702d239'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x440d08d85cb12352dabac2971de81e9be702d239'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x440d08d85cb12352dabac2971de81e9be702d239'
  fn: totalSupply()(uint256)
  is: 4134287915594683381
  says: the token has a supply of about 4.13 SY-apxETH at the block, so it has holders
  for:
  - what
- id: paused
  call: '0x440d08d85cb12352dabac2971de81e9be702d239'
  fn: paused()(bool)
  is: false
  says: token transfers are not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-440d08d8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ApxETHSY (Pendle SY): permit is ECDSA only, beside approve for the caller; supply at the block,
    not paused. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed after
    one read; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder, no ERC-1271 (recover, match, no-1271); approve is direct (approve-body); supply and not paused (supply, paused)"
  claims: "49b54b34fa6b40bd2bed3e20f9028083e3023cd750dac1eb061c69ab33211aca"
related: []
---

## What happens

The SY-apxETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x440d08d85cb12352dabac2971de81e9be702d239#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x440d08d85cb12352dabac2971de81e9be702d239#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

ApxETHSY inherits SYBase, which inherits PendleERC20Permit. permit (PendleERC20Permit.sol, line 34) checks the deadline (line 43), consumes the holder's nonce, builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 49, which calls the ecrecover precompile through tryRecover) and requires it to equal the holder (line 50) before _approve sets the allowance. No pause, owner or other guard sits on this path, and transfers are not paused at the block. The supply is about 4.13 tokens at the block. approve (PendleERC20.sol, lines 129-131) sets the caller's own allowance. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: isValidSignature appears nowhere in the verified source, and the bytecode checks look for both selectors.
- Ruled out: another signed function: the only recovery the contract compiles is PendleERC20Permit's permit; OpenZeppelin's ERC20Permit is imported by the sources but not inherited.
- Ruled out: a fixed gas amount: Solidity's ecrecover in the ECDSA library forwards the gas it needs, so the higher price under EIP-8151 is paid from the caller's gas.
- Ruled out: a pause on permit: pause gates only token transfers (_beforeTokenTransfer with whenNotPaused), not permit or approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
