---
id: contract-8864c36b-rotate-signer-before-migrating
format: 2
title: "Bridged tokens lock if too many of the header signers take real code"
status: candidate
severity: HIGH
justification: "If a third of the signing power takes real code, bridged tokens lock unless the live owner adds another verifier."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  code: bytecode
  code_url: https://etherscan.io/address/0x8864c36bf0b39788c23a692b148f3a29f719903a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Add a route with another verifier to the message endpoint, or rotate signers out, before their accounts take real code."
evidence_level: bytecode
checks:
- id: bridge-no-claims
  call: "0xc89fb2281de5845c3806022f7579ce0a3b364096"
  fn: "reservedTotal(address)(uint256)"
  args:
  - "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  is: 0
  says: "no claim on the held SHIB exists: redeem pays only the holder of a claim token, and nothing is set aside for one"
  for:
  - what
  - justification
  - notes
- id: bridge-no-refund
  selector: "0xca2cd98cb26edf293c3e08325c470ff130e2f141"
  fn: "refund(uint256)"
  absent: true
  says: "the bridge's code has no function of that name"
  for:
  - notes
- id: bridge-no-withdraw
  selector: "0xca2cd98cb26edf293c3e08325c470ff130e2f141"
  fn: "withdraw(address,uint256)"
  absent: true
  says: "nor of this one"
  for:
  - notes
- id: second-bridge-router
  storage: "0x9554f54e64f7ad1301aba2733ba74749a738a574"
  slot: 0
  is: "0x6834000de9bc4a058cd12832127784d7dc2bf30c"
  says: "the older bridge takes messages from the same router"
  for:
  - what
  - notes
- id: second-bridge-shib
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x9554f54e64f7ad1301aba2733ba74749a738a574"
  is: "100000000000000000000000"
  says: "the older bridge still holds 100,000 SHIB"
  for:
  - notes
- id: bridge-open
  tx: "0xe97e51f6d448993a491273d9227122481be1e97f11fdd561cf9a4bea30515a45"
  to: "0xc89fb2281de5845c3806022f7579ce0a3b364096"
  ok: true
  says: "an account that isn't the bridge's owner sent in the SHIB it holds, so anyone can lock tokens there"
  for:
  - what
  - notes
- id: verifier-reads
  call: "0x88cdf4baaea346fc6d05e7b3cfbefc95d826b1b0"
  fn: "lightClient()(address)"
  is: "0x8864c36bf0b39788c23a692b148f3a29f719903a"
  says: "the bridge's verifier for that chain reads this contract"
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: route-verifier
  call: "0xcd0729ab77adb282e1e962a61986aa496166eb3c"
  data: "0x44af87f600000000000000000000000000000000000000000000000000007030addddcf20000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000088cdf4baaea346fc6d05e7b3cfbefc95d826b1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aff80b3000000000000000000000000000000000000000000000000000000006aff830b"
  says: "the message endpoint has that verifier on its live route for the chain; the route before it was retired"
  for:
  - what
  - evidence-3
  - notes
- id: bridge-router
  storage: "0xc89fb2281de5845c3806022f7579ce0a3b364096"
  slot: 0
  is: "0x6834000de9bc4a058cd12832127784d7dc2bf30c"
  says: "the bridge takes messages from this router, which takes them from the endpoint"
  for:
  - what
  - evidence-3
  - notes
- id: bridge-shib
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0xc89fb2281de5845c3806022f7579ce0a3b364096"
  is: "1816669357759809191726406"
  says: "the bridge holds 1,816,669 SHIB"
  for:
  - evidence-3
  - notes
- id: bridge-uni
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0xc89fb2281de5845c3806022f7579ce0a3b364096"
  is: "1389828593579945383"
  says: "and 1.39 UNI, among other tokens"
  for:
  - evidence-3
  - notes
- id: endpoint-owner
  call: "0xcd0729ab77adb282e1e962a61986aa496166eb3c"
  fn: "owner()(address)"
  is: "0x2ecd442b8e6e70b3628b55f342fd0b4162f0b1ed"
  says: "the endpoint has an owner"
  for:
  - what
  - justification
  - action
  - notes
