---
id: contract-a926e1ab-withdraw-needs-no-code
format: 2
title: Players whose accounts take real code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then the withdrawal refuses it.
category: migration-notice
pattern: PQ-26
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  code: decompiled
  code_url: code/0x225a0117ea41045e68e52430257ec142c8c493f8fe08c102a106a6af7038f42d.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 2139
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell players to withdraw before their accounts take real code; after that only the operator key's sweep
  can move their funds.
evidence_level: bytecode
checks:
- id: gate-string
  bytecode: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  has: 4e6f20636f6e74726163742063616c6c7320616c6c6f776564
  says: the code carries the revert reason "No contract calls allowed"
  for:
  - justification
  - what
- id: caller-with-code
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x973cbcd800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: No contract calls allowed
  says: the withdrawal called from an address with code reverts at the code check
  for:
  - evidence-1
  - justification
  - what
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the caller of the code-check calls has code
  for:
  - evidence-1
  - what
- id: caller-without-code
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x973cbcd800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'It is not valid rapid Cline! '
  says: the same call from an address without code passes the code check and reaches the signature check
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: caller-with-code-2
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x4199c94e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: No contract calls allowed
  says: the second withdrawal called from an address with code reverts at the code check
  for:
  - what
- id: caller-without-code-2
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x4199c94e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'It is not valid rapid Cline! '
  says: the second withdrawal from an address without code passes the code check
  for:
  - what
- id: no-proxy
  storage: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the game is no EIP-1967 proxy
  for:
  - action
- id: sweeper
  bytecode: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  has: 73e1e7913e08cd1b7dea896fff676f83dbb773b8fd
  says: the code holds the fixed address of the sweep function
  for:
  - what
- id: sweeper-key
  code: '0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd'
  is: empty
  says: the fixed address is a key account with no code at the block
  for:
  - action
  - what
- id: sweep-by-key
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x51ceceb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd'
  is: 0x
  says: the sweep of the contract's USDC and ETH succeeds when the fixed operator key calls it
  for:
  - action
  - what
- id: sweep-by-other
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x51ceceb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x00000000000000000000000000000000000000aa'
  reverts: true
  says: the same sweep reverts for a caller other than the operator key
  for:
  - action
  - what
- id: sweeper-live
  nonce: '0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd'
  min: 37
  says: the operator key has sent transactions
  for:
  - action
  - what
