---
id: chaoscube-471b0721-signed-shortcut-lost
format: 2
title: Chaos Cube holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay path stops for accounts with real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x471b07214e9855f6f6b2ca0347f1b4d76156063c'
  name: ChaosCube
  code: verified
  code_url: https://etherscan.io/address/0x471b07214e9855f6f6b2ca0347f1b4d76156063c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b171319274b85742bab91cc61b3070d1c24f6dd'
value:
  usd: 3744
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0x471b07214e9855f6f6b2ca0347f1b4d76156063c'
  file: ChaosCube.sol
  lines:
  - 2278
  - 2286
  has: ecrecover(
  says: verify accepts a meta-transaction only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: append
  source: '0x471b07214e9855f6f6b2ca0347f1b4d76156063c'
  file: ChaosCube.sol
  lines:
  - 2240
  - 2244
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract with the signer's address appended
  for:
  - what
- id: sender
  source: '0x471b07214e9855f6f6b2ca0347f1b4d76156063c'
  file: ChaosCube.sol
  lines:
  - 2068
  - 2077
  has: if (msg.sender == address(this)) {
  says: relayed calls take the appended address as the caller
  for:
  - what
- id: direct
  source: '0x471b07214e9855f6f6b2ca0347f1b4d76156063c'
  file: ChaosCube.sol
  line: 1391
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom is open to the token owner's own direct call
  for:
  - justification
  - what
- id: approve
  source: '0x471b07214e9855f6f6b2ca0347f1b4d76156063c'
  file: ChaosCube.sol
  line: 1376
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll is open to a direct call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-471b0721, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/value: the 2.075 ETH is operator mint revenue, already locked today (withdrawPayments drains
    only an escrow that is never funded); the card should say whose = operator, and say this ETH is locked regardless
    of the change'
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chaos Cube (verified): executeMetaTransaction relays a user''s ECDSA-signed call (no ERC-1271);
    the same calls stay open directly. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter''s whose objection
    is not taken onto the card: its 2.075 ETH has no way out today, whoever migrates (the owner''s tx.origin-gated
    withdrawPayments draws only on the PullPayment escrow 0x89221b90, which holds nothing and never receives a deposit);
    that is not an effect of the change, so the card leaves whose empty. The refuter agreed with the rest.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms executeMetaTransaction accepts only an ecrecover match with no ERC-1271 path and runs the call as the signer via ContextMixin, while transferFrom/setApprovalForAll stay open directly; PQ-19 migration notice at INFORMATIONAL with liveness impact fits the rules."
  claims: "8f3250cc89948ea31f7b49b3a94c7ec21b8962b6b6a5b535b8444236ceee6a79"
related: []
---

## What happens

Chaos Cube lets anyone relay a call for a user who signed it with ECDSA, then runs it as that user. A user whose account takes real code can no longer sign relayed calls; an EIP-7702 delegation keeps working, and the user can still make the same calls directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x471b07214e9855f6f6b2ca0347f1b4d76156063c#code) accepts a call only if ecrecover returns the named user, with no ERC-1271 check.

## Reviewer notes

### Mechanism

executeMetaTransaction builds an EIP-712 hash of the user's nonce, address and call data; verify requires ecrecover of that hash to equal userAddress (lines 2270-2290). It then calls the contract itself with userAddress appended (line 2242); ContextMixin.msgSender reads the appended address when msg.sender is the contract (lines 2068-2077), so ERC721 transfers, approvals and owner settings run as the signer. Every relayed function is a public function the user can call directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify compares the ecrecover result only (lines 2278-2286).
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover built-in, which forwards all gas.
- Ruled out: owner withdrawals depend on tx.origin (callerIsUser), not on a signature; out of scope here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