- id: owner-adds
  call: "0xcd0729ab77adb282e1e962a61986aa496166eb3c"
  data: "0x2588f62b00000000000000000000000000000000000000000000000000007030addddcf200000000000000000000000088cdf4baaea346fc6d05e7b3cfbefc95d826b1b00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000780000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2ecd442b8e6e70b3628b55f342fd0b4162f0b1ed"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: "that owner can add a route with a verifier of its choice in one call"
  for:
  - what
  - justification
  - action
  - notes
- id: other-refused
  call: "0xcd0729ab77adb282e1e962a61986aa496166eb3c"
  data: "0x2588f62b00000000000000000000000000000000000000000000000000007030addddcf200000000000000000000000088cdf4baaea346fc6d05e7b3cfbefc95d826b1b00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000780000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x30cd7471"
  says: "another account is refused"
  for:
  - justification
  - action
  - notes
- id: owner-live
  nonce: "0x2ecd442b8e6e70b3628b55f342fd0b4162f0b1ed"
  min: 69
  says: "the owner has sent 69 transactions"
  for:
  - justification
  - notes
- id: ecrecover
  bytecode: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  has: 6001600160a01b038116610bf057604051638baa579f60e01b815260040160405180910390fd
  says: a seal that recovers the zero address reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: unknown-signer
  bytecode: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  has: 6001600160a01b031614155b15610cd357604051635e4b9f7560e01b815260040160405180910390fd
  says: a recovered signer not in the supplied validator list reverts with UnknownSigner
  for:
  - evidence-1
  - what
- id: quorum
  bytecode: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  has: 610d0f84600261253f565b610d1a84600361253f565b11
  says: the summed power of the recovered signers is tested against the total with factors 3 and 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-match
  bytecode: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  has: 6002546103a98360a00151846101000151856101200151610966
  says: the header's validator list and powers must hash to the commitment in storage slot 2
  for:
  - action
  - justification
  - what
- id: rotate
  bytecode: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  has: 60025481146104f0576002819055
  says: when an accepted tip header carries a different set, its commitment overwrites storage slot 2
  for:
  - action
  - justification
  - what
- id: commitment
  storage: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  slot: '0x2'
  is: '0x80629e315baf6f9d7d3a8ffaa17f7580a7e95a4e7ba2b5d552c90eddb8cc1a85'
  says: the stored signer-set commitment at the block
  for:
  - evidence-3
  - what
- id: set-changes
  storage: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  slot: '0x3'
  is: '0x000000000000000000000000000000000000000000000000000000000000001b'
  says: storage slot 3 holds 27, the number of recorded set changes
  for:
  - action
  - evidence-3
  - what
- id: set-change-last
  call: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  data: '0xb433c091000000000000000000000000000000000000000000000000000000000000001a'
  is: '0x000000000000000000000000000000000000000000000000000000000010c6eb'
  says: the last recorded set change is header 1,099,499, one before the current epoch start
  for:
  - evidence-3
  - what
- id: tip
  call: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  fn: tip()(uint256)
  is: 1100178
  says: the stored tip is header 1,100,178 at the block
  for:
  - evidence-2
  - what
- id: epoch-start
  call: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  fn: epochStart()(uint256)
  is: 1099500
  says: the current set applies from header 1,099,500
  for:
  - what
- id: stored-header
  call: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  fn: hasReceiptsRoot(uint256)(bool)
  args:
  - 1100178
  is: true
  says: header 1,100,178 is recorded as stored at the block
  for:
  - what
- id: receipts-root
  call: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  fn: getReceiptsRoot(uint256)(bytes32)
  args:
  - 1100178
  is: '0x622a0c457b506b9c13abaedece231705da952b9fa74897fd20ac8ad71745746a'
  says: the receipts root stored for header 1,100,178
  for:
  - evidence-2
  - what
- id: state-root
  call: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  fn: getStateRoot(uint256)(bytes32)
  args:
  - 1100178
  is: '0xd918abee45db0b881a6ad7166a766e618aeace91f24c3e97c22b8a3fc8492b21'
  says: the state root stored for header 1,100,178
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x982e268b55028d07625c2751c200c3b7a49c7914ed3a52b7a8a762fd1306fcef'
  to: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  ok: true
  says: a header submission with 12 seals succeeded in block 26,608,675
  for:
  - evidence-2
  - what