- id: unpaused
  storage: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  slot: '0x6'
  is: '0x00000000000000000000000081bf184ff676bdd0af3c03f0a4f1e3e0356d90ec'
  says: the pause byte above the address in slot 6 is clear
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: eth-ledger
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x00000000047097ed071bb79cf2b269e0014869ca3d19d43dc8e6f37c9dbb0614dd6929a210fc3c6bf311c5e2359ab219474a0e89c3a72790f29eadf990b669f0202d37e3a7488f7953c58c89aedd4bea7318d53d200c5f6a91c5f897b4212dd8b457cacbd332ed455f260b02af59943cd13f8c8ec67ea96cb2742d8c2420fab0a5e13c1e478f28090aa5bc7d4b8f04fb8042bd0bcd14aaf50052c5b5e472f4738088d15c511ad35763ed7257978c9270254f912266a853243cfdb2de3b1a968b7cb1ce44b5e49fa2fcb8ab8140dacfe14628614e1fa2d46838d0617f38995e6fa13abae4e203a84c9ed970bc7e001b61224ff0e1ef98f248f70cca76c685febee91c297d57edf64030270cbf8623955fd875fa72ab04b949f26bfad4ee51ebbc1e55a0267f158adecf8cb148eadf831e841486ba81703558b64291a8dade4e0021b5448578f1578e375a74c84c7cf41cc89469debbb654369937e16c40514a5bc2b571184d3ef2d9e3b77eeea438fd63283716565b605530bf871281243fcd32443a6a3ea69c0d87346ad6fd51486b631013bb0ebd55c27f840412c906b847b4b05f2ceb9b50d25c3a6a10fd9b32c8b1a78be063bf8531b657c4c49b43097c5b841ba821e545591da632fb9d4dfb46a254bba5b3200076ac0cced032b1a8ed72ef5830739f2b21cd8fa861cd7531d092b332cc806f47323c45c160a48483225f420857270df08900e7084fac275c33f4184b655fbb390448483446405af42aa78b919a919615789452c41293572ccce5a25785ddbbb0d594eeee7f5f01c7733f570d9481f942759d9f4a6308be3175c57a50fd853d279ed1acba12e3f6b67f8e9c9ea7a8a149fce0a4427e33f8ab0cbb758fbb8d889f39f290168b2f3dfd594179d46c4bcc8620fe188c7cddf8224d4e1e7388db53d25ddd5f677f26049fdf673974c6542e8330b5c986ab7fa02829ae14f2b51a1ee467649463d535724f617bab1e83f6a16eec303b7e8291f70952ee6676d140b00b2ee54ae9a45284da7d67e34ddec97e1d51b6bd3e3dcab0241f67ba94d5409c81f7b0fd7fd705a4afb456d94c6a373340881e4d1155dabb0f084ca5461ec9a511fd08765c345a9d57f9c32e742cf717026c79a1a171f97ed550f58ec24d9f48b6191a04c72db6bb374a79c76ad08e19ab0b5295115b50e21eb20d4d1859d90f4dd62a9ec42eb0c3d80bf78c1f2c2c052d33df83aee898784459f2be93bbb13a09def57a46e7a48a24c62a739ce55656aa28d53e0e000893c3d235edbd228ecf9057111a59322b4ca783ec09433fd701645a1b36bfe8c2f8f40005ea91a23c503684d725fd036504cf49602bdd579b18ee2a1124b52d461cb4993079d9eb6ff6857c06f84f3b1e1b84bd49edd380579821b4ad61b91efb2f9e1b7c98892390634eb835c1d4818be9b66d2480a72d1cb8f08d58b062c996ea7be8a4271e8ecac93d8887f4cc67bf76d0dfa3d392ca879b18567924f48d6f02cd263ad35f2f8f6542991abac3d2b757a67ab4e6e732619d7ea471e70a0d8bdc0b0f76e6c52aeb0ffd551f3445ae366e6aa9b6c5ed890db1cc85a7f261d1f1bd8b1dc42c45757bdf39cb8623445b7c271736c89285b573c7ca209f23d4ff4e9ee1fc2c1e030ec9200581d392b678fc3fd6429d29d6396553ef2440a008783283bf4552778b5f7fd9828c7e688f35bdc4a0fe8fe06c6cd85bba9cf9372c4d97c594d079925bae6a2fd390c820f8299199f27ff7fc5e6d9b2f28ed12111396b8c75269e8e6a2ae305d0910ef14abd99a1a2867d91acd1bffe5d2c0b1365def6a52f3dc1c4b5dc9dc7c6cd925115ad77e4e3b33059901f3f23ffa4badcb478b7b77eed9164fed1ff167bfc70871f756f487850abaf2bf57268857bec022b79d994fa2547cf967b4aea9116a235db512757b7272c74f79a36bb9770685ee1d327a4b8a23bc4997123558fbd2bf45bde906fde4d2756e2267359d1de3587ea475adfd8b3aec93fc5fad9e28238f7e1535fca555449c9bacbc90'
  override:
    '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661':
      code: '0x6000604052600060605260045b80361461002f57803554806060510160605215156040510160405260200161000c565b60406040f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000002d0000000000000000000000000000000000000000000000000097d99f5efd62c0'
  says: 45 accounts' recorded ETH adds up to 0.042742 ETH, read from the balance mapping (slot 12)
  for:
  - whose
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  is: '999900159'
  says: the contract holds 999.90 USDC
  for:
  - whose
  - notes
