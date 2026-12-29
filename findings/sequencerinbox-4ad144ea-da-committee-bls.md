---
id: sequencerinbox-4ad144ea-da-committee-bls
format: 2
title: "BTCN chain 21000000: batch data rests on one BLS committee key quantum can forge"
status: confirmed
severity: LOW
justification: "A forged committee key hides the chain's data; the rollup's owner can end the committee path with one setting."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  name: "SequencerInbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da#code
  proxy_of: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  copies: 20
  family: '0x7a8f768a25771016f8e5bc7388d36d171213387007da63f1e43bfe3eb691f2f8'
  upgradeable: "yes"
  admin: "0xee9924c5fd94601c80ff8010f577c9f7f3c20b84"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Invalidate the keyset with invalidateKeysetHash before any attack, and make the batch poster send its data in calldata."
evidence_level: onchain
checks:
- id: keyset-live
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
  is: true
  says: "the committee keyset is registered at the block"
  for: [what, evidence-1, justification]
- id: keyset-log
  logs: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
  from: 21221144
  to: 21221184
  count: 1
  has: "0x000000000000000100000000000000010121"
  says: "the registered keyset has one member and needs one signature"
  for: [what, evidence-1, justification]
- id: batch
  tx: "0x6ac8e1dee65c2aa7084a02228c55a77d0e7f4f15307b9f48f9df00b92475a3ba"
  to: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  ok: true
  says: "its latest batch before the block, which carries only a committee vote naming this keyset"
  for: [what, evidence-1, notes]
- id: vote-real
  call: "0x000000000000000000000000000000000000000f"
  data: "0x0000000000000000000000000000000010562ab18917f4ceedf7cf097b3f1746014d7508ae46282c70034d78853c1e0a70852142aab9fa7aa23c736d4edbe0ed00000000000000000000000000000000154127cb131b033ac84c62b996672467591aa38dce1994370a56237b583f2b9029c8dcabc539caf5890cd085cfcad7fe00000000000000000000000000000000024aa2b2f08f0a91260805272dc51051c6e47ad4fa403b02b4510b647ae3d1770bac0326a805bbefd48056c8c121bdb80000000000000000000000000000000013e02b6052719f607dacd3a088274f65596bd0d09920b61ab5da61bbdc7f5049334cf11213945d57e5ac7d055d042b7e000000000000000000000000000000000ce5d527727d6e118cc9cdc6da2e351aadfd9baa8cbdd3a76d429a695160d12c923ac9cc3baca289e193548608b82801000000000000000000000000000000000606c4a02ea734cc32acd2b02bc28b99cb3e287e85a763af267492ab572e99ab3f370d275cec1da1aaa9075ff05f79be0000000000000000000000000000000016dab1525aec388a59d0fb895b5d79809723aa83f10b1503f7b6e1d9dda55b77e67071c9aad2ad1b0923c7f0ae853a2500000000000000000000000000000000147e6ee7ba8dcf28e210d67887c860068139ac4f4e0070f49e713d733b85b3b4801604529e140affd9206ceaaa0bc4d0000000000000000000000000000000000f24d90efa7db34f42cefa18ae1ab1e08f780e613e0baf8e28c322a0d52b915fcff3e143a9daa7c2ba525029066f82300000000000000000000000000000000006aa6ff965bfff2e8d3e6ade9e038412d767778850c717b388fb17e40c359c8ef3b99b4e7aee94b88f7d96c09e8d522a00000000000000000000000000000000196fbec9942400b7772ce371c8ccc8ed0cd3926398cd62f1b900758b82591174295eb7ac00555d40051ad280ceb2cfa700000000000000000000000000000000120e9803fd21d332015b3ec22ae180cbd1f3cf89561a0c5bd914dc5f746d692cefcb4762a012af0fe55c1148f138221a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "that batch's vote verifies against the committee's key with Ethereum's own BLS12-381 pairing precompile"
  for: [what, evidence-2, notes]
