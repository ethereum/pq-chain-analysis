---
id: onestepproverhostio-17e7f68c-fault-proof-blob-opening
format: 2
title: Arbitrum-stack chain disputes can be won on a forged blob opening
status: candidate
severity: LOW
justification: "No blob batch of its chains is still open to dispute; their sequencers post calldata, with no contract change."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x17e7f68ce50a77e55c7834ddf31aef86403b8010"
  name: "OneStepProverHostIo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x17e7f68ce50a77e55c7834ddf31aef86403b8010#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the sequencers posting calldata, not blobs, while the KZG setup is pre-quantum.
evidence_level: source
primitive: kzg
checks:
- id: "kzg-call"
  source: "0x17e7f68ce50a77e55c7834ddf31aef86403b8010"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 194
  has: "(bool success, bytes memory kzgParams) = address(0x0A).staticcall(kzgProof);"
  says: "a blob word is accepted once the point-evaluation precompile accepts its KZG proof"
  for: [what, evidence-1]
- id: "fixed-z"
  source: "0x17e7f68ce50a77e55c7834ddf31aef86403b8010"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 230
  has: "require(bytes32(kzgProof[32:64]) == bytes32(z), \"KZG_PROOF_WRONG_Z\");"
  says: "the evaluation point is fixed by the requested offset"
  for: [notes]
- id: "extracted"
  source: "0x17e7f68ce50a77e55c7834ddf31aef86403b8010"
  file: "src/osp/OneStepProverHostIo.sol"
  line: 232
  has: "extracted = kzgProof[64:96];"
  says: "the value the proof claims at that point becomes the answer"
  for: [what, evidence-1]
- id: "entry-hostio"
  call: "0x57ea090ac0554d174ae0e2855b460e84a1a7c221"
  fn: "proverHostIo()(address)"
  is: "0x17e7f68ce50a77e55c7834ddf31aef86403b8010"
  says: "the one-step-proof entry 0x57ea090a uses this contract as its HostIo prover"
  for: [what, evidence-2]
- id: "c1024-cm-entry"
  call: "0x28c32059d7e6147cf5257dfc127f7258bea1cdf4"
  fn: "osp()(address)"
  is: "0x57ea090ac0554d174ae0e2855b460e84a1a7c221"
  says: "chain 1024's challenge manager 0x28c32059 uses that entry"
  for: [what, evidence-2]
- id: "c1024-rollup-cm"
  call: "0x6594085ca55a2b3a5fad1c57a270d060eea99877"
  fn: "challengeManager()(address)"
  is: "0x28c32059d7e6147cf5257dfc127f7258bea1cdf4"
  says: "chain 1024's rollup 0x6594085c uses that challenge manager"
  for: [what, evidence-2]
- id: "c1024-bridge-rollup"
  call: "0x5a961c7d162195a9dc5a357cc168b0694283382e"
  fn: "rollup()(address)"
  is: "0x6594085ca55a2b3a5fad1c57a270d060eea99877"
  says: "chain 1024's bridge 0x5a961c7d trusts that rollup"
  for: [what, evidence-2]
- id: "c1024-inbox"
  call: "0xb4795a0edae98d7820c37f06f6b858e7acb51df8"
  fn: "rollup()(address)"
  is: "0x6594085ca55a2b3a5fad1c57a270d060eea99877"
  says: "the sequencer inbox 0xb4795a0e belongs to that rollup"
  for: [evidence-3, notes]
- id: "c1024-batch"
  tx: "0x6e0917942f428806f1e1ce00fa87c920f72c96acdecb853954d58b4ca3472db6"
  to: "0xb4795a0edae98d7820c37f06f6b858e7acb51df8"
  ok: true
  says: "its last batch, at block 21,972,562, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c1024-whitelist"
  call: "0x6594085ca55a2b3a5fad1c57a270d060eea99877"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "the validator whitelist is on: only whitelisted validators play a dispute"
  for: [notes]
