---
id: sequencerinbox-903af716-da-committee-bls
format: 2
title: "POWER chain 7869: batch data rests on one BLS committee key quantum can forge"
status: confirmed
severity: LOW
justification: "A forged committee key hides the chain's data; the rollup's owner can end the committee path with one setting."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  name: "SequencerInbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x903af716aa8c7c27fd785f453d5a59c20e06bdec#code
  proxy_of: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  copies: 20
  family: '0x7a8f768a25771016f8e5bc7388d36d171213387007da63f1e43bfe3eb691f2f8'
  upgradeable: "yes"
  admin: "0x256bbedabdba636a9cd17890841c941a28e9437e"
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
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
  is: true
  says: "the committee keyset is registered at the block"
  for: [what, evidence-1, justification]
- id: keyset-log
  logs: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
  from: 22029642
  to: 22029682
  count: 1
  has: "0x000000000000000100000000000000010121"
  says: "the registered keyset has one member and needs one signature"
  for: [what, evidence-1, justification]
- id: batch
  tx: "0x6503a218b4cd4ec2d33571aaf083deb3d71c86576441c93f83c8a6170552b73a"
  to: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  ok: true
  says: "its latest batch before the block, which carries only a committee vote naming this keyset"
  for: [what, evidence-1, notes]
- id: vote-real
  call: "0x000000000000000000000000000000000000000f"
  data: "0x00000000000000000000000000000000136c6362c11ef92319e7516b4494d8737ec52455f9bf48c3c1a51061d360c5aff794f977845ef3b3ea0a42d4e419fe13000000000000000000000000000000000cd24f6705ea069268cdc9a2fde07f45e4ea6540caed15172044100727e77bfa7affa247aab05ccb045de219a7ae8efd00000000000000000000000000000000024aa2b2f08f0a91260805272dc51051c6e47ad4fa403b02b4510b647ae3d1770bac0326a805bbefd48056c8c121bdb80000000000000000000000000000000013e02b6052719f607dacd3a088274f65596bd0d09920b61ab5da61bbdc7f5049334cf11213945d57e5ac7d055d042b7e000000000000000000000000000000000ce5d527727d6e118cc9cdc6da2e351aadfd9baa8cbdd3a76d429a695160d12c923ac9cc3baca289e193548608b82801000000000000000000000000000000000606c4a02ea734cc32acd2b02bc28b99cb3e287e85a763af267492ab572e99ab3f370d275cec1da1aaa9075ff05f79be000000000000000000000000000000001680f18eda82a36e0b8bdcb021255b3556d95f5994b733e3a91a8d5746cb812a32627d151e22d059d5ae5067bff4fe950000000000000000000000000000000016a7cdb255c313d5b72fe071eae54adcd6493ce0d869e77409cf710f94816f67542e480dac4df29e89b2605f132394bf000000000000000000000000000000000f24d90efa7db34f42cefa18ae1ab1e08f780e613e0baf8e28c322a0d52b915fcff3e143a9daa7c2ba525029066f82300000000000000000000000000000000006aa6ff965bfff2e8d3e6ade9e038412d767778850c717b388fb17e40c359c8ef3b99b4e7aee94b88f7d96c09e8d522a00000000000000000000000000000000196fbec9942400b7772ce371c8ccc8ed0cd3926398cd62f1b900758b82591174295eb7ac00555d40051ad280ceb2cfa700000000000000000000000000000000120e9803fd21d332015b3ec22ae180cbd1f3cf89561a0c5bd914dc5f746d692cefcb4762a012af0fe55c1148f138221a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "that batch's vote verifies against the committee's key with Ethereum's own BLS12-381 pairing precompile"
  for: [what, evidence-2, notes]
- id: real-batch
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  data: "0x8f111f3c0000000000000000000000000000000000000000000000000000000000000f4a00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000bd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d093a20000000000000000000000000000000000000000000000000000000000d093a300000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf92b5f98a762c40501e739cb28687aba01778b243031451740efe1233056ba609000000006a882031010000000000000001136c6362c11ef92319e7516b4494d8737ec52455f9bf48c3c1a51061d360c5aff794f977845ef3b3ea0a42d4e419fe130cd24f6705ea069268cdc9a2fde07f45e4ea6540caed15172044100727e77bfa7affa247aab05ccb045de219a7ae8efd0000000000000000000000000000"
  from: "0x2e8c0869c173cc07c58186e9deea74314635b1e2"
  at: 25695136
  is: "0x"
  says: "the real batch, run again just before its block, is accepted"
  for: [notes]
- id: forged-batch
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  data: "0x8f111f3c0000000000000000000000000000000000000000000000000000000000000f4a00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000bd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d093a20000000000000000000000000000000000000000000000000000000000d093a300000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfd609d77dc5710c7c3338f96a176af4ab1c3ba003477bb33fd7dda64115db942c000000006a882031010000000000000001136c6362c11ef92319e7516b4494d8737ec52455f9bf48c3c1a51061d360c5aff794f977845ef3b3ea0a42d4e419fe130cd24f6705ea069268cdc9a2fde07f45e4ea6540caed15172044100727e77bfa7affa247aab05ccb045de219a7ae8efd0000000000000000000000000000"
  from: "0x2e8c0869c173cc07c58186e9deea74314635b1e2"
  at: 25695136
  is: "0x"
  says: "the same call with a vote for made-up data is accepted: the inbox does not check the signature"
  for: [what, evidence-3]