- id: allocations
  call: '0x9999999999999999999999999999999999999999'
  data: '0x000000000146fe75810a61e2d3839b9efa8e8d7dce0cdcef000003b1909d50cf7af3d401192f594ca73f5f8e4347c0a6fddc95e2a0446e17000008b3d57244ef06b99200192f594ca73f5f8e4347c0a6fddc95e2a0446e17000010ba93f30dde567c7900192f594ca73f5f8e4347c0a6fddc95e2a0446e170000111de848d0006ad572001cb53c66cd08511b0c0c9295d765b5062a9a4f4b0000359b0f1837352d35d00122e970c8fffd9303ceaf054ecf9b427112220161000001008dbeb5dd612a0f0322e970c8fffd9303ceaf054ecf9b427112220161000002a34fc7649ee136330222e970c8fffd9303ceaf054ecf9b42711222016100002eb8419bacd5d142e300297d6f46caaaa2ecbe5a86faf27c01fcfbcb128b0000200c2a6b96f55cf8c8022de54285849230dd9b2032f116da1c814e3e7f5000000310a3986afc8f7545032de54285849230dd9b2032f116da1c814e3e7f5000000ee843e710e6592dc9002de54285849230dd9b2032f116da1c814e3e7f5000001325a7a1023abb8dad002de54285849230dd9b2032f116da1c814e3e7f5000001f781a29aaaba4f6da002de54285849230dd9b2032f116da1c814e3e7f50000026e3bfe49d9efc7f79032de54285849230dd9b2032f116da1c814e3e7f5000002b1a5b9f112bfafb8b033358b21f8016732e79d588bc2a8d2f4162778f6c00001bd5c23de8164daeed0240eb8f0a989afb107f8d6727928fb94c0090a86c0000011855ec7e9d8bbf3f0240eb8f0a989afb107f8d6727928fb94c0090a86c0000014c0eec57cfb3252c0340eb8f0a989afb107f8d6727928fb94c0090a86c00000912c278435650a8920340eb8f0a989afb107f8d6727928fb94c0090a86c00000a88502daa144679920340eb8f0a989afb107f8d6727928fb94c0090a86c00000e9fb94cbdae09b6390140eb8f0a989afb107f8d6727928fb94c0090a86c000012cf094ba34e20bcaf0140eb8f0a989afb107f8d6727928fb94c0090a86c000013e9154c5947002a010340eb8f0a989afb107f8d6727928fb94c0090a86c0000184608ff2fc98d1c680140eb8f0a989afb107f8d6727928fb94c0090a86c000019459c209061c7f5450140eb8f0a989afb107f8d6727928fb94c0090a86c000021322653435c90cbbb0140eb8f0a989afb107f8d6727928fb94c0090a86c00002ab23f8ddb8e2c461e0147305b0a9e22f4421be822a96507708421ee3ba200002a19cdab5d2a562de60357731f130c62d6acf12d43998ca785800196263100002ebdca774177038a0102593e0cbb58f125be0b6926c181889df22e9cb11100002d714f5547d6f3f8cc037230cdf9c76976e88271a5ba41961240c0c157aa00000472b30e468f474bbb037230cdf9c76976e88271a5ba41961240c0c157aa00000824ddb5b49bd0461e037230cdf9c76976e88271a5ba41961240c0c157aa00000e12ef9682b6d97c68037230cdf9c76976e88271a5ba41961240c0c157aa0000124a50b47ce3e9b63a037230cdf9c76976e88271a5ba41961240c0c157aa000013d911013ae2a6ea0f007230cdf9c76976e88271a5ba41961240c0c157aa00002425a928c5bbeb3633007230cdf9c76976e88271a5ba41961240c0c157aa00002bdce1cbbb087ba646007230cdf9c76976e88271a5ba41961240c0c157aa000032ddc1dee93a1b5ecd0077a3af649a0895ef8b65310c6f45c2367ac5888f000026e2f10dd52df1ef99029152a2e4d77f6b4756a9cb4fff76e155114236e7000014c68cb6074b9f8073019bd72ffee14b2ff340f4d693da97a0b2149f1800000022dac3a3ce0ff7045003a13f835c0d434b70a47c6ab818a11d30ca7471c800001c20a7991a9c9a2da903a13f835c0d434b70a47c6ab818a11d30ca7471c8000027398d7814417e784503b75acd37236db20f3a25176764bba3766471789100002defa551ead60b7da101c2cc759e780861dc9d26428f8f406c6b20d7e2310000125d1b93a4a8e9c49000d5e02ac449970959ceb7e91437afdc01f446c5e300000eb33dbace5addbf7802d5e02ac449970959ceb7e91437afdc01f446c5e300002f0a1f1a03924c46ce02e1e7913e08cd1b7dea896fff676f83dbb773b8fd00001bec3454727f3b439601f4dff4114e7133ce38b7013f8c3018a98dd84bca000014da968b9e1bf6b6cd02fbeb32a9b8dab4538969ae3a88a9449fd2ccf60000002bc43607b7511a042000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x61dead6103005273a0b86991c6218b36c1d19d4a2e9eb0ce3606eb486103205273dac17f958d2ee523a2206206994597c13d831ec76103405260045b8036146101c1578035610180526101805160601c61020452610180516bffffffffffffffffffffffff1660081c6102245261018051601f1a15610244527f75256893000000000000000000000000000000000000000000000000000000006101e052610204516101e4526102245161020452610244516102245260206102a060646101e073a926e1ab93ae51cd7482855cb383e9f0d6e906615afa156101bb577fdae729f6000000000000000000000000000000000000000000000000000000006101e0526101805160601c6101e452610180516bffffffffffffffffffffffff1660081c6102045261018051601f1a156102245260206102c060646101e073a926e1ab93ae51cd7482855cb383e9f0d6e906615afa156101bb5761018051601f1a60200261030001518015906102c0511417156101bb576102a05180156101bb5761018051601f1a602002604001805182019052506000516001016000526101805160601c80610100511415602051016020526101005260200161003b565b60006000fd5b60a06000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000771199eb110e000000000000000000000000000000000000000000000000000000000001840cd1c0000000000000000000000000000000000000000000000000000000005a6bf90'
  says: '50 signed allocations are open for 22 accounts: 0.5362 ETH, 406.90 USDC and 94.81 USDT among them'
  for:
  - whose
  - notes
