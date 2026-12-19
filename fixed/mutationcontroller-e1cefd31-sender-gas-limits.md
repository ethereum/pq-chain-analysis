---
id: mutationcontroller-e1cefd31-sender-gas-limits
format: 2
title: Holder mints sent with today's tight gas limit run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real purchase that works today runs out of gas under EIP-8151; its sender's gas limit is the fix.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  name: MutationController
  code: verified
  code_url: https://etherscan.io/address/0xe1cefd316b6a297f15324427ab647bb309c25767#code
  copies: 1
  upgradeable: 'no'
  admin: '0x71e2fb3f1636c8d1996004febedc85e878b1dc44'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Re-estimate the gas limit of holder mint transactions under EIP-8151 instead of reusing today's estimate.
evidence_level: executed
checks:
- id: holder
  source: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  file: contracts/MutationController.sol
  lines:
  - 341
  - 358
  has: verifySignature(_mutantName, _mutation, _traits, _signature);
  says: buyAsHolder, open to the mutant's holder, its delegate or the admin, checks the purchase signature
  for:
  - evidence-1
  - what
- id: sig
  source: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  file: contracts/MutationController.sol
  line: 457
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);
  says: the purchase signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  file: contracts/MutationController.sol
  lines:
  - 458
  - 461
  has: recoveredSigner == authorizedSigner,
  says: the recovered address must equal the stored authorizedSigner
  for:
  - evidence-1
  - what
- id: allgas
  source: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  file: openzeppelin-solidity/contracts/cryptography/ECDSA.sol
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover built-in, which forwards all remaining gas; no fixed gas amount is given
  for:
  - action
  - justification
- id: supply
  source: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  file: contracts/MutationController.sol
  line: 247
  has: require(nextTokenId <= maxSupply, 'Max. supply reached');
  says: minting stops once nextTokenId passes maxSupply
  for:
  - what
- id: today
  replay: '0x60b5db6cd109dad60af7ec50cbf361afa6fd30517124d8c853dd055783acf5da'
  run: today
  ok: true
  says: the purchase succeeds on the fork engine at today's price, as in its receipt
  for:
  - evidence-2
  - justification
  - what
- id: eip8151
  replay: '0x60b5db6cd109dad60af7ec50cbf361afa6fd30517124d8c853dd055783acf5da'
  run: eip8151
  ok: false
  says: under EIP-8151, with nobody migrating, the same purchase fails (out of gas)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx
  tx: '0x60b5db6cd109dad60af7ec50cbf361afa6fd30517124d8c853dd055783acf5da'
  to: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  ok: true
  says: the purchase is a real transaction sent to this contract, and it succeeded
  for:
  - evidence-2
  - what
- id: signer
  call: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  fn: authorizedSigner()(address)
  is: '0x023c51db075f4703ee306ddb65852904ba9568c1'
  says: a signer key is set at the block, so signed purchases can be checked
  for:
  - what
- id: paused
  call: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  fn: paused()(bool)
  is: false
  says: sales are not paused at the block
  for:
  - what
- id: next
  call: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  fn: nextTokenId()(uint256)
  is: 198
  says: the next token id at the block is 198
  for:
  - what
- id: max
  call: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  fn: maxSupply()(uint256)
  is: 256
  says: the supply cap at the block is 256, above the next token id
  for:
  - what
- id: tok
  call: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  fn: mutationToken()(address)
  is: '0x77661cf15fbc9635a12bd038ecec705274eae2f9'
  says: the token contract this controller mints through
  for:
  - notes
- id: meta
  call: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  fn: mutationMetadata()(address)
  is: '0x1ebf446b98e88d5aa86941639b7a4408e6120f29'
  says: the metadata contract this controller stores mutations in at the block
  for:
  - notes
- id: tokctl
  call: '0x77661cf15fbc9635a12bd038ecec705274eae2f9'
  fn: controller()(address)
  is: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  says: the token contract accepts mints from this controller
  for:
  - notes
