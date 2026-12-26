---
id: onestepproverhostio-ddad5e59-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: confirmed
severity: MEDIUM
justification: "A stolen batch poster's key can post a blob though the chain uses calldata; only the owner's upgrade ends that."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xddad5e59d056078a4e67a9d42e21ce8057f22d60#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the sequencer inbox to refuse blob batches, or the prover to read no blob, before the KZG setup can be broken."
evidence_level: source
checks:
- id: kzg-call
  source: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  file: src/osp/OneStepProverHostIo.sol
  line: 183
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: a blob word is accepted once the point-evaluation precompile accepts its KZG proof
  for: [what, evidence-1]
- id: fixed-z
  source: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  file: src/osp/OneStepProverHostIo.sol
  line: 219
  has: 'require(bytes32(kzgProof[32:64]) == bytes32(z), "KZG_PROOF_WRONG_Z");'
  says: the evaluation point is fixed by the requested offset
  for: [notes]
- id: extracted
  source: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  file: src/osp/OneStepProverHostIo.sol
  line: 221
  has: "extracted = kzgProof[64:96];"
  says: the value the proof claims at that point becomes the answer
  for: [what, evidence-1]
- id: entry-hostio
  call: "0x91cb57f200bd5f897e41c164425ab4db0991a64f"
  fn: proverHostIo()(address)
  is: "0xddad5e59d056078a4e67a9d42e21ce8057f22d60"
  says: the one-step-proof entry 0x91cb57f2 uses this contract as its HostIo prover
  for: [what, evidence-2]
- id: cm-entry
  call: "0x1791edf1415432195d737d067b2118c3f303d2c3"
  fn: oneStepProofEntry()(address)
  is: "0x91cb57f200bd5f897e41c164425ab4db0991a64f"
  says: the challenge manager 0x1791edf1 uses that entry
  for: [evidence-2]
- id: rollup-cm
  call: "0x0aeae1a2a6f24284aa676b1e93f44adc1a712850"
  fn: challengeManager()(address)
  is: "0x1791edf1415432195d737d067b2118c3f303d2c3"
  says: the rollup 0x0aeae1a2 uses that challenge manager
  for: [evidence-2]
- id: inbox-rollup
  call: "0x93ca3db0df3e78e798004bbe14e1ade222b14dfa"
  fn: rollup()(address)
  is: "0x0aeae1a2a6f24284aa676b1e93f44adc1a712850"
  says: the sequencer inbox 0x93ca3db0 belongs to that rollup
  for: [evidence-2, evidence-3]
- id: batch
  tx: "0x3b3c35778d8061781cd32931290d0b970159b142d7277cfcead8c7eecc032a87"
  to: "0x93ca3db0df3e78e798004bbe14e1ade222b14dfa"
  ok: true
  says: a batch posted to that inbox as blobs
  for: [evidence-3, notes]
- id: inbox-impl
  storage: "0x93ca3db0df3e78e798004bbe14e1ade222b14dfa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  says: the inbox runs the implementation at 0x6f2e7f9b
  for: [action, justification]
- id: calldata-path
  selector: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  fn: addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)
  says: "that implementation also takes a batch as calldata, which does not stop a blob batch"
  for: [notes]
- id: blob-poster
  call: "0x93ca3db0df3e78e798004bbe14e1ade222b14dfa"
  fn: isBatchPoster(address)(bool)
  args: ["0xceeaec6b7e010fe1ac253ebd6f93eebf9249cd7e"]
  is: true
  says: "the sender of both the blob batch and the newest calldata batch is an authorized batch poster of that inbox"
  for: [evidence-3, notes]
- id: calldata-batch
  tx: "0x48fe701b25775a817f498117bb2887790f1484b524cf74f0fdc70cd1acc12d2e"
  to: "0x93ca3db0df3e78e798004bbe14e1ade222b14dfa"
  ok: true
  says: "the chain's newest batch before the block (26,587,834), a type-2 calldata transaction"
  for: [evidence-3, justification, notes]
- id: confirm-period
  call: "0x0aeae1a2a6f24284aa676b1e93f44adc1a712850"
  fn: confirmPeriodBlocks()(uint64)
  is: 40320
  says: "an assertion is confirmed after 40,320 blocks, past which a disputed step is settled"
  for: [notes]
- id: live
  logs: "0x0aeae1a2a6f24284aa676b1e93f44adc1a712850"
  topic: "0xfc42829b29c259a7370ab56c8f69fce23b5f351a9ce151da453281993ec0090c"
  from: 26584001
  to: 26586000
  min: 1
  says: "the rollup confirmed an assertion in the days before the block: the chain is live"
  for: [notes]
