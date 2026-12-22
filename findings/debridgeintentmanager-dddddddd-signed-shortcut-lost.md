---
id: debridgeintentmanager-dddddddd-signed-shortcut-lost
format: 2
title: DeBridge signed intent fills need a vouching wallet once the account takes code
status: candidate
severity: INFORMATIONAL
justification: A migrated owner's signed fill needs a wallet that vouches; pre-submitting keeps the act open, so
  nothing locks.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddddddddeb2e68ee19832e356fcb5537124a9708'
  name: DeBridgeIntentManager
  code: verified
  code_url: https://etherscan.io/address/0xff09c2c917180cddb5d217073dd774faa4a47677#code
  proxy_of: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  copies: 1
  upgradeable: 'yes'
  admin: '0xabac0e0ab68fc34441b36015bb952cd8f378283f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell intent owners a vouching wallet keeps the signed path; pre-submitted intents and direct allowances
  never needed one.
evidence_level: source
checks:
- id: recover
  source: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  file: SigConstraintsProcessorLib.sol
  lines:
  - 36
  - 40
  has: address signer = ECDSA.recover(digest, _signature);
  says: the signature is recovered with the precompile and must recover to the intent owner, else the fill reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: modes
  source: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  file: SigConstraintsProcessor.sol
  lines:
  - 41
  - 48
  has: '0x00: pre-submitted intent, no payload expected'
  says: the envelope's first byte picks the mode; an empty envelope means a pre-submitted intent and no signature
  for:
  - notes
- id: nosig-mode
  source: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  file: SigConstraintsProcessor.sol
  lines:
  - 71
  - 80
  has: return (address(0), true);
  says: the pre-submitted mode checks no signature and marks the fill as submitted
  for:
  - action
  - evidence-2
  - justification
  - what
- id: submit-direct
  source: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  file: IntentSubmissionManager.sol
  lines:
  - 35
  - 39
  has: submittedIntents[msg.sender][intentId] = true;
  says: submitIntent records the pre-submission under the caller's own address, so the owner's account makes it
  for:
  - action
  - justification
  - what