- id: "c1024-inbox-impl"
  storage: "0xb4795a0edae98d7820c37f06f6b858e7acb51df8"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000958985cf2c54f99ba4a599221a8090c1f9cee9a5"
  says: "the inbox runs the implementation 0x958985cf"
  for: [action, justification]
- id: "calldata-958985cf"
  selector: "0x958985cf2c54f99ba4a599221a8090c1f9cee9a5"
  fn: "addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)"
  says: "that implementation takes a batch as calldata: blobs can stop with no contract change"
  for: [action, justification]
- id: "c71-cm-entry"
  call: "0xc770e8afdf609bc6647979e31b72ca55603344bc"
  fn: "osp()(address)"
  is: "0x57ea090ac0554d174ae0e2855b460e84a1a7c221"
  says: "chain 71's challenge manager 0xc770e8af uses that entry"
  for: [what, evidence-2]
- id: "c71-rollup-cm"
  call: "0xf2cb9f1641350bcab6fafc2a5f546e669e6e262e"
  fn: "challengeManager()(address)"
  is: "0xc770e8afdf609bc6647979e31b72ca55603344bc"
  says: "chain 71's rollup 0xf2cb9f16 uses that challenge manager"
  for: [what, evidence-2]
- id: "c71-bridge-rollup"
  call: "0x7792088f88b68163433f548c014a70a120aa9e4d"
  fn: "rollup()(address)"
  is: "0xf2cb9f1641350bcab6fafc2a5f546e669e6e262e"
  says: "chain 71's bridge 0x7792088f trusts that rollup"
  for: [what, evidence-2]
- id: "c71-inbox"
  call: "0x3ba79e52ae4d71b22f46a2fd533f362cbadd0d08"
  fn: "rollup()(address)"
  is: "0xf2cb9f1641350bcab6fafc2a5f546e669e6e262e"
  says: "the sequencer inbox 0x3ba79e52 belongs to that rollup"
  for: [evidence-3, notes]
- id: "c71-batch"
  tx: "0x22d783a13f233d2b5797892c35a94e71dae57fb8ecb93fa33a40b6027fa78ea2"
  to: "0x3ba79e52ae4d71b22f46a2fd533f362cbadd0d08"
  ok: true
  says: "its last batch, at block 19,869,127, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c71-whitelist"
  call: "0xf2cb9f1641350bcab6fafc2a5f546e669e6e262e"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "the validator whitelist is on: only whitelisted validators play a dispute"
  for: [notes]
- id: "c71-inbox-impl"
  storage: "0x3ba79e52ae4d71b22f46a2fd533f362cbadd0d08"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000383f16fb2809a56fc639c1ee2c93ad2aa7ee130a"
  says: "the inbox runs the implementation 0x383f16fb"
  for: [action, justification]
- id: "calldata-383f16fb"
  selector: "0x383f16fb2809a56fc639c1ee2c93ad2aa7ee130a"
  fn: "addSequencerL2BatchFromOrigin(uint256,bytes,uint256,address,uint256,uint256)"
  says: "that implementation takes a batch as calldata: blobs can stop with no contract change"
  for: [action, justification]
- id: "c7749-cm-entry"
  call: "0x311948edcbb3d5993adb83696ef34de05c0ef2f8"
  fn: "osp()(address)"
  is: "0x57ea090ac0554d174ae0e2855b460e84a1a7c221"
  says: "chain 7749's challenge manager 0x311948ed uses that entry"
  for: [what, evidence-2]
- id: "c7749-rollup-cm"
  call: "0x409ed17fdd6b96e5ae23c7cada10c5576d580c7a"
  fn: "challengeManager()(address)"
  is: "0x311948edcbb3d5993adb83696ef34de05c0ef2f8"
  says: "chain 7749's rollup 0x409ed17f uses that challenge manager"
  for: [what, evidence-2]
- id: "c7749-bridge-rollup"
  call: "0x0f3ef350bb790cd33d4b850173753f8670ec29a4"
  fn: "rollup()(address)"
  is: "0x409ed17fdd6b96e5ae23c7cada10c5576d580c7a"
  says: "chain 7749's bridge 0x0f3ef350 trusts that rollup"
  for: [what, evidence-2]
