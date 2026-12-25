---
id: onestepproverhostio-0003a96b-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: confirmed
severity: LOW
justification: The sequencer has posted only calldata (no blob in 120,000 blocks checked); its setting already keeps it so.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0003a96b27ce73505b43ea1b71a5ab06bec568c4"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0003a96b27ce73505b43ea1b71a5ab06bec568c4#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the sequencer posting calldata, not blobs, while the KZG setup is pre-quantum.
evidence_level: source
primitive: kzg
checks:
- id: kzg-call
  source: "0x0003a96b27ce73505b43ea1b71a5ab06bec568c4"
  file: src/osp/OneStepProverHostIo.sol
  line: 199
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, evidence-1]
- id: fixed-z
  source: "0x0003a96b27ce73505b43ea1b71a5ab06bec568c4"
  file: src/osp/OneStepProverHostIo.sol
  line: 235
  has: 'require(bytes32(kzgProof[32:64]) == bytes32(z), "KZG_PROOF_WRONG_Z");'
  says: the evaluation point is fixed by the requested offset
  for: [notes]
- id: extracted
  source: "0x0003a96b27ce73505b43ea1b71a5ab06bec568c4"
  file: src/osp/OneStepProverHostIo.sol
  line: 237
  has: "extracted = kzgProof[64:96];"
  says: the value the proof claims at that point becomes the answer
  for: [what, evidence-1]
- id: entry-hostio
  call: "0x8faa21891b0b928afebd5314d1d313f8f7b34dac"
  fn: proverHostIo()(address)
  is: "0x0003a96b27ce73505b43ea1b71a5ab06bec568c4"
  says: the one-step-proof entry 0x8faa2189 uses this contract as its HostIo prover
  for: [what, evidence-2]
- id: cm-entry
  call: "0x73cfa0f6ae141212115657ad91ad918e5d34d882"
  fn: osp()(address)
  is: "0x8faa21891b0b928afebd5314d1d313f8f7b34dac"
  says: the challenge manager 0x73cfa0f6 uses that entry
  for: [evidence-2]
- id: rollup-cm
  call: "0x36c6c69a6186d4475fc5c21181cd980bd6e5e11f"
  fn: challengeManager()(address)
  is: "0x73cfa0f6ae141212115657ad91ad918e5d34d882"
  says: the rollup 0x36c6c69a uses that challenge manager
  for: [evidence-2]
- id: inbox-rollup
  call: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
  fn: rollup()(address)
  is: "0x36c6c69a6186d4475fc5c21181cd980bd6e5e11f"
  says: the sequencer inbox 0xd80a805c belongs to that rollup
  for: [evidence-2, evidence-3]
- id: whitelist
  call: "0x36c6c69a6186d4475fc5c21181cd980bd6e5e11f"
  fn: validatorWhitelistDisabled()(bool)
  is: false
  says: "the rollup's validator whitelist is not disabled: only whitelisted validators can play a dispute"
  for: [notes]
- id: batch
  tx: "0x94b550d6dcf66e584bc0b014ff16f602cad0882db70418bea6e139c897284e93"
  to: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
  ok: true
  says: a batch posted to that inbox as calldata, through addSequencerL2BatchFromOrigin
  for: [evidence-3, notes]
- id: inbox-impl
  storage: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000aed84b70be8117112a5aa0d93a7fbff463a03b18"
  says: the inbox runs the implementation at 0xaed84b70
  for: [action, justification]
- id: calldata-path
  selector: "0xaed84b70be8117112a5aa0d93a7fbff463a03b18"
  fn: addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)
  says: "that implementation takes a batch poster's batch as calldata: blobs can stop with no contract change"
  for: [action, justification]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KZG opening via 0x0A (lines 199,235,237) and the entry/challenge manager/rollup/inbox chain to this prover all re-read ok at block 26588000; blob/calldata posture stated"
  claims: "62c491ef7a080c73b036d8d7faa18bfef5614a532297f3dc328c787ab4814a72"
related: []
---

## What happens

This prover settles single steps of Arbitrum-stack chains' fraud proofs. A 32-byte word of an L1 blob is accepted once the point-evaluation precompile accepts its KZG proof; whoever holds the setup's secret can open a posted commitment to any value, and the dispute follows it.

## Evidence

- Lines 199-237 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x0003a96b27ce73505b43ea1b71a5ab06bec568c4) accept a blob word once precompile 0x0a accepts its KZG proof.
- The [inbox](https://etherscan.io/address/0xd80a805c86c14c879420ec6acb366d04d318fc0c) belongs to a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain [posts batches as calldata](https://etherscan.io/tx/0x94b550d6dcf66e584bc0b014ff16f602cad0882db70418bea6e139c897284e93), and none of the last 1,591 batches (the 120,000 blocks checked) used a blob.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 235), and the value claimed at z (line 237) is written into machine memory once precompile 0x0a accepts the proof (line 199). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. 3 rollups' inboxes reach it: inbox 0xd80a805c, rollup 0x36c6c69a, challenge manager 0x73cfa0f6, entry 0x8faa2189. Other inboxes on it: 0x7b0517e0 and 0xd04cf183, which stopped in blocks 25,002,731 and 24,783,740. Its chains post calldata: no blob batch from block 25,000,000.

### Checks

- eth_getCode at block 26,588,000: 15,257 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x0003a96b27ce73505b43ea1b71a5ab06bec568c4: verified, name OneStepProverHostIo
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from the SequencerInboxes that took a batch from block 24,500,000 (XATU traces), each walked at block 26,588,000 through rollup(), challengeManager(), osp() or oneStepProofEntry(), and proverHostIo().
- Second reading: re-read the chain entry-hostio through inbox-impl and calldata-path; re-ran the four source lines against the fetched verified source, matching text and line numbers. validatorWhitelistDisabled() on the rollup reads false (whitelisted validators only). Scanned the inbox's SequencerBatchDelivered logs back 120,000 blocks (60 windows of 1,999, the node's per-request cap): 1,591 batches, all calldata (batch-data-location byte 0), the latest (the cited tx) a type-2 transaction with no blob; a 50,000-block scan on the sibling chain onestepproverhostio-593ae406 (same code, same pattern) likewise found no blob. No window shows a type-3 transaction, so no blob commitment exists on this chain for a forged opening to apply to today.
- Not read: which organization runs this chain (not in verified source or the chain itself); it does not bear on the mechanism, the batch-location fact, or the rating.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417, as a candidate, LOW (as onestepproverhostio-a07cd154: a sequencer setting).
- 2026-12-09: second reading: added the whitelist check and the 120,000-block batch scan (no blob); justification and action corrected to "no blob exists today to forge"; LOW at the fix step.
- 2026-12-25: #5394: no inbox on this prover posted a blob from block 20,000,000 (parithosh's log read), so the value stays $0.