- id: require-submitted
  source: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  file: DeBridgeIntentManager.sol
  lines:
  - 327
  - 330
  has: IntentSubmissionManagerLib.requireIntentSubmitted(
  says: a fill of a pre-submitted intent looks the submission up under the intent owner's address
  for:
  - notes
- id: pull
  source: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  file: SigBudgetProcessorLib.sol
  lines:
  - 223
  - 229
  has: IAllowanceHolder(_allowanceHolder).transferFrom(
  says: the fill pulls the input tokens from the intent owner's address, whoever sends it
  for:
  - evidence-2
  - what
- id: deleg-sig
  source: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  file: IntentDelegationSubmissionLib.sol
  lines:
  - 44
  - 47
  has: if (signer != _intentOwner)
  says: registering a delegation by signature also recovers and must recover to the intent owner
  for:
  - notes
- id: paused
  call: '0xddddddddeb2e68ee19832e356fcb5537124a9708'
  fn: paused()(bool)
  is: false
  says: the contract was not paused at the block
  for:
  - what
- id: version
  call: '0xddddddddeb2e68ee19832e356fcb5537124a9708'
  fn: version()(string)
  is: 2.3.0
  says: the implementation behind the proxy is initialized and reports version 2.3.0
  for:
  - what
- id: no-erc1271
  selector: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code, so a signer with code is never asked
  for:
  - notes
- id: no-erc1271-legacy
  selector: '0xff09c2c917180cddb5d217073dd774faa4a47677'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code too
  for:
  - notes
- id: fill-recent
  logs: '0xddddddddeb2e68ee19832e356fcb5537124a9708'
  topic: '0x468bbec59ef31302a01ec79118a0ae1e6704446b8ef5a09c07d9398cbaa0ffd9'
  from: 26437000
  to: 26438999
  has: '0xfec76603563a6d649e4709ed98fff74b76cb76ce574a793e49c6b81c16f921ed'
  says: the manager recorded a cross-chain fill of 1,000 USDC in the 2,000 blocks before the pinned block
  for:
  - evidence-3
  - what
- id: fill-tx
  tx: '0x71779cc17e38f7cdf1be514dcf81a04395b4c4d25c56b88c4561dc6bc72d57b7'
  to: '0x23e17e9c79a0ecDe25FB76869Ce215d39bA6e33d'
  ok: true
  says: that fill's transaction succeeded and was sent to a router that then called the manager
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dddddddd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: third-party is the wrong reason — the loser is the signer: the card''s own sentences
    say the intent owner loses their signed path, and the solver gains nothing from the failure; under the amended
    text the owner''s wallet can vouch for its own signature when called earlier in the same fill transaction, and
    the direct pre-submission path was never lost, so the card should carry no unfixed (PQ-19 is covered by a vouch,
    and its pattern text names only a locking 2,300-gas transfer as not cover (the card was edited after this answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DeBridge''s IntentManager, verified source at the block and filling intents hours before it: a solver
    filling an owner-signed intent pulls the owner''s tokens after the signature recovers to the intent owner; an
    empty signature envelope selects the pre-submitted mode recorded under the owner''s own address, which fills
    with no signature. The census read the row as own-signature-only-exit; the author moved it to signed-shortcut-lost
    (PQ-19) because the signature is a shortcut beside that direct path - the refuter agreed on the pattern from
    code, chain and its own log decode of a recorded 1,000-USDC fill. The refuter''s single objection, that the
    card carried the census''s not-covered framing, was resolved per the pattern''s own text: the signed path works
    again for a wallet that vouches in the fill transaction and the direct pre-submitted call was never lost, so
    the card carries no unfixed reason and waits for the lead''s sweep to move it to fixed/. A second notice shape
    (delegate modes that spend a stored, owner-replaceable delegation) is named in the card''s ruled-out notes,
    not judged here. Open: which signature modes real fills use, and which allowance mode they use.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mode decode, the pre-submission lookup under the owner's own address and the recorded fill settle the card; both acceptance selectors are absent."
  claims: "c385fed5dc83f327e41ec73ca3c9b4bbbc474c461fbc579ba78b6cbf0eb8e65f"
related: []
---

## What happens

A solver filling an owner-signed intent has the owner's tokens pulled from their address. A signed fill's check runs where the owner's wallet has not run: a wallet whose code vouches keeps the path, and a pre-submitted intent fills without a signature. It was live and filling intents at the block.

## Evidence

- [The intent manager](https://etherscan.io/address/0xff09c2c917180cddb5d217073dd774faa4a47677#code) recovers each signature with the precompile and reverts unless it recovers to the intent owner.
- [The fill](https://etherscan.io/address/0xff09c2c917180cddb5d217073dd774faa4a47677#code) pulls the input tokens from the intent owner's address, and an empty signature envelope selects the mode that needs none.
- [A cross-chain fill](https://etherscan.io/tx/0x71779cc17e38f7cdf1be514dcf81a04395b4c4d25c56b88c4561dc6bc72d57b7) pulled 1,000 USDC from the intent owner through this manager hours before the pinned block.

## Reviewer notes

### Mechanism

Four fill functions take the intent, a signature-constraints envelope and a budget envelope. The envelope's first byte picks the mode: an empty or 0x00 envelope means the intent was pre-submitted and no signature is checked, but the fill then requires the intent owner to have recorded that submission themselves (submitIntent stores it under the caller's own address, and the fill looks the id up under the owner's). Modes 0x01, 0x03 and 0x05 recover a 65-byte signature with the precompile and revert unless it recovers to the intent owner; modes 0x02, 0x04 and 0x06 take the recovered address as a delegate spending a delegation the owner registered earlier, by direct call or by a signature that must recover to the owner. On a pass the fill pulls the input tokens from the intent owner through the allowance holder or Permit2. Both recover sites call the precompile directly; there is no ERC-1271 branch. When the owner's account holds real...

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: both recover sites call the precompile directly, no ERC-1271 branch exists in the source, and neither the final nor the legacy isValidSignature selector appears in the runtime code.
- Ruled out: The row's own-signature-only reading: a pre-submitted intent fills with no signature, so the signature is a shortcut beside a direct path.
- Ruled out: A rechecked-signature finding: the signature is checked and used in the same call, so this is a notice.
- Ruled out: Closed paths: the contract was not paused and the global nullification timestamp is 0 at the block, so the fill paths are open.
- Ruled out: Gas: the recoveries are plain precompile calls with no fixed gas, and no replay is listed for this address.
- Ruled out: Not unused: a whole-life log scan of the cross-chain fill event records 1,702 fills from block 24,564,070 to the pinned block, the latest at 26,437,343; only that one event was scanned, not the same-chain events.
- Ruled out: A delegate mode beside the owner's signature: modes 0x02, 0x04 and 0x06 spend a stored delegation the owner can replace by direct call; its own reading, not judged here.
- Ruled out: The amended text covering the card: the signed path works again for an account whose wallet vouches in the fill transaction, and the direct pre-submitted call was never lost, so the card carries no unfixed reason.

### Questions

- Which signature modes real fills use, the owner's signature, a pre-submitted intent, or a delegate, is not established by the events; a trace read of recent fills would settle it.
- Which allowance mode real fills use, a standing allowance or a signed permit inside the fill, is not established; a signed permit is checked inside Permit2 or the token, which this card does not cover.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
