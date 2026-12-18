---
id: mytoken-0cf968c9-signed-shortcut-lost
format: 2
title: MyToken holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5#code
  copies: 5
  family: 0e39d3a43e86fc96edf4dc7c7d894ceb
  upgradeable: 'no'
  admin: '0xa40d0279049f917999a9a242e0b2c8b7ec637b86'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to be the owner, and sets the allowance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa
  source: '0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, with no ERC-1271 fallback
  for:
  - what
- id: approve
  source: '0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: mint
  source: '0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5'
  file: contract.sol
  lines:
  - 189
  - 191
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint tokens
  for:
  - what
- id: owner
  call: '0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5'
  fn: owner()(address)
  args: []
  is: '0xa40d0279049f917999a9a242e0b2c8b7ec637b86'
  says: the owner is set
  for:
  - what
- id: owner-live
  nonce: '0xa40d0279049f917999a9a242e0b2c8b7ec637b86'
  is: 64
  says: the owner is an account that has sent transactions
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
- who: r46-0cf968c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MyToken: permit is ECDSA-only, approve direct; pause blocks only transfers, owner-only. PQ-19,
    INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover with owner, no 1271; approve direct; totalSupply 0, owner-only mint; pause blocks transfers only"
  claims: "22faa282fdc5b5b956754c51d46eae7b7385312360521e3171a8449331443b36"
related: []
---

## What happens

MyToken lets a holder approve a spender by a permit signed with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open. No tokens exist at this block; the owner can mint them.

## Evidence

- [permit](https://etherscan.io/address/0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5#code) recovers the signer with ECDSA, requires it to equal the holder, then sets the allowance.
- [approve](https://etherscan.io/address/0x0cf968c9ed3ae6798ed4fb6c9f4f8f41cbd84af5#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) hashes the EIP-712 message, recovers the signer with ECDSA.recover (ECDSA.sol, line 148, a plain ecrecover with all gas) and reverts unless it equals the owner argument, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (ERC20.sol, lines 120-124) calls the same _approve for msg.sender. The pause in ERC20Pausable gates only _update (transfers, mint, burn), not approve or permit. The token's total supply is zero at the block; mint is onlyOwner, and the owner is an EOA with nonce 64.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none, and ECDSA.recover only calls ecrecover (ECDSA.sol, line 148).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas.
- Ruled out: a proxy or unused implementation: the address is a standalone token deployed with its own constructor; the tool read no proxy slots.
- Ruled out: a pause blocking the direct path: whenNotPaused guards only _update, and paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
