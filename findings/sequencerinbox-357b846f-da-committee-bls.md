---
id: sequencerinbox-357b846f-da-committee-bls
format: 2
title: "MarsC chain 704851: batch data rests on one-member BLS committees"
status: confirmed
severity: LOW
justification: "A forged committee key hides the chain's data; the rollup's owner can invalidate each of the three keysets."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  name: "SequencerInbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x357b846f75c0aaf643f94c9b26f050eae843cb28#code
  proxy_of: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
  copies: 20
  family: '0x7a8f768a25771016f8e5bc7388d36d171213387007da63f1e43bfe3eb691f2f8'
  upgradeable: "yes"
  admin: "0x78ce4c7a2643e5644482af50b616c1d1f26e14b2"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Invalidate all three keysets with invalidateKeysetHash before any attack, and make the batch poster send its data in calldata."
evidence_level: onchain
checks:
- id: keyset-live
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
  is: true
  says: "the committee keyset is registered at the block"
  for: [what, evidence-1, justification]
- id: keyset-log
  logs: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
  from: 22183617
  to: 22183657
  count: 1
  has: "0x000000000000000100000000000000010121"
  says: "the registered keyset has one member and needs one signature"
  for: [what, evidence-1, justification]
- id: keyset2-live
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0x62d4fbc8acebcbffc6d8a546feaa13d944f6e11fa6e236b45196d145fd1b8402"]
  is: true
  says: "the committee keyset is registered at the block"
  for: [what, evidence-1, justification, action]
- id: keyset2-log
  logs: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
  from: 25140764
  to: 25140804
  count: 1
  has: "0x000000000000000100000000000000010121"
  says: "the registered keyset has one member and needs one signature"
  for: [what, evidence-1, justification, action]
- id: keyset3-live
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0x1f987b4094990e70c21d444079596803f209d9180a1fbd0753af58ced5981873"]
  is: true
  says: "the committee keyset is registered at the block"
  for: [what, evidence-1, justification, action]
- id: keyset3-log
  logs: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
  from: 26073489
  to: 26073529
  count: 1
  has: "0x000000000000000100000000000000010121"
  says: "the registered keyset has one member and needs one signature"
  for: [what, evidence-1, justification, action]
- id: batch
  tx: "0x90efef201cde88b3209a29f70ceec4d37c20f564a384976226bd752e09eb2b88"
  to: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  ok: true
  says: "its latest batch before the block, which carries only a vote of the third committee"
  for: [what, evidence-1, notes]
- id: batch-old
  tx: "0x82c5462a67691ced5fe17106354739ec400f81b7f129a6b373513096a6d854ab"
  to: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  ok: true
  says: "an earlier batch, which carries only a vote of the first committee"
  for: [what, evidence-2, notes]
- id: vote-real
  call: "0x000000000000000000000000000000000000000f"
  data: "0x000000000000000000000000000000000858c20b89917eed4906c5b6787d9edcff500b8625ceadbe90397d59bc1fa4d240a1c59fb735a749ace6c7e10c455b72000000000000000000000000000000001148a615f07e01267c97dfb59768ed8ac37a100a5ccd5663a847a8730ca42d7eb6208fdba00ef66ea0629efb968e1aee00000000000000000000000000000000024aa2b2f08f0a91260805272dc51051c6e47ad4fa403b02b4510b647ae3d1770bac0326a805bbefd48056c8c121bdb80000000000000000000000000000000013e02b6052719f607dacd3a088274f65596bd0d09920b61ab5da61bbdc7f5049334cf11213945d57e5ac7d055d042b7e000000000000000000000000000000000ce5d527727d6e118cc9cdc6da2e351aadfd9baa8cbdd3a76d429a695160d12c923ac9cc3baca289e193548608b82801000000000000000000000000000000000606c4a02ea734cc32acd2b02bc28b99cb3e287e85a763af267492ab572e99ab3f370d275cec1da1aaa9075ff05f79be0000000000000000000000000000000008237ac9fbed45d2348a96f4f1d9af8d3a4bf6f99f1dd47b4a8393f15d3751b57472f1faf615746f715fc83a1d7f8b3000000000000000000000000000000000192a943831384dc783dbdda0636ef1fc459be6b8fca0601cce691a334d3f81641ad70471d800569900852ed494ce00ee000000000000000000000000000000000f24d90efa7db34f42cefa18ae1ab1e08f780e613e0baf8e28c322a0d52b915fcff3e143a9daa7c2ba525029066f82300000000000000000000000000000000006aa6ff965bfff2e8d3e6ade9e038412d767778850c717b388fb17e40c359c8ef3b99b4e7aee94b88f7d96c09e8d522a00000000000000000000000000000000196fbec9942400b7772ce371c8ccc8ed0cd3926398cd62f1b900758b82591174295eb7ac00555d40051ad280ceb2cfa700000000000000000000000000000000120e9803fd21d332015b3ec22ae180cbd1f3cf89561a0c5bd914dc5f746d692cefcb4762a012af0fe55c1148f138221a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "that earlier batch's vote verifies against the committee's key with Ethereum's own BLS12-381 pairing precompile"
  for: [what, evidence-2, notes]