- id: "c7749-inbox"
  call: "0xdb482bef00b51ae618ac2dc3e7edfbc01c34893d"
  fn: "rollup()(address)"
  is: "0x409ed17fdd6b96e5ae23c7cada10c5576d580c7a"
  says: "the sequencer inbox 0xdb482bef belongs to that rollup"
  for: [evidence-3, notes]
- id: "c7749-batch"
  tx: "0xeb0f69400c4254abb729a146b32e7da8d16289f4e76d0962e552df0cecaef39e"
  to: "0xdb482bef00b51ae618ac2dc3e7edfbc01c34893d"
  ok: true
  says: "its last batch, at block 19,868,310, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c7749-whitelist"
  call: "0x409ed17fdd6b96e5ae23c7cada10c5576d580c7a"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "the validator whitelist is on: only whitelisted validators play a dispute"
  for: [notes]
- id: "c7749-inbox-impl"
  storage: "0xdb482bef00b51ae618ac2dc3e7edfbc01c34893d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000383f16fb2809a56fc639c1ee2c93ad2aa7ee130a"
  says: "the inbox runs the implementation 0x383f16fb"
  for: [action, justification]
- id: "c936369-cm-entry"
  call: "0xbd15111b96ab8da539a975de98efd0e87db45450"
  fn: "osp()(address)"
  is: "0x57ea090ac0554d174ae0e2855b460e84a1a7c221"
  says: "chain 936369's challenge manager 0xbd15111b uses that entry"
  for: [what, evidence-2]
- id: "c936369-rollup-cm"
  call: "0x1a6a9c12699c0ee9e44ae9658528412bd9ac82a1"
  fn: "challengeManager()(address)"
  is: "0xbd15111b96ab8da539a975de98efd0e87db45450"
  says: "chain 936369's rollup 0x1a6a9c12 uses that challenge manager"
  for: [what, evidence-2]
- id: "c936369-bridge-rollup"
  call: "0x5a65e2e9d3e09bfea8cb0b77ea0218293b764a90"
  fn: "rollup()(address)"
  is: "0x1a6a9c12699c0ee9e44ae9658528412bd9ac82a1"
  says: "chain 936369's bridge 0x5a65e2e9 trusts that rollup"
  for: [what, evidence-2]
- id: "c936369-inbox"
  call: "0x7961d9a639496a36a33cf4681b777cc7557c3528"
  fn: "rollup()(address)"
  is: "0x1a6a9c12699c0ee9e44ae9658528412bd9ac82a1"
  says: "the sequencer inbox 0x7961d9a6 belongs to that rollup"
  for: [evidence-3, notes]
- id: "c936369-batch"
  tx: "0x5538ddbfda493511c69af190adfab9362b0e75b4c1e975fa92310516b9d58630"
  to: "0x7961d9a639496a36a33cf4681b777cc7557c3528"
  ok: true
  says: "its last batch, at block 20,854,337, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c936369-whitelist"
  call: "0x1a6a9c12699c0ee9e44ae9658528412bd9ac82a1"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "the validator whitelist is on: only whitelisted validators play a dispute"
  for: [notes]
- id: "c936369-inbox-impl"
  storage: "0x7961d9a639496a36a33cf4681b777cc7557c3528"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000383f16fb2809a56fc639c1ee2c93ad2aa7ee130a"
  says: "the inbox runs the implementation 0x383f16fb"
  for: [action, justification]
- id: "c149-cm-entry"
  call: "0x84345fb42b515e4deae9dd561036eddbfed4bc41"
  fn: "osp()(address)"
  is: "0x57ea090ac0554d174ae0e2855b460e84a1a7c221"
  says: "chain 149's challenge manager 0x84345fb4 uses that entry"
  for: [what, evidence-2]
