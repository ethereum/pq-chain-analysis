---
id: octralightclient-c01ca57d-fixed-signer
format: 2
title: Light client halts for good if its only validator takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose the next header and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  name: OctraLightClient
  code: verified
  code_url: https://etherscan.io/address/0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 552
impact: liveness
unfixed: third-party
action: Deploy a new light client with another validator key before the validator's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  line: 138
  has: address signer = ecrecover(headerId, v, r, s);
  says: each header signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  lines:
  - 139
  - 140
  has: if (!isValidator[signer]) revert UnknownSigner();
  says: a zero recovery reverts and the recovered address must be a stored validator
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  line: 146
  has: if (valid < QUORUM) revert QuorumNotReached();
  says: at least QUORUM validators must sign
  for:
  - what
- id: setonly
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  lines:
  - 82
  - 88
  has: isValidator[v] = true;
  says: the validator list is written in the constructor loop, the only write to it in the source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: hash
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  line: 120
  has: h.validatorSetHash != VALIDATOR_SET_HASH
  says: each header must carry the validator set hash, an immutable fixed at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: q1
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: QUORUM()(uint256)
  is: '1'
  says: one signature is enough
  for:
  - what
- id: count
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: validatorCount()(uint256)
  is: '1'
  says: there is one validator
  for:
  - what
- id: v0
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: validators(uint256)(address)
  args:
  - '0'
  is: '0x33f61fd783a92f04352eed64c43219ef1e327a51'
  says: the one validator
  for:
  - evidence-3
  - justification
  - what
- id: deleg
  code: '0x33f61fd783a92f04352eed64c43219ef1e327a51'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: the validator's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - what
- id: signercode
  replay: '0x8eafce8220c7bb8c05dd667e5646999246576d451506bbd82bdd4b52974cf013'
  run: eip8151_signer_code
  ok: false
  says: a real direct submitHeader reverts once the validator's account has real code
  for:
  - what
- id: "who-sends"
  source: "0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d"
  file: "src/OctraLightClient.sol"
  line: 111
  has: "function submitHeader("
  says: "submitHeader doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c01ca57d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: OctraLightClient has one validator stored only by its constructor, an immutable validator-set hash
    and no upgrade: moved to fixed-signer, INFORMATIONAL under PQ-17 (a new light client is the fix). Stays a candidate:
    which contracts read bridgeRootOf is open. Refuter agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitHeader requires ecrecover to return a stored validator (lines 138-140); validators are written only in the constructor (82-88); QUORUM=1, one validator, 7702-delegated at the block"
  claims: "fbb6a0cb8dbb97fd5a4c8445f3428b657175b9cb296b569d4c7956d94f55a151"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge users bring the key's signature and lose the next header; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "df9bf2d54cb73ae0402ae9e9395cb4a9ddb0188417b271c39184fc6024445906"
related: []
---

## What happens

It accepts a header only when its stored validators sign it with ECDSA; it has one validator and needs one signature. No function replaces the validator and the code cannot be upgraded. If that account takes real code, headers stop for good. Bridge users cannot make it vouch.

## Evidence

- [submitHeader](https://etherscan.io/address/0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d#code) recovers each signature with ecrecover and rejects any signer not in the validator list.
- The validator list is written only in the [constructor](https://etherscan.io/address/0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d#code), and each header must carry the validator set's hash fixed at deployment.
- The [validator's account](https://etherscan.io/address/0x33f61fd783a92f04352eed64c43219ef1e327a51) holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

submitHeader (lines 111-158) checks the header's version, chain ids, bridge id and validatorSetHash against immutables (line 120), hashes it, then for each 65-byte signature calls ecrecover (line 138), reverts on a zero address, requires isValidator[signer] (line 140) and strictly increasing signers, and requires at least QUORUM valid signatures (line 146). isValidator and validators are written only in the constructor loop (lines 82-91); QUORUM and VALIDATOR_SET_HASH are immutables. At the block validatorCount and QUORUM are 1 and validators(0) is 0x33f61fd783a92f04352eed64c43219ef1e327a51, which holds an EIP-7702 delegation, so it still recovers under EIP-8151. If it takes real code, ecrecover returns zero and every header reverts with InvalidSignature; the replay of a real submitHeader with code at the signer reverts. The contract is not paused. Amended text: bridge users need the key's signature and lose the next header when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: submitHeader has none (lines 131-144).
- Ruled out: a function that replaces the validator: no function outside the constructor writes isValidator or validators; QUORUM and VALIDATOR_SET_HASH are immutable, and the AccessControl roles only pause (guardian) and unpause (admin). The tool reads no proxy, so only a new deployment changes the key.
- Ruled out: a signature checked again after others relied on it: a header is checked once, in the call that submits it; a relayer holding a signed header has acted on nothing it loses.
- Ruled out: dormancy: paused() is false at the block, and the replayed header transaction 0x8eafce8220c7bb8c05dd667e5646999246576d451506bbd82bdd4b52974cf013 succeeded.
- Ruled out: a separate rated issue beside this notice, not folded in: that transaction, a direct submitHeader from 0xa3fa453e18018456620ab7a55cc811e2a40ed228 with a gas limit of 140,834 of which 139,697 was used, fails out of gas under EIP-8151 alone (runs eip8151 and eip8151_signer_delegated). That is a sender-gas-limits finding for the relayer's gas limit; the dossier has no eip8151_more_gas run for it.

### Questions

- Which contracts read this light client's bridge roots (bridgeRootOf) and whose funds they release? The dossier lists no dependents, while scan.dependent_codes counts 4; who relies on it, and so whose value, is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
