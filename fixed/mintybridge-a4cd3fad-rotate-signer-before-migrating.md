---
id: mintybridge-a4cd3fad-rotate-signer-before-migrating
format: 2
title: Bridge payouts stop if its signer key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; it can add a new signer and renounce first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  name: MINTYBRIDGE
  code: verified
  code_url: https://etherscan.io/address/0xa4cd3fad3972c1871c3a0c3261164dda77186979#code
  copies: 1
  upgradeable: 'no'
  admin: '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
value:
  usd: 688
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner, then renounceSigner, before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  file: MINTYBRIDGE.sol
  line: 466
  has: require(isSigner(ecrecover(toEthSignedMessageHash(hash), sig.v, sig.r, sig.s)), "Incorrect Signer");
  says: a payout needs an ECDSA signature recovering to a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: addsigner
  source: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  file: MINTYBRIDGE.sol
  lines:
  - 283
  - 285
  has: function addSigner(address account) public onlySigner {
  says: a current signer can add another signer
  for:
  - action
  - evidence-1
  - justification
- id: renounce
  source: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  file: MINTYBRIDGE.sol
  lines:
  - 287
  - 289
  has: _removeSigner(_msgSender());
  says: a signer can remove its own key
  for:
  - action
  - justification
- id: signer
  call: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  fn: isSigner(address)(bool)
  args:
  - '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  is: 'true'
  says: 0x40fc...42cd holds the signer role at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: owner
  call: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  fn: owner()(address)
  is: '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  says: the signer is also the owner
  for:
  - what
- id: stable
  storage: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  slot: '0x2'
  is: '0x000000000000000000000006a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the payout token is USDC (6 decimals)
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  is: '0'
  says: the bridge holds no USDC to pay out
  for:
  - what
- id: nonce-2022
  nonce: '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  is: 11
  at: 15000000
  says: the signer had sent 11 transactions by block 15,000,000 (June 2022)
  for:
  - what
- id: nonce-now
  nonce: '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  is: 11
  says: the signer has sent nothing since
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4cd3fad, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MINTYBRIDGE (verified): payWithPermit (line 466) pays a transfer only if the recovered signer
    holds the signer role; the only signer ever added is the owner''s own account (the constructor''s event), and
    isSigner of the zero address reverts, so a signer with real code fails; no ERC-1271 path. The signer can add
    another with addSigner and then renounceSigner first: a migration notice (PQ-17), re-rated from the old LOW
    to INFORMATIONAL, impact liveness. Dormant: it holds no USDC and the key last sent a transaction in March 2022.
    The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payWithPermit requires isSigner(ecrecover(...)) with no ERC-1271 branch (MINTYBRIDGE.sol:466); the signer (also owner, no code) can addSigner then renounceSigner (:283,287) to rotate first"
  claims: "be4775d9293f6c31e588e2ee147cfb9dc52552cca9de0471e5d2059b814e3bf0"
related: []
---

## What happens

This bridge pays a transfer only with an ECDSA signature from its stored signer key, held by the owner's own account. If that account moves to real code, payouts stop; an EIP-7702 delegation keeps working. It is dormant: no USDC to pay out, and the key has sent nothing since mid-2022.

## Evidence

- [payWithPermit](https://etherscan.io/address/0xa4cd3fad3972c1871c3a0c3261164dda77186979#code) recovers the signature with ecrecover and requires a stored signer; addSigner lets a signer add another.

## Reviewer notes

### Mechanism

payWithPermit (lines 449-479) hashes the payout, recovers the signer with ecrecover over the eth_sign hash and requires isSigner (line 466); a relayer other than the user must itself be a signer (line 470). It then pays USDC, or swaps it through the router to the user (_payToAddress, lines 433-447). The signer set is a mapping (SignerRole): addSigner is onlySigner (lines 283-285), renounceSigner removes the caller (lines 287-289); the owner has no function that adds a signer. At the block the only known signer, 0x40fc...42cd, is also the owner, an account without code; the contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: line 466 accepts only the ecrecover result, so a signer whose account has real code is refused.
- Ruled out: a direct path for the same payout: no other function pays a user from a cross-chain request; withdraw, sendToken and sendEther are owner-only rescues that check no signature.
- Ruled out: a fixed gas on the recovery: plain ecrecover in Solidity 0.8.4 forwards all gas, and the study's scan found no gas constant.
- Ruled out: a separate effect outside EIP-8151: payWithPermit and swap refuse a caller with code (isContract), so a user whose account has code or an EIP-7702 delegation must be relayed by a signer; that is a code-size gate, not a signature change, and not filed here.
- Ruled out: path closed for good: the signer key is live (isSigner true, no code), and USDC sent to the bridge would let payouts run again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