- id: "c149-rollup-cm"
  call: "0x3c00652f048ec8ec6ef03242c325b4eebbdec126"
  fn: "challengeManager()(address)"
  is: "0x84345fb42b515e4deae9dd561036eddbfed4bc41"
  says: "chain 149's rollup 0x3c00652f uses that challenge manager"
  for: [what, evidence-2]
- id: "c149-bridge-rollup"
  call: "0x10b5a49ee495de29f9776d08287ec20199773d08"
  fn: "rollup()(address)"
  is: "0x3c00652f048ec8ec6ef03242c325b4eebbdec126"
  says: "chain 149's bridge 0x10b5a49e trusts that rollup"
  for: [what, evidence-2]
- id: "c149-inbox"
  call: "0x0a3303d558deb7b1425b49aaa2888b5ee4d51936"
  fn: "rollup()(address)"
  is: "0x3c00652f048ec8ec6ef03242c325b4eebbdec126"
  says: "the sequencer inbox 0x0a3303d5 belongs to that rollup"
  for: [evidence-3, notes]
- id: "c149-batch"
  tx: "0x30e9bf7109d7e4e01bfd0c6d9fe166fce910d200876f53b6ded3cd422ec75c3e"
  to: "0x0a3303d558deb7b1425b49aaa2888b5ee4d51936"
  ok: true
  says: "its last batch, at block 19,934,258, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c149-whitelist"
  call: "0x3c00652f048ec8ec6ef03242c325b4eebbdec126"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "the validator whitelist is on: only whitelisted validators play a dispute"
  for: [notes]
- id: "c149-inbox-impl"
  storage: "0x0a3303d558deb7b1425b49aaa2888b5ee4d51936"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000383f16fb2809a56fc639c1ee2c93ad2aa7ee130a"
  says: "the inbox runs the implementation 0x383f16fb"
  for: [action, justification]
- id: "c88800-cm-entry"
  call: "0x264cb6fce439eef29b1d4764124b104623f76a28"
  fn: "osp()(address)"
  is: "0x57ea090ac0554d174ae0e2855b460e84a1a7c221"
  says: "chain 88800's challenge manager 0x264cb6fc uses that entry"
  for: [what, evidence-2]
- id: "c88800-rollup-cm"
  call: "0x8ff8206de6dae36af3335e90ad944f9d48e6f876"
  fn: "challengeManager()(address)"
  is: "0x264cb6fce439eef29b1d4764124b104623f76a28"
  says: "chain 88800's rollup 0x8ff8206d uses that challenge manager"
  for: [what, evidence-2]
- id: "c88800-bridge-rollup"
  call: "0x8e24d7018708efe9a7caffa89f387d6f58282d2a"
  fn: "rollup()(address)"
  is: "0x8ff8206de6dae36af3335e90ad944f9d48e6f876"
  says: "chain 88800's bridge 0x8e24d701 trusts that rollup"
  for: [what, evidence-2]
- id: "c88800-inbox"
  call: "0x4ea05a2f1c7e2e35d0dfd3d99eda044472361e03"
  fn: "rollup()(address)"
  is: "0x8ff8206de6dae36af3335e90ad944f9d48e6f876"
  says: "the sequencer inbox 0x4ea05a2f belongs to that rollup"
  for: [evidence-3, notes]
- id: "c88800-batch"
  tx: "0x7c389f7d7552fb4a9dea64cbdaf8a99b580df0fdb8fb3d0447f1085fc57ae160"
  to: "0x4ea05a2f1c7e2e35d0dfd3d99eda044472361e03"
  ok: true
  says: "its last batch, at block 21,019,656, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c88800-whitelist"
  call: "0x8ff8206de6dae36af3335e90ad944f9d48e6f876"
  fn: "validatorWhitelistDisabled()(bool)"
  is: false
  says: "the validator whitelist is on: only whitelisted validators play a dispute"
  for: [notes]
- id: "c88800-inbox-impl"
  storage: "0x4ea05a2f1c7e2e35d0dfd3d99eda044472361e03"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000383f16fb2809a56fc639c1ee2c93ad2aa7ee130a"
  says: "the inbox runs the implementation 0x383f16fb"
  for: [action, justification]
