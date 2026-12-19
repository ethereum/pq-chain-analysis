---
id: spc-448708c0-signed-shortcut-lost
format: 2
title: SPC holders whose accounts take real code lose signed permits and transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut breaks if a holder moves to real code; approve and transfer still work from
  the account.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x448708c015d82a3652c1ee1ecb1af79285a84abc'
  name: Spc
  code: verified
  code_url: https://etherscan.io/address/0x448708c015d82a3652c1ee1ecb1af79285a84abc#code
  copies: 2
  family: 621c7183340c32c3b5109fc2e2a8f653
  upgradeable: 'no'
  admin: '0x9e0959190b2edd3baafebc5c4c9984ef6165a56c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve and transfer from the account itself once it moves to real code; signed permits from it stop
  working.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x448708c015d82a3652c1ee1ecb1af79285a84abc'
  file: contracts/ERC20.sol
  lines:
  - 188
  - 189
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: tp-ecdsa
  source: '0x448708c015d82a3652c1ee1ecb1af79285a84abc'
  file: contracts/ERC20.sol
  lines:
  - 209
  - 212
  has: _transfer(_owner, to, value);
  says: transferWithPermit recovers the signer with ECDSA, requires the owner, then moves its tokens
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x448708c015d82a3652c1ee1ecb1af79285a84abc'
  file: contracts/ERC20.sol
  lines:
  - 60
  - 61
  has: _approve(msg.sender, spender, amount);
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x448708c015d82a3652c1ee1ecb1af79285a84abc'
  file: contracts/ERC20.sol
  lines:
  - 55
  - 56
  has: _transfer(msg.sender, recipient, amount);
  says: transfer moves the caller's tokens without a signature
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x448708c015d82a3652c1ee1ecb1af79285a84abc'
  fn: owner()(address)
  is: '0x9e0959190b2edd3baafebc5c4c9984ef6165a56c'
  says: the token's owner
  for:
  - evidence-2
  - what
  - whose
- id: owner-bal
  call: '0x448708c015d82a3652c1ee1ecb1af79285a84abc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e0959190b2edd3baafebc5c4c9984ef6165a56c'
  is: '10000000000000000000000000'
  says: the owner holds 10,000,000 SPC
  for:
  - evidence-2
  - what
  - whose
- id: supply
  call: '0x448708c015d82a3652c1ee1ecb1af79285a84abc'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: the whole supply is 10,000,000 SPC, all at the owner
  for:
  - evidence-2
  - what
  - whose
- id: owner-nonce
  call: '0x448708c015d82a3652c1ee1ecb1af79285a84abc'
  fn: nonces(address)(uint256)
  args:
  - '0x9e0959190b2edd3baafebc5c4c9984ef6165a56c'
  is: '0'
  says: the owner has never used permit or transferWithPermit
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x9e0959190b2edd3baafebc5c4c9984ef6165a56c'
  is: delegation
  target: '0x0a3dd3fbf427316d270fbc9fcaaedf7b8558201f'
  says: the owner's account holds an EIP-7702 delegation, which still recovers
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-448708c0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: SPC permit and transferWithPermit are ECDSA-only, direct approve
    and transfer open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "1b3e2e86e0d0dfc8a6b97d0973983941768ecf7d72207d1e9799181c13bcb2e5"
related: []
---

## What happens

SPC lets a holder approve or send tokens by an ECDSA signature anyone submits. A holder whose account takes real code loses this; an EIP-7702 delegation keeps working, and approve and transfer work by direct call. The path is open but unused: the owner holds all the supply and never signed one.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x448708c015d82a3652c1ee1ecb1af79285a84abc#code) recover the signer with ECDSA and require it to equal the owner, with no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x9e0959190b2edd3baafebc5c4c9984ef6165a56c) holds all 10,000,000 SPC and its permit nonce is 0; its account holds an EIP-7702 delegation.

## Reviewer notes

### Mechanism

permit (ERC20.sol lines 173-192) and transferWithPermit (lines 194-214) build an EIP-712 hash, call ECDSA.recover (OpenZeppelin, ecrecover at line 84 of ECDSA.sol) and require the result to equal _owner; then they approve or transfer. There is no ERC-1271 call and no code-size branch. Under EIP-8151 a holder whose account has real code recovers nothing, so both revert for it. approve (lines 60-63) and transfer (lines 55-58) act for msg.sender with no signature, so the holder keeps every right. The contract is not a proxy and has no upgrade path. At the block the owner 0x9e09...a56c holds the whole supply of 1e25, its nonce in the token is 0, the anti-bot restriction was never initialized (slot 14 is 0) and the fee recipient is unset.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: ERC20.sol has none (lines 173-214).
- Ruled out: a gas amount fixed in code: ECDSA.recover uses Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: a signature another party holds and relies on later: a permit acts at once and the holder can revoke an allowance with approve.
- Ruled out: the copy of this code at another address: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
