---
id: dealmanager-7f976429-signed-shortcut-lost
format: 2
title: "Deal principals lose relayed offers if their account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Only the principal's own move to real code stops its signatures; the same act stays open to it by a direct call."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x7f97642994fca902ca56c0c6c6970413b893854f"
  name: "DealManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f97642994fca902ca56c0c6c6970413b893854f#code
  proxy_of: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Tell principals whose accounts take real code to post, cancel and accept offers by direct calls."
evidence_level: source
checks:
- id: relay
  source: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  file: "src/storage/SecondaryTradeStorage.sol"
  lines: [159, 162]
  has: "function postOffer(PostOfferParams calldata params, address forAddr, uint256 nonce, bytes memory sig) external"
  says: "a relayer posts an offer for a principal with the principal's signature"
  for: [what, evidence-1, notes]
- id: verify
  source: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  file: "src/storage/SecondaryTradeStorage.sol"
  lines: [827, 828]
  has: "if (!EIP712Lib.verifySignature(EIP712_NAME, EIP712_VERSION, address(this), forAddr, structHash, sig))"
  says: "the signature must recover to that principal"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: signed-other
  call: "0x7f97642994fca902ca56c0c6c6970413b893854f"
  data: "0xa5baa3b11111111111111111111111111111111111111111111111111111111111111111000000000000000000000000eb0a163a440a079c34275ba22e7760887fff65000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000416a03983a2908ed27739e83ebaed63b7f4f4e13d030f8af37cd40626cdf981b1400fceb26bb8c431604300ded4783c10c258fb438d44ebd89a5e861e7435c02341c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000dd"
  reverts_with: "0x947b3806"
  says: "a relayed cancel signed by another key is refused at the signature"
  for: [evidence-1, justification, notes]
- id: signed
  call: "0x7f97642994fca902ca56c0c6c6970413b893854f"
  data: "0xa5baa3b11111111111111111111111111111111111111111111111111111111111111111000000000000000000000000eb0a163a440a079c34275ba22e7760887fff65000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000415dcca5a995c113d42230039c1f5e5b1bd94913f815f84fbe6371bacb96f0b4e33e1efb0f842b377a97bddd5c6dbda0728b99f0df9dca4b03a681a1a3163651471c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000dd"
  reverts_with: "0x07134d00"
  says: "with the principal's own signature it passes that check and stops at the next one, as no such offer exists"
  for: [evidence-1, notes]
- id: direct
  source: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  file: "src/storage/SecondaryTradeStorage.sol"
  line: 165
  has: "function postOffer(PostOfferParams calldata params) external returns (bytes32 offerId) {"
  says: "a principal posts an offer by a direct call, with no signature"
  for: [what, evidence-2, justification, action, notes]
- id: direct-cancel
  source: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  file: "src/storage/SecondaryTradeStorage.sol"
  line: 293
  has: "_cancelOffer(offerId, msg.sender);"
  says: "and cancels one"
  for: [what, evidence-2, action, notes]
- id: direct-accept
  source: "0x605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  file: "src/storage/SecondaryTradeStorage.sol"
  line: 333
  has: "function acceptOffer(AcceptOfferParams calldata params) public returns (bytes32 settlementAgreementId) {"
  says: "and accepts one"
  for: [what, evidence-2, action, notes]
- id: logic
  storage: "0x7f97642994fca902ca56c0c6c6970413b893854f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000605e9291fa32bae6bf8255d91d59d635a4f4bed9"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayed post/cancel/accept need the principal's ECDSA signature, and each has a direct form taking the caller as principal; the proxy's slot names the cited code; PQ-19 INFORMATIONAL."
  claims: "c45451a57f7f6286f22248c23736f729b2cef8fcbc21fd07b3b37dc0b55ebb08"
related: []
---

## What happens

Relayers can post, cancel and accept secondary-market offers here for a principal who signed them by ECDSA. A principal whose account takes real code loses the relayed way; an EIP-7702 delegation keeps working, and the principal does the same acts by direct calls.

## Evidence

- The relayed functions in [the code](https://etherscan.io/address/0x605e9291fa32bae6bf8255d91d59d635a4f4bed9#code) need a signature that recovers to the principal; one by another key is refused.
- Each has a direct form that [takes the caller](https://etherscan.io/address/0x7f97642994fca902ca56c0c6c6970413b893854f) as principal, without a signature.

## Reviewer notes

### Mechanism

The proxy runs 0x605e9291fa32bae6bf8255d91d59d635a4f4bed9. The relayed forms of postOffer (line 159), cancelOffer (line 281) and acceptOffer (line 327) pass the principal's address and signature to _verifyForAuth, which requires ECDSA to recover that address (line 827). The direct forms (lines 165, 292 and 333) use the caller. Under EIP-8151 a principal with real code recovers to nothing, so only the relayed forms stop.

### Checks

- eth_getCode at block 26,732,540: 130 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x605e9291fa32bae6bf8255d91d59d635a4f4bed9
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x7f97642994fca902ca56c0c6c6970413b893854f: not verified; Etherscan shows only a Similar Match of 0xc9d5d0dedd124f9351e5880469f25ab41869aeb9, a lead
- Sourcify for 0x605e9291fa32bae6bf8255d91d59d635a4f4bed9: verified, name DealManager
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The implementation has an entry of its own, `dealmanager-605e9291-signed-shortcut-lost`, though it is only the proxy's code.
- Not read here: the agreement signatures an offer carries, which the registry `0xa9e808b8` checks; that contract has its own card.
- The proxy has been used: direct offers ran between blocks 26,395,787 and 26,600,918.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