- id: submit-call
  call: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  data: '0x2a940fa00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000005d1f905ce03a0eed09a99b91d09317aa1b844ae4c6554e396a88a15609d61ff92b395f3d56c6aa0d918abee45db0b881a6ad7166a766e618aeace91f24c3e97c22b8a3fc8492b21a03a738e5fdf1e600f0e38e44a8f78b17c8b5c961606abd4d67c4f7d62e608fe77a0622a0c457b506b9c13abaedece231705da952b9fa74897fd20ac8ad71745746ab901000000000000000000000000000000001080000000040000000000000008000000000000000000000000000001000c0044000000804000000000000201002000000200000000000800800000080000000000000800000000200000000000000000100000000202000000000100000008000020000000080000000000102020000020000000004000000040003000008000000000022200400040001100000000000200000000000000000002000000000000000000000080000000000000000000400100020000200000200000000040000080000000000000000000000002200000100000000800000000001000000000000000020000000000000000008080018310c992846b1c3bd8a00001000000000000000000000000000000000000000000000000000000000000f9017a9407f41ddb0912c5df937a79a116882899d5a8feca9416a6b264d8a54d2b0b4f5f24dfeeb3cc1ba498f394206ec6243378411d22332f62a30ae7138c47b049942e8462e383a1d516cfbf13d7cf4826ce77b4b91e9439c6b43c76b74465addee038002892758b3f20c2943e7b7d721cf9a4ec9f7c87a6c02572bb7ef1bbf4944d8cb07af178cb10db093abea710b73179a5dd16944dd4bb6125cefd36d5adfbb303d8f00787b7ea0c9487bffde22f412576c57eb8cb8e03d9acf0769f529490da2eb60aa2a24fb2f0a4852874559553f33d829494f5f0f4d60635324bb2a4dde14c0101bfc92cb1949c3f3085d2338554164213a839130efc85276885949d8a48476bdf8218eceedd5d4449ce4a16de696994afa9a3b71cfe428fa03d5931ef0b51e00d20216394b743f2d222760d49e0223b76e26c68fb1af719b794c3f1105bf1b4b1b4fdc1d6ffdbaa950601862dce94d58713e8c6d762715713ccfd9191bd7b6fc8442b94d59214182be7bf96fb8155b178683b9b18e97eaec0c0820e2cf90250df9407f41ddb0912c5df937a79a116882899d5a8feca89ed1cc2f528a336e298e09416a6b264d8a54d2b0b4f5f24dfeeb3cc1ba498f38a2be6f521313c4726a1b3e094206ec6243378411d22332f62a30ae7138c47b0498a09e2a471ee78e33cf07ee0942e8462e383a1d516cfbf13d7cf4826ce77b4b91e8a14a58a30658ff1540000e09439c6b43c76b74465addee038002892758b3f20c28a34bcbdec74661c8cb32ae0943e7b7d721cf9a4ec9f7c87a6c02572bb7ef1bbf48a142c1c9f0aeec6e768b9e0944d8cb07af178cb10db093abea710b73179a5dd168a141e03b8332144c40000e0944dd4bb6125cefd36d5adfbb303d8f00787b7ea0c8a141e03b8332144c40000e09487bffde22f412576c57eb8cb8e03d9acf0769f528a098774738bc822200000e09490da2eb60aa2a24fb2f0a4852874559553f33d828a15490c56c3480d0a1775e09494f5f0f4d60635324bb2a4dde14c0101bfc92cb18a0773873dc224dcf14960df949c3f3085d2338554164213a839130efc8527688589030120b89d434fc000e0949d8a48476bdf8218eceedd5d4449ce4a16de69698a197eac38a51d4e8cfccde094afa9a3b71cfe428fa03d5931ef0b51e00d2021638a20d3dbea0de02bb15dede094b743f2d222760d49e0223b76e26c68fb1af719b78a0a2a15d09519be000000e094c3f1105bf1b4b1b4fdc1d6ffdbaa950601862dce8a09c622eac88343fe2684e094d58713e8c6d762715713ccfd9191bd7b6fc8442b8a021e19e0c9bab2400000e094d59214182be7bf96fb8155b178683b9b18e97eae8a1a8f0640a0ca33d31d54c0f843b841c2317057a5d8b94d7212cd2c8d967dfc4ca49ad037914c218de218eca218dc9451cca3c1cf497e3935986695e9a1e769207a1e72f210389d5ac206e9392fc6cd01c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004800000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000058000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000680000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000000419dab8de38d8e20d75630fb0f340e0d081d11179c42ceec7215c2585d58deaca1156e6a86a2cc68247b4771a4c1f0901f5556837e7cbf43204ce547b6acc44dff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a9bb6ae48acaf02824f8176d772a1435f147f5ddb56dc382a7a2bb1326baa01a68bd667ea7c35dd71317ac3161e4869d3e454e1fc2d83598d5f1a91372206b9901000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b8488933557bdfe89529a733eaa1a9f16b384f27c4b54a3142225cd81e9acf633529690ec4db73ef2f686f31a7aaa574a02f072762827500a042797f1a279d1e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004193d3eda4326d35c0f1edeadc456f9c581b423d70c76b15888b38b4fdae19b4853de5a723389e7333e230bcbc49d13974d390ce44bd36fb68affea146b5c19eff010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418cdb8a70fc0d0dd87baddfbb44fc8a71670f951e0309802fa19da3a7a3e696177b9fe4e880347969fb115a5817e8f56e3c4e1f822659e8e4155d88da507c02b500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cb182285d611b06c9ed89c7b7e3a10124e0b93298dc23c37dc4bb141657e0cc40e2d28f0500fbb724e174662a08b230adae0cd92d401a4ff67a79e3dbccd4af800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c9d8a2409c4dc6ab3a0f5393eb867c03e0099fe25d64c6166ffce663c60a538c115f9ed4d78f85df9ffba2ccb6792609dc26adc435b6eb3d1815f3c42a1f056f010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416e391c7c6eb553c12d388ff85431a77c8f0f75d180ee1554d9f8854af2e1cae365ffdf114b255d98398147c9fcdefa7923595496d68911e20f5c69b5cf31617200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041289371aeb649047eb53869c78579b6ff7844ea302cd2847e141c467a6c68ade75da1a175d4554829adbdb6786ac1d110b29fc6b6ec5194e04f002baae245266d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411e708deadef9c4553b84ef58f36a0641043b3f2fc6f5492c73e464769c62140f76aae33894af3e259acb901cf7e5715d4350953bff3a9cf3672959fea4bce9e901000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ee72b68ff262fdf63b1906da1ca947f81211ed861bb254c6b57005870cd04c4c4d216f40e97eee18754efe5ec10bbc546cfe327ef33b0c89f4bec57dfbe3b1180100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165d5ebd80666f406f98a1ee4d73e9659a629ebf360338090ec3317c0e28e09cd1566cb9cc7ef715e3fca4191cf746841d21486eece7c25cb667feec6ce2e22820100000000000000000000000000000000000000000000000000000000000000'
  from: '0x4895710f64a3ba477ad4224b889e90d9f92ffc0e'
  override:
    '0x8864c36bf0b39788c23a692b148f3a29f719903a':
      stateDiff:
        '0xd8bae8c315c7da66afb396ff03b6e9585e4fb61b5ae30ccb22e296d102c829ab': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with the stored record of header 1,100,178 cleared, the real header and seals pass every check
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-3
- id: no-owner
  selector: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: submit-sel
  selector: '0x8864c36bf0b39788c23a692b148f3a29f719903a'
  fn: submitHeader(bytes,bytes[])
  says: selector 0x2a940fa0 is the header submission entry point
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-8864c36b-3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Filed at block 26,671,451 per the #3803 ruling (the pinned block 26,438,999 has no code; code first
    appears at 26,452,304; the census saw 1,062 recoveries through 26,608,675). Unverified 9,704-byte header store
    (not a proxy, no upgrade): selector 0x2a940fa0 decodes an RLP header and its seals, requires the number not
    already stored and >= epochStart, the validator list and powers to hash to the commitment in slot 2, recovers
    each seal with ecrecover (all gas), reverts InvalidSignature on a zero recovery, requires strictly ascending
    known signers, and checks the summed power x*3 > y*2; an accepted tip header with a different set overwrites
    slot 2 (27 recorded changes, last header 1,099,499; tip 1,100,178). A signer whose account takes real code makes
    its seal revert and the relayer submitting the seals cannot make it vouch (unfixed: third-party); the current
    signers replace the set by signed header. No ERC-1271 selector, no owner, no upgrade path. A real submission
    succeeded at block 26,608,675. Moved from signer-upgrade-only to rotate-signer-before-migrating, PQ-17 INFORMATIONAL,
    impact liveness, candidate (bytecode evidence). First refuter agreed with the removal at the pinned block; second
    refuter disagreed per #3803; row reopened for a redo at 26,671,451, fresh author wrote the card and a fresh
    refuter agreed with no objection. Card checked and accepted.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,671,451: the code recovers seals with ecrecover, requires a weighted quorum against slot 2, and rewrites the set only from an accepted signed header (27 changes)."
  claims: "c71c0595b777872e597bf0f7a6425ef54dc4269da96e2b94d28f976d54b5fb0e"
