---
id: tokentransferrelay-0c97d897-signed-shortcut-lost
format: 2
title: Relayed token transfers stop for owners whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for an owner whose account takes real code; direct transfers still work.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c97d897de97d4fce69ae0f7fcae654064fef80b'
  name: TokenTransferRelay
  code: verified
  code_url: https://etherscan.io/address/0x0c97d897de97d4fce69ae0f7fcae654064fef80b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell owners to transfer tokens directly, or finish relayed transfers, before their account takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x0c97d897de97d4fce69ae0f7fcae654064fef80b'
  file: contracts/TokenTransferRelay.sol
  line: 132
  has: address recoveredAddress = ecrecover(
  says: the signature check recovers with ecrecover
  for:
  - evidence-1
  - evidence-2
  - what
- id: cmp
  source: '0x0c97d897de97d4fce69ae0f7fcae654064fef80b'
  file: contracts/TokenTransferRelay.sol
  line: 138
  has: return recoveredAddress == signer;
  says: the recovered address must equal the named signer
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sig
  source: '0x0c97d897de97d4fce69ae0f7fcae654064fef80b'
  file: contracts/TokenTransferRelay.sol
  line: 168
  has: require(_verifySignature(info.from, _hash, info.sig), "TTR911");
  says: forward requires the owner's signature to recover to info.from
  for:
  - what
- id: role
  source: '0x0c97d897de97d4fce69ae0f7fcae654064fef80b'
  file: contracts/TokenTransferRelay.sol
  line: 152
  has: require(hasRole(FORWARDER_ROLE, msg.sender), "TTR01");
  says: only a FORWARDER_ROLE holder can call forward
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x0c97d897de97d4fce69ae0f7fcae654064fef80b'
  file: contracts/TokenTransferRelay.sol
  line: 172
  has: info.token.safeTransferFrom(info.from, address(this), totalTokens);
  says: forward pulls the owner's tokens from its wallet by transferFrom
  for:
  - evidence-3
  - what
- id: deadline
  source: '0x0c97d897de97d4fce69ae0f7fcae654064fef80b'
  file: contracts/TokenTransferRelay.sol
  lines:
  - 83
  - 85
  has: 'require(deadline >= block.timestamp, "TTR: EXPIRED");'
  says: ensure accepts any deadline not yet passed
  for:
  - notes
- id: token-type
  source: '0x0c97d897de97d4fce69ae0f7fcae654064fef80b'
  file: contracts/TokenTransferRelay.sol
  line: 55
  has: IERC20 token;
  says: the request names an ERC-20 token the owner holds, which the owner can transfer directly
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c97d897, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from entry-by-own-signature-only (PQ-21) to signed-shortcut-lost (PQ-19) INFORMATIONAL: TokenTransferRelay
    relays a transfer of the owner''s own ERC-20 tokens; forward requires FORWARDER_ROLE, recovers info.from with
    ecrecover and requires it to equal the signer, then pulls the owner''s approved tokens with transferFrom (TokenTransferRelay.sol
    132, 138, 152, 168, 172; ForwardInfo.token is IERC20 at line 55). The owner keeps the tokens in its wallet and
    can transfer them directly with the token''s transfer, so the signed relay is a signed shortcut lost beside
    a direct call: PQ-19, not PQ-21. Impact liveness, unfixed no-vouch (only a forwarder-role holder sends forward,
    so the owner cannot vouch). Reopened and corrected after the sibling 0x1ccaff02 refuter showed the pattern;
    its own refuter had agreed to the PQ-21 draft (answer kept as refute-before-edit.json).'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: forward requires FORWARDER_ROLE and requires ecrecover to equal info.from; the owner's ERC-20 tokens can still be transferred directly, so PQ-19 holds; checks pass."
  claims: "7c8e21c17f0922387f8f18be8fd0bb70b88ec7a4d8bdb1022f1a62bcdcecd400"
related: []
---

## What happens

Owners sign requests that a forwarder relays through forward. forward requires FORWARDER_ROLE, recovers the owner with ecrecover and requires it to equal the named from. An owner whose account takes real code cannot vouch, so the relay stops; the owner can still transfer its tokens directly.

## Evidence

- [forward](https://etherscan.io/address/0x0c97d897de97d4fce69ae0f7fcae654064fef80b#code) requires FORWARDER_ROLE, recovers info.from with ecrecover and requires it to equal the signer.
- [_verifySignature](https://etherscan.io/address/0x0c97d897de97d4fce69ae0f7fcae654064fef80b#code) returns ecrecover of the signed hash and compares it with the signer.
- [forward](https://etherscan.io/address/0x0c97d897de97d4fce69ae0f7fcae654064fef80b#code) pulls the owner's approved ERC-20 tokens with transferFrom; the owner can call the token's transfer directly.

## Reviewer notes

### Mechanism

TokenTransferRelay grants FORWARDER_ROLE to its deployer in the constructor and setupForwarders adds more. forward requires hasRole(FORWARDER_ROLE, msg.sender), builds the request hash, and requires _verifySignature(info.from, hash, info.sig). _verifySignature recovers with ecrecover over the eth-signed hash and returns recoveredAddress == signer. forward then increments nonce[info.from], pulls totalTokens from info.from to the contract by transferFrom, sends tokenAmount to info.recipient, and pays the remaining fee to msg.sender. The owner sends only its signature; a forwarder sends the call, so an owner whose account has real code cannot vouch there and forward reverts while the tokens stay in the owner's wallet. The request names an IERC20 token, so the owner can transfer the same tokens directly with the token's own transfer. ensure(deadline) accepts any future deadline.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: _verifySignature calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call on this contract: forward requires FORWARDER_ROLE, and no other function transfers the owner's tokens by request; the direct path is the token's own transfer, which stays open to the owner.
- Ruled out: Owner funds locked: tokens stay in the owner's wallet under its own allowance; forward pulls them only on the owner's signature.
- Ruled out: State at the block: ensure(deadline) accepts a future deadline and nonce[from] increments per request, so a fresh request is open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
