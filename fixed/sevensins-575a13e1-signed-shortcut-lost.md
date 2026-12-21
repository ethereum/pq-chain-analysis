---
id: sevensins-575a13e1-signed-shortcut-lost
format: 2
title: SevenSins holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls stop for a signer whose account takes real code; the same calls stay open when sent
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f'
  name: SevenSins
  code: verified
  code_url: https://etherscan.io/address/0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f#code
  copies: 1
  admin: '0x5851f8a80a8616378ff1cf2e2ee66e5529d1028f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to send transfers and approvals directly once their account takes real code; relayed calls
  stop.
evidence_level: source
checks:
- id: relay
  source: '0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to verify for the named user
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify compares the user with the ecrecover result and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a relayed call acts for the user appended to it
  for:
  - what
- id: direct
  source: '0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other call acts for its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: domain
  call: '0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0xc699ab2d596335be65d9fec28b6f0acfece2a89ea900cc4d3d55b06e1e0a3595'
  says: the signing domain is set for this address on mainnet
  for:
  - what
- id: supply
  call: '0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f'
  fn: totalSupply()(uint256)
  args: []
  is: '130'
  says: the collection has 130 tokens at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-575a13e1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SevenSins NFT: relayed meta-transactions need the user''s ECDSA signature; direct calls act for
    the caller; 130 tokens. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed. Correction by the reader: one evidence line was reworded; no claim changed.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay requires the ECDSA signer to equal the user (relay, recover); direct calls act for the caller (direct); 130 tokens (supply)"
  claims: "41b3eac2c1fe6da571de555858c2a63ea57c2a7a6b8498a2374f6de000f0f586"
related: []
---

## What happens

The SevenSins NFT runs any of its own functions for a user who signs a relayed call with ECDSA. Its collection has 130 tokens. A user whose account takes real code loses this relayed path but can still call the same functions directly. An EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f#code) requires that the ECDSA signer equals the user named in the call.
- [msgSender](https://etherscan.io/address/0x575a13e18b92b0a5382cf685fbd2c0dce9beb20f#code) takes the direct caller as the user when a call is not relayed.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 33) builds a MetaTransaction from the user's current nonce, requires verify (lines 46-47), which requires a non-zero user and that ecrecover over the EIP-712 hash equals that user (lines 98-99), increments the nonce and calls the contract itself with the user appended. ContextMixin.msgSender (ContentMixin.sol, lines 11 and 22) reads the appended user for self-calls and msg.sender otherwise; ERC721Tradable._msgSender returns it (line 97), so ERC721 transfers and approvals take the direct caller. The domain separator is set once in the constructor; no pause, cap or window guards the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with real code: verify only compares the ecrecover result with the user (lines 98-99).
- Ruled out: a lock: every relayed function stays open to the user's own direct call, since msgSender falls back to msg.sender (ContentMixin.sol, line 22).
- Ruled out: a rated issue: the signature is checked in the same call that uses it, and the code gives ecrecover no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
