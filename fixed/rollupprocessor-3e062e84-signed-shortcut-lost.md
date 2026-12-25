---
id: rollupprocessor-3e062e84-signed-shortcut-lost
format: 2
title: Depositors lose signed deposit approval once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a depositor with real code; the provider sends and earns its fees, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  name: RollupProcessor
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0x37696ce9343a0c27ac0a37dea5e881d87a76c47c#code
  proxy_of: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x55fea5f1d5d50b296b4b7f03b38774bc1db23a2e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell depositors to call approveProof directly before moving their account to real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000037696ce9343a0c27ac0a37dea5e881d87a76c47c'
  says: the proxy runs the implementation 0x3769... at the block
  for:
  - notes
- id: paused
  call: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: hatch
  call: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  fn: getEscapeHatchStatus()(bool,uint256)
  is:
  - false
  - 1561
  says: the escape hatch is closed at the block, 1,561 blocks before it opens
  for:
  - evidence-3
  - what
- id: hatch-lower
  call: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  fn: escapeBlockLowerBound()(uint256)
  is: 2160
  says: the escape hatch opens when block % 2400 reaches 2,160
  for:
  - notes
- id: hatch-upper
  call: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  fn: escapeBlockUpperBound()(uint256)
  is: 2400
  says: the escape hatch window repeats every 2,400 blocks
  for:
  - notes
- id: provider
  call: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  fn: rollupProviders(address)(bool)
  args:
  - '0xa173bddf4953c1e8be2ca0695cfc07502ff3b1e7'
  is: true
  says: 0xa173... is an authorised rollup provider at the block
  for:
  - evidence-3
  - what
- id: depositor-not-provider
  call: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  fn: rollupProviders(address)(bool)
  args:
  - '0xc64b4aa5a3c7ff5cc2396133b3bd00785dedcfe1'
  is: false
  says: the address with the pending deposit is not a rollup provider
  for:
  - what