- id: metactl
  call: '0x1ebf446b98e88d5aa86941639b7a4408e6120f29'
  fn: controller()(address)
  is: '0xe1cefd316b6a297f15324427ab647bb309c25767'
  says: the metadata contract accepts stored mutations from this controller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e1cefd31, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: MutationController: a real holder purchase runs out of gas under EIP-8151 at its 444,900 gas limit
    in the published replay; the recovery gets all remaining gas, sales are open. Kept at LOW (PQ-18); a candidate,
    since the record has no run with more gas. The refuter agreed; no correction by the reader. The stored-signer
    issue on this address has its own added row.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyAsHolder compares the recovered signer with authorizedSigner (holder, sig, cmp); a real purchase runs out of gas under EIP-8151 (today, eip8151, tx); recovery gets all gas (allgas)"
  claims: "b37bfb3a5518be5c83d9d3618280808335fa332785fdf48277aaa6d5fd560d48"
related: []
---

## What happens

This contract mints a mutation when a holder or delegate pays and sends a signature by a stored signer key, checked with ECDSA. A real purchase that succeeds today runs out of gas under EIP-8151 with the gas limit its sender gave. Sales are not paused and the cap of 256 mutations is not reached.

## Evidence

- [buyAsHolder](https://etherscan.io/address/0xe1cefd316b6a297f15324427ab647bb309c25767#code) recovers the signer of each purchase and compares it with the stored authorizedSigner.
- [This purchase](https://etherscan.io/tx/0x60b5db6cd109dad60af7ec50cbf361afa6fd30517124d8c853dd055783acf5da) succeeds today and runs out of gas when replayed under EIP-8151.

## Reviewer notes

### Mechanism

buyAsHolder (MutationController.sol, lines 341-367) runs notPaused, nonReentrant and onlyMutantHolderOrAdminOrDelegate, requires msg.value >= adminAbsolutePrice, then calls verifySignature (lines 438-462): it hashes the sender and the mutation data, recovers the signer with OpenZeppelin's ECDSA.recover, which calls the ecrecover built-in with all remaining gas (ECDSA.sol line 67), and requires it to equal authorizedSigner. mint (lines 241-252) requires nextTokenId <= maxSupply and calls MutationMetadata.storeMutation and MutationToken.mint, both gated to their controller or admin. At the block nextTokenId is 198 and maxSupply 256, the token contract's controller is this address, and mutationMetadata points to 0x1ebf...0f29 (a later MutationMetadata, not the constructor's), whose controller is also this address, so the purchase path is live. Transaction 0x60b5...f5da (block 26,412,723) calls buyAsHolder (selector 0x8ffcd6b7) on this address and makes one recovery. Its sender gave a gas limit of 444,900 and the receipt shows 438,828 used. The replay record: today it succeeds as in its receipt (438,828); under EIP-8151 it runs out of gas at the full 444,900; with a 7702 delegation at the signer it runs out of gas the same way. No run with more gas is on record.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery uses Solidity's ecrecover built-in with all remaining gas (ECDSA.sol line 67), and the scan records no constant gas for it.
- Ruled out: another signed step in the failing transaction: it calls buyAsHolder on this address directly, and the trace window shows one recovery in it, by this code.
- Ruled out: a relayer's transaction: the transaction's own destination is this address, so its sender sets the limit for this contract.
- Ruled out: the stored signer moving to real code: the replay with code at the signer reverts. That is the signer key's own migration notice, filed as its own row, not folded into this card.
- Ruled out: whose money: the address holds nothing priced (value 0), so whose is left empty.

### Questions

- The replay record has no run of transaction 0x60b5db6cd109dad60af7ec50cbf361afa6fd30517124d8c853dd055783acf5da with more gas (eip8151_more_gas). That a higher gas limit fixes it rests on the code giving the recovery all remaining gas; a run with more gas would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