- id: "c98881-cm-entry"
  call: "0xf39a1d1bf489ba959ca6a0e6fa4a1887fe526c81"
  fn: "osp()(address)"
  is: "0x57ea090ac0554d174ae0e2855b460e84a1a7c221"
  says: "chain 98881's challenge manager 0xf39a1d1b uses that entry"
  for: [what, evidence-2]
- id: "c98881-rollup-cm"
  call: "0xaa9904d4d4261dc0f927306f3f5c74439eba0b90"
  fn: "challengeManager()(address)"
  is: "0xf39a1d1bf489ba959ca6a0e6fa4a1887fe526c81"
  says: "chain 98881's rollup 0xaa9904d4 uses that challenge manager"
  for: [what, evidence-2]
- id: "c98881-bridge-rollup"
  call: "0x73cf739b0233027cd516998e177d473d0a45e037"
  fn: "rollup()(address)"
  is: "0xaa9904d4d4261dc0f927306f3f5c74439eba0b90"
  says: "chain 98881's bridge 0x73cf739b trusts that rollup"
  for: [what, evidence-2]
- id: "c98881-inbox"
  call: "0x0d51c6664a773873971336850c51a5cae8e63e89"
  fn: "rollup()(address)"
  is: "0xaa9904d4d4261dc0f927306f3f5c74439eba0b90"
  says: "the sequencer inbox 0x0d51c666 belongs to that rollup"
  for: [evidence-3, notes]
- id: "c98881-batch"
  tx: "0x4fd5a34073b3411c4a7ef0e2aea1305e66218d7ac1ab897c3ec5a4bd252ad2e4"
  to: "0x0d51c6664a773873971336850c51a5cae8e63e89"
  ok: true
  says: "its last batch, at block 22,197,983, as calldata through addSequencerL2BatchFromOrigin"
  for: [evidence-3, notes]
- id: "c98881-whitelist"
  call: "0xaa9904d4d4261dc0f927306f3f5c74439eba0b90"
  fn: "validatorWhitelistDisabled()(bool)"
  is: true
  says: "the validator whitelist is off: any staker may play a dispute"
  for: [notes]
- id: "c98881-inbox-impl"
  storage: "0x0d51c6664a773873971336850c51a5cae8e63e89"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000958985cf2c54f99ba4a599221a8090c1f9cee9a5"
  says: "the inbox runs the implementation 0x958985cf"
  for: [action, justification]
- id: "c1024-blob"
  tx: "0xf437dd165184c5f913e0acd116f60d021abdaf4c633b111b04a26af7c6edb437"
  to: "0xb4795a0edae98d7820c37f06f6b858e7acb51df8"
  ok: true
  says: "chain 1024's last blob batch, at block 20,629,425"
  for: [notes]
- id: "c1024-confirmed"
  call: "0x6594085ca55a2b3a5fad1c57a270d060eea99877"
  fn: "latestConfirmed()(uint64)"
  is: 1185
  says: "chain 1024's latest confirmed assertion is node 1185"
  for: [what, notes]
- id: "c1024-created"
  call: "0x6594085ca55a2b3a5fad1c57a270d060eea99877"
  fn: "latestNodeCreated()(uint64)"
  is: 1185
  says: "no assertion after it is pending"
  for: [what, notes]
- id: "c1024-parent"
  call: "0x6594085ca55a2b3a5fad1c57a270d060eea99877"
  data: "0x92c8134c00000000000000000000000000000000000000000000000000000000000004a0"
  is: "0xc30466350ba47e45d7f9e33c58e2b02f906542dbfdfd13b1af6126141c8420f4cbccac26fc5fc8a0ef196fedf469b3fcf874555f857615c3a0849922f37ce523747a527838d48670a908cee549f020a601362638d160dddfe19a9e3a079ba7fd000000000000000000000000000000000000000000000000000000000000049f0000000000000000000000000000000000000000000000000000000001429a39000000000000000000000000000000000000000000000000000000000148a06800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000147f7a800000000000000000000000000000000000000000000000000000000000004a1000000000000000000000000000000000000000000000000000000000141f17919a5377355ebfd2ebd6721e602e8c813f790c9784e52c7b0b1359d641e07e5fe"
  says: "node 1185's parent, node 1184, was created at block 21,098,873, after the last blob batch"
  for: [notes]
