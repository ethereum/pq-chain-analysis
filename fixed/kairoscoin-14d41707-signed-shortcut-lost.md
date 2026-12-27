---
id: kairoscoin-14d41707-signed-shortcut-lost
format: 2
title: Kairos Coin permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed approval; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14d41707269c7d8b8dfa5095b38824a46da05da3'
  name: KairosCoin
  code: verified
  code_url: https://etherscan.io/address/0x14d41707269c7d8b8dfa5095b38824a46da05da3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcee44904a6aa94dea28754373887e07d4b6f4968'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve by a direct call, or to use a wallet that vouches, before their accounts take real
  code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x14d41707269c7d8b8dfa5095b38824a46da05da3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x14d41707269c7d8b8dfa5095b38824a46da05da3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
  - what
- id: approve
  source: '0x14d41707269c7d8b8dfa5095b38824a46da05da3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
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
- id: supply
  call: '0x14d41707269c7d8b8dfa5095b38824a46da05da3'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the supply is 10 billion tokens
  for:
  - what
  - whose
- id: owner-balance
  call: '0x14d41707269c7d8b8dfa5095b38824a46da05da3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcee44904a6aa94dea28754373887e07d4b6f4968'
  is: '10000000000000000000000000000'
  says: the owner's account holds the whole supply
  for:
  - what
  - whose
- id: owner
  call: '0x14d41707269c7d8b8dfa5095b38824a46da05da3'
  fn: owner()(address)
  is: '0xcee44904a6aa94dea28754373887e07d4b6f4968'
  says: that account is the token's owner
  for:
  - what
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
- who: r-14d41707, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KairosCoin: permit is ECDSA-only, approve stays open. The owner holds the whole supply. PQ-19, INFORMATIONAL.
    The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the holder's ECDSA signature; approve stays open; the owner holds the whole supply at the block: PQ-19, INFORMATIONAL."
  claims: "f5293be3c68a5403e92c1f7e77a68542c7276d812cbf9e038795276b5bfb1c4e"
related: []
---

## What happens

Kairos Coin is a token whose permit sets an allowance when the holder signs with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps it working, and approve by a direct call still works. At the block the owner's account holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x14d41707269c7d8b8dfa5095b38824a46da05da3#code) recovers the signer with ECDSA and requires it to be the holder before it sets the allowance.
- [approve](https://etherscan.io/address/0x14d41707269c7d8b8dfa5095b38824a46da05da3#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

KairosCoin inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 42-65) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 59) and reverts unless it equals the owner argument (line 60), then calls _approve (line 64). There is no ERC-1271 branch. ERC20.approve (lines 120-124) sets the caller's own allowance with no signature, so the same act stays open by a direct call. Under EIP-8151 a holder whose account has real code no longer recovers, so only permit is lost; under the amended text a wallet that vouches restores it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol, lines 42-65).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover calls the precompile with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a closed path: the token is not paused at the block (paused() is false), and permit has no other gate than the deadline and nonce.
- Ruled out: funds locked: the contract holds no ETH or priced tokens (scaffold), and the token's own balances stay movable by transfer from the holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
