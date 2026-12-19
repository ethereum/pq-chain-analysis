---
id: compressedoraclev1-e8447019-signed-shortcut-lost
format: 2
title: Signed updates stop for creators whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a creator that moves its own account to real code loses the signed path; its direct push still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  name: CompressedOracleV1
  code: verified
  code_url: https://etherscan.io/address/0xe844701934d9c6085b292e428f41b911cc0b3872#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Push updates directly from the creator's account, instead of by signature, before that account moves to
  real code.
evidence_level: source
checks:
- id: name
  source: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  file: contracts/oracles/compressed/CompressedOracle.sol
  line: 24
  has: contract CompressedOracleV1 is OracleBase, ICompressedOracleV1 {
  says: the contract is named CompressedOracleV1
  for:
  - name
- id: sigdecl
  source: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  file: contracts/oracles/compressed/CompressedOracle.sol
  line: 317
  has: function updateBySignature(address feedCreator, uint256 newSlotValue, bytes calldata signature)
  says: the signed update function
  for:
  - what
- id: sigrecover
  source: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  file: contracts/oracles/compressed/CompressedOracle.sol
  line: 344
  has: require(feedCreator == ECDSA.recover(hash, signature));
  says: the creator must equal the ECDSA recovery of the signature
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  file: contracts/oracles/compressed/CompressedOracle.sol
  lines:
  - 362
  - 363
  has: if (creator == address(0)) creator = msg.sender;
  says: with no remapping the sender pushes into its own namespace
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pusherecover
  source: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  file: contracts/oracles/compressed/CompressedOracle.sol
  line: 240
  has: require(pusher == ECDSA.recover(hash, signatures[i]));
  says: allowPushers recovers with ECDSA
  for:
  - notes
- id: pushercontract
  source: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  file: contracts/oracles/compressed/CompressedOracle.sol
  line: 272
  has: pusher.staticcall(abi.encodeWithSignature("isPusher(address)", msg.sender));
  says: allowContractPushers asks the pusher contract isPusher
  for:
  - notes
- id: valid
  call: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  fn: updateBySignature(address,uint256,bytes)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '26959946667150639794667015087019630673637144422540572940615796873217'
  - '0xfffa9baf4a3b0110ddd4f70c842f57cbab7cdcea4192f37db0a8dedaf9ae98ba2857809c36f1c19b7fe211364b8ffaa567dbbf05c60ccbb73aca1bf166d6e0971c'
  is: 'true'
  says: a valid signature from a throwaway key is accepted at the block
  for:
  - what
- id: junk
  call: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  fn: updateBySignature(address,uint256,bytes)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '26959946667150639794667015087019630673637144422540572940615796873217'
  - '0xababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab'
  reverts: true
  says: a bad signature from an owner address without code reverts
  for:
  - what
- id: stubjunk
  call: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  fn: updateBySignature(address,uint256,bytes)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '26959946667150639794667015087019630673637144422540572940615796873217'
  - '0xababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature still reverts when the owner address holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0xe844701934d9c6085b292e428f41b911cc0b3872'
  data: '0x000000000100000000000000000000000000000000000000000001a1ec84a75801'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: a direct push from an address that holds code runs without reverting
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe8447019, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateBySignature requires feedCreator == ECDSA.recover (CompressedOracle.sol:344); valid returns true (path live) and stubjunk reverts, so no ERC-1271 branch; direct fallback push runs."
  claims: "bafe81bba130562467e6d5185e172c270444959ed68c4c75b9c5fddde5455107"
related: []
---

## What happens

updateBySignature accepts a signed update only if ECDSA recovers the named creator; a valid signature is accepted. A creator whose account takes real code is not asked through ERC-1271, so its signed updates fail. Its direct push through the fallback still works.

## Evidence

- [updateBySignature](https://etherscan.io/address/0xe844701934d9c6085b292e428f41b911cc0b3872#code) requires the feed creator to equal the ECDSA recovery of the signature.
- The [fallback](https://etherscan.io/address/0xe844701934d9c6085b292e428f41b911cc0b3872#code) pushes into the sender's own namespace when no remapping is set.

## Reviewer notes

### Mechanism

sigdecl and sigrecover show the signed path: its recovered address must equal feedCreator, with no other branch. valid shows a valid signature accepted at the block; junk and stubjunk show a bad signature reverts the same with and without an ERC-1271-answering code at the creator. fallback and direct show the creator's own push path needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in updateBySignature: stubjunk reverts like junk, so code at the creator is never asked.
- Ruled out: allowPushers (pusherecover) also recovers with ECDSA, and allowContractPushers (pushercontract) asks isPusher instead; neither is part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
