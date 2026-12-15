---
id: rollupprocessor-737901be-proof-signatures
format: 2
title: "A quantum attacker can withdraw Aztec 2.0 users' notes to any address"
status: confirmed
severity: "HIGH"
justification: "Users' Grumpkin keys are public; a forged signature in an honest proof withdraws their notes, and nobody can change it."
category: "quantum-exposure"
pattern: PQ-27
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba"
  name: "RollupProcessor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 50
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-loss"
action: "Tell users with notes left to withdraw them; no owner remains to change the verifier, and the contract cannot be paused or upgraded."
evidence_level: "source"
checks:
- id: 'escape-open-to-all'
  source: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  file: 'contracts/RollupProcessor.sol'
  lines: [347, 355]
  has: 'function escapeHatch( bytes calldata proofData, bytes calldata signatures, bytes calldata viewingKeys ) external override whenNotPaused { (bool isOpen, ) = getEscapeHatchStatus(); require(isOpen, ''Rollup Processor: ESCAPE_BLOCK_RANGE_INCORRECT''); processRollupProof(proofData, signatures, viewingKeys);'
  says: 'while the escape window is open anyone may submit a rollup'
  for: [what, evidence-1, justification]
- id: 'escape-status'
  call: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  fn: 'getEscapeHatchStatus()(bool,uint256)'
  is: [false, 3961]
  says: 'at the block the window is closed and opens in 3,961 blocks'
  for: [what, notes]
- id: 'verify-then-pay'
  source: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  file: 'contracts/RollupProcessor.sol'
  lines: [395, 396]
  has: 'uint256 numTxs = verifyProofAndUpdateState(proofData); processDepositsAndWithdrawals(proofData, numTxs, signatures);'
  says: 'a rollup''s withdrawals are paid once its proof verifies'
  for: [what, evidence-1]
- id: 'pay-output-owner'
  source: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  file: 'contracts/RollupProcessor.sol'
  lines: [614, 616]
  has: 'outputOwner := mload(add(proofDataPtr, 0x160)) } withdraw(publicOutput, outputOwner, assetId);'
  says: 'a withdrawal pays the output owner read from the proof'
  for: [what, evidence-1]
- id: 'sig-in-circuit'
  ref: 'https://github.com/AztecProtocol/aztec-2.0/blob/7cc9f98acf4d4609da1ca0d8a3060b50cb434c6c/barretenberg/src/aztec/rollup/proofs/join_split/join_split_circuit.cpp#L92-L137'
  says: 'the join-split circuit verifies a Schnorr signature by the account key or its registered signing key'
  for: [what, evidence-2, justification]
- id: 'owner-public'
  ref: 'https://github.com/AztecProtocol/aztec-2.0/blob/7cc9f98acf4d4609da1ca0d8a3060b50cb434c6c/barretenberg/src/aztec/rollup/proofs/join_split/join_split_circuit.cpp#L180-L181'
  says: 'input and output owners are public inputs of the join-split proof'
  for: [what, notes]
- id: 'account-key-public'
  ref: 'https://github.com/AztecProtocol/aztec-2.0/blob/7cc9f98acf4d4609da1ca0d8a3060b50cb434c6c/barretenberg/src/aztec/rollup/proofs/account/account.cpp#L107-L109'
  says: 'an account proof makes the new account public key its public inputs, posted with the rollup'
  for: [what, evidence-3, justification]
- id: 'note-encrypted'
  ref: 'https://github.com/AztecProtocol/aztec-2.0/blob/7cc9f98acf4d4609da1ca0d8a3060b50cb434c6c/sdk/src/proofs/join_split_proof_creator/join_split_tx_factory.ts#L148-L156'
  says: 'the client encrypts each output note with an ephemeral key and posts the result as the rollup''s viewing keys'
  for: [what, notes]
- id: 'withdraw-balance'
  source: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  file: 'contracts/RollupProcessor.sol'
  lines: [647, 660]
  has: 'IERC20(assetAddress).transfer(receiverAddress, withdrawValue);'
  says: 'a withdrawal pays out of the tokens this contract holds'
  for: [whose, notes]
- id: 'owner-zero'
  call: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  fn: 'owner()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'no owner remains'
  for: [justification, action]
- id: 'verifier-needs-owner'
  source: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  file: 'contracts/RollupProcessor.sol'
  line: 101
  has: 'function setVerifier(address _verifierAddress) public override onlyOwner {'
  says: 'only the owner can replace the verifier'
  for: [justification, action]
