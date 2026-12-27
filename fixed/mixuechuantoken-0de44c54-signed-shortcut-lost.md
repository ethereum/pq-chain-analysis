---
id: mixuechuantoken-0de44c54-signed-shortcut-lost
format: 2
title: MiXueChuan token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0de44c543f42b7d60aa6cb6758650c937d64a9d9'
  name: MiXueChuanToken
  code: verified
  code_url: https://etherscan.io/address/0x0de44c543f42b7d60aa6cb6758650c937d64a9d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe6aa0ed57d6d3f870a1eafbb75c8bbfe35a975d5'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x0de44c543f42b7d60aa6cb6758650c937d64a9d9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0de44c543f42b7d60aa6cb6758650c937d64a9d9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x0de44c543f42b7d60aa6cb6758650c937d64a9d9'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: remaining
  call: '0x0de44c543f42b7d60aa6cb6758650c937d64a9d9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0de44c543f42b7d60aa6cb6758650c937d64a9d9'
  is: '900000000000000000000000'
  says: the contract holds 900,000 of its own tokens
  for:
  - what
  - whose
- id: distribute
  source: '0x0de44c543f42b7d60aa6cb6758650c937d64a9d9'
  file: contracts/MiXueChuanToken.sol
  lines:
  - 89
  - 94
  has: function distributeTokens(address recipient, uint256 amount) public onlyOwner {
  says: only the owner moves the tokens the contract holds, without a signature
  for:
  - what
  - whose
- id: owner
  call: '0x0de44c543f42b7d60aa6cb6758650c937d64a9d9'
  fn: owner()(address)
  is: '0xe6aa0ed57d6d3f870a1eafbb75c8bbfe35a975d5'
  says: the owner at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0de44c54, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MiXueChuanToken: permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the holder's ECDSA signature; approve does the same by a direct call; token not paused: PQ-19, INFORMATIONAL."
  claims: "0adf0c1a84316fada4a834364f3f83a32c774a0b75fe0040aee5fbb44e2f4d0e"
related: []
---

## What happens

The MiXueChuan token lets a holder approve a spender by an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is not paused; it holds 900,000 of its own tokens for the owner to hand out.

## Evidence

- [permit](https://etherscan.io/address/0x0de44c543f42b7d60aa6cb6758650c937d64a9d9#code) recovers the signer with ECDSA and reverts unless it equals the holder.
- [approve](https://etherscan.io/address/0x0de44c543f42b7d60aa6cb6758650c937d64a9d9#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

ERC20Permit.permit (lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 59) and reverts with ERC2612InvalidSigner unless it equals owner (line 60), then calls _approve. ERC20.approve (lines 120-123) calls _approve(msg.sender, spender, value) with no signature, so the same allowance stays open by a direct call. MiXueChuanToken adds pause/unpause and distributeTokens/batchDistributeTokens, all onlyOwner, which move tokens the contract holds without any signature. At block 26,438,999 totalSupply is 1,000,000 MXC, the contract holds 900,000, the owner 0xe6aa...75d5 (an account without code, nonce 1) holds 100,000, and the token is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: ERC20Permit.permit has none (lines 55-64); the direct approve covers them instead.
- Ruled out: a rated issue: no fixed gas amount (the recovery goes through the library's staticcall with all gas), and no signature is held by another party and checked later.
- Ruled out: a 2,300-gas exit: the contract moves only tokens, by transfer and approve, and holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
