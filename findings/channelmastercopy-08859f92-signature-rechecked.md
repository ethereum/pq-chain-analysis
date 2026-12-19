---
id: channelmastercopy-08859f92-signature-rechecked
format: 2
title: 'Connext channel: withdraw before either account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a participant moves its own account to real code; both must withdraw first.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 14996
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Have both participants withdraw the 15,000 USDC with both signatures before either account takes real code.
evidence_level: source
checks:
- id: withdraw-sigs
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCWithdraw.sol
  lines:
  - 52
  - 61
  has: verifySignaturesOnWithdrawDataHash(wdHash, aliceSignature, bobSignature);
  says: withdraw verifies both participants' signatures before anything else
  for:
  - action
  - what
- id: withdraw-both
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCWithdraw.sol
  lines:
  - 92
  - 99
  has: commitment.checkSignature(bobSignature, bob)
  says: a withdrawal reverts unless alice's and bob's signatures both match the stored participants
  for:
  - evidence-1
  - what
- id: withdraw-pays
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCWithdraw.sol
  line: 77
  has: transferAsset(wd.assetId, wd.recipient, actualAmount);
  says: after both signatures pass, withdraw transfers the asset to the recipient
  for:
  - action
- id: check-sig
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/lib/LibChannelCrypto.sol
  lines:
  - 13
  - 19
  has: return recoverChannelMessageSigner(hash, signature) == allegedSigner;
  says: a signature counts only when the recovered address equals the participant's address
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/lib/LibChannelCrypto.sol
  lines:
  - 21
  - 28
  has: return ECDSA.recover(digest, signature);
  says: the signer is recovered with ECDSA only; the signer's account is never called
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 64
  - 65
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovery uses the precompile and reverts when it returns no address
  for:
  - evidence-1
  - justification
  - what
- id: dispute-verify
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 85
  - 94
  has: verifySignaturesOnChannelStateHash(ccs, ccsHash, aliceSignature, bobSignature);
  says: every call to disputeChannel verifies both signatures on the state it submits
  for:
  - what
- id: dispute-both
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 351
  - 358
  has: commitment.checkSignature(bobSignature, ccs.bob)
  says: a channel state is rejected unless alice's and bob's signatures on it both recover
  for:
  - evidence-1
  - what
- id: dispute-nonce
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 99
  - 113
  has: channelDispute.nonce < ccs.nonce
  says: a new dispute needs a signed state with a higher nonce than the stored one, and then sets new expiries
  for:
  - what
- id: defund-phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 142
  - 143
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: defundChannel needs the defund phase
  for:
  - what
- id: defund-phase-def
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 376
  - 380
  has: block.timestamp < channelDispute.defundExpiry;
  says: the defund phase lasts from consensusExpiry until defundExpiry
  for:
  - evidence-2
  - what
- id: exit-amount
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 115
  - 122
  has: 'require(amount > 0, "CMCAsset: NO_OP");'
  says: exit pays only an amount registered as exitable and reverts when there is none
  for:
  - what
- id: setup-once
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCCore.sol
  lines:
  - 44
  - 52
  has: 'require(alice == address(0), "CMCCore: ALREADY_SETUP");'
  says: the two participants are set once in setup, which refuses a second call
  for:
  - action
  - justification
- id: author
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/ChannelMastercopy.sol
  lines:
  - 12
  - 15
  has: '@author Connext <support@connext.network>'
  says: the verified source names Connext as the author of the channel code
  for:
  - project
- id: clone-target
  bytecode: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: the mastercopy's call to the recovery forwards all gas
  for:
  - notes
- id: direct
  call: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: getAlice()(address)
  reverts_with: ONLY_VIA_PROXY
  says: 'the mastercopy refuses direct calls: it is used only through clones'
  for:
  - notes
- id: alice
  storage: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  slot: '0x1'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the first participant (alice) stored in slot 1 is 0xe3cf…4492
  for:
  - evidence-3
- id: bob
  storage: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  slot: '0x2'
  is: '0x000000000000000000000000af4bc91f7b07b29ac618b395a70430a3b0363a78'
  says: the second participant (bob) stored in slot 2 is 0xaf4b…3a78
  for:
  - evidence-3
- id: alice-code
  code: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0xaf4bc91f7b07b29ac618b395a70430a3b0363a78'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: alice-nonce
  nonce: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 187
  says: alice's account has sent 187 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0xaf4bc91f7b07b29ac618b395a70430a3b0363a78'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '15000000100'
  says: the channel holds 15,000.0001 USDC
  for:
  - action
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: dispute-state
  call: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x323b0b4a27942b9f79be4cd4641b0a1cd91e6c6aa0244ec56969dad17a992a59'
  - 16
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1618150374
  - 1618323174
  says: a dispute stores a state at nonce 16, with consensus and defund expiries in April 2021
  for:
  - evidence-2
  - what
