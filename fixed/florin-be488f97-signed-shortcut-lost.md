---
id: florin-be488f97-signed-shortcut-lost
format: 2
title: Florin holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed delegation; the direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  name: Florin
  code: verified
  code_url: https://etherscan.io/address/0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b8c0d36ef9d62cefccdb1f39d9c04180ead0442'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts move to real code to delegate by calling delegate directly, not by signature.
evidence_level: source
checks:
- id: bysig
  source: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 144
  - 163
  has: _delegate(signer, delegatee);
  says: delegateBySig moves the votes of the address recovered from the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 155
  has: address signer = ECDSA.recover(
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: direct
  source: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 136
  - 139
  has: _delegate(account, delegatee);
  says: delegate() moves the caller's votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: soulbound
  source: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  file: src/Florin.sol
  lines:
  - 880
  - 882
  has: revert Soulbound();
  says: holders cannot transfer Florins
  for:
  - what
- id: supply
  call: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 1794969478
  is: '3'
  says: three Florins carry votes just before the block
  for:
  - what
- id: holder-8
  call: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  fn: ownerOf(uint256)(address)
  args:
  - 8
  is: '0x6a96584c80a4a43351f0c29a5944440d20151361'
  says: Florin 8 is held by a holder
  for:
  - what
  - whose
- id: holder-9
  call: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  fn: ownerOf(uint256)(address)
  args:
  - 9
  is: '0x8a8035f056af830b7205c58c1dc037f826fc2b92'
  says: Florin 9 is held by another holder
  for:
  - what
  - whose
- id: holder-13
  call: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  fn: ownerOf(uint256)(address)
  args:
  - 13
  is: '0xaaa8f2411b8e1893b50d40ecb0a15603031cc30f'
  says: Florin 13 is held by a third holder
  for:
  - what
  - whose
- id: minted
  call: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  fn: totalMinted()(uint256)
  is: '13'
  says: 13 Florins were minted
  for:
  - notes
- id: nonce-9
  call: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  fn: nonces(address)(uint256)
  args:
  - '0x8a8035f056af830b7205c58c1dc037f826fc2b92'
  is: '0'
  says: this holder never used a signed delegation
  for:
  - notes
- id: code-9
  code: '0x8a8035f056af830b7205c58c1dc037f826fc2b92'
  is: delegation
  says: this holder's account has an EIP-7702 delegation, not real code
  for:
  - notes
- id: election-off
  call: '0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8'
  fn: electionActive()(bool)
  is: 'false'
  says: no election is active at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x6b8c0d36ef9d62cefccdb1f39d9c04180ead0442'
  is: 205
  says: the owner account has sent 205 transactions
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
- who: r-be488f97, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Florin, a non-transferable vote NFT: only delegateBySig is signed, ECDSA only; delegate works directly.
    PQ-19, INFORMATIONAL. The refuter agreed without objection and found no other signed path.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig is the only signed path, ECDSA only; delegate does the same directly; the three holders are read: PQ-19, INFORMATIONAL."
  claims: "5da26f3a5d71c0e3c2e5558c656fbf5a94c645a101533d4fde2fb4e8023ed464"
related: []
---

## What happens

Florin is a non-transferable voting token; three are held at this block. A holder delegates its votes with an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xbe488f971ada9e1ca096604f9c07e5d5be8c00e8#code) recovers the signer with ECDSA and moves its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

Florin inherits ERC721Votes (Florin.sol line 21). Votes.delegateBySig (Votes.sol lines 144-163) recovers the signer of an EIP-712 delegation with ECDSA.recover (line 155), checks its nonce and calls _delegate(signer, delegatee). Votes.delegate (lines 136-139) calls _delegate for msg.sender with no signature. Transfers and approvals revert Soulbound (Florin.sol lines 880-891); tokens move only by owner airdrop, reunite or burn, and _update self-delegates a new holder that has no delegate (lines 794-795). Delegation is the only holder act that takes a signature. Under EIP-8151 a holder whose account has real code gets no address back from ecrecover, so delegateBySig reverts for it; the direct delegate call keeps working, and under the amended text its wallet can vouch for the signature. At the block 13 Florins were minted and 3 exist (ids 8, 9, 13), each held and self-delegated by a different account with a nonce of 0 for signed delegation; electionActive is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig uses ECDSA.recover only (Votes.sol lines 144-163).
- Ruled out: a rated issue: no gas amount is fixed for the recovery and nobody else relies on a delegation signature; the same act stays open by delegate().
- Ruled out: a dead contract: 3 Florins exist and the owner, an account with 205 transactions, can still airdrop; holder 0x8a8035f0 already has an EIP-7702 delegation, which still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
