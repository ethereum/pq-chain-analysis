---
id: relay-5a2eb0cd-rotate-signer-before-migrating
format: 2
title: "Transfers checked by this relay are stuck if too many voters take real code"
status: confirmed
severity: HIGH
justification: "Two tokens rely on it alone for Flare; users' transfers are stuck unless each token's live owner switches verifier."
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
impact: funds-locked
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
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6c10cab2ea7b26dbf1ed227b0ca2cdb783940790/triage-questions/README.md
  says: "who reads the results stored here, and which tokens rely on them"
  for: [what, justification, notes]
- id: dvn-relay
  call: "0x6c15c9444facbec835a55131bc68373d88a37e61"
  fn: "relay()(address)"
  is: "0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f"
  says: "Flare's LayerZero verifier checks messages against this relay"
  for: [what, justification, notes]
- id: dvn-verify
  source: "0x3d2a0267e6627b176840a77c5f6ec491d143ece7"
  file: "FdcVerifierDVN.sol"
  lines: [138, 146]
  has: "relay.verify("
  says: "it attests a message only when the relay's stored result proves it"
  for: [what, justification, notes]
- id: app-a
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: "getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))"
  args: ["0x1b5a184869ad208e736bfecf53560e9940c3e67f", 30295]
  is: [2, 1, 0, 0, ["0x6c15c9444facbec835a55131bc68373d88a37e61"], []]
  says: "token 0x1b5a1848 takes messages from Flare with this verifier's word alone"
  for: [what, justification, notes]
- id: app-a-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001b5a184869ad208e736bfecf53560e9940c3e67f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076570000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x99e0770aa23caa9071b6112208297e7a8d8f8a4a"
  is: "0x"
  says: "that token's owner can name another verifier in one call"
  for: [justification, notes]
- id: app-a-refused
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001b5a184869ad208e736bfecf53560e9940c3e67f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076570000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: app-a-owner
  code: "0x99e0770aa23caa9071b6112208297e7a8d8f8a4a"
  is: empty
  says: "that owner is a plain account"
  for: [justification, notes]
- id: app-b
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: "getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))"
  args: ["0x61a2b38ddaf220b9611fddcaaa56f0c23a587c12", 30295]
  is: [2, 1, 0, 0, ["0x6c15c9444facbec835a55131bc68373d88a37e61"], []]
  says: "token 0x61a2b38d takes messages from Flare with this verifier's word alone"
  for: [what, justification, notes]
- id: app-b-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000061a2b38ddaf220b9611fddcaaa56f0c23a587c12000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076570000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb4963a69d061c43fd8b8cbbc848bcabb591edfa6"
  is: "0x"
  says: "that token's owner can name another verifier in one call"
  for: [justification, notes]
- id: app-b-refused
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000061a2b38ddaf220b9611fddcaaa56f0c23a587c12000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076570000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: app-b-owner
  code: "0xb4963a69d061c43fd8b8cbbc848bcabb591edfa6"
  is: empty
  says: "that owner is a plain account"
  for: [justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c0e8-cc0e-7663-9f38-8bbf63076e0a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relay() recovers each voter and needs weight over threshold, reverts with signer code and passes with 7702; two tokens require this verifier alone and their owners can switch it; epoch 451 live."
  claims: "3f27704b93cb162db7532deb0c90f1ded82fa07656fef2cbf0776a8a5e56412c"
related: []
---

## What happens

This relay stores Flare's voting results only when enough of its voters sign with ECDSA. Two tokens take transfers from Flare only when a verifier finds them in those results. If too many voters take real code, nothing new is stored, those transfers are stuck, and users can't make a voter vouch.

## Evidence

- [relay()](https://etherscan.io/address/0x5bb16e0cc39e770b4483e5fb25ec2b4a574e3fbe#code) reverts unless each signature recovers the voter at its index, and accepts once the weight passes the threshold.
- [A real voter-list relay](https://etherscan.io/tx/0xcc178367fd3d1e7890499b5e5d2e112d73502272d3c7012ef306b17ce714bebc) reverts when one signer has real code, and succeeds with an EIP-7702 delegation.
- [The relay](https://etherscan.io/address/0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f#readProxyContract) has voter-list relay enabled and holds the list for reward epoch 451.

## Reviewer notes

### Mechanism

relay() checks that the given voter list hashes to the stored hash for its epoch (line 998). For protocol id 0 it takes a new list for the last initialized epoch plus one (lines 1316-1333), stores its hash (line 1388) and checks signatures over it; for other ids it checks signatures over the message digest and stores the Merkle root. Each signature names a voter index; the loop (lines 1517-1565) calls the ecrecover precompile with all gas, reverts on a return that is not 32 bytes, a zero signer, or an address other than that voter, adds the voter's weight, and accepts once it passes the threshold. Under EIP-8151 a voter whose account has real code recovers nothing, so its signature reverts the call: the relayer must leave it out and the rest must still pass the threshold. At the block the proxy is in relay mode (setter zero), voter-list relay is enabled and epoch 451 is the last initialized. Voters register signing addresses on the source network (chain id 14) through EntityManager; the next relayed list carries a new address. The owner, a Safe with threshold 6, can also upgrade through a 3,600-second timelock.

### Checks

- Rating: rated by its readers, HIGH: users' transfers are stuck unless a live owner, whom users can't make act, switches. The two tokens are `MyOFT` and Flare's own test token (check `search`). The relay's owner, a Safe, can also upgrade it.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for voters with code: the signature loop (lines 1517-1565) has none, and no other function stores roots or voter lists in relay mode.
- Ruled out: a gas issue: the precompile is called with all gas (not(0), line 1521), and the replay of the voter-list relay succeeds under EIP-8151 with no key migrated.
- Ruled out: a closed path: noSigningPolicyRelay is false, signingPolicySetter is zero, and epoch 451 was relayed at block 26,425,517; the timestamp of block 26,438,999 falls in voting round 1,517,105, inside epoch 451 (rounds from 1,515,360, 3,360 per epoch).
- Ruled out: a signature others already acted on: the relayer gathers the voters' signatures and submits them together; a voter that migrates is left out of the next submission, and nobody holds funds against its earlier signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: the next voter list needs the current voters' signatures; outside them only the owner Safe's timelocked upgrade changes it. Moved from `fixed/` to `triage/`.
- 2026-12-29: INFORMATIONAL to HIGH, liveness to funds-locked: the question is answered. One verifier reads the results, and two tokens require it alone, so their users lose when the voters can't be counted; the tokens' owners can switch (the census on #6011 and #6070: rated by its readers). The old confirmations are removed (#6034).
