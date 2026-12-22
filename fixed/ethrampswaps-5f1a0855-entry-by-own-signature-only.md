---
id: ethrampswaps-5f1a0855-entry-by-own-signature-only
format: 2
title: Ramp ETH swap buyers with real code can no longer claim a swap
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a buyer moves its account to real code; that buyer can then no longer claim a swap.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  name: EthRampSwaps
  code: verified
  code_url: https://etherscan.io/address/0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf58672187e2ec6aa2f19477a22cfe4a093eea7a8'
value:
  usd: 908
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have buyers claim and receive their swaps before they move their accounts to real code.
evidence_level: source
checks:
- id: claimsig
  source: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  file: EthRampSwaps.sol
  line: 416
  has: require(ecrecover(claimTypedHash, v, r, s) == _receiver, "invalid claim receiver signature");
  says: claim accepts only the receiver's own ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyoracle
  source: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  file: EthRampSwaps.sol
  line: 408
  has: onlyOracle(_oracle)
  says: only an approved oracle can call claim
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  file: EthRampSwaps.sol
  lines:
  - 457
  - 465
  has: requireSwapClaimed(swapHash);
  says: release pays the receiver only for a claimed swap
  for:
  - action
  - what
- id: lock
  source: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  file: EthRampSwaps.sol
  lines:
  - 146
  - 147
  has: require(msg.value == getAmount(assetData), "invalid ether amount sent");
  says: the ETH held is the sellers' own, locked when they create a swap
  for:
  - what
  - whose
- id: status
  call: '0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af'
  fn: status()(uint8)
  args: []
  is: '3'
  says: the contract is ACTIVE at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f1a0855-entr, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: create locks the seller''s ETH (lockAssetFrom requires msg.sender == _from and msg.value == amount)
    under an oracle-signed swap hash. claim (onlyOracle) requires ecrecover of the EIP-712 claim hash to equal _receiver,
    then sets the swap to claimed with a 7-day lock. release (oracle or sender) requires the swap claimed and pays
    the receiver. setBuyer (sender only) names a receiver but leaves the swap unclaimed, so it does not replace
    claim. returnFunds gives the seller back an unclaimed or expired swap. INFORMATIONAL PQ-21 (was LOW), as the
    author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (oracle-only) binds a buyer to a swap only via ecrecover == _receiver, release pays only claimed swaps and setBuyer leaves swaps unclaimed, so only a buyer who migrates to real code loses entry: a PQ-21 INFORMATIONAL migration notice, with every claim backed by checks that passed."
  claims: "bc1b897993563678a8be95b2a7444bcea4cc1230c8388c3da43c8f4114530421"
related: []
---

## What happens

It holds sellers' ETH for swaps; a buyer is bound to a swap only when the oracle calls claim with the buyer's own ECDSA signature; the contract is active. A buyer whose account takes real code can no longer claim, and release pays only claimed swaps; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x5f1a08554f0dc0cf79852c564a10981ffbd7c8af#code) requires the recovered address to equal the receiver, and only the oracle may call it.

## Reviewer notes

### Mechanism

create locks the seller's ETH (lockAssetFrom requires msg.sender == _from and msg.value == amount) under an oracle-signed swap hash. claim (onlyOracle) requires ecrecover of the EIP-712 claim hash to equal _receiver, then sets the swap to claimed with a 7-day lock. release (oracle or sender) requires the swap claimed and pays the receiver. setBuyer (sender only) names a receiver but leaves the swap unclaimed, so it does not replace claim. returnFunds gives the seller back an unclaimed or expired swap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: claim has no other check than ecrecover (line 416).
- Ruled out: direct path: the receiver cannot call claim (onlyOracle), and setBuyer leaves the swap unclaimed, which release refuses (lines 461, 609).
- Ruled out: not in use: status() is ACTIVE (3) at the block and the address holds ETH.
- Ruled out: The payout uses transfer (2,300 gas) to the receiver (line 139); this is a separate concern for receivers with code and is not folded in here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
