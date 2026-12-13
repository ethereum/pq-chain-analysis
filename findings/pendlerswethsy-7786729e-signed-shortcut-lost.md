---
id: pendlerswethsy-7786729e-signed-shortcut-lost
format: 2
title: SY-rswETH holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for accounts with real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9'
  name: PendleRswETHSY
  code: verified
  code_url: https://etherscan.io/address/0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 599
impact: liveness
action: Tell SY-rswETH holders to call approve directly once their accounts take real code, as permit then refuses
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-require
  source: '0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 50
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner before the allowance is set
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: mint-receiver
  source: '0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 52
  has: _mint(receiver, amountSharesOut);
  says: deposit mints SY shares to the depositor's receiver
  for:
  - what
  - whose
- id: holds-rsweth
  call: '0xfae103dc9cf190ed75350761e95403b7b8afa6c0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9'
  is: '522641584149002520343'
  says: the contract holds 522.64 rswETH
  for:
  - what
  - whose
- id: supply
  call: '0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9'
  fn: totalSupply()(uint256)
  is: '522641584149002520343'
  says: the SY shares users hold equal the rswETH held
  for:
  - whose
- id: not-paused
  call: '0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7786729e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: Pendle SY-rswETH permit recovers by ECDSA and requires the holder (PendleERC20Permit.sol
    49-52), no ERC-1271 path; approve needs no signature and pause blocks only transfers. 522.64 rswETH of users''
    deposits, nothing locked. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder (PendleERC20Permit 49-52), no 1271; approve open; live: paused() false and pause gates transfers only"
  claims: "4d2eda0536650889770f435e6edcc212cda11623388da88cb0310568cd97da6d"
related: []
---

## What happens

SY-rswETH is a share token backed by the rswETH users deposit, and its permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; approve by a direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x7786729eee8b9d30fe7d91fdff23a0f1d0c615d9#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 49), requires signer == owner (line 50) and calls _approve. approve (PendleERC20.sol, lines 129-133) calls _approve for msg.sender with no signature. Neither PendleRswETHSY nor SYBase overrides permit or approve, so these are the functions that run. There is no ERC-1271 branch. At block 26,438,999 the contract is not paused (pause only gates transfers through _beforeTokenTransfer, not permit or approve), holds 522.64 rswETH, equal to its total supply of SY shares, and its owner is a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the source has no isValidSignature call and the code has no 0x1626ba7e selector.
- Ruled out: a dormant or closed signed path: paused() is false at the block, and the pause gates transfers only, not permit.
- Ruled out: an override of permit or approve in PendleRswETHSY or SYBase: neither file defines them.
- Ruled out: a project slug: no @author or copyright line in the verified source names the team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
