---
id: usd-13fabb18-signed-shortcut-lost
format: 2
title: Holders of this token lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13fabb180cfdd8171bc733f3d486c7450ad589cf'
  name: USD
  code: verified
  code_url: https://etherscan.io/address/0x13fabb180cfdd8171bc733f3d486c7450ad589cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x43c8082e97903bf656e8d241f5ec16c2845db325'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Tell holders to use approve by direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x13fabb180cfdd8171bc733f3d486c7450ad589cf'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x13fabb180cfdd8171bc733f3d486c7450ad589cf'
  file: '@openzeppelin/contracts@5.7.0/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with all gas forwarded
  for:
  - what
- id: approve
  source: '0x13fabb180cfdd8171bc733f3d486c7450ad589cf'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x13fabb180cfdd8171bc733f3d486c7450ad589cf'
  fn: owner()(address)
  is: '0x43c8082e97903bf656e8d241f5ec16c2845db325'
  says: the owner at the block
  for:
  - whose
- id: owner-balance
  call: '0x13fabb180cfdd8171bc733f3d486c7450ad589cf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x43c8082e97903bf656e8d241f5ec16c2845db325'
  is: '8548314896000000000000000'
  says: the owner holds about 85% of the supply
  for:
  - whose
- id: supply
  call: '0x13fabb180cfdd8171bc733f3d486c7450ad589cf'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: the total supply is 10,000,000 tokens, so others hold the rest
  for:
  - whose
- id: not-paused
  call: '0x13fabb180cfdd8171bc733f3d486c7450ad589cf'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13fabb18, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OpenZeppelin 5.7 token (symbol USD//): permit trusts only ecrecover (no ERC-1271), while approve
    gives the same result by a direct call and the pause does not block it. PQ-19, INFORMATIONAL; whose is mixed:
    the owner, an account without code, holds about 85% of the 10M supply. No project: nothing names one. The author
    retitled it because the format read USD as an amount. Kept; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:59-64) accepts only ECDSA.recover == owner, no ERC-1271; approve (ERC20.sol:120-124) does the same act by direct call; plain OZ token, owner an EOA"
  claims: "5d79a62df2faea88e490b451eea072f43c30560258f34ac7d7eb0838e6e1b4ae"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-recover and approve re-read: permit accepts only ECDSA.recover == owner with no ERC-1271 in the source, approve does the same act by direct call; not paused, all checks matched"
  claims: "5d79a62df2faea88e490b451eea072f43c30560258f34ac7d7eb0838e6e1b4ae"
related: []
---

## What happens

This USD token lets a holder approve a spender by a signed permit, which it checks with ECDSA only. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The same holder can still call approve directly, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x13fabb180cfdd8171bc733f3d486c7450ad589cf#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x13fabb180cfdd8171bc733f3d486c7450ad589cf#code) sets an allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover (Solidity ecrecover, all gas forwarded, ECDSA.sol line 190) and reverts unless it equals owner, then calls _approve. There is no ERC-1271 path. approve (ERC20.sol, lines 120-124) sets the caller's allowance directly. The contract is a plain OpenZeppelin 5.7 ERC20 with Burnable, Pausable, Ownable and Permit; it is not a proxy and not paused at the block. The owner, an EOA, holds 8,548,314.896 of the 10,000,000 supply; the rest is with other holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: none in ERC20Permit or ECDSA (no isValidSignature in the source).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas (ECDSA.sol line 190).
- Ruled out: a signature held and acted on by another party: a permit is used at once to set an allowance, and the holder can reset it by approve.
- Ruled out: a pause: paused() is false at the block; the owner's pause stops transfers for both paths alike.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
