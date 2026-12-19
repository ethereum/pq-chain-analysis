---
id: contract-6be2850c-fixed-gas-recovery
format: 2
title: Wallet's fixed 3,072-gas signature check locks its TEL under EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas and no upgrade path exists, so its TEL cannot leave after EIP-8151.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  code: bytecode
  code_url: https://etherscan.io/address/0x6be2850cca23d584c2fb3597d170ccda74b1b5de#code
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Have the wallet's keys sign a transfer of its 18,494,188 TEL to a new wallet before EIP-8151 activates;
  this code cannot be upgraded.
evidence_level: executed
checks:
- id: gas
  bytecode: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - action
  - justification
  - what
- id: selfonly
  bytecode: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - justification
- id: own-code
  code: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code
  for:
  - action
  - justification
- id: no-1967
  storage: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: k1
  storage: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  slot: '0x00000000000000000000000036285539e0d175c3326b93d7306577be898f4696'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x36285539… is a stored key (level 1), valid for the first signature
  for:
  - action
  - what
- id: k2
  storage: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  slot: '0x0000000000000000000000005939cb60236c70c98584ba63bbe1812060f745dc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x5939cb60… is the stored key of level 3 that the second signature needs
  for:
  - action
  - what
- id: k1-code
  code: '0x36285539e0d175c3326b93d7306577be898f4696'
  is: empty
  says: key 1 has no code
  for:
  - action
- id: k2-code
  code: '0x5939cb60236c70c98584ba63bbe1812060f745dc'
  is: empty
  says: key 2 has no code
  for:
  - action
- id: counter
  storage: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  slot: '0x0'
  is: '0xae5e2219e0a701720020000400030000c00030001000030000c0004000100003'
  says: slot 0 holds the wallet id and small replay counters, so new signed calls can pass
  for:
  - what
- id: own-tx
  tx: '0xc9b1b9f79606305dbc3e1277e0e334c93fee126607eeca4d103eb4b0621e9154'
  to: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  ok: true
  says: a signed token transfer by this wallet succeeded
  for:
  - notes
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '1849418800'
  says: the wallet holds 18,494,188 TEL (2 decimals)
  for:
  - action
  - justification
  - what
  - whose
- id: tel-dec
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: decimals()(uint8)
  is: '2'
  says: TEL has 2 decimals
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: copy-code
  code: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  is: contract
  bytes: 1041
  says: the replayed wallet runs 1,041 bytes of code too
  for:
  - evidence-2
- id: copy-gas
  bytecode: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  has: 60206000608060006001610c00fa15156100d057fe
  says: the copy has the same 3,072-gas precompile call
  for:
  - evidence-2
- id: copy-tx
  tx: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  to: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  ok: true
  says: the replayed transaction calls the copy directly and succeeded
  for:
  - evidence-2
- id: replays
  ref: https://github.com/ethereum/pq-chain-analysis/blob/64447d1e475d990e158f5f1a64b108de30e360d5/studies/eip-8151-impact/results/replays.tsv#L399-L404
  says: 'the study''s replay record: the copy''s transfer passes today and fails under EIP-8151, also with 300,000
    more gas'
  for:
  - evidence-2
  - what
- id: no-owner
  selector: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-pause
  selector: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - action
  - justification