- id: blob-gate
  source: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  file: src/bridge/SequencerInbox.sol
  line: 365
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "the same inbox code takes a batch as blobs from any batch poster"
  for: [what, justification, action, notes]
- id: blob-switch
  source: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  file: src/bridge/SequencerInbox.sol
  line: 138
  has: "bool internal immutable hostChainIsArbitrum"
  says: "the only switch that refuses blobs is fixed in the code: no setter changes it"
  for: [justification, action, notes]
- id: remove-poster
  source: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  file: src/bridge/SequencerInbox.sol
  line: 814
  has: "function setIsBatchPoster("
  says: "a batch poster can be removed, which stops its calldata batches too"
  for: [notes]
- id: whitelist
  call: "0x0aeae1a2a6f24284aa676b1e93f44adc1a712850"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "only whitelisted validators play a dispute on chain 97741"
  for: [notes]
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
  claims: "dd550da70915e1f8ce7376330128c84bd6980540dd5f30948f66f8e5a868c917"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 18 checks and the header facts re-ran ok at the card's block (ref checks are written records). Keeping honest batches in calldata is not a fix while a stolen poster key can post a blob (the owner, 2026-12-26): the inbox takes a blob batch from any batch poster, the only switch that refuses blobs is an immutable, and removing the poster stops calldata batches too, so ending the blob path takes the rollup owner's upgrade. No run shows that withdrawals settle with the poster removed. MEDIUM holds by the blob-path rule, and the batch poster's key is named as a guard."
  claims: "ecc33faa5f4c661984f8395c8c41868d4d0e57bbee8ce2533787a8c8d40edf24"
related: []
---

## What happens

This prover settles steps of Arbitrum-stack fraud proofs. It accepts a 32-byte blob word once the KZG precompile accepts its proof, so the setup's secret opens a posted blob to any value. The chain now posts calldata, but a stolen batch poster's key can add a blob.

## Evidence

- Lines 183-221 of the [verified source](https://sourcify.dev/server/repo-ui/1/0xddad5e59d056078a4e67a9d42e21ce8057f22d60) accept a blob word once precompile 0x0a accepts its KZG proof.
- The [inbox](https://etherscan.io/address/0x93ca3db0df3e78e798004bbe14e1ade222b14dfa) belongs to a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain's batch poster has [posted blobs](https://etherscan.io/tx/0x3b3c35778d8061781cd32931290d0b970159b142d7277cfcead8c7eecc032a87); its [newest batch](https://etherscan.io/tx/0x48fe701b25775a817f498117bb2887790f1484b524cf74f0fdc70cd1acc12d2e) before the block is calldata.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 219), and the value claimed at z (line 221) is written into machine memory once precompile 0x0a accepts the proof (line 183). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. Chain 97741: inbox 0x93ca3db0, rollup 0x0aeae1a2, challenge manager 0x1791edf1, entry 0x91cb57f2; one known batch poster (0xceeaec6b). The filer's XATU walk found 20 other inboxes reaching this prover, all posting calldata (not re-read here). Guards: a forger who needs a new blob needs a batch poster's key (SequencerInbox line 365); the validators are whitelisted, so one of their keys too. No setting refuses only blobs: the owner's setters (lines 805-889) cover time limits, posters, keysets, sequencers and the poster manager, the fee pricer and the delay buffer; the switch for blobs, hostChainIsArbitrum (line 138), is immutable; setIsBatchPoster(poster, false) stops calldata too.

### Checks

- eth_getCode at block 26,588,000: 16,960 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xddad5e59d056078a4e67a9d42e21ce8057f22d60: verified, name OneStepProverHostIo
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from the SequencerInboxes that took a batch from block 24,500,000 (XATU traces), each walked at block 26,588,000 through rollup(), challengeManager(), osp() or oneStepProofEntry(), and proverHostIo().
- Chain 97741's last blob batch was at block 26,089,069 (499,931 blocks before the block, past the 40,320-block confirm period); its newest batch (26,587,834) is calldata, from the same authorized poster. No blob of its own is inside a dispute window, so a forger needs a poster's key first.
- The rollup confirmed an assertion days before the block: the chain is live, not retired.
- Rating: MEDIUM (the lead's ruling, #5409, 2026-12-25): calldata from the honest sequencer doesn't stop a blob from a stolen batch poster's key, and no setting refuses only blobs, so the fix is an upgrade by the rollup's owner.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417, as a candidate, LOW (as onestepproverhostio-a07cd154: a sequencer setting).
- 2026-12-09: second reading: chain 97741 is live, its last blob past the confirm period; rated LOW.
- 2026-12-26: LOW to MEDIUM for #5409 (the owner, 2026-12-26): calldata is not a fix. The batch poster's key is named as a guard; the inbox's setters were read, and none refuses only blobs.
