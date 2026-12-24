---
id: channelmastercopy-38dd48c3-signature-rechecked
format: 2
title: Channel participant loses its balance if the other's account takes real code
status: confirmed
severity: CRITICAL
justification: 'No update path: once one participant''s account takes real code, the other, who relied on its signature, loses.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 12280
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Ask both participants to withdraw the balance with both signatures before either account takes real code; the code
  cannot change.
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
  - evidence-1
  - what
  - notes
- id: withdraw-both
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCWithdraw.sol
  lines:
  - 92
  - 99
  has: 'commitment.checkSignature(aliceSignature, alice), "CMCWithdraw: INVALID_ALICE_SIG" ); require( commitment.checkSignature(bobSignature,
    bob), "CMCWithdraw: INVALID_BOB_SIG"'
  says: a withdrawal reverts unless alice's and bob's signatures both match the stored participants
  for:
  - evidence-1
  - what
  - notes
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
  - notes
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
  - notes
- id: ecrecover
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 64
  - 65
  has: 'address signer = ecrecover(hash, v, r, s); require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovery uses the precompile and reverts when it returns no address
  for:
  - evidence-2
  - justification
  - what
  - notes
- id: dispute-verify
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 85
  - 94
  has: verifySignaturesOnChannelStateHash(ccs, ccsHash, aliceSignature, bobSignature);
  says: every call to disputeChannel verifies both signatures on the state it submits
  for:
  - evidence-2
  - justification
  - what
  - notes
- id: dispute-both
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 351
  - 358
  has: 'commitment.checkSignature(aliceSignature, ccs.alice), "CMCAdjudicator: INVALID_ALICE_SIG" ); require( commitment.checkSignature(bobSignature,
    ccs.bob), "CMCAdjudicator: INVALID_BOB_SIG"'
  says: a channel state is rejected unless alice's and bob's signatures on it both recover
  for:
  - evidence-2
  - what
  - notes
- id: dispute-nonce
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 99
  - 118
  has: channelDispute.nonce < ccs.nonce
  says: a stored state is replaced only by a state with a higher nonce that passed the signature check
  for:
  - evidence-2
  - what
  - notes
- id: new-dispute
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 105
  - 113
  has: channelDispute.consensusExpiry = block.timestamp.add(ccs.timeout);
  says: a dispute outside the consensus phase opens new consensus and defund windows
  for:
  - notes
- id: defund-stored
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 136
  - 140
  has: hashChannelState(ccs) == channelDispute.channelStateHash
  says: defundChannel pays only by the state that disputeChannel stored
  for:
  - notes
- id: defund-phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 142
  - 143
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: defundChannel needs the defund phase, which only a dispute starts
  for:
  - notes
- id: phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 376
  - 380
  has: block.timestamp < channelDispute.defundExpiry;
  says: the defund phase ends at the stored defund expiry
  for:
  - evidence-3
  - notes
- id: transfer-phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 239
  - 240
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: disputeTransfer needs the channel's defund phase
  for:
  - notes
- id: transfer-started
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 276
  - 280
  has: transferDispute.transferDisputeExpiry != 0
  says: defundTransfer needs a transfer dispute already started by disputeTransfer
  for:
  - notes
- id: exit-amount
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 115
  - 122
  has: 'exitableAmount[assetId][owner] ); // Revert if amount is 0 require(amount > 0, "CMCAsset: NO_OP");'
  says: exit pays only an amount registered as exitable and reverts when there is none
  for:
  - notes
- id: exit-caller
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 110
  - 113
  has: msg.sender == owner || owner == recipient
  says: 'exit asks for no signature: the owner calls it, or anyone pays the owner'
  for:
  - notes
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
  - notes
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
- id: clone
  code: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
  - notes
- id: clone-target
  bytecode: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
  - notes
- id: alice
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getAlice()(address)
  is: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the first participant (alice) is 0xe3cf…4492
  for:
  - evidence-3
- id: bob
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getBob()(address)
  is: '0x15acf100e77e569c0481af743c646b9df73f70b0'
  says: the second participant (bob) is 0x15ac…70b0
  for:
  - evidence-3
- id: alice-slot
  storage: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  slot: '0x1'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: storage slot 1 holds alice's address
  for:
  - notes
- id: bob-slot
  storage: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  slot: '0x2'
  is: '0x00000000000000000000000015acf100e77e569c0481af743c646b9df73f70b0'
  says: storage slot 2 holds bob's address
  for:
  - notes