- id: 'not-paused'
  call: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  fn: 'paused()(bool)'
  is: false
  says: 'the contract is not paused'
  for: [what, justification]
- id: 'no-pause'
  selector: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  fn: 'pause()'
  absent: true
  says: 'the code has no pause function'
  for: [justification, action]
- id: 'verifier'
  call: '0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba'
  fn: 'verifier()(address)'
  is: '0x48cb7ba00d087541dc8e2b3738f80fdd1fee8ce8'
  says: 'the verifier at the block'
  for: [notes]
sources:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27964-ffe6-74f6-82ea-ff154a3bdd79, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the escape hatch takes rollups from anyone on a cycle, the join-split circuit checks the account's Schnorr signature over the proof's output owner, and owner() is zero with no pause or upgrade."
  claims: "2e6a17b0fda94ea2e59278dfae26d0d5d079a22f1df4cab9a221356f5bad79d3"
related:
- rollupprocessorv3-ff1f2b4a-proof-signatures
---

## What happens

Aztec 2.0 pays a withdrawal to the address a verified rollup names. The proof checks the user's Schnorr signature by a Grumpkin key that account proofs put on chain. A quantum attacker derives it, signs a withdrawal to itself and submits it through the escape hatch, open to anyone on a cycle.

## Evidence

- [RollupProcessor](https://etherscan.io/address/0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba#code) pays each withdrawal of a verified rollup to the owner the proof names; its escape hatch takes rollups from anyone.
- The [join-split circuit](https://github.com/AztecProtocol/aztec-2.0/blob/7cc9f98acf4d4609da1ca0d8a3060b50cb434c6c/barretenberg/src/aztec/rollup/proofs/join_split/join_split_circuit.cpp#L92-L137) verifies a Schnorr signature by the account key or its signing key.
- The [account circuit](https://github.com/AztecProtocol/aztec-2.0/blob/7cc9f98acf4d4609da1ca0d8a3060b50cb434c6c/barretenberg/src/aztec/rollup/proofs/account/account.cpp#L107-L109) makes the account's public key a public input, posted with the rollup.

## Reviewer notes

### Mechanism

The same issue as the Aztec Connect card, on the earlier Aztec 2.0 rollup. escapeHatch (lines 347-356) takes a rollup from any caller while getEscapeHatchStatus() says the window is open, which recurs on a fixed block cycle; processRollup needs a listed provider (line 369). processRollupProof verifies the rollup proof (lines 395-396, staticcall at line 457) and, for each transaction with a public output, pays it to the output owner read from the proof (lines 611-616). Inside the proof the join-split circuit derives the account key from its private key, picks the account key or a registered signing key (lines 100-105) and verifies a Schnorr signature over the notes and the output owner (line 137); output_owner is a public input (line 181). The account circuit sets the new account public key as public inputs (lines 108-109), which the rollup carries on chain. The note data is not on chain in the clear: the client encrypts each output note with an ephemeral key and the rollup carries the result as its viewing keys (sdk/src/proofs/join_split_proof_creator/join_split_tx_factory.ts lines 148-156), so the account key a quantum attacker derives reads the notes it spends. The tokens the contract holds are those notes, and a withdrawal pays out of its own balance (lines 647-660). A quantum attacker derives the key, signs a withdrawal of the user's notes to its own address and submits it in the next escape window; the honest proof verifies. owner() is zero, so setVerifier (line 101, onlyOwner) and the provider list cannot change, and the code has no pause function.

### Checks

- eth_getCode at block 26,438,999: 12,955 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,438,999: no answer
- Sourcify/Blockscout/Routescan for 0x737901bea3eeb88459df9ef1be8ff3ae1b42a2ba: verified, name RollupProcessor
- value at block 26,438,999: 0.00 ETH + 2 priced tokens = $50
- owner() zero, paused() false, getEscapeHatchStatus() (false, 3961) and verifier() 0x48cb7ba0 at the block; the window recurs on a fixed block cycle (line 171).
- The note data is posted as the rollup's viewing keys, encrypted with an ephemeral key (join_split_tx_factory.ts lines 148-156); a withdrawal pays out of the contract's own balance (lines 647-660).
- pause() (0x8456cb59) is absent from the runtime code; Pausable is imported but _pause is never called.
- Circuit: AztecProtocol/aztec-2.0 at 7cc9f98a (head of master); no tag ties it to verifier 0x48cb7ba0.
- Ruled out of this card: deposits are approved with secp256k1 ECDSA by the input owner (signatures argument), a different issue.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: judgment written for issue #2818; rated as the Aztec Connect card, since nobody can change the verification.
