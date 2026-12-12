---
id: pendlesfrxethsy-eb83006b-signed-shortcut-lost
format: 2
title: SY-sfrxETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  name: PendleSfrxEthSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xeb83006b0aaddd15ad8afbebe2f4e0937f210673#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 36
  - 45
  has: function permit(
  says: permit is defined here and checks the deadline
  for:
  - evidence-1
  - what
- id: recover
  source: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 53
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to equal the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 135
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  fn: symbol()(string)
  is: SY-sfrxETH
  says: the token's symbol is SY-sfrxETH
  for:
  - what
- id: supply
  call: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  fn: totalSupply()(uint256)
  is: '1247370909115400209'
  says: holders hold 1.247 SY-sfrxETH
  for:
  - what
  - whose
- id: held
  call: '0xac3e018457b222d93114458476f3e3416abbe38f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  is: '1247370909115400209'
  says: the contract holds sfrxETH equal to the token's supply
  for:
  - what
  - whose
- id: mint
  source: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 52
  - 58
  has: _mint(receiver, amountSharesOut);
  says: deposit takes the holder's tokens and mints shares to the receiver, so the backing is the holders'
  for:
  - whose
- id: not-paused
  call: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: team
  source: '0xeb83006b0aaddd15ad8afbebe2f4e0937f210673'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/PendleSfrxEthSY.sol
  line: 10
  has: contract PendleSfrxEthSY is SYBase {
  says: the verified source names the contract as Pendle's
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb83006b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Pendle SY-sfrxETH permit is ECDSA only, approve remains and the pause does
    not gate it; whose users; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SY-sfrxETH holders whose accounts take real code lose permit: all 12 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers this issue"
  claims: "5218a5b9e0538399c401a9c71ce343b0b7799ba180d198c2ed87e2bad6966990"
related: []
---

## What happens

Pendle's SY-sfrxETH token, backed by the sfrxETH it holds, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xeb83006b0aaddd15ad8afbebe2f4e0937f210673#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xeb83006b0aaddd15ad8afbebe2f4e0937f210673#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline, consumes the holder's nonce, recovers the signer with ECDSA.recover (line 53) and requires it to equal the holder (line 54) before _approve. approve (PendleERC20.sol, lines 135-139) sets the caller's own allowance. Neither path has a pause guard: the owner's pause (SYBase.sol, lines 188-200) stops transfers through _beforeTokenTransfer, not approvals, and paused() is false. The path is live: its only guards are the deadline, the nonce and the signer match, and nothing an owner sets can close or reopen it. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The contract holds sfrxETH equal to its supply, minted by deposit (SYBase.sol, line 58) to holders, so the backing is the holders' money.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 36-57).
- Ruled out: a pause that closes permit: permit and approve call _approve, which has no pause guard; paused() is false, and pause only stops transfers.
- Ruled out: another signed function: no other function in the source recovers a signature.
- Ruled out: a gas issue: the dossier lists no replays for this code; the only recovery on record (block 20,790,965) went through a third-party multicall and is not cited.
- Ruled out: an unused address: totalSupply() is 1,247,370,909,115,400,209 and the contract holds the same amount of sfrxETH; 19 transactions called it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