- id: wrong-keyset
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  data: "0x8f111f3c0000000000000000000000000000000000000000000000000000000000000f4a00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000bd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d093a20000000000000000000000000000000000000000000000000000000000d093a300000000000000000000000000000000000000000000000000000000000000b2887521d1cadbcfa91eec65aa16715b94ffc1c9654ba57ea2ef1a2127bca1127a8392b5f98a762c40501e739cb28687aba01778b243031451740efe1233056ba609000000006a882031010000000000000001136c6362c11ef92319e7516b4494d8737ec52455f9bf48c3c1a51061d360c5aff794f977845ef3b3ea0a42d4e419fe130cd24f6705ea069268cdc9a2fde07f45e4ea6540caed15172044100727e77bfa7affa247aab05ccb045de219a7ae8efd0000000000000000000000000000"
  from: "0x2e8c0869c173cc07c58186e9deea74314635b1e2"
  at: 25695136
  reverts_with: "0x00f20c5d7521d1cadbcfa91eec65aa16715b94ffc1c9654ba57ea2ef1a2127bca1127a83"
  says: "a batch that names another keyset is refused"
  for: [evidence-3, notes]
- id: other-sender
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  data: "0x8f111f3c0000000000000000000000000000000000000000000000000000000000000f4a00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000bd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d093a20000000000000000000000000000000000000000000000000000000000d093a300000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfd609d77dc5710c7c3338f96a176af4ab1c3ba003477bb33fd7dda64115db942c000000006a882031010000000000000001136c6362c11ef92319e7516b4494d8737ec52455f9bf48c3c1a51061d360c5aff794f977845ef3b3ea0a42d4e419fe130cd24f6705ea069268cdc9a2fde07f45e4ea6540caed15172044100727e77bfa7affa247aab05ccb045de219a7ae8efd0000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  at: 25695136
  reverts_with: "0x2dd9fc97"
  says: "the forged batch is refused from an account that is not the batch poster"
  for: [what, notes]
- id: vote-after
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  data: "0x8f111f3c0000000000000000000000000000000000000000000000000000000000000f4a00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000bd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d093a20000000000000000000000000000000000000000000000000000000000d093a300000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfd609d77dc5710c7c3338f96a176af4ab1c3ba003477bb33fd7dda64115db942c000000006a882031010000000000000001136c6362c11ef92319e7516b4494d8737ec52455f9bf48c3c1a51061d360c5aff794f977845ef3b3ea0a42d4e419fe130cd24f6705ea069268cdc9a2fde07f45e4ea6540caed15172044100727e77bfa7affa247aab05ccb045de219a7ae8efd0000000000000000000000000000"
  from: "0x2e8c0869c173cc07c58186e9deea74314635b1e2"
  at: 25695136
  override: {"0x903af716aa8c7c27fd785f453d5a59c20e06bdec": {"stateDiff": {"0xc3f6df2ba8bdb4518e92dac047d09c8b66381255c718596aa37f59d787ff5714": "0x0000000000000000000000000000000000000000000000000000000150255e00"}}}
  reverts_with: "0x00f20c5dc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
  says: "with that keyset marked invalid, the forged batch is refused"
  for: [evidence-3, action, notes]
- id: data-after
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  data: "0x8f111f3c0000000000000000000000000000000000000000000000000000000000000f4a00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000bd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d093a20000000000000000000000000000000000000000000000000000000000d093a300000000000000000000000000000000000000000000000000000000000000b2000101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000"
  from: "0x2e8c0869c173cc07c58186e9deea74314635b1e2"
  at: 25695136
  override: {"0x903af716aa8c7c27fd785f453d5a59c20e06bdec": {"stateDiff": {"0xc3f6df2ba8bdb4518e92dac047d09c8b66381255c718596aa37f59d787ff5714": "0x0000000000000000000000000000000000000000000000000000000150255e00"}}}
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
  call: "0xc3196fee2b194bf699076865060d566c7cb02892"
  fn: "owner()(address)"
  is: "0x6a23390d8a086c1091188f8db702e91dca38805f"
  says: "the rollup's owner is this contract"
  for: [justification, action, notes]
- id: invalidate
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  data: "0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
  from: "0x6a23390d8a086c1091188f8db702e91dca38805f"
  is: "0x"
  says: "the rollup owner can invalidate the keyset"
  for: [action, justification]
- id: invalidate-other
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  data: "0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x23295f0e00000000000000000000000011111111111111111111111111111111111111110000000000000000000000006a23390d8a086c1091188f8db702e91dca38805f"
  says: "another account cannot"
  for: [notes]
