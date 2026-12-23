---
id: contract-103240cf-wallets-fixed-signers
format: 2
title: Ownbit 2-of-2 wallet locks once either fixed owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Both owners must sign, each once; it locks once either owner's account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  code: decompiled
  code_url: code/0xc127e8fe2a17f2475d5a1bf372cdf3bdbe4a4ad15c655d8aa093222676ffe16e.sol
  copies: 2
  family: e09c3ed0774470614d38564660c79997
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Before either owner takes real code, have both sign a spend moving the wallet's funds to a wallet whose
  owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  has: 80631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd14610329575b
  says: the dispatcher lists exactly six selectors; none sets an owner or the threshold
  for:
  - action
  - justification
- id: spend
  selector: '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  fn: spend(address,address,uint256,uint8[],bytes32[],bytes32[])
  says: the selector 0x98ad68a7 computed for this signature is present, matching the dispatcher's combined ETH/ERC20
    spend
  for:
  - justification
  - what
- id: ecrecover
  bytecode: '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  has: 60206040516020810390808403906000865af1
  says: each signature is recovered through the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271legacy
  bytecode: '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - notes
- id: owners
  call: '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  fn: getOwners()(address[])
  is:
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  says: the wallet has exactly two owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: req
  call: '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  fn: getRequired()(uint256)
  is: 2
  says: a spend needs two signatures, both owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c0
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: c1
  code: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: distinct
  bytecode: '0x103240cf004b3abc3eeed5fc789b9631e16fa924'
  has: 1415610c4657600080fd
  says: 'a recovered signer equal to an earlier one reverts: each owner signs once'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-103240cf, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title/justification/action: spend needs 2 DISTINCT owner signatures (required=2 of 2 owners),
    so the wallet locks once EITHER owner has real code, not both; the card should say ''once either owner takes
    real code'' (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ownbit 2-of-2 wallet (no ETH; the same two owners as 0x5f003f5e): a spend needs both owners''
    ECDSA signatures, each owner once, owners fixed (six-selector dispatcher, no setter), no ERC-1271. Re-rated
    HIGH to INFORMATIONAL, PQ-17, funds-locked. The refuter''s objection is applied: the wallet locks once EITHER
    owner takes real code, not both (title, justification, action and what-2 corrected, backed by its distinct-signer
    check).'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet, holding no ETH now, pays out only when both its two fixed owners sign a spend with ECDSA; anyone may relay the signatures. An owner with real code can no longer sign with ECDSA, and the other cannot sign twice; a delegation keeps working. Funds lock once either owner has real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x103240cf004b3abc3eeed5fc789b9631e16fa924#code) recovers each signature with ecrecover and needs both of its two owners to sign.

## Reviewer notes

### Mechanism

Unverified code (heimdall decompiled.sol as a lead, checked on the raw bytecode). The dispatcher has exactly six selectors: getRequired, spend(address,address,uint256,uint8[],bytes32[],bytes32[]) (selector 0x98ad68a7, a combined ETH/ERC20 spend), getOwners, getSpendNonce, generateMessageToSign and MAX_OWNER_COUNT; none adds, removes or replaces an owner, and none changes the threshold. spend has no caller check anywhere in the runtime (no CALLER opcode outside event fields), so any account may submit it; it recovers each signature through the ecrecover precompile (bytecode '60206040516020810390808403906000865af1') and reverts unless the recovered addresses are distinct, current owners, at least as many as getRequired(). getOwners() returns exactly two addresses at the block, both without code, and getRequired() is 2, so a spend needs both owners' signatures. Under EIP-8151 an owner whose account takes real code can no longer produce a recoverable ECDSA signature; once both owners have real code, no valid signature set remains and the wallet can never move anything again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Same act by a direct call alone: spend has no caller restriction already, but every call still runs the ecrecover-gated signature check; there is no path that skips it.
- Ruled out: An ERC-1271 path for an owner with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) appears in the runtime.
- Ruled out: A way to replace an owner or the threshold, or an upgrade: the full 6-selector dispatcher has no setter, and the tool reads no proxy.
- Ruled out: The other address running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
