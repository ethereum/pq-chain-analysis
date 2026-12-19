---
id: htlc-e92fa4e3-signed-shortcut-lost
format: 2
title: Ether lock's signed early release breaks when a party's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed early release is lost; the owner still moves its deposit by its own calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  name: Htlc
  code: verified
  code_url: https://etherscan.io/address/0xe92fa4e3447a58753154364b329d2361b3b4cae4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 37209
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Release early before a party migrates; after, the owner can move its deposit with convertIntoHtlc and regularTransfer.
evidence_level: source
checks:
- id: early
  source: '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  file: Htlc.sol
  line: 263
  has: require(otherAuthority == msigId.toEthSignedMessageHash().recover(sig));
  says: earlyResolve requires the other party's address from ECDSA recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: timeout
  source: '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  file: Htlc.sol
  lines:
  - 273
  - 280
  has: require(now >= multisigs[msigId].unlockTime);
  says: timeoutResolve pays the owner after the unlock time with no signature
  for:
  - evidence-2
  - justification
  - what
- id: owner
  source: '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  file: Htlc.sol
  lines:
  - 141
  - 146
  has: address owner; // Owns ether deposited in multisig
  says: the deposited ether belongs to each lock's owner
  for:
  - what
  - whose
- id: transfer
  source: '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  file: Htlc.sol
  line: 187
  has: recipient.transfer(amount);
  says: payouts use transfer, which forwards 2,300 gas
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  is: '20619411280034000000'
  says: the contract holds 20.62 ETH at the block
  for:
  - what
- id: bal2022
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  is: '20619411280034000000'
  at: 15000000
  says: the same balance at block 15,000,000 (June 2022)
  for:
  - what
- id: htlc-owner
  source: '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  file: Htlc.sol
  line: 297
  has: require(multisigs[msigId].owner == msg.sender);
  says: convertIntoHtlc needs only the owner as caller, no signature
  for:
  - action
  - justification
- id: htlc-time
  source: '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  file: Htlc.sol
  line: 301
  has: expirationTime <= min(now + 1 days, multisigs[msigId].unlockTime)
  says: a swap can be made any time before the unlock time
  for:
  - action
- id: htlc-pay
  source: '0xe92fa4e3447a58753154364b329d2361b3b4cae4'
  file: Htlc.sol
  lines:
  - 364
  - 375
  has: beneficiary.transfer(amount);
  says: regularTransfer pays the swap's beneficiary on the secret alone
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e92fa4e3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: funds-locked is wrong; the owner can move its deposit to any beneficiary with convertIntoHtlc
    and regularTransfer (after reparametrizeMultisig if past unlock), so nothing is locked: liveness, as PQ-19 says;
    justification: early release does not need the other party''s signature for the owner (convertIntoHtlc then
    regularTransfer, no signature); it should say the signed early release is lost and the owner keeps a direct
    path; title: only the signed early release breaks; early release itsel (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An ether lock (Htlc.sol, verified): earlyResolve lets the owner or authority of a lock release
    it early only with the other party''s signature recovered by ecrecover (line 263). A party whose account takes
    real code makes that signed release fail: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL.
    Dormant: it has held 20.62 ETH unchanged since block 15,000,000. The refuter objected to impact funds-locked
    and to the title, justification and action: the owner keeps an unsigned path, convertIntoHtlc (owner only, line
    297, before an unlock time it can extend) then regularTransfer to a beneficiary of its choice, and after unlock
    anyone pays the owner. The reader read the source, agreed, and set impact liveness, retitled it to the signed
    early release, rewrote the justification and action with the refuter''s three checks, and corrected the notes.
    Which locks hold the ether stays an open question.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: earlyResolve needs the other party's ecrecover (Htlc.sol:263); the owner alone still exits via convertIntoHtlc (297, fee may be 0) and regularTransfer, and timeoutResolve after unlock."
  claims: "cd6839e6d0f1f1f4c77cbba7405b5e4077e0bd35f85cf118c740cce1421006e2"
related: []
---

## What happens

It locks an owner's ether until an unlock time; either of two parties can release it early with the other's ECDSA signature. That fails once the signer's account takes real code; after unlock anyone can pay the owner. Payouts send 2,300 gas. It has held 20.6 ETH, unchanged since 2022.

## Evidence

- [earlyResolve](https://etherscan.io/address/0xe92fa4e3447a58753154364b329d2361b3b4cae4#code) requires the other party's address to come back from ECDSA recovery.
- [timeoutResolve](https://etherscan.io/address/0xe92fa4e3447a58753154364b329d2361b3b4cae4#code) pays the owner once the unlock time has passed, without a signature.

## Reviewer notes

### Mechanism

earlyResolve (lines 251-266) lets the owner or the authority of a lock call it, recovers the signer of the lock id (eth_sign prefix) with ecrecover (line 44) and requires it to be the other party (line 263), then pays the owner through spendFromMultisig, which uses transfer (line 187, 2,300 gas). timeoutResolve (273-280) pays the owner after unlockTime, callable by anyone, no signature. Atomic swaps (regularTransfer, by hash secret) and reclaimExpiredSwap do not use signatures. If either party's account takes real code, ecrecover returns nothing for it and earlyResolve reverts; the owner still moves its deposit by its own call with convertIntoHtlc (line 297, before the unlock time, which reparametrizeMultisig lets it extend) to a beneficiary of its choice paid by regularTransfer, or waits for unlockTime. If the owner's new code does not accept a 2,300-gas transfer, payouts to the owner revert, but a swap pays any beneficiary it names.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a party with code: earlyResolve has none (lines 251-266).
- Ruled out: a fixed gas amount for the recovery: ecrecover is called by Solidity with all gas (line 44).
- Ruled out: a signature held and acted on by another party: the caller presents the other party's signature at once; no state relies on it beforehand.
- Ruled out: upgrade or admin: none in the source; the address's balance is unchanged at blocks 15,000,000, 20,000,000 and 26,438,999.

### Questions

- Which locks hold the 20.6 ETH and their unlock times are only in event logs (MultisigInitialised); whether they are already past unlock is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