- id: bridge
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  fn: "bridge()(address)"
  is: "0x53b168016aa2e3469b5d76315311aac4ce0020db"
  says: "the bridge that holds the chain's POWER"
  for: [whose, notes]
- id: currency
  call: "0x53b168016aa2e3469b5d76315311aac4ce0020db"
  fn: "nativeToken()(address)"
  is: "0x429f0d8233e517f9acf6f0c8293bf35804063a83"
  says: "the rollup's own currency is this token"
  for: [what, notes]
- id: escrow
  call: "0x429f0d8233e517f9acf6f0c8293bf35804063a83"
  fn: "balanceOf(address)(uint256)"
  args: ["0x53b168016aa2e3469b5d76315311aac4ce0020db"]
  is: 1962989863962472696602030
  says: "the bridge holds 1,962,989 POWER"
  for: [whose, notes]
- id: chain
  call: "0xc3196fee2b194bf699076865060d566c7cb02892"
  fn: "chainId()(uint256)"
  is: 7869
  says: "the rollup is chain 7869"
  for: [what, notes]
- id: poster
  call: "0x903af716aa8c7c27fd785f453d5a59c20e06bdec"
  fn: "isBatchPoster(address)(bool)"
  args: ["0x2e8c0869c173cc07c58186e9deea74314635b1e2"]
  is: true
  says: "this account may post the batches"
  for: [what, notes]
- id: poster-key
  code: "0x2e8c0869c173cc07c58186e9deea74314635b1e2"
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
  claims: "7ff9c8bdc8fdda5b84cd9e6c774db577c6078ff5370f9043070b4fb112656a2e"
related:
- sequencerinbox-5fd4f8c1-da-committee-bls
---

## What happens

This rollup, which uses POWER as its currency, posts its data as votes of a one-member BLS committee. A quantum attacker with that member's key and the batch poster's can post a vote for data nobody has, and withdrawals would then stop. The owner can end this with one call, if it comes first.

## Evidence

- The [keyset](https://etherscan.io/address/0x903af716aa8c7c27fd785f453d5a59c20e06bdec#events) has one member and needs one vote; the [latest batch](https://etherscan.io/tx/0x6503a218b4cd4ec2d33571aaf083deb3d71c86576441c93f83c8a6170552b73a) carries only such a vote.
- That batch's vote passes [Ethereum's BLS12-381 check](https://eips.ethereum.org/EIPS/eip-2537) for the member's key, so whoever has the key can vote for any data.
- The [inbox](https://etherscan.io/address/0x903af716aa8c7c27fd785f453d5a59c20e06bdec#code) takes a vote for invented data from its batch poster. With the keyset invalid, it refuses that vote and still takes a batch that carries its data.

## Reviewer notes

### Mechanism

The batch header 0x88 marks a data-availability certificate: keyset hash, data hash, timeout, version, signers and a BLS12-381 signature. SequencerInbox requires a batch poster and a registered keyset hash (line 634); the nodes verify the signature against the keyset (nitro dasutil.go line 167) and then fetch the data by its hash. A forged certificate names a hash whose data was never published, so honest nodes cannot compute the state after it and validators cannot confirm withdrawals. Rated LOW like the same case on the GEN chain (the owner's census session, 2026-12-26): one operator's setting, invalidateKeysetHash, ends the committee path and strands nothing for good.

### Checks

- eth_getCode at block 26,700,000: 2,147 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324
- EIP-1967 admin slot at block 26,700,000: 0x256bbedabdba636a9cd17890841c941a28e9437e
- Sourcify for 0x903af716aa8c7c27fd785f453d5a59c20e06bdec: verified, name TransparentUpgradeableProxy
- Sourcify for 0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324: verified, name SequencerInbox
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- In use at the block: 3,915 batches, the latest on 6 August 2026; the bridge 0x53b16801 holds 1,962,989 POWER, which has no price in tools/tokens.json, so value.usd is 0. The rollup is not paused.
- The committee's key is the one behind the GEN chain's inbox 0x5fd4f8c1 (its own card) and nine more inboxes: keyset 0xc2c008db. One forged key would vote for all of them.
- The vote's message (data hash, timeout, version) is hashed to the curve as Nitro does: keccak-256 as a field element through precompile 0x10; the pairing check is precompile 0x0f.
- The batch was run at the block before its own. Invalidating is shown by a storage override of the keyset's flag there, and by the owner's call at the block.
- Withdrawals after the change were run on the GEN chain's inbox only (keyset-run), which has the same code.
- The guards: a forger also needs the batch poster's key, a plain ECDSA account. The owner's call must come before an attack: a vote already accepted stays in the chain's history. The operator then has its poster send data in calldata, its own configuration; withdrawals wait for the next such batch.

### History

- 2026-12-28: skylenet noted on #6110 that a copy accepts the GEN chain's keyset, set in another block; parithosh read all ten (#5761).
- 2026-12-28: scaffolded by tools/new_finding.py at block 26700000; judgment and checks written for #6130.