sources:
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This prover settles single steps of Arbitrum-stack fraud proofs. It accepts a word of an L1 blob once the KZG precompile accepts its proof, so the setup's secret opens a posted blob to any value. Seven chains rely on it; the one that posted blobs has settled past them, so nothing can be taken today.

## Evidence

- Lines 194-232 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x17e7f68ce50a77e55c7834ddf31aef86403b8010) accept a blob word once precompile 0x0a accepts its KZG proof.
- Chain 1024's [bridge](https://etherscan.io/address/0x5a961c7d162195a9dc5a357cc168b0694283382e) trusts a rollup whose challenge manager's one-step-proof entry uses this prover.
- The chain's [last batch](https://etherscan.io/tx/0x6e0917942f428806f1e1ce00fa87c920f72c96acdecb853954d58b4ca3472db6), at block 21,972,562, was posted as calldata.

## Reviewer notes

### Mechanism

executeReadPreImage handles an Ethereum versioned-hash preimage (argumentData 2): the KZG proof's first word must equal the leaf's hash, the evaluation point z is derived from the requested offset and checked (line 230), and the value claimed at z (line 232) is written into machine memory once precompile 0x0a accepts the proof (line 194). The leaf comes from the real batch, fixed before the dispute; the setup's secret lets a prover open that commitment at that z to any value. A forged opening matters only where a disputable batch was posted as blobs. Entry 0x57ea090a uses this prover; chain 1024: rollup 0x6594085c, bridge 0x5a961c7d, inbox 0xb4795a0e, last batch at block 21,972,562; chain 71: rollup 0xf2cb9f16, bridge 0x7792088f, inbox 0x3ba79e52, last batch at block 19,869,127; chain 7749: rollup 0x409ed17f, bridge 0x0f3ef350, inbox 0xdb482bef, last batch at block 19,868,310; chain 936369: rollup 0x1a6a9c12, bridge 0x5a65e2e9, inbox 0x7961d9a6, last batch at block 20,854,337; chain 149: rollup 0x3c00652f, bridge 0x10b5a49e, inbox 0x0a3303d5, last batch at block 19,934,258; chain 88800: rollup 0x8ff8206d, bridge 0x8e24d701, inbox 0x4ea05a2f, last batch at block 21,019,656; chain 98881: rollup 0xaa9904d4, bridge 0x73cf739b, inbox 0x0d51c666, last batch at block 22,197,983. Chain 1024 posted 407 blob batches, the last at block 20,629,425; its latest confirmed node, 1185, builds on node 1184 (created at block 21,098,873, after the last blob), and none is pending: no blob batch is open to a dispute.

### Checks

- eth_getCode at block 26,700,000: 11,415 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x17e7f68ce50a77e55c7834ddf31aef86403b8010: verified, name OneStepProverHostIo
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Found from the challenge managers whose storage was set to this prover's one-step-proof entry (the history of storage writes), each walked at block 26,700,000 through osp(), proverHostIo(), resultReceiver() and the rollup's bridge; a rollup counts only when its bridge's rollup() names it. Other challenge managers that once used this entry now point elsewhere, or belong to rollups their bridges no longer trust.
- Each inbox's SequencerBatchDelivered logs from block 19,000,000: no blob batch outside chain 1024, and no batch on any of them after block 22,197,983.
- Rating: no disputable blob exists, and each chain's sequencer is one known operator whose inbox already takes calldata with no contract change: LOW, as on the other blob-opening cards.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5394 (Group 3), as a candidate, LOW (as onestepproverhostio-0003a96b: no disputable blob, a sequencer setting).