- id: real-batch
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x8f111f3c000000000000000000000000000000000000000000000000000000000000050700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000003b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004adf2d00000000000000000000000000000000000000000000000000000000004adf3b00000000000000000000000000000000000000000000000000000000000000b2881f987b4094990e70c21d444079596803f209d9180a1fbd0753af58ced59818733638b5b8a9d0be9c089656a431197e41df123c87202eeaca3ca895674733d225000000006b4095660100000000000000010006ae30b1823795585a9b70f65087e4eace0487e6241e9308f5c6b566c7c62a2be47eb9bccdc6120a91fe38ce8757d50ec7de155aba93246c48a847c105bb4ac110dfb8ff887da1357e4eb695fc0e9f67ec98d58d245303710136006db6bb940000000000000000000000000000"
  from: "0x52a0eb6b33a489125358b303ce9ab2adda857e12"
  at: 26698856
  is: "0x"
  says: "the real batch, run again just before its block, is accepted"
  for: [notes]
- id: forged-batch
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x8f111f3c000000000000000000000000000000000000000000000000000000000000050700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000003b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004adf2d00000000000000000000000000000000000000000000000000000000004adf3b00000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfd609d77dc5710c7c3338f96a176af4ab1c3ba003477bb33fd7dda64115db942c000000006b4095660100000000000000010006ae30b1823795585a9b70f65087e4eace0487e6241e9308f5c6b566c7c62a2be47eb9bccdc6120a91fe38ce8757d50ec7de155aba93246c48a847c105bb4ac110dfb8ff887da1357e4eb695fc0e9f67ec98d58d245303710136006db6bb940000000000000000000000000000"
  from: "0x52a0eb6b33a489125358b303ce9ab2adda857e12"
  at: 26698856
  is: "0x"
  says: "the same call with a vote for made-up data in the first committee's name is accepted: the inbox does not check the signature"
  for: [what, evidence-3]
- id: wrong-keyset
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x8f111f3c000000000000000000000000000000000000000000000000000000000000050700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000003b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004adf2d00000000000000000000000000000000000000000000000000000000004adf3b00000000000000000000000000000000000000000000000000000000000000b2887521d1cadbcfa91eec65aa16715b94ffc1c9654ba57ea2ef1a2127bca1127a833638b5b8a9d0be9c089656a431197e41df123c87202eeaca3ca895674733d225000000006b4095660100000000000000010006ae30b1823795585a9b70f65087e4eace0487e6241e9308f5c6b566c7c62a2be47eb9bccdc6120a91fe38ce8757d50ec7de155aba93246c48a847c105bb4ac110dfb8ff887da1357e4eb695fc0e9f67ec98d58d245303710136006db6bb940000000000000000000000000000"
  from: "0x52a0eb6b33a489125358b303ce9ab2adda857e12"
  at: 26698856
  reverts_with: "0x00f20c5d7521d1cadbcfa91eec65aa16715b94ffc1c9654ba57ea2ef1a2127bca1127a83"
  says: "a batch that names another keyset is refused"
  for: [evidence-3, notes]
- id: other-sender
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x8f111f3c000000000000000000000000000000000000000000000000000000000000050700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000003b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004adf2d00000000000000000000000000000000000000000000000000000000004adf3b00000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfd609d77dc5710c7c3338f96a176af4ab1c3ba003477bb33fd7dda64115db942c000000006b4095660100000000000000010006ae30b1823795585a9b70f65087e4eace0487e6241e9308f5c6b566c7c62a2be47eb9bccdc6120a91fe38ce8757d50ec7de155aba93246c48a847c105bb4ac110dfb8ff887da1357e4eb695fc0e9f67ec98d58d245303710136006db6bb940000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  at: 26698856
  reverts_with: "0x2dd9fc97"
  says: "the forged batch is refused from an account that is not the batch poster"
  for: [what, notes]
