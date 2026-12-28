---
id: relay-5a2eb0cd-rotate-signer-before-migrating
format: 2
title: Relay voters must rotate signing keys before moving them to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless voters move their signing keys to real code; each new voter list can carry
  new keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  name: Relay
  code: verified
  code_url: https://etherscan.io/address/0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe#code
  proxy_of: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  copies: 2
  family: 9711cae76a9113d041375825c69204b5
  upgradeable: 'yes'
  admin: '0x42d660c6c871a9176ceb102e9ad9722459aa67d3'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 19
impact: liveness
unfixed: third-party
action: Have each voter register a new signing-policy address before its signing key moves to real code, so the
  next voter list carries it.
evidence_level: executed
checks:
- id: ecdsa
  source: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  file: contracts/protocol/implementation/Relay.sol
  lines:
  - 1520
  - 1522
  has: staticcall( not(0), 0x01,
  says: each signature is recovered with the ecrecover precompile, given all gas
  for:
  - evidence-1
  - justification
  - what
- id: baddata
  source: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  file: contracts/protocol/implementation/Relay.sol
  lines:
  - 1531
  - 1532
  has: if iszero(eq(returndatasize(),32)) { revertWithError(memPtrFor, ERR_ECRECOVER_RETURNED_BAD_DATA)
  says: an empty recovery reverts the whole call
  for:
  - evidence-1
  - justification
  - what
- id: wrongsig
  source: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  file: contracts/protocol/implementation/Relay.sol
  lines:
  - 1550
  - 1557
  has: revertWithError(memPtrFor, ERR_WRONG_SIGNATURE)
  says: the recovered address must be the voter at the signature's index, else the call reverts
  for:
  - evidence-1
  - what
- id: weight
  source: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  file: contracts/protocol/implementation/Relay.sol
  line: 1565
  has: if gt(weight, threshold) {
  says: the call is accepted once the signers' weight passes the policy's threshold
  for:
  - evidence-1
  - what
- id: hash
  source: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  file: contracts/protocol/implementation/Relay.sol
  line: 998
  has: revertWithError(memPtr, ERR_SIGNING_POLICY_HASH_MISMATCH)
  says: the voter list given must match the stored hash for its epoch
  for:
  - what
- id: rotate
  source: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  file: contracts/protocol/implementation/Relay.sol
  lines:
  - 1229
  - 1230
  has: protocolId == 0 means we are relaying new signing policy
  says: protocol id 0 relays a new voter list, signed by the current voters
  for:
  - action
  - justification
  - what
- id: rotstore
  source: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  file: contracts/protocol/implementation/Relay.sol
  lines:
  - 1385
  - 1388
  has: sstore(keccak256(mload(0x40), 64), newSigningPolicyHash)
  says: the new voter list's hash is stored for the next epoch
  for:
  - action
  - justification
  - what
- id: state
  call: '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  fn: stateData()(uint8,uint32,uint8,uint32,uint16,uint16,uint32,bool,uint32,bool,uint32)
  is:
  - 100
  - 1658430000
  - 90
  - 0
  - 3360
  - 12000
  - 0
  - false
  - 451
  - false
  - 10
  says: the last initialized epoch is 451 and voter-list relay is not disabled
  for:
  - action
  - evidence-3
- id: setter
  call: '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  fn: signingPolicySetter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no setter: voter lists arrive only by relay'
  for:
  - evidence-3
- id: epoch
  call: '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  fn: lastInitializedRewardEpochData()(uint32,uint32)
  is:
  - 451
  - 1515360
  says: the stored voter list is for epoch 451, starting at voting round 1,515,360
  for:
  - evidence-3
- id: tx
  tx: '0xcc178367fd3d1e7890499b5e5d2e112d73502272d3c7012ef306b17ce714bebc'
  to: '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  ok: true
  says: a real call of relay() to this address succeeded
  for:
  - evidence-2
- id: r8151
  replay: '0xcc178367fd3d1e7890499b5e5d2e112d73502272d3c7012ef306b17ce714bebc'
  run: eip8151
  ok: true
  says: the call still succeeds under EIP-8151 when no voter has migrated
  for:
  - evidence-2
  - justification
- id: rcode
  replay: '0xcc178367fd3d1e7890499b5e5d2e112d73502272d3c7012ef306b17ce714bebc'
  run: eip8151_signer_code
  ok: false
  says: with real code at one signing voter the call reverts
  for:
  - evidence-2
  - justification
  - what
- id: rdeleg
  replay: '0xcc178367fd3d1e7890499b5e5d2e112d73502272d3c7012ef306b17ce714bebc'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that voter the call succeeds
  for:
  - evidence-2
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  is: 0
  says: the relay holds no ETH
  for:
  - whose
- id: fee
  source: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  file: contracts/protocol/implementation/Relay.sol
  line: 1844
  has: '(bool feeOk, ) = feeCollectionAddress.call{value: fee}("");'
  says: verification fees go straight to the operator's fee collection address
  for:
  - whose
- id: feecoll
  call: '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  fn: feeCollectionAddress()(address)
  is: '0x3390e1adf46568ccc95c3571424937b042094ac2'
  says: the fee collection address set by the owner
  for:
  - whose
- id: owner
  call: '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  fn: owner()(address)
  is: '0x42d660c6c871a9176ceb102e9ad9722459aa67d3'
  says: the owner that can upgrade the relay
  for:
  - notes
- id: safe
  call: '0x42d660c6c871a9176ceb102e9ad9722459aa67d3'
  fn: getThreshold()(uint256)
  is: 6
  says: the owner is a Safe that needs 6 signatures
  for:
  - notes
- id: timelock
  call: '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  fn: getTimelockDurationSeconds()(uint256)
  is: 3600
  says: owner calls wait 3,600 seconds
  for:
  - notes
- id: upgrade
  source: '0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe'
  file: contracts/protocol/implementation/Relay.sol
  lines:
  - 675
  - 680
  has: onlyOwnerWithTimelock
  says: upgrades go through the owner's timelock
  for:
  - notes
- id: chain
  call: '0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f'
  fn: sourceChainId()(uint256)
  is: 14
  says: voter lists and messages are bound to source chain id 14
  for:
  - notes
- id: entity
  ref: https://github.com/flare-foundation/flare-smart-contracts-v2/blob/877c21efb466fe0b5c3f037353aee63dd27fa535/contracts/protocol/implementation/EntityManager.sol#L221-L242
  says: a voter registers a new signing-policy address on the source network by proposing and confirming it
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a2eb0cd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Flare relay stores results only with ECDSA voter signatures above the weight
    threshold; live; voters must register new signing addresses before migrating; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relay voters must rotate signing keys before moving them to real code: all 19 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers t"
  claims: "dcf1859e78404c36c096ae5701b7e48541d2d44469d7490ed4b7b7ab15813fee"
related: []
---

## What happens

This relay stores voting results and each next voter list only when voters above the list's weight threshold sign them with ECDSA. A voter whose account takes real code no longer recovers, and including its signature reverts the call; an EIP-7702 delegation keeps working.

## Evidence

- [relay()](https://etherscan.io/address/0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe#code) reverts unless each signature recovers the voter at its index, and accepts once the weight passes the threshold.
- [A real voter-list relay](https://etherscan.io/tx/0xcc178367fd3d1e7890499b5e5d2e112d73502272d3c7012ef306b17ce714bebc) reverts when one signer has real code, and succeeds with an EIP-7702 delegation.
- [The relay](https://etherscan.io/address/0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f#readProxyContract) has voter-list relay enabled and holds the list for reward epoch 451.

## Reviewer notes

### Mechanism

relay() checks that the given voter list hashes to the stored hash for its epoch (line 998). For protocol id 0 it takes a new list for the last initialized epoch plus one (lines 1316-1333), stores its hash (line 1388) and checks signatures over it; for other ids it checks signatures over the message digest and stores the Merkle root. Each signature names a voter index; the loop (lines 1517-1565) calls the ecrecover precompile with all gas, reverts on a return that is not 32 bytes, a zero signer, or an address other than that voter, adds the voter's weight, and accepts once it passes the threshold. Under EIP-8151 a voter whose account has real code recovers nothing, so its signature reverts the call: the relayer must leave it out and the rest must still pass the threshold. At the block the proxy is in relay mode (setter zero), voter-list relay is enabled and epoch 451 is the last initialized. Voters register signing addresses on the source network (chain id 14) through EntityManager; the next relayed list carries a new address. The owner, a Safe with threshold 6, can also upgrade through a 3,600-second timelock.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for voters with code: the signature loop (lines 1517-1565) has none, and no other function stores roots or voter lists in relay mode.
- Ruled out: a gas issue: the precompile is called with all gas (not(0), line 1521), and the replay of the voter-list relay succeeds under EIP-8151 with no key migrated.
- Ruled out: a closed path: noSigningPolicyRelay is false, signingPolicySetter is zero, and epoch 451 was relayed at block 26,425,517; the timestamp of block 26,438,999 falls in voting round 1,517,105, inside epoch 451 (rounds from 1,515,360, 3,360 per epoch).
- Ruled out: a signature others already acted on: the relayer gathers the voters' signatures and submits them together; a voter that migrates is left out of the next submission, and nobody holds funds against its earlier signature.
- Ruled out: the other address in this code family is a separate row and is not judged here.

### Questions

- Which contracts read the results stored here, and what do they lose if too many voters migrate before the next list? Then only the owner Safe's timelocked upgrade can change the list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: the next voter list needs the current voters' signatures; outside them only the owner Safe's timelocked upgrade changes it. Moved from `fixed/` to `triage/`.