- id: state-hash
  storage: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  slot: '0x7'
  is: '0x323b0b4a27942b9f79be4cd4641b0a1cd91e6c6aa0244ec56969dad17a992a59'
  says: the stored channel state hash equals the hash of the state submitted in the 2021 dispute transaction
  for:
  - evidence-2
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is after both dispute expiries, so the defund phase is over
  for:
  - evidence-2
  - what
- id: defund-nonce
  call: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  fn: getDefundNonce(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: USDC was never defunded
  for:
  - evidence-2
  - what
- id: no-exit-alice
  call: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 0
  says: alice has no USDC registered as exitable
  for:
  - what
- id: no-exit-bob
  call: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xaf4bc91f7b07b29ac618b395a70430a3b0363a78'
  is: 0
  says: bob has no USDC registered as exitable
  for:
  - what
- id: transferred
  call: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '5000000000'
  says: the channel has paid out 5,000 USDC
  for:
  - notes
- id: deposits-bob
  call: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '20000000100'
  says: the code counts 20,000.0001 USDC as bob's deposits
  for:
  - notes
- id: dispute-tx
  tx: '0x7f4b97077dfcd56ef0a9dabc28ab8fe2bbc77a156be2f63fab533f34d4a4025e'
  to: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  ok: true
  says: the dispute transaction to this channel succeeded
  for:
  - evidence-2
- id: withdraw-tx
  tx: '0xbe4a4115b85b6b31d8e7f5c26e4d77948d761cd90a0be76080739a989309bd4b'
  to: '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  ok: true
  says: a withdraw to this channel in block 12,110,583 succeeded
  for:
  - notes
- id: sig-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x747926b232e8249653d33077c3339c6385ab973ee8a77c485c33bff8eb71996b000000000000000000000000000000000000000000000000000000000000001c10f156ef70115730fc121011d35430e760a9bfc61ff512c64bc62ed5312a2a9a3bdc69f87936ce249eaac67808adb2f590387d467039dd64071da033d230b297'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the first signature of the 2021 dispute recovers to alice
  for:
  - notes
- id: sig-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x747926b232e8249653d33077c3339c6385ab973ee8a77c485c33bff8eb71996b000000000000000000000000000000000000000000000000000000000000001b5c43b1161bd6db9f715a3fd3fcc4cc26695eda5e43500328b7ab946a18899d5b444995656bdb677576cb0b869fce56a8a7be1db39a9535b86e661b129d86b424'
  is: '0x000000000000000000000000af4bc91f7b07b29ac618b395a70430a3b0363a78'
  says: the second signature of the 2021 dispute recovers to bob
  for:
  - notes
- id: tok-120aa018
  call: '0x120aa018634f555484c088c8da80f75aa07e004f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-69d732f5
  call: '0x69d732f50e248d4b825d524fedeb0d7ce3d76352'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-b688d06d
  call: '0xb688d06d858e092ebb145394a1ba08c7a10e1f56'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-97b39123
  call: '0x97b39123b25b6a15641ad77de0f199c0e4dc1d10'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-956f824b
  call: '0x956f824b5a37673c6fc4a6904186cb3ba499349b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '7000'
  says: the channel holds 7000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-68ca006d
  call: '0x68ca006db91312cd60a2238ce775be5f9f738bba'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '7000'
  says: the channel holds 7000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-83b4917c
  call: '0x83b4917c2faf1f942206e5c382bdd7b76d9f0b74'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '17500'
  says: the channel holds 17500 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-2213d577
  call: '0x2213d577f68871f497bdd390ad04114e5cb99bca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-ba3454d0
  call: '0xba3454d0d9407467d4964a2dd808e9100d7ae0c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-570ec272
  call: '0x570ec272f07c563860477dcafb04a04ffd2979a1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-37dd5fac
  call: '0x37dd5fac9e2027cdc6cceafb0ba7af866a400ec2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '4800000'
  says: the channel holds 4800000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '100000000000000'
  says: the channel holds 100000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-a71c3697
  call: '0xa71c369762d575b2cd8eaedb2b01a6fb50536aa6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '3876230000'
  says: the channel holds 3876230000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-4fbb3500
  call: '0x4fbb350052bca5417566f188eb2ebce5b19bc964'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '25000000000000000'
  says: the channel holds 25000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-94f31ac8
  call: '0x94f31ac896c9823d81cf9c2c93feceed4923218f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  is: '10000000000000000'
  says: the channel holds 10000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: nft-ec8bfa06-0
  call: '0xec8bfa06644bc0b0aff40aa14f62adbf586a1e0a'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-43498b1e-1
  call: '0x43498b1e8f0d99fc06c755e2ad1eea90fb1cc516'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  - '1'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
- id: nft-75a34bcf-0
  call: '0x75a34bcf1e51931b4f2136fa0e7fbd7df12c8457'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-579ef291-0
  call: '0x579ef2910e84bc3dfa3ab8461aeca6847bebbaf2'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-73caa886-0
  call: '0x73caa88669fdb4d499db8a7b07c3ed548e333b21'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-34fa3441-1
  call: '0x34fa3441e530beff49af22ee97eee85e08eea327'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x08859f92a350db3eb4d74b40b26f69d516d11ae7'
  - '1'
  is: '1'
  says: the channel holds 1 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
- id: no-owner
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: owner()
  absent: true
  says: the mastercopy has no owner() function
  for:
  - notes
- id: no-transfer-owner
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferOwnership(address)
  absent: true
  says: the mastercopy has no transferOwnership function
  for:
  - notes
- id: no-sweep
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: the mastercopy has no token sweep function
  for:
  - notes
- id: no-withdraw-all
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: withdraw()
  absent: true
  says: the mastercopy has no argument-free withdraw function
  for:
  - notes
- id: whose
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCCore.sol
  lines:
  - 37
  - 38
  has: Address representing user with function deposit
  says: the verified source calls both channel participants users who deposit their own funds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); 2021 dispute nonce 16, defund phase over, nothing exitable"
  claims: "a9b808828f90ebd0ff2836d7eecd03be073997fdf995afb8472eafa3c101b1f6"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures; the nonce-16 state lapsed in 2021 with nothing defunded and no later state or withdrawal is recorded, so only the holder's own act is lost."
  claims: "17687c8cb0cf561e763163576ab8961b9a339e9876a76b0b0837c2ae62e59351"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); nonce-16 dispute lapsed in 2021, defundNonce 0, nothing exitable; no owner or sweep"
  claims: "e56588cbbc00e96f39f67bd24045b2db17101d8782be85e8e06a904c361078f1"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both exits need both ECDSA signatures; the nonce-16 dispute lapsed with nothing defunded and nothing above it on record, so only the holder's own act is lost."
  claims: "b81577092698d1c13400f8c7902fee6d873319038c2fa6c627cec9dd48349499"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "67d6f3e9e17bc319e5f82594cf8b3b1ca9cc91df0822da4ecbef9026a78eb3a9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; copies 100 matches the family list; whose users rests on CMCCore.sol 37-38 of the shared implementation"
  claims: "662a6b250e7c3f82b2f3f848202b54db8c59cd565221ee7f036f58db590990cd"