- id: process-gate
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  lines:
  - 579
  - 589
  has: if (!(rollupProviders[msg.sender] || isOpen)) {
  says: processRollup accepts only an authorised rollup provider or an open escape hatch
  for:
  - what
- id: signatures-arg
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  lines:
  - 579
  - 582
  has: bytes calldata signatures
  says: the depositor's signatures are calldata supplied by the caller
  for:
  - what
- id: public-owner
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  line: 1160
  has: publicOwner := mload(add(proofDataPtr, 0xc0))
  says: the address the signature must equal is the depositor named in the proof row
  for:
  - action
  - evidence-1
  - what
- id: digest
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  line: 1168
  has: digest := keccak256(proofDataPtr, TX_PUBLIC_INPUT_LENGTH)
  says: the signed digest is the keccak256 hash of the proof row's public inputs
  for:
  - what
- id: signed-message
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  line: 1193
  has: bytes32 hashedMessage = RollupProcessorLibrary.getSignedMessageForTxId(digest);
  says: the digest is wrapped in the message the depositor signs
  for:
  - what
- id: sig-path
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  line: 1195
  has: RollupProcessorLibrary.validateSheildSignatureUnpacked(hashedMessage, signature, publicOwner);
  says: an unapproved deposit proof is checked against the depositor's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: skip-approved
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  line: 1177
  has: if (!depositProofApprovals[publicOwner][digest]) {
  says: a proof the depositor already approved skips the signature check
  for:
  - evidence-2
  - justification
  - what
- id: deposit-path
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  lines:
  - 1195
  - 1202
  has: decreasePendingDepositBalance(assetId, publicOwner, publicValue);
  says: after the recovery the signed path only decreases the depositor's pending balance
  for:
  - what
- id: check-order
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  lines:
  - 986
  - 988
  has: processDepositsAndWithdrawals(proofData, numTxs, signatures);
  says: the signature check runs before any DeFi bridge call
  for:
  - what
- id: ecrecover-gas
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/libraries/RollupProcessorLibrary.sol
  line: 170
  has: staticcall(gas(), 0x01, signature, 0x80, signature, 0x20)
  says: the recovery forwards all remaining gas, with no fixed amount
  for:
  - evidence-1
  - what
- id: sig-compare
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/libraries/RollupProcessorLibrary.sol
  lines:
  - 186
  - 188
  has: if (recoveredSigner != signer) {
  says: the recovered address must equal the depositor or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: recovery-empty
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/libraries/RollupProcessorLibrary.sol
  lines:
  - 180
  - 185
  has: revert SIGNATURE_RECOVERY_FAILED();
  says: an empty recovery leaves address zero and reverts
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  line: 622
  has: function approveProof(bytes32 _proofHash) public override(IRollupProcessor) whenNotPaused {
  says: approveProof is public and open while the contract is not paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-caller
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  lines:
  - 622
  - 631
  has: mstore(0x00, caller())
  says: approveProof records the approval for the caller, the depositor
  for:
  - action
  - evidence-2
  - what
- id: approve-call
  call: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  data: '0xe39363550000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc64b4aa5a3c7ff5cc2396133b3bd00785dedcfe1'
  is: 0x
  says: the depositor address can approve a proof directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonprovider-reverts
  call: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  data: '0xf81cccbe00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x83633aab'
  says: at the block a non-provider's processRollup call reverts INVALID_PROVIDER
  for:
  - what
- id: pending-deposit
  call: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  fn: userPendingDeposits(uint256,address)(uint256)
  args:
  - 0
  - '0xc64b4aa5a3c7ff5cc2396133b3bd00785dedcfe1'
  is: '20334000000000000'
  says: one address has 0.020334 ETH of pending deposit recorded at the block
  for:
  - evidence-3
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e062e842a195eb162c73b7391517853c0025c4f'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: wsteth-bal
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e062e842a195eb162c73b7391517853c0025c4f'
  is: '10'
  says: the contract holds 10 wei of wstETH at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for real code unless the account's own code vouched; a vouch exists only where that
    code has run first
  for:
  - justification
  - what
- id: team
  source: '0x37696ce9343a0c27ac0a37dea5e881d87a76c47c'
  file: contracts/RollupProcessor.sol
  line: 2
  has: // Copyright 2022 Aztec.
  says: the verified source names Aztec as its author
  for:
  - project
- id: tx-2022
  tx: '0x9223918ff9606a57dbec8f2f82f94158e4915bae3c99d994543f3d017b2e74a9'
  to: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  ok: true
  says: a 2022 processRollup transaction to this address succeeded
  for:
  - notes
- id: tx-2026
  tx: '0xdc83b67c272c1c6742f05c61773223ea4ad53fe155e87e7819c316f60defabc2'
  to: '0x3e062e842a195eb162c73b7391517853c0025c4f'
  ok: false
  says: the 2026 processRollup transaction to this address reverted
  for:
  - notes
- id: "pays"
  source: "0x37696ce9343a0c27ac0a37dea5e881d87a76c47c"
  file: "contracts/RollupProcessor.sol"
  line: 596
  has: "transferFee(proofData, rollupBeneficiary);"
  says: "processRollup pays the rollup's fees to the beneficiary the provider names"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3e062e84, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Aztec RollupProcessor proxy (2,739 bytes, implementation 0x37696ce9 verified, upgradeable, admin
    0x55fe...): processRollup is gated to rollup providers or an open escape hatch (closed at the block, 1,561 blocks
    before it opens); processDepositsAndWithdrawals recovers the depositor with staticcall(gas(), 0x01) and requires
    the result to equal the proof''s publicOwner, reverting on zero or mismatch. A depositor whose account takes
    real code loses that signed approval path; approveProof(bytes32) records depositProofApprovals[msg.sender][proofHash]
    directly (a call from the depositor succeeds) and the rollup then skips the check. The rollup provider sends
    the transaction and the check never calls the depositor, so no vouch is set: PQ-19 INFORMATIONAL, impact liveness,
    unfixed: no-vouch, confirmed (source), project aztec. Not paused; 0 ETH, 10 wei wstETH; one address has 0.020334
    ETH of pending deposit. Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processDepositsAndWithdrawals recovers the proof's depositor with ecrecover (all gas) and reverts on zero or mismatch; the provider sends and the check never calls the depositor, so no vouch; approveProof stays open directly."
  claims: "4ec98f907c1502d2b0debe9864519e09110b1961304bdf78e340d4650ac42083"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the provider sends the call and earns its fees, so it calls the depositor's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The provider sends the call and earns its fees, so by the sender ruling it can call the depositor's wallet first: covered."
  claims: "1f034da53d16c68c129c1800f0bab1e6088b6f8737d736692b3c9c44d437ae86"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: process-gate shows only an authorised provider sends processRollup and a failed signature reverts its whole rollup and fees: covered"
  claims: "1f034da53d16c68c129c1800f0bab1e6088b6f8737d736692b3c9c44d437ae86"
related: []
---

## What happens

Depositors sign a proof hash that a rollup provider submits; recovery must return the proof's depositor. One failed signature reverts the provider's whole rollup and the fees it pays out, so the provider can call the depositor's wallet first. approveProof also works directly.

## Evidence

- The [signature check](https://etherscan.io/address/0x37696ce9343a0c27ac0a37dea5e881d87a76c47c#code) recovers with all gas and requires the recovered address to equal the proof's depositor.
- [approveProof](https://etherscan.io/address/0x37696ce9343a0c27ac0a37dea5e881d87a76c47c#code) lets the depositor approve the same proof directly with no signature; the rollup then skips the check.
- At the block the [contract](https://etherscan.io/address/0x3e062e842a195eb162c73b7391517853c0025c4f) is not paused; the escape hatch is closed, a rollup provider is authorised, and one address has 0.020334 ETH of pending deposit recorded while it holds no ETH.

## Reviewer notes

### Mechanism

Proxy 0x3e062e842a195eb162c73b7391517853c0025c4f delegates to RollupProcessor 0x37696ce9343a0c27ac0a37dea5e881d87a76c47c (EIP-1967 slot). processRollup (RollupProcessor.sol 579-597) is external, whenNotPaused, and requires rollupProviders[msg.sender] or an open escape hatch (1433-1446; bounds 2160 and 2400). processRollupProof calls processDepositsAndWithdrawals (1129-1214) before the DeFi bridges. For a row with publicValue > 0 and proofId == 1 (deposit), it reads publicOwner (+0xc0) and digest = keccak256(row); if depositProofApprovals[publicOwner][digest] is false (1177), it takes a 0x60-byte signature from the caller's signatures calldata and calls validateSheildSignatureUnpacked(hashedMessage, signature, publicOwner) (1195), then decreasePendingDepositBalance (1202). The library (110-189) does staticcall(gas(), 0x01, ...) (170), forwarding all gas, and reverts SIGNATURE_RECOVERY_FAILED if the recovered address is zero (180-185) or INVALID_SIGNATURE if it differs from publicOwner (186-188). approveProof(bytes32) (622-632) sets depositProofApprovals[msg.sender][proofHash] = true; an approved proof skips the check (1177). At the block: paused() false; getEscapeHatchStatus() (false, 1561); rollupProviders(0xA173...) true; rollupProviders(0xc64B...) false; ETH 0; wstETH 10 wei; userPendingDeposits[0][0xc64B...] = 0.020334 ETH. The provider sends the call and earns its fees, so it loses by a failure and can call the depositor's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature call exists; the recovered address is compared with the proof's depositor.
- Ruled out: a stored, fixed or replaceable signer: the compared address is publicOwner, read from the proof row (line 1160).
- Ruled out: an own-key rule: this is a rollup processor, not the account's own logic.
- Ruled out: a closed path: paused() false; rollupProviders(0xA173...) true; the hatch opens 240 of every 2400 blocks; approveProof and depositPendingFunds are public.
- Ruled out: an unused implementation or a copy: it is a proxy with its own state (data size 159,744); the dossier's copies list is empty.
- Ruled out: a signature checked later: the depositor's signature is supplied by the caller and checked in the same processRollup call that spends the deposit.
- Ruled out: use: tx 0x9223918f... (block 14,915,019) carried two 96-byte signatures and succeeded; tx 0xdc83b67c... (block 25,363,016) called processRollup with no signatures and reverted.
- Ruled out: the escape hatch: getEscapeHatchStatus() is (false, 1561); when open anyone may submit, but the signed shortcut is the provider's transaction.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
