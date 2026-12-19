---
id: dealmanager-605e9291-signed-shortcut-lost
format: 2
title: DealManager principals lose relayed offers if their account takes code
status: confirmed
severity: INFORMATIONAL
justification: The relayer overloads need the principal's signature; the direct overloads stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  name: "DealManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x605e9291fa32bae6bf8255d91d59d635a4f4bed9#code
  proxy_of:
  copies: 1
  family: "0x1e95d6c285f2a571b45553a892147843cce4bf9da6232249065ea6de291b1fdf"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Post, cancel and accept offers through the direct overloads once the principal's account takes code.
evidence_level: source
checks:
- id: relay-src
  source: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  file: src/storage/SecondaryTradeStorage.sol
  lines: [159, 162]
  has: "function postOffer(PostOfferParams calldata params, address forAddr, uint256 nonce, bytes memory sig) external"
  says: the relayer overload of postOffer attributes the offer to forAddr on its EIP-712 signature
  for: [what, evidence-1, justification]
- id: verify-src
  source: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  file: src/storage/SecondaryTradeStorage.sol
  lines: [827, 828]
  has: "if (!EIP712Lib.verifySignature(EIP712_NAME, EIP712_VERSION, address(this), forAddr, structHash, sig))"
  says: the authorization recovers to forAddr with ecrecover, no ERC-1271 path
  for: [what, justification]
- id: direct-src
  source: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  file: src/storage/SecondaryTradeStorage.sol
  line: 165
  has: "function postOffer(PostOfferParams calldata params) external returns (bytes32 offerId) {"
  says: postOffer has a direct overload attributing the offer to the caller, no signature
  for: [justification, action, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the relayer overloads recover to forAddr with ecrecover (relay-src, verify-src); the direct overloads attribute to the caller (direct-src)"
  claims: "ad30c3008ddbf4a4d72f99654046635374551f14283178217983282933c2887d"
related: []
---

## What happens

This DealManager lets a relayer post, cancel and accept secondary-market offers for a principal whose EIP-712 signature recovers to them. A principal whose account takes real code stops recovering in the relayer overloads; the direct overloads do the same acts from the caller.

## Evidence

- [postOffer with forAddr](https://etherscan.io/address/0x605e9291fa32bae6bf8255d91d59d635a4f4bed9#code) verifies the principal's signature through EIP712Lib.verifySignature.
- [postOffer without](https://etherscan.io/address/0x605e9291fa32bae6bf8255d91d59d635a4f4bed9#code) attributes the offer to the caller directly.

## Reviewer notes

### Mechanism

A standalone DealManager (verified source, no proxy) whose storage links through SecondaryTradeStorage. The relayer overloads of postOffer, cancelOffer and acceptOffer (src/storage/SecondaryTradeStorage.sol lines 159-162, 575-578, 621-624) build a struct hash over the params, forAddr and an unordered nonce, then _verifyForAuth (lines 815-827) requires EIP712Lib.verifySignature — ecrecover against forAddr, no ERC-1271 path. The direct overloads (postOffer at line 165, cancelOffer at line 586) do the same acts from the caller. A principal whose account takes real code loses the relayed paths and keeps the direct ones; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