---

## What happens

This contract stores another chain's headers once signers with over two thirds of the power seal them. A bridge releases tokens on them. If signers with a third of the power take real code, no header passes and tokens bridged there lock, unless the bridge's owner adds another verifier.

## Evidence

- The [deployed code](https://etherscan.io/address/0x8864c36bf0b39788c23a692b148f3a29f719903a#code) recovers each seal with ECDSA, rejects a zero recovery and unknown signers, and requires a weighted quorum.
- A [header submission](https://etherscan.io/tx/0x982e268b55028d07625c2751c200c3b7a49c7914ed3a52b7a8a762fd1306fcef) succeeded in block 26,608,675; with the stored record of header 1,100,178 cleared, its header and seals pass again.
- The [bridge](https://etherscan.io/address/0xc89fb2281de5845c3806022f7579ce0a3b364096) holds tokens sent in for that chain and takes messages only from an endpoint whose [verifier](https://etherscan.io/address/0x88cdf4baaea346fc6d05e7b3cfbefc95d826b1b0#code) for that chain reads this contract.

## Reviewer notes

### Mechanism

Unverified; read from the disassembly. Selector 0x2a940fa0 (submitHeader(bytes,bytes[])) decodes an RLP header and its seals. It requires the number not stored in mapping slot 4 (AlreadyAnchored), number >= epochStart (slot 1), the type field to be 3 from block 1,010,000 (2 before), and keccak256(abi.encode(validators, addresses, powers)) equal to the slot 2 commitment (SetMismatch, 0x38e-0x3c6). It hashes the header for the seal digest (0x3c7-0x415). Each 65-byte seal is recovered via precompile 0x01 with all remaining gas (0x189c); a zero result reverts InvalidSignature, signers must be strictly ascending (DuplicateSigner), in the validator list (UnknownSigner), and their summed power must pass x*3 > y*2 (0xd03-0xd1c). The accepted header stores its parent hash, receipts root and state root in mapping slots 4, 5 and 6. A new set hash in the header replaces slot 2 (0x46c). Slot 2 is written at no other instruction. At the block: slot 0 = 1,100,178, slot 1 = 1,099,500, slot 2 = 0x80629e31..., slot 3 length 27, last entry 1,099,499. No CALLER or ORIGIN opcode appears; no ERC-1271 or owner selector. The relayer sends the transaction; the signer's account cannot vouch.

Who reads it. From a search of all code, storage and calls to block 26,700,000: verifier 0x88cdf4ba, which endpoint 0xcd0729ab uses for chain 123354377739506. Behind the endpoint and its router 0x6834000d, bridges 0xc89fb228 and 0x9554f54e lock what anyone sends in and release it on a message from that chain. Read from the disassembly of the bridge (0xca2cd98c) and the helper it delegates to (0xf61d3af8): the sender has no way to withdraw or cancel; redeem needs a claim token, and none stands for these tokens. All of 0xc89fb228's tokens came from one account, 0x101a31a2, which the older bridge had paid with tokens its owner put in, so they may be the team's own; whose they are doesn't set the rating. The endpoint's owner 0x2ecd442b (no code) can add a verifier. Rated HIGH by its reader (the census on #6070): the tokens lock unless that owner acts.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: an owner or admin that can replace the set: owner() and upgradeTo(address) are absent, the tool reads no proxy and upgradeable no, and slot 2 is written only at 0x46c inside the signed-header path.
- Ruled out: a fixed signer set (the row's old issue signer-upgrade-only): slot 2 is replaced by an accepted signed header and slot 3 records 27 changes, the last at header 1,099,499.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6070: re-rated from INFORMATIONAL to HIGH by the bridge that reads it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6108: added that the bridge gives senders no way back, the second bridge, and who sent the tokens in (asked by the census).
