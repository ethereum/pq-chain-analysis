---
id: i-feel-fearful-c9544a0a-signed-shortcut-lost
format: 2
title: FEAR token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  name: I_FEEL_FEARFUL
  code: verified
  code_url: https://etherscan.io/address/0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef#code
  copies: 4
  family: d64b76065a1d49e44011c7d685f09ed2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set allowances with approve instead of permit once your account takes real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: recover
  source: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  file: ERC20Permit.sol
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  file: ERC20.sol
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: owner
  call: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'ownership is renounced: nobody can call the owner-only functions'
  for:
  - evidence-3
  - what
- id: pending-owner
  call: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pending owner can accept ownership
  for:
  - notes
- id: supply
  call: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: totalSupply()(uint256)
  is: '1000000000000000'
  says: 1,000,000 tokens (9 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: recipient-empty
  call: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8405c8db70b7DE1Cd498BfCa7768C34B4681cfF5'
  is: '0'
  says: the constructor's supply recipient and first owner holds none of the supply
  for:
  - notes
- id: recipient-nonce
  call: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: nonces(address)(uint256)
  args:
  - '0x8405c8db70b7DE1Cd498BfCa7768C34B4681cfF5'
  is: '0'
  says: the supply recipient has never used permit
  for:
  - notes
- id: pair
  call: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: pairV2()(address)
  is: '0x9279df9A83D48e48C6CF73CC302FDEE0aaC11a9a'
  says: 'afterConstructor ran: the Uniswap V2 pair is set'
  for:
  - notes
- id: pair-balance
  call: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9279df9A83D48e48C6CF73CC302FDEE0aaC11a9a'
  is: '662967'
  says: the pair holds about 0.00066 tokens
  for:
  - notes
- id: symbol
  call: '0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef'
  fn: symbol()(string)
  is: FEAR
  says: the token's symbol is FEAR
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
- who: r-c9544a0a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "6428342625469a9314941640030ad7eb6486bfabc248aed96abe24a2926142d8"
related: []
---

## What happens

The FEAR token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Its owner is the zero address, and 1,000,000 tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xc9544a0a5a1415d91bca20dc5f326dba156ae9ef#readContract) has 1,000,000 tokens in supply and its owner is the zero address.

## Reviewer notes

### Mechanism

I_FEEL_FEARFUL inherits OpenZeppelin v5 ERC20Permit and overrides neither permit nor approve. permit (ERC20Permit.sol, lines 44-67) reverts past the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142), reverts unless the signer equals the owner argument, and sets that owner's allowance. Those are the only guards: no pause flag, role or modifier sits on permit. There is no ERC-1271 branch. approve (ERC20.sol, lines 132-136) sets the caller's own allowance with no signature. At block 26,438,999 owner() and pendingOwner() are the zero address, totalSupply is 1,000,000 tokens (9 decimals), the constructor's supply recipient and first owner holds none, the Uniswap V2 pair set at initialization holds about 0.00066 tokens, and the recipient has not used permit (nonce 0).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 44-67) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSA.sol line 142), no fixed gas amount.
- Ruled out: implementation code unused on its own: not a proxy; the constructor minted the supply at this address and routerV2 and pairV2 are set, so it was initialized.
- Ruled out: a second signed path: the source has no other recovery than permit; recoverToken, recoverForeignERC20 and setAMM are owner-only and the owner is the zero address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