- id: tok-525fc44c
  call: '0x525fc44cbe181c1108c209091b5eec5a5028190d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '40000'
  says: the wallet holds 40000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-d3597a23
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '1000000000000000000'
  says: the wallet holds 1000000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-22285458
  call: '0x22285458758ac560b63ba223eb8450f821e0198c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-099b609c
  call: '0x099b609c8ac148c13fe25612160ac523041d445a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-a0ccdbce
  call: '0xa0ccdbceb5da30f9d62f7a727f2b35c69df08760'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-a09966dc
  call: '0xa09966dce0c795e2e1c4c7a03384e67d74c04039'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-f0c2d10d
  call: '0xf0c2d10d7e19ae6d7ac9855c00bcd33d43542723'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-fc1022f3
  call: '0xfc1022f3b39e7f7098c0eb4d8a149a509ab52d7e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-cc37f96e
  call: '0xcc37f96ea66e2d56b23bfdde73dddc494616a17a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-bb5c3b19
  call: '0xbb5c3b198f6def369bfb6ac7a34bb08ea49a0770'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-f9bf734d
  call: '0xf9bf734d17c01163ff566b6cb72661f140aa1c69'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-13a827ef
  call: '0x13a827ef074e4b389497608b60a02e9337302dcf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-76e28bdd
  call: '0x76e28bdd2c9db78095b7605dcf1a6dcee7ecd454'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-c136eb8a
  call: '0xc136eb8abc892723ae87f355d12cb721c4324d54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-87b6b582
  call: '0x87b6b58233af9ffb03d5120d7eb64bacbc814857'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-4770f318
  call: '0x4770f3186225b1a6879983bd88c669ca55463886'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-c760c882
  call: '0xc760c88251e844b237357af46658c07667978914'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-af6d7aad
  call: '0xaf6d7aad2fe31d4ee0bc8b7e805fdda69c6f5c7c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-4b443611
  call: '0x4b443611c2747ddc7a7fcf732c84eacaa64fcce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-f111118d
  call: '0xf111118d62b23be6efd6505ff308db768f7086dc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-c5642d9e
  call: '0xc5642d9e5dce91133766dd0ba555f0ec08561321'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-8991da19
  call: '0x8991da19edcc2c6dd590c6ca528bf399779b9700'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-8def6021
  call: '0x8def6021af1b6ac508986d3f4b986d2cfd6d5b01'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-9802294b
  call: '0x9802294bd5d23f1b0b68c59ae4897d889cdb57e7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-ddf8099e
  call: '0xddf8099ec3c2204611c2c7248e1ffafdd55a4bfd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-097e5ce3
  call: '0x097e5ce31a0a75f69aa7f90fe2b3460976a332cd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-c5922eda
  call: '0xc5922eda3c0e184ae9b330024383b42f4bd85ae6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-7f56f7db
  call: '0x7f56f7dba3b4d9c7e394df413a6f824e637da732'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-d2f89f59
  call: '0xd2f89f59fbc7125b406e3f60a992dfa9fdb76524'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-dd62542e
  call: '0xdd62542e9be4390147f8c1f5b417f50ec4f834b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-f8a56591
  call: '0xf8a56591d9dbdff6cfc48e504e14259c0bc6f648'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-e2123cfa
  call: '0xe2123cfa825b9a0c3668a0c01144649e84dd415e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-4c6c5c7c
  call: '0x4c6c5c7c00e2e26f91ada6e032f729899f796cca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-9b95cbe2
  call: '0x9b95cbe2a39c044dda96dd0019c9a0a7d7a7abb8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-d6d03dd8
  call: '0xd6d03dd82cf25f8d966c6371ae37fff9130ba489'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-52bb5c29
  call: '0x52bb5c2950d235a792c43c5fdaea3f6578f72c5f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-6396b6ee
  call: '0x6396b6eede0af69d8371a7520aee72bd979c3e6d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-7e5d09bd
  call: '0x7e5d09bd034604f11344ad27f2333e239787d2ae'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-019035e5
  call: '0x019035e5b76e6c6d9484210664f3f9658148e7bd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-a4d0602c
  call: '0xa4d0602c0e049752efe1a29fb120e93869c34e7d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-21283fec
  call: '0x21283fece254bfb7c48c22bdc1a1db7ad0e162e7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-68725d45
  call: '0x68725d45a960c100e082dd14ec82c9d83c2240a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-113f5c18
  call: '0x113f5c181237ecea75574bf4d6f06f8dd3d81ce1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: tok-4a4a792e
  call: '0x4a4a792eaca707308324b32f987fe1d6ad00e5b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds none of an unsolicited token it received
  for:
  - notes