- id: vote-after
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x8f111f3c000000000000000000000000000000000000000000000000000000000000050700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000003b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004adf2d00000000000000000000000000000000000000000000000000000000004adf3b00000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfd609d77dc5710c7c3338f96a176af4ab1c3ba003477bb33fd7dda64115db942c000000006b4095660100000000000000010006ae30b1823795585a9b70f65087e4eace0487e6241e9308f5c6b566c7c62a2be47eb9bccdc6120a91fe38ce8757d50ec7de155aba93246c48a847c105bb4ac110dfb8ff887da1357e4eb695fc0e9f67ec98d58d245303710136006db6bb940000000000000000000000000000"
  from: "0x52a0eb6b33a489125358b303ce9ab2adda857e12"
  at: 26698856
  override: {"0x357b846f75c0aaf643f94c9b26f050eae843cb28": {"stateDiff": {"0xc3f6df2ba8bdb4518e92dac047d09c8b66381255c718596aa37f59d787ff5714": "0x00000000000000000000000000000000000000000000000000000001527ed500"}}}
  reverts_with: "0x00f20c5dc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
  says: "with that keyset marked invalid, the forged batch is refused"
  for: [evidence-3, action, notes]
- id: data-after
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x8f111f3c000000000000000000000000000000000000000000000000000000000000050700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000003b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004adf2d00000000000000000000000000000000000000000000000000000000004adf3b00000000000000000000000000000000000000000000000000000000000000b2000101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000"
  from: "0x52a0eb6b33a489125358b303ce9ab2adda857e12"
  at: 26698856
  override: {"0x357b846f75c0aaf643f94c9b26f050eae843cb28": {"stateDiff": {"0xc3f6df2ba8bdb4518e92dac047d09c8b66381255c718596aa37f59d787ff5714": "0x00000000000000000000000000000000000000000000000000000001527ed500"}}}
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
  call: "0xfe4c435944aa9530e3a2f8a0b7561838ba89e249"
  fn: "owner()(address)"
  is: "0x4f731ee18887ad3ebd57483217a0f085b8de1985"
  says: "the rollup's owner is this contract"
  for: [justification, action, notes]
- id: invalidate
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
  from: "0x4f731ee18887ad3ebd57483217a0f085b8de1985"
  is: "0x"
  says: "the rollup owner can invalidate the keyset"
  for: [action, justification]
- id: invalidate2
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x8442086062d4fbc8acebcbffc6d8a546feaa13d944f6e11fa6e236b45196d145fd1b8402"
  from: "0x4f731ee18887ad3ebd57483217a0f085b8de1985"
  is: "0x"
  says: "the rollup owner can invalidate the keyset"
  for: [action, justification]
- id: invalidate3
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x844208601f987b4094990e70c21d444079596803f209d9180a1fbd0753af58ced5981873"
  from: "0x4f731ee18887ad3ebd57483217a0f085b8de1985"
  is: "0x"
  says: "the rollup owner can invalidate the keyset"
  for: [action, justification]
- id: invalidate-other
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  data: "0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x23295f0e00000000000000000000000011111111111111111111111111111111111111110000000000000000000000004f731ee18887ad3ebd57483217a0f085b8de1985"
  says: "another account cannot"
  for: [notes]
- id: bridge
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  fn: "bridge()(address)"
  is: "0x8b4fea8c461178b88764bdd1ed55511ade8ed2d0"
  says: "the bridge that holds the chain's MarsC"
  for: [whose, notes]
- id: currency
  call: "0x8b4fea8c461178b88764bdd1ed55511ade8ed2d0"
  fn: "nativeToken()(address)"
  is: "0xffda496f1e9338836f4516c1c09423580d62d5ce"
  says: "the rollup's own currency is this token"
  for: [what, notes]
- id: escrow
  call: "0xffda496f1e9338836f4516c1c09423580d62d5ce"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8b4fea8c461178b88764bdd1ed55511ade8ed2d0"]
  is: 20998184885500241171600000
  says: "the bridge holds 20,998,184 MarsC"
  for: [whose, notes]
- id: chain
  call: "0xfe4c435944aa9530e3a2f8a0b7561838ba89e249"
  fn: "chainId()(uint256)"
  is: 704851
  says: "the rollup is chain 704851"
  for: [what, notes]