- id: real-batch
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  data: "0x8f111f3c00000000000000000000000000000000000000000000000000000000000006ab00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000015000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a1f1900000000000000000000000000000000000000000000000000000000001a1f1a00000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf9ee615b01a4b3c44849aba0cce97500f1ff82c31fb217b92a40f3dd05ba45ab2000000006a6b2edc01000000000000000110562ab18917f4ceedf7cf097b3f1746014d7508ae46282c70034d78853c1e0a70852142aab9fa7aa23c736d4edbe0ed154127cb131b033ac84c62b996672467591aa38dce1994370a56237b583f2b9029c8dcabc539caf5890cd085cfcad7fe0000000000000000000000000000"
  from: "0xffb9b41320a47fde7c2939ba0c1f1d58e80648fb"
  at: 25537618
  is: "0x"
  says: "the real batch, run again just before its block, is accepted"
  for: [notes]
- id: forged-batch
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  data: "0x8f111f3c00000000000000000000000000000000000000000000000000000000000006ab00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000015000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a1f1900000000000000000000000000000000000000000000000000000000001a1f1a00000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfd609d77dc5710c7c3338f96a176af4ab1c3ba003477bb33fd7dda64115db942c000000006a6b2edc01000000000000000110562ab18917f4ceedf7cf097b3f1746014d7508ae46282c70034d78853c1e0a70852142aab9fa7aa23c736d4edbe0ed154127cb131b033ac84c62b996672467591aa38dce1994370a56237b583f2b9029c8dcabc539caf5890cd085cfcad7fe0000000000000000000000000000"
  from: "0xffb9b41320a47fde7c2939ba0c1f1d58e80648fb"
  at: 25537618
  is: "0x"
  says: "the same call with a vote for made-up data is accepted: the inbox does not check the signature"
  for: [what, evidence-3]
- id: wrong-keyset
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  data: "0x8f111f3c00000000000000000000000000000000000000000000000000000000000006ab00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000015000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a1f1900000000000000000000000000000000000000000000000000000000001a1f1a00000000000000000000000000000000000000000000000000000000000000b2887521d1cadbcfa91eec65aa16715b94ffc1c9654ba57ea2ef1a2127bca1127a839ee615b01a4b3c44849aba0cce97500f1ff82c31fb217b92a40f3dd05ba45ab2000000006a6b2edc01000000000000000110562ab18917f4ceedf7cf097b3f1746014d7508ae46282c70034d78853c1e0a70852142aab9fa7aa23c736d4edbe0ed154127cb131b033ac84c62b996672467591aa38dce1994370a56237b583f2b9029c8dcabc539caf5890cd085cfcad7fe0000000000000000000000000000"
  from: "0xffb9b41320a47fde7c2939ba0c1f1d58e80648fb"
  at: 25537618
  reverts_with: "0x00f20c5d7521d1cadbcfa91eec65aa16715b94ffc1c9654ba57ea2ef1a2127bca1127a83"
  says: "a batch that names another keyset is refused"
  for: [evidence-3, notes]
- id: other-sender
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  data: "0x8f111f3c00000000000000000000000000000000000000000000000000000000000006ab00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000015000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a1f1900000000000000000000000000000000000000000000000000000000001a1f1a00000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfd609d77dc5710c7c3338f96a176af4ab1c3ba003477bb33fd7dda64115db942c000000006a6b2edc01000000000000000110562ab18917f4ceedf7cf097b3f1746014d7508ae46282c70034d78853c1e0a70852142aab9fa7aa23c736d4edbe0ed154127cb131b033ac84c62b996672467591aa38dce1994370a56237b583f2b9029c8dcabc539caf5890cd085cfcad7fe0000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  at: 25537618
  reverts_with: "0x2dd9fc97"
  says: "the forged batch is refused from an account that is not the batch poster"
  for: [what, notes]