- id: sweep-key-allocation
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x75256893000000000000000000000000e1e7913e08cd1b7dea896fff676f83dbb773b8fd00000000000000000000000000000000000000000000001bec3454727f3b43960000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000017d783ff'
  says: one open allocation, 400.00 USDC, is the sweep key's own
  for:
  - whose
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a926e1ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: an EIP-7702-delegated player is refused only while delegated; it can clear the delegation
    and withdraw, so its balance does not stay out of reach. Only real code locks it.; what-2/action: the live operator
    key 0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd can sweep the whole ETH and token balance (0x51ceceb9), so a
    migrated player''s funds are not out of everyone''s reach; the card should say only the operator can then move
    them. (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Game contract, not an account''s own logic: deposit and withdrawals refuse any caller with code
    before checking the caller''s own signature. Moved to withdraw-needs-no-code, PQ-26 INFORMATIONAL. Refuter objected
    that a 7702 delegation can be cleared and that the operator key can sweep the balance: reader corrected the
    text and action and added sweep checks. Whose money it is and who holds the operator key stay open questions.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both withdrawals revert 'No contract calls allowed' from a caller with code and pass that check from one without; the sweep succeeds only from the live hard-coded key; slot 6 shows unpaused."
  claims: "011cb32e55fc926b348975aeb029004ebb2166f77a59cfbfe659c9002eb2b061"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "c92c201a34737b495d33500b5e4284d0ae49cbc62f1c917fdfbb6db45fd0f124"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Deposit and both withdrawals revert 'No contract calls allowed' from a caller with code and pass from one without; the only other exit is the sweep gated on the live key, pause clear at the block."
  claims: "9cdd3d557e1ccbebb65ba1372126bd5a4a2e9fc632209e762374d7b572166d6d"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both withdrawals revert 'No contract calls allowed' from a caller with code and pass from one without; the only other exit is the sweep gated on the live hard-coded key, pause clear at the block."
  claims: "861020a6f3480f4f303a0697a67086cd7454bd83644eb39a3bb667cfe5fabd6d"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every gate, sweep, operator and pause claim matches the re-run checks and the decompiled code, and the new amended-EIP-8151 ref backs 'the check reads code, so neither amendment helps'."
  claims: "236120911966c308289a9d307f3306be2ce26c25dc8baf7a4384b777a6759550"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: the split read from storage; whose users to mixed: 400 of the 999.90 USDC is owed to the sweep key."
  claims: "0535e97be477d84aeddbf314519cbc9dbc2cad0ffaba6f461ae66eefe2cac3e2"
related: []
---

## What happens

This unverified game pays ETH deposits out only to a caller with no code. A player whose account takes real code is refused for good (a 7702 delegation until cleared), and its balance moves only by the operator's sweep. The check reads code, so neither amendment helps.

## Evidence

- The [withdrawal](https://etherscan.io/address/0xa926e1ab93ae51cd7482855cb383e9f0d6e90661#code) reverts "No contract calls allowed" for a caller with code and passes that check for one without.

## Reviewer notes

### Mechanism

Decompiled code. Deposit 0x336d477f and the two withdrawals 0x973cbcd8 and 0x4199c94e each require msg.sender to have no code ('No contract calls allowed'; CALLER EXTCODESIZE ISZERO appears six times in the runtime code), then a 65-byte signature whose recovered address equals msg.sender ('It is not valid rapid Cline! '). The withdrawals pay the caller's own balance with a 2,300-gas transfer. The pause flag (slot 6, byte 20) is clear at the block. The fee setter is gated on slot 5, which holds 0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd. Function 0x51ceceb9, callable only by that same address hard-coded in the code (no code, nonce 37 at the block), sends the contract's ETH and a token's balance to that address, not to players; at the block a call of it with USDC from that address succeeds and the same call from another address reverts. An account with an EIP-7702 delegation reads as having code and is refused, but its key can clear the delegation and then withdraw; an account with real code cannot, and its balance can then move only through this sweep. No transaction called the contract in the 90 days to the block; the study's table shows recoveries from block 21,187,777 to 23,854,742. The same game runs at 0x6f0d563eee0aee5154474129fc45110ca12d6a58, filed on its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Whose: every address in the contract's calls and events was read in the balance mapping (slot 12: account, then token), and every signed allocation (548, 50 open for 22 accounts). Balances record 0.0427 ETH and 593.00 USDC, open allocations 0.5362 ETH, 406.90 USDC and 94.81 USDT: together all of the ETH, USDC and USDT held. 400.00 USDC of it is allocated to the sweep key itself, about 19% of the value, so mixed. 25 of the 139 accounts with a balance are refused already.
- Not established: who holds the fixed sweep key 0xe1e7913e…8fd; the sweep is that key's own exit and does not change what locks.
- Ruled out: the row's old issue (account logic accepting only the account's own key): this is a game contract, not an account's logic; the recovered address is compared with msg.sender, which must already have no code, so EIP-8151 changes nothing on this path.
- Ruled out: an ERC-1271 path or a fixed recovery gas: none seen in the decompiled code; the scanner found no constant gas for the recovery.
- Ruled out: a proxy: the EIP-1967 slot is empty and the tool reads the contract as not upgradeable.
- Ruled out: a withdrawal that skips the code check: both withdrawals tried revert at it for a caller with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-23: #4849: the split read from storage; `whose` users to mixed: 400 of the 999.90 USDC is owed to the sweep key.