- id: poster
  call: "0x357b846f75c0aaf643f94c9b26f050eae843cb28"
  fn: "isBatchPoster(address)(bool)"
  args: ["0x52a0eb6b33a489125358b303ce9ab2adda857e12"]
  is: true
  says: "this account may post the batches"
  for: [what, notes]
- id: poster-key
  code: "0x52a0eb6b33a489125358b303ce9ab2adda857e12"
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
  claims: "6db4f01c102926d47d247f5f7089d72db0e5fd651b5c119e6ab9c06da17ffcf0"
related:
- sequencerinbox-5fd4f8c1-da-committee-bls
---

## What happens

This rollup, which uses MarsC as its currency, posts its data as votes of a BLS committee and accepts three committees of one member. A quantum attacker with one member's key and the batch poster's can post a vote for data nobody has, and withdrawals would then stop. Its owner can end this first.

## Evidence

- Each of the three [keysets](https://etherscan.io/address/0x357b846f75c0aaf643f94c9b26f050eae843cb28#events) has one member and needs one vote; the [latest batch](https://etherscan.io/tx/0x90efef201cde88b3209a29f70ceec4d37c20f564a384976226bd752e09eb2b88) carries only such a vote.
- The vote in an [earlier batch](https://etherscan.io/tx/0x82c5462a67691ced5fe17106354739ec400f81b7f129a6b373513096a6d854ab) passes [Ethereum's BLS12-381 check](https://eips.ethereum.org/EIPS/eip-2537) for the first committee's key.
- The [inbox](https://etherscan.io/address/0x357b846f75c0aaf643f94c9b26f050eae843cb28#code) takes a vote for invented data from its batch poster. With the keyset invalid, it refuses that vote and still takes a batch that carries its data.

## Reviewer notes

### Mechanism

The batch header 0x88 marks a data-availability certificate: keyset hash, data hash, timeout, version, signers and a BLS12-381 signature. SequencerInbox requires a batch poster and a registered keyset hash (line 634); the nodes verify the signature against the keyset (nitro dasutil.go line 167) and then fetch the data by its hash. A forged certificate names a hash whose data was never published, so honest nodes cannot compute the state after it and validators cannot confirm withdrawals. Rated LOW like the same case on the GEN chain (the owner's census session, 2026-12-26): one operator's setting, invalidateKeysetHash, ends the committee path and strands nothing for good.

### Checks

- eth_getCode at block 26,700,000: 2,147 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324
- EIP-1967 admin slot at block 26,700,000: 0x78ce4c7a2643e5644482af50b616c1d1f26e14b2
- Sourcify and Etherscan (a Similar Match only) for 0x357b846f75c0aaf643f94c9b26f050eae843cb28: not verified; Etherscan shows only a Similar Match of 0xc4448b71118c9071bcb9734a0eac55d18a153949, a lead
- Sourcify for 0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324: verified, name SequencerInbox
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- In use at the block: 1,288 batches, the latest on 24 December 2026; the bridge 0x8b4fea8c holds 20,998,184 MarsC, which has no price in tools/tokens.json, so value.usd is 0. The rollup is not paused.
- The first committee's key is the one behind the GEN chain's inbox 0x5fd4f8c1 (its own card) and nine more inboxes: keyset 0xc2c008db. Two later keysets, 0x62d4fbc8 and 0x1f987b40, each with one other member, are valid too; the latest batches use the last one. The older two can still be named (forged-batch).
- The vote's message (data hash, timeout, version) is hashed to the curve as Nitro does: keccak-256 as a field element through precompile 0x10; the pairing check is precompile 0x0f.
- The batch was run at the block before its own. Invalidating is shown by a storage override of the keyset's flag there, and by the owner's call at the block.
- Withdrawals after the change were run on the GEN chain's inbox only (keyset-run), which has the same code.
- The guards: a forger also needs the batch poster's key, a plain ECDSA account. The owner's call must come before an attack: a vote already accepted stays in the chain's history. The operator then has its poster send data in calldata, its own configuration; withdrawals wait for the next such batch.

### History

- 2026-12-28: skylenet noted on #6110 that a copy accepts the GEN chain's keyset, set in another block; parithosh read all ten (#5761).
- 2026-12-28: scaffolded by tools/new_finding.py at block 26700000; judgment and checks written for #6130.
