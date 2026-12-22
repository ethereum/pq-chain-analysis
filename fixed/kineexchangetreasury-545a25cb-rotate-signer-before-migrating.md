---
id: kineexchangetreasury-545a25cb-rotate-signer-before-migrating
format: 2
title: 'KineExchangeTreasury: replace the truth holder before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: A claim needs the truth holder's signature; the owner can replace it before its account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  name: KineExchangeTreasury
  code: verified
  code_url: https://etherscan.io/address/0x545a25cbbcb63a5b6b65af7896172629ca763645#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6e17ae4b683ed2ee7cb7414a92bd8316f330191'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the truth holder with _changeTruthHolder before its account takes real code, or claims stop.
evidence_level: source
checks:
- id: code-here
  code: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  is: contract
  bytes: 6313
  says: the address runs its own 6,313 bytes of treasury code
  for:
  - notes
- id: claim-fn
  selector: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  fn: claim(bytes,bytes)
  says: the deployed code has the signed claim entry point
  for:
  - notes
- id: claim-body
  source: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  file: Users/daixu/KINE/Codes/kine-protocol/contracts/KineExchangeTreasury.sol
  line: 72
  has: function claim(bytes calldata message, bytes calldata signature) external notPaused {
  says: claim is defined here
  for:
  - what
- id: recover
  source: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  file: Users/daixu/KINE/Codes/kine-protocol/contracts/KineExchangeTreasury.sol
  lines:
  - 86
  - 89
  has: return ecrecover(hash, v, r, s);
  says: the claim recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  file: Users/daixu/KINE/Codes/kine-protocol/contracts/KineExchangeTreasury.sol
  line: 74
  has: require(source == truthHolder, "only accept truthHolder signed message");
  says: the recovered address must equal the stored truth holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: change-body
  source: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  file: Users/daixu/KINE/Codes/kine-protocol/contracts/KineExchangeTreasury.sol
  line: 102
  has: function _changeTruthHolder(address newTruthHolder) external onlyOwner {
  says: the owner can replace the truth holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  fn: owner()(address)
  is: '0xa6e17ae4b683ed2ee7cb7414a92bd8316f330191'
  says: the owner is set at this block
  for:
  - evidence-2
  - what
- id: holder
  call: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  fn: truthHolder()(address)
  is: '0x40db09fe393334a7a8f562a438e501048e120d08'
  says: the truth holder is set at this block
  for:
  - notes
- id: no-1271
  bytecode: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x545a25cbbcb63a5b6b65af7896172629ca763645'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r2-545a25cb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KineExchangeTreasury: claim (line 72) recovers the signer with source() (line 86, ecrecover at 89)
    and requires it to equal truthHolder (line 74), then transfers the claimed amount; _changeTruthHolder (line
    102) is owner-gated and the owner is set. PQ-17, INFORMATIONAL: a truth holder whose account takes real code
    cannot sign claims, and the owner can replace it before it migrates. The refuter agreed with no objection; an
    earlier reading objected that transferToCounterParty pays out without a signature, so the card now says it pays
    a claim only against the truth holder''s signature.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "d38973fe0e97b80b0f58817e9ad136dfafb5f4815371951b7b6b8062f66240b7"
related: []
---

## What happens

KineExchangeTreasury pays a claim only against a message signed by its truth holder. The claim recovers the signer with ecrecover and requires it to equal truthHolder. A truth holder whose account takes real code cannot sign claims; the owner can replace it.

## Evidence

- [claim](https://etherscan.io/address/0x545a25cbbcb63a5b6b65af7896172629ca763645#code) recovers the signer with ecrecover and requires it to equal the truth holder.
- [_changeTruthHolder](https://etherscan.io/address/0x545a25cbbcb63a5b6b65af7896172629ca763645#code) lets the owner replace the truth holder with no signature.

## Reviewer notes

### Mechanism

claim (KineExchangeTreasury.sol line 72) recovers the signer with source() (line 86, ecrecover at line 89 over the Ethereum-signed message) and requires it to equal truthHolder (line 74), then marks the claim and transfers the amount (lines 81-82). _changeTruthHolder (line 102) writes a new truth holder and is callable only by the owner, which is set at this block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas; the scan records no constant gas.
- Ruled out: Another signed path: only claim recovers a signature; the operator and counter party roles are not signature-checked.
- Ruled out: A signature held and checked later: claim spends the signature in the same call, and claimHistory refuses a second claim with the same id (line 77).
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: A dead owner: owner() is set at this block, so the truth holder can be replaced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