- id: vote-after
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  data: "0x8f111f3c00000000000000000000000000000000000000000000000000000000000006ab00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000015000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a1f1900000000000000000000000000000000000000000000000000000000001a1f1a00000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfd609d77dc5710c7c3338f96a176af4ab1c3ba003477bb33fd7dda64115db942c000000006a6b2edc01000000000000000110562ab18917f4ceedf7cf097b3f1746014d7508ae46282c70034d78853c1e0a70852142aab9fa7aa23c736d4edbe0ed154127cb131b033ac84c62b996672467591aa38dce1994370a56237b583f2b9029c8dcabc539caf5890cd085cfcad7fe0000000000000000000000000000"
  from: "0xffb9b41320a47fde7c2939ba0c1f1d58e80648fb"
  at: 25537618
  override: {"0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da": {"stateDiff": {"0xc3f6df2ba8bdb4518e92dac047d09c8b66381255c718596aa37f59d787ff5714": "0x0000000000000000000000000000000000000000000000000000000143cf2c00"}}}
  reverts_with: "0x00f20c5dc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
  says: "with that keyset marked invalid, the forged batch is refused"
  for: [evidence-3, action, notes]
- id: data-after
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  data: "0x8f111f3c00000000000000000000000000000000000000000000000000000000000006ab00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000015000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a1f1900000000000000000000000000000000000000000000000000000000001a1f1a00000000000000000000000000000000000000000000000000000000000000b2000101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000"
  from: "0xffb9b41320a47fde7c2939ba0c1f1d58e80648fb"
  at: 25537618
  override: {"0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da": {"stateDiff": {"0xc3f6df2ba8bdb4518e92dac047d09c8b66381255c718596aa37f59d787ff5714": "0x0000000000000000000000000000000000000000000000000000000143cf2c00"}}}
  is: "0x"
  says: "with that keyset marked invalid, a batch that carries its data is accepted"
  for: [evidence-3, action, notes]
- id: gate
  source: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  file: "src/bridge/SequencerInbox.sol"
  line: 634
  has: "if (!dasKeySetInfo[dasKeysetHash].isValidKeyset) revert NoSuchKeyset(dasKeysetHash);"
  says: "the inbox checks only that the keyset is registered"
  for: [evidence-3, what]
- id: node
  ref: "https://github.com/OffchainLabs/nitro/blob/89cef87e409a5f2a8366db3c81593ed5b5e57df2/daprovider/das/dasutil/dasutil.go#L167"
  says: "Nitro's node software checks the vote's BLS signature against the keyset"
  for: [what, justification, notes]
- id: rollup-owner
  call: "0x09ed7e66dd7c7129ec3994498a521b502ca7d61b"
  fn: "owner()(address)"
  is: "0x8672705351c81f40b55b1ac2a1998de66166d0ea"
  says: "the rollup's owner is this contract"
  for: [justification, action, notes]
- id: invalidate
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  data: "0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
  from: "0x8672705351c81f40b55b1ac2a1998de66166d0ea"
  is: "0x"
  says: "the rollup owner can invalidate the keyset"
  for: [action, justification]
- id: invalidate-other
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  data: "0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x23295f0e00000000000000000000000011111111111111111111111111111111111111110000000000000000000000008672705351c81f40b55b1ac2a1998de66166d0ea"
  says: "another account cannot"
  for: [notes]
- id: bridge
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  fn: "bridge()(address)"
  is: "0x7e31f112d340a4d0cb0e4bd82f2853089d1bf10c"
  says: "the bridge that holds the chain's BTCN"
  for: [whose, notes]
- id: currency
  call: "0x7e31f112d340a4d0cb0e4bd82f2853089d1bf10c"
  fn: "nativeToken()(address)"
  is: "0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6"
  says: "the rollup's own currency is this token"
  for: [what, notes]
- id: escrow
  call: "0x386e7a3a0c0919c9d53c3b04ff67e73ff9e45fb6"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7e31f112d340a4d0cb0e4bd82f2853089d1bf10c"]
  is: 21000000348259415131452401
  says: "the bridge holds 21,000,000 BTCN"
  for: [whose, notes]
- id: chain
  call: "0x09ed7e66dd7c7129ec3994498a521b502ca7d61b"
  fn: "chainId()(uint256)"
  is: 21000000
  says: "the rollup is chain 21000000"
  for: [what, notes]
- id: poster
  call: "0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da"
  fn: "isBatchPoster(address)(bool)"
  args: ["0xffb9b41320a47fde7c2939ba0c1f1d58e80648fb"]
  is: true
  says: "this account may post the batches"
  for: [what, notes]