related: []
---

## What happens

This channel holds 15,000 USDC and pays out only on both participants' ECDSA signatures. Its 2021 dispute closed unpaid and no newer co-signed state or withdrawal is recorded. Each must co-sign a withdrawal before migrating; a participant that migrates first can no longer sign.

## Evidence

- [withdraw and disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) need both participants' ECDSA signatures; an account with real code is never asked itself.
- A [dispute](https://etherscan.io/tx/0x7f4b97077dfcd56ef0a9dabc28ab8fe2bbc77a156be2f63fab533f34d4a4025e) stored a state at nonce 16 in April 2021; its defund window closed with nothing defunded, and no later state or withdrawal is recorded.
- The [channel](https://etherscan.io/address/0x08859f92a350db3eb4d74b40b26f69d516d11ae7) holds 15,000 USDC; both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105…0476. alice (slot 1) and bob (slot 2) are set once in setup. withdraw and disputeChannel require checkSignature for both: ECDSA.recover of a prefixed digest compared with the stored address, no ERC-1271 branch; ECDSA reverts on a zero result. exit pays only amounts registered by defundChannel or defundTransfer, which need a dispute's defund phase. At the block a dispute from block 12,206,086 is stored: nonce 16, hash equal to the state in that transaction, both expiries (April 2021) before the block's timestamp, so the defund phase is over; getDefundNonce(USDC) is 0 and exitable amounts are 0. That state gives both 0 USDC. A new dispute needs a state above nonce 16 signed by both; withdraw needs a withdrawal signed by both. Under EIP-8151 a participant with real code recovers to nothing, so it can no longer co-sign a fresh state or withdrawal; nothing on chain records one above nonce 16, so no signature another party can still present is voided, and both must withdraw first. The 2021 signatures recover to alice and bob.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a timed exit the signer takes alone: exit amounts are 0 and the 2021 dispute's defund phase ended with nothing defunded.
- Ruled out: an unused implementation: this clone has its own parties, dispute and USDC; the mastercopy refuses direct calls.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is recorded.
- Ruled out: whose money: bob's counted deposits are 20,000.0001 USDC, but the split is set off chain and the key holders are not shown, so whose is empty.
- Ruled out: use: the transaction list (a lead) shows a withdraw (block 12,110,583) and the dispute, both from alice; 5,000 USDC has left. alice's nonce is 187, bob's 0.
- Ruled out: the other copies are other channels; none was read.
- Ruled out: a newer co-signed state or an unexecuted withdrawal: the last state recorded is the 2021 dispute at nonce 16 and nothing above it is on chain; a withdrawal is executed in the call that presents it, and no later state or withdrawal is recorded.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: rated INFORMATIONAL instead of CRITICAL, as a migration notice: nothing on chain records a state above nonce 16 or an unexecuted withdrawal, so no signature another party can still present is voided and only the holder's own act is lost. Confirmed by a reader of another model family (DeepSeek).
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received, and absent owner and sweep selectors on the mastercopy; no claim changed; checked again and confirmed by another model family (DeepSeek).