- id: alice-code
  code: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x15acf100e77e569c0481af743c646b9df73f70b0'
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
  nonce: '0x15acf100e77e569c0481af743c646b9df73f70b0'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '12283328016'
  says: the channel holds 12,283.328016 USDC
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: dispute
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x99b1cb5524534ebb593572bbcd47c52ffa9d3635c137ff96ab8423b6f296e337'
  - 6
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1618153407
  - 1618326207
  says: a state at nonce 6 is stored; its consensus window ended 2021-04-11 and its defund window 2021-04-13
  for:
  - evidence-3
  - notes
- id: defund-nonce
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getDefundNonce(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: USDC was never defunded from the channel
  for:
  - evidence-3
  - notes
- id: no-exit-alice
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 0
  says: alice has no USDC registered as exitable
  for:
  - evidence-3
  - notes
- id: no-exit-bob
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x15acf100e77e569c0481af743c646b9df73f70b0'
  is: 0
  says: bob has no USDC registered as exitable
  for:
  - evidence-3
  - notes
- id: deposits-alice
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '24532717299'
  says: alice deposited 24,532.717299 USDC
  for:
  - notes
- id: transferred
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '12249389383'
  says: the channel has paid out 12,249.389383 USDC
  for:
  - notes
- id: dispute-tx
  tx: '0x4d365afea4c5112b94a5315f4aa8aacaea95a7ef651a79b54e5c35d3bf5aa0c2'
  to: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  ok: true
  says: the disputeChannel call to this channel in block 12,206,326 succeeded
  for:
  - evidence-3
  - notes
- id: sig-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x5821fcdd489df1d05c58dbde1d08f6ef827627ad885527ac88c0563829453664000000000000000000000000000000000000000000000000000000000000001bbd6fdc556e0e7f75a6774be8db471cd6e193dc7edd408395414b5dd89b8168a671cbbf3b497a4a04f8888d41f33fd9911ff4914af404beeb18be6b95407f717c'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the first signature on the stored nonce-6 state recovers to alice
  for:
  - notes
- id: sig-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x5821fcdd489df1d05c58dbde1d08f6ef827627ad885527ac88c0563829453664000000000000000000000000000000000000000000000000000000000000001ba3f9e827fa4e84aaa4ee0fedda9e89f3a28cc5d98effe1fb3b6226d65c25fc6401a0a3a332ecb324361c672bf4bc1f9ad5a5d105a6e3d87129a10f0a732e8f02'
  is: '0x00000000000000000000000015acf100e77e569c0481af743c646b9df73f70b0'
  says: the second signature on the stored nonce-6 state recovers to bob
  for:
  - notes
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: 'the mastercopy''s call to the recovery forwards all gas (GAS, STATICCALL): no constant amount'
  for:
  - notes
- id: tok-120aa018
  call: '0x120aa018634f555484c088c8da80f75aa07e004f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-69d732f5
  call: '0x69d732f50e248d4b825d524fedeb0d7ce3d76352'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-b688d06d
  call: '0xb688d06d858e092ebb145394a1ba08c7a10e1f56'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-b7e8127c
  call: '0xb7e8127ce708213599cb55e4a920198214270a79'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-956f824b
  call: '0x956f824b5a37673c6fc4a6904186cb3ba499349b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '7000'
  says: the channel holds 7000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-68ca006d
  call: '0x68ca006db91312cd60a2238ce775be5f9f738bba'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '7000'
  says: the channel holds 7000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-2213d577
  call: '0x2213d577f68871f497bdd390ad04114e5cb99bca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-0f2e0a23
  call: '0x0f2e0a2323683dd67a0a98550cacd1a2b68c762d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-570ec272
  call: '0x570ec272f07c563860477dcafb04a04ffd2979a1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-d3e8695d
  call: '0xd3e8695d2bef061eab38b5ef526c0f714108119c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '100000000000000'
  says: the channel holds 100000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-4ccff8c0
  call: '0x4ccff8c052bf24f3f5c7ccbb1d2627f4743041ef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '3876230000'
  says: the channel holds 3876230000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-4fbb3500
  call: '0x4fbb350052bca5417566f188eb2ebce5b19bc964'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '25000000000000000'
  says: the channel holds 25000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-94f31ac8
  call: '0x94f31ac896c9823d81cf9c2c93feceed4923218f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '10000000000000000'
  says: the channel holds 10000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '90000000000000'
  says: the channel holds 90000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: nft-067af335-0
  call: '0x067af335b5b1ae26eb7acf5e3e7e09cd63dc48b2'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-43498b1e-1
  call: '0x43498b1e8f0d99fc06c755e2ad1eea90fb1cc516'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  - '1'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
- id: nft-75a34bcf-0
  call: '0x75a34bcf1e51931b4f2136fa0e7fbd7df12c8457'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-ae057ce7-0
  call: '0xae057ce79cfb06fa39c03146ae8c49f0e3afa93e'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-73caa886-0
  call: '0x73caa88669fdb4d499db8a7b07c3ed548e333b21'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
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
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is after both dispute expiries, so the defund phase is over
  for:
  - evidence-3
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
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Both-signature ECDSA-only withdraw/disputeChannel (CMCWithdraw 92-99, CMCAdjudicator 351-358) and the ended nonce-6 dispute with defundNonce 0 and no exitable USDC are confirmed at the block."
  claims: "16d04b0adf0fd5f5fc2ef8a7f25657765ca695f15033668b8fe25a4b0aee16e2"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures; the nonce-6 state lapsed in 2021 with nothing defunded and no later state or withdrawal is recorded, so only the holder's own act is lost."
  claims: "74c1059b94777f66dd1f2e975d7b3b0b2ab7b8b4b9204dc209c020b8f68f09fe"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both-signature withdraw and dispute hold; nonce-6 dispute's defund window ended April 2021, USDC defundNonce 0, nothing exitable; 12,283 USDC held, no owner or sweep"
  claims: "819851c42d68d302f1bfdf186af193fea1d884851f93903fa435a28f18400b91"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both exits need both ECDSA signatures; the nonce-6 dispute lapsed with nothing defunded and nothing above it on record, so only the holder's own act is lost."
  claims: "e0eb1761525abba50447af71bc5fcf286b4007e10f12e25f0b45121743e62788"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs; nonce-6 dispute lapsed 2021-04-13, defund needs its phase, defundNonce 0, nothing exitable: neither takes it alone"
  claims: "a4d3e2bb33e76f284c5e8c7e5fe233967b5cd1b4ca882ea520f99778dc707902"
- who: "skylenet:T-01a29f97-f9c9-72f9-a475-263d4f685f36, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:amp -x \"Read the file {prompt} and follow its instructions exactly\" --model ef/ergo: Both exits need both ECDSA signatures (CMCWithdraw 92-99, CMCAdjudicator 351-358); the nonce-6 dispute lapsed with nothing exitable, so one signer's migration strands the other's 12,283 USDC."
  claims: "ed5d73ebf68a7a180d27d77d553dffd614912ad48fd821b1dc872ec94ebe3c27"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor answer an old dispute, and loses. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every state submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab) holds 12,283 USDC; its [2021 dispute](https://etherscan.io/tx/0x4d365afea4c5112b94a5315f4aa8aacaea95a7ef651a79b54e5c35d3bf5aa0c2) at nonce 6 is past both windows with nothing defunded or exitable, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105…0476. alice (0xe3cf…4492, slot 1) and bob (0x15ac…70b0, slot 2) are set once in setup. a dispute in block 12,206,326 stored a state at nonce 6 whose signatures recover to alice and bob; its windows ended 2021-04-11 and 2021-04-13, USDC's defundNonce is 0 and nothing is exitable. The channel holds 12,283.328016 USDC; alice deposited 24,532.717299 USDC and 12,249.389383 USDC was paid out. alice's nonce is 187, bob's 0. withdraw (CMCWithdraw.sol 52-99) and disputeChannel (CMCAdjudicator.sol 85-122, 343-359) require checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch. exit pays only amounts registered by defundChannel or defundTransfer, which need a stored dispute's defund phase. Under EIP-8151 a participant with real code recovers to nothing, so withdraw and disputeChannel revert for every state it signed, including the newer state the other holds off chain.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol 13-19) only compares the recovered address.
- Ruled out: a way out without both signatures: nothing is exitable for either; no owner, admin, rescue or upgrade function.
- Ruled out: taken back without migrating: the nonce-6 dispute's windows passed with nothing defunded or exitable; defundChannel runs only in the defund phase, and a new dispute needs a newer state both signed, so neither takes the balance alone.
- Ruled out: an unused implementation: this clone has its own participants and balance.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is listed.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: other copies: the other clones are separate channels; none was read here.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: rated INFORMATIONAL instead of CRITICAL, as a migration notice: nothing on chain records a state above nonce 6 or an unexecuted withdrawal, so no signature another party can still present is voided and only the holder's own act is lost. Confirmed by a reader of another model family (DeepSeek).
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received, and absent owner and sweep selectors on the mastercopy; no claim changed; checked again and confirmed by another model family (DeepSeek).
- 2026-12-19: #3673: re-read under the lead's ruling on this channel family; rated CRITICAL like its 18 siblings.
