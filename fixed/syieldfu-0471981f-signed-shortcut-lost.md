---
id: syieldfu-0471981f-signed-shortcut-lost
format: 2
title: sYieldFU holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  name: sYieldFU
  code: verified
  code_url: https://etherscan.io/address/0x0471981fc0761f5190ba6aea4631808170a4ddc1#code
  copies: 1
  upgradeable: 'no'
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
  source: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  file: contracts/types/ERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  file: contracts/types/ERC20Permit.sol
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  file: contracts/types/ERC20Permit.sol
  lines:
  - 47
  - 56
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's only checks are the deadline, the nonce and the signature before it sets the allowance
  for:
  - what
- id: nonce
  source: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  file: contracts/types/ERC20Permit.sol
  line: 49
  has: _useNonce(owner)
  says: each permit consumes the holder's nonce
  for:
  - notes
- id: ecrecover
  source: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  file: contracts/cryptography/ECDSA.sol
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover directly, with all gas
  for:
  - what
- id: approve-body
  source: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  file: contracts/sYieldFUERC20.sol
  lines:
  - 203
  - 206
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-clear
  source: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  file: contracts/sYieldFUERC20.sol
  line: 109
  has: initializer = address(0);
  says: initialize clears the initializer, so a zero initializer slot means it ran
  for:
  - what
- id: no-1271
  bytecode: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-sel
  selector: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: staking
  call: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  fn: stakingContract()(address)
  is: '0x898f2063d72d0ed242e3007bc4c161461b53510c'
  says: 'the staking contract is set: the token was set up at this address'
  for:
  - what
- id: init-done
  storage: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  slot: '0x6'
  is: 0
  says: 'the initializer slot is zero: initialize ran'
  for:
  - what
- id: supply
  call: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  fn: totalSupply()(uint256)
  is: 5000000000000000
  says: the supply is the initial 5,000,000 sFU (9 decimals)
  for:
  - what
- id: staking-bal
  call: '0x0471981fc0761f5190ba6aea4631808170a4ddc1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x898f2063d72d0ed242e3007bc4c161461b53510c'
  is: 5000000000000000
  says: 'the staking contract holds the whole supply: no one else holds sFU'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0471981f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: sYieldFU: initialized, its staking contract holds the whole 5,000,000 supply; permit checked
    by ECDSA only, approve the direct twin, nothing pauses it. PQ-19 migration notice, INFORMATIONAL (was LOW),
    impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the owner (53-54), approve direct; initialized, staking holds the whole supply, as stated; no pause"
  claims: "80a30fe59531881f2be2a4e0bb189b05be99d6068613c40f56b18d6f5f4c0fa5"
related: []
---

## What happens

This staked token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. It is set up, but its staking contract holds the whole supply; permit has no pause and stays open. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0471981fc0761f5190ba6aea4631808170a4ddc1#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x0471981fc0761f5190ba6aea4631808170a4ddc1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-57) checks the deadline (47), consumes the holder's nonce (49), recovers the signer with the bundled ECDSA library (53; ecrecover at ECDSA.sol line 170 with all gas) and requires it to equal the owner named in the call (54) before _approve (56), which sYieldFU overrides to set _allowedValue (lines 242-249). approve (203-206), increaseAllowance and decreaseAllowance set the caller's own allowance directly. The contract has no owner, pause or phase: initialize (96-110) clears the initializer; stakingContract may only rebase and treasury may only change debt. Under EIP-8151 a holder whose account has real code recovers nothing; a 7702-delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature and the code holds neither 1626ba7e nor 20c13b0b.
- Ruled out: a fixed gas amount: the library calls ecrecover with all gas (ECDSA.sol line 170).
- Ruled out: another signed function: only permit calls the recovery; ECDSA.recover(bytes32,bytes) is never called.
- Ruled out: an implementation never set up: initialize ran here (initializer slot 0, staking contract 0x898f…510c set); that staking contract still holds all 5,000,000 sFU at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