- id: nft-3cda14f6-1
  call: '0x3cda14f624f763220479ab0490115a8bd6e42b05'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  - '1'
  is: '1'
  says: the wallet holds 1 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime at the block has STATICCALL(0x0c00, 0x01)->INVALID on both value paths (0x9d55b53f, 0xf063042d); keys set, no proxy; path stated live; copy replay fails with +300k gas"
  claims: "340d1165a9c751d173a6eb68f9086b822268e0aab2015c26889b2c83f5f76574"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 1,041-byte runtime gives the precompile STATICCALL gas 0x0c00 and reverts on failure; both payout paths recover twice, the stored keys have no code, and no owner, pause or upgrade exists."
  claims: "5f10b3790b0987f66106c87509128530bb63ca20dc8f236dc94bfbcdd91859a4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas check shows a fixed 3,072-gas STATICCALL to 0x01 ending in INVALID; dispatch has no other exit; keys 1 and 3 set without code, slot 0 counter open: path live"
  claims: "c7de2104ad991dbe712f9751749dbaf80d6fe3a6a33b7235b4382449bf48743c"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,072-gas recovery that reverts on failure, with no owner or upgrade path; both stored keys live and TEL reads 18,494,188 at 2 decimals."
  claims: "ebbc52b2da609b5de042027b0b2a6fb51f28efe8c2042b27ffd5498c3be2e6ab"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the wallet holds 18,494,188 TEL (2 decimals), and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "5f04e575760bc730f13e374f7c3f0d1a4a5856f37a8522e7a963781f5a7580e8"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet sends ETH or tokens only on signatures from its stored keys, and checks each one with a call that gives the recovery precompile exactly 3,072 gas. Under EIP-8151 a recovery costs at least 3,200 gas, so every check fails and its 18,494,188 TEL can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0x6be2850cca23d584c2fb3597d170ccda74b1b5de#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by another wallet with this code succeeds today and fails when replayed under EIP-8151, even with 300,000 more gas.

## Reviewer notes

### Mechanism

Runtime of 1,041 bytes, unverified, the same as the parent card's wallet. The subroutine at 0xa2 writes (hash, v+27, r, s) to memory and runs STATICCALL(gas 0x0c00, address 0x01); if the call fails, it hits INVALID and the whole call reverts. 0x9d55b53f (send ETH or call anything, CALL with all gas) and 0xf063042d (send tokens) both recover twice over a hash of 0x1900, the wallet's address and the call data: the first recovered address must have a non-zero value in the storage slot named by the address, the second must hold 3 (so the level-3 key may sign both). Then a guard on slot 0: the top 76 bits of the first argument must equal the wallet's id there, the index must be at most 9, its 18-bit counter must rise, and the timestamp must not pass an expiry the signers set. All of these are met by the signers' own inputs. At block 26,438,999 key 0x36285539… holds 1 and key 0x5939cb60… holds 3; both have no code, so the signed path is live today. The three key-changing functions (0x7065cb48, 0x173825d9, 0x7fb372b0) require msg.sender to be the wallet, so they run only through the signed CALL. The fallback is STOP. Under EIP-8151 a recovery costs 3,200 (warm) or 6,100 (cold), above 3,072, for every signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: another exit for the tokens: the dispatcher lists seven functions; the two that move value both recover through the 3,072-gas call, the three key-changing ones need the wallet itself as caller, and the last two are views.
- Ruled out: an update path: the EIP-1967 slot is empty, the dispatcher has no owner, pause or upgrade entry point, and the runtime has no DELEGATECALL or SELFDESTRUCT.
- Ruled out: a closed or dormant path: both keys are set at the block and are accounts without code; the counter word in slot 0 is far from full. The last signed call on record here is a token transfer at block 11,662,300 (tx 0xc9b1b9f7…9154, succeeded), recovering exactly these two keys.
- Ruled out: a migration notice: the failure needs nobody to migrate; the copy's replay fails under EIP-8151 with no signer code and also with 300,000 more gas, so the sender's gas limit is not the cause.
- Ruled out: the earlier board figure of $27,094: the wallet holds 0 ETH and no priced token; its 18,494,188 TEL has no price feed in the registry's list, so the card states no dollar amount.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by another model family (DeepSeek); the fixed gas and absent update path hold.
- 2026-12-11: rule #1764: balanceOf checks added for every token it received; no claim changed.
- 2026-12-12: value.whose set to users and backed by the call of the wallet's TEL balance held for its stored keys (task #2225).