- id: poster-key
  code: "0xffb9b41320a47fde7c2939ba0c1f1d58e80648fb"
  is: "empty"
  says: "the batch poster is an account without code, so an ECDSA key"
  for: [what, notes]
- id: shared-gen
  call: "0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
  is: true
  says: "the GEN chain's inbox accepts the same committee's keyset"
  for: [notes]
- id: keyset-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f92b59b28ca29f79a7ebf16bc7ccb555b6c09e3b/keyset-switch/README.md"
  says: "the record of a fork run on another inbox with the same code: withdrawals still pay after the keyset is invalidated"
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a2b4e3-aa85-7355-94c4-5bc806382ab1, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The inbox accepts a forged BLS vote (gate: only the keyset's registration is checked); the keyset has one member, a real vote verifies, and the owner can invalidate it, as the LOW card says."
  claims: "60eff3f84c2bed110f6cad093077146fbed0ac8e74294d21fc123a3c68e67854"
related:
- sequencerinbox-5fd4f8c1-da-committee-bls
---

## What happens

This rollup, which uses BTCN as its currency, posts its data as votes of a one-member BLS committee. A quantum attacker with that member's key and the batch poster's can post a vote for data nobody has, and withdrawals would then stop. The owner can end this with one call, if it comes first.

## Evidence

- The [keyset](https://etherscan.io/address/0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da#events) has one member and needs one vote; the [latest batch](https://etherscan.io/tx/0x6ac8e1dee65c2aa7084a02228c55a77d0e7f4f15307b9f48f9df00b92475a3ba) carries only such a vote.
- That batch's vote passes [Ethereum's BLS12-381 check](https://eips.ethereum.org/EIPS/eip-2537) for the member's key, so whoever has the key can vote for any data.
- The [inbox](https://etherscan.io/address/0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da#code) takes a vote for invented data from its batch poster. With the keyset invalid, it refuses that vote and still takes a batch that carries its data.

## Reviewer notes

### Mechanism

The batch header 0x88 marks a data-availability certificate: keyset hash, data hash, timeout, version, signers and a BLS12-381 signature. SequencerInbox requires a batch poster and a registered keyset hash (line 634); the nodes verify the signature against the keyset (nitro dasutil.go line 167) and then fetch the data by its hash. A forged certificate names a hash whose data was never published, so honest nodes cannot compute the state after it and validators cannot confirm withdrawals. Rated LOW like the same case on the GEN chain (the owner's census session, 2026-12-26): one operator's setting, invalidateKeysetHash, ends the committee path and strands nothing for good.

### Checks

- eth_getCode at block 26,700,000: 2,147 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324
- EIP-1967 admin slot at block 26,700,000: 0xee9924c5fd94601c80ff8010f577c9f7f3c20b84
- Sourcify for 0x4ad144ea249a98f77e0b78104d3b6eb6cd3a76da: verified, name TransparentUpgradeableProxy
- Sourcify for 0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324: verified, name SequencerInbox
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- In use at the block: 1,708 batches, the latest on 15 July 2026; the bridge 0x7e31f112 holds 21,000,000 BTCN, which has no price in tools/tokens.json, so value.usd is 0. The rollup is not paused.
- The committee's key is the one behind the GEN chain's inbox 0x5fd4f8c1 (its own card) and nine more inboxes: keyset 0xc2c008db. One forged key would vote for all of them.
- The vote's message (data hash, timeout, version) is hashed to the curve as Nitro does: keccak-256 as a field element through precompile 0x10; the pairing check is precompile 0x0f.
- The batch was run at the block before its own. Invalidating is shown by a storage override of the keyset's flag there, and by the owner's call at the block.
- Withdrawals after the change were run on the GEN chain's inbox only (keyset-run), which has the same code.
- The guards: a forger also needs the batch poster's key, a plain ECDSA account. The owner's call must come before an attack: a vote already accepted stays in the chain's history. The operator then has its poster send data in calldata, its own configuration; withdrawals wait for the next such batch.

### History

- 2026-12-28: skylenet noted on #6110 that a copy accepts the GEN chain's keyset, set in another block; parithosh read all ten (#5761).
- 2026-12-28: scaffolded by tools/new_finding.py at block 26700000; judgment and checks written for #6130.
