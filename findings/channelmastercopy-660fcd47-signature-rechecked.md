---
id: channelmastercopy-660fcd47-signature-rechecked
format: 2
title: Channel participant loses its balance if the other's account takes real code
status: confirmed
severity: CRITICAL
justification: 'No update path: once one participant''s account takes real code, the other, who relied on its signature,
  loses.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 1647
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 5997
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Ask both participants to withdraw the balance with both signatures before either account takes real code;
  the code cannot change.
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
  has: 'address signer = ecrecover(hash, v, r, s); require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovery uses the precompile and reverts when it returns no address
  for:
  - evidence-2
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
  - evidence-2
  - justification
  - what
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
- id: defund-stored
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 136
  - 140
  has: hashChannelState(ccs) == channelDispute.channelStateHash
  says: defundChannel pays only by the state that disputeChannel stored
  for:
  - what
- id: defund-phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 142
  - 143
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: defundChannel needs the defund phase, which only a dispute starts
  for:
  - what
- id: defund-pays
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 215
  - 216
  has: makeBalanceExitable(assetId, balance);
  says: defundChannel registers the stored state's balances as exitable
  for:
  - what
- id: transfer-phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 239
  - 240
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: disputeTransfer needs the channel's defund phase
  for:
  - what
- id: transfer-started
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 276
  - 280
  has: transferDispute.transferDisputeExpiry != 0
  says: defundTransfer needs a transfer dispute already started by disputeTransfer
  for:
  - what
- id: exit-amount
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 115
  - 122
  has: 'exitableAmount[assetId][owner] ); // Revert if amount is 0 require(amount > 0, "CMCAsset: NO_OP");'
  says: exit pays only an amount registered as exitable and reverts when there is none
  for:
  - what
- id: exit-caller
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 110
  - 113
  has: msg.sender == owner || owner == recipient
  says: 'exit asks for no signature: the owner calls it, or anyone pays the owner'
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
- id: clone
  code: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688…a910
  for:
  - evidence-3
- id: bob
  call: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  fn: getBob()(address)
  is: '0xbaf9cd8cf8159dea1997c18d1168e2ff8fb0ed5a'
  says: the second participant (bob) is 0xbaf9…ed5a
  for:
  - evidence-3
- id: alice-slot
  storage: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: storage slot 1 holds alice's address
  for:
  - notes
- id: bob-slot
  storage: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  slot: 2
  is: '0x000000000000000000000000baf9cd8cf8159dea1997c18d1168e2ff8fb0ed5a'
  says: storage slot 2 holds bob's address
  for:
  - notes
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0xbaf9cd8cf8159dea1997c18d1168e2ff8fb0ed5a'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '6000000000000000000000'
  says: the channel holds 6,000 DAI
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and no dispute phase is set: no dispute is open'
  for:
  - evidence-3
  - what
- id: never-disputed
  storage: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  slot: 3
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the stored dispute''s state hash slot is zero: no dispute was ever stored'
  for:
  - notes
- id: defund-nonce
  call: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  fn: getDefundNonce(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: 0
  says: DAI was never defunded by a dispute
  for:
  - notes
- id: no-exit-alice
  call: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xbaf9cd8cf8159dea1997c18d1168e2ff8fb0ed5a'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - notes
- id: out
  call: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '20192665519402464773835'
  says: the channel has transferred out 20,192.67 DAI
  for:
  - notes
- id: deposits-alice
  call: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '12792183763343816674764'
  says: alice deposited 12,792.18 DAI through depositAlice
  for:
  - notes
- id: last-withdraw
  tx: '0x69f6720cd6dac5b20941ee6f7776e8c2d136dfeaf3ad849c8e9f7e7935a662f3'
  to: '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  ok: true
  says: a withdraw to this channel in block 12,333,061 succeeded
  for:
  - notes
- id: sig-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x271554c2fc97e2d5e73aab6414858ce9fade0259220e4fdcf10244a8b2fa7482000000000000000000000000000000000000000000000000000000000000001be644bb6087fc00e6b4a63c53e0304efdf5d45f18693080516cd60291e0dd370e75d27da988e8fab1f0a60c7155640fb2065f5208c5ecea127089908601e13f1b'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the latest withdraw's first signature recovers to alice
  for:
  - notes
- id: sig-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x271554c2fc97e2d5e73aab6414858ce9fade0259220e4fdcf10244a8b2fa7482000000000000000000000000000000000000000000000000000000000000001c86fd477159d5242de235db7db469b34d6883c497c49078067cd6cec3342f1c4c1ca0e3123f43ad0695ad91fb896589d1f92eb7630ba689ea98c8cd2c477d8114'
  is: '0x000000000000000000000000baf9cd8cf8159dea1997c18d1168e2ff8fb0ed5a'
  says: the latest withdraw's second signature recovers to bob
  for:
  - notes
- id: alice-nonce-then
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  at: 16000000
  says: alice's account had sent 6,244 transactions by block 16,000,000
  for:
  - notes
- id: alice-nonce
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  says: alice's account has sent nothing since block 16,000,000
  for:
  - notes
- id: bob-nonce
  nonce: '0xbaf9cd8cf8159dea1997c18d1168e2ff8fb0ed5a'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: 'the mastercopy''s call to the recovery forwards all gas (GAS, STATICCALL): no constant amount'
  for:
  - notes
- id: direct
  call: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: getAlice()(address)
  reverts_with: ONLY_VIA_PROXY
  says: 'the mastercopy refuses direct calls: it is used only through clones'
  for:
  - notes
- id: tok-f5b2c59f
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-070c0147
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-cdbd4089
  call: '0xcdbd4089c2f98da715e52127680f87afdb183a2e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-7d1a6a4f
  call: '0x7d1a6a4f806a4a64ad32e7f2350e176ea6b9a1f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-6545b409
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-d481a4a7
  call: '0xd481a4a7748d99e3a159d2e7c78ecba32715604f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-d5b0bd07
  call: '0xd5b0bd07864c0aacc3b6cd5e63c68c62c0f263d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '4800000'
  says: the channel holds 4800000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-7cd6143b
  call: '0x7cd6143b8781dc7e0667e50db02eb6539799722f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '40000000'
  says: the channel holds 40000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-2dbd330b
  call: '0x2dbd330bc9b7f3a822a9173ab52172bdddcace2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  is: '100'
  says: the channel holds 100 raw units of an unsolicited airdrop token
  for:
  - notes
- id: nft-ec8bfa06-0
  call: '0xec8bfa06644bc0b0aff40aa14f62adbf586a1e0a'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-afa83e2a-1
  call: '0xafa83e2af808d5dfded18bd39767f28ca379c696'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  - '1'
  is: '1'
  says: the channel holds 1 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
- id: nft-9b6c4d59-0
  call: '0x9b6c4d59ce53c56902353a7625e3f66e74fccf62'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-36f047ed-0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (CMCWithdraw.sol 52-99) and disputeChannel (CMCAdjudicator.sol 85-118, 351-358) need both ECDSA sigs, no ERC-1271; exit needs a dispute; node: no dispute, 6,000 DAI, live"
  claims: "c0b8344dc59ee248b26c927a744de9173acc9fcd3a914c5ac6e85e47e0e62243"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both stored participants' ECDSA signatures; no dispute stored, 6,000 DAI held, nothing exitable; the fixed clone has no upgrade path"
  claims: "54045b073d5ed896ebd7633ae846186e50679d8e0d5a378e8984ae92faf88338"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw 92-99, CMCAdjudicator 351-358); node: 6,000 DAI held, no dispute ever stored, both keys codeless"
  claims: "9942bf8dd8cb6a24de1ec1f1df941976a0e26544a154bef8b9eab86cc0709746"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "099a1dbd4621e9c6ecec32d7cf14b80224a0cde22dc01e21ff485696ed5802ff"
related: []
---

## What happens

This two-party channel pays out only on ECDSA signatures of both participants. Once one account takes real code, no withdrawal or dispute passes, and the other participant cannot claim its balance. It is live and holds 6,000 DAI; no dispute is open.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so no state passes once a signer has real code.
- The [channel](https://etherscan.io/address/0x660fcd47077cfde9dbcae033dd9b8f7d7ef0360a) holds 6,000 DAI; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

The address is a 45-byte clone delegating to ChannelMastercopy 0xd105…0476. alice and bob are set once in setup (CMCCore.sol 39-53) and nothing replaces them; at the block they are 0xe688…a910 and 0xbaf9…ed5a (slots 1 and 2). withdraw (CMCWithdraw.sol 52-83) and disputeChannel (CMCAdjudicator.sol 85-122) require LibChannelCrypto.checkSignature for both: ECDSA.recover of a prefixed digest compared with the stored address, no ERC-1271 branch; ECDSA reverts when the precompile returns nothing. exit pays only amounts registered by defundChannel or defundTransfer, which need a state stored by disputeChannel and its defund phase. So every way out starts with both signatures. Under EIP-8151 a participant whose account has real code recovers to nothing, and withdraw and disputeChannel revert for every state it signed; the balance stays in the channel. At the block no dispute was ever stored (slots 3-8 zero, getChannelDispute all zero), so no dispute lapsed and nothing is exitable. The channel took 12,792.18 DAI through depositAlice, has transferred out 20,192.67 DAI and holds 6,000 DAI. Its latest withdraw (block 12,333,061, sent by alice) carried signatures that recover to alice and bob through the precompile.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,647 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol 13-19) only compares the ECDSA-recovered address; no ERC-1271 call.
- Ruled out: the signer taking back alone what the other relies on: withdraw and disputeChannel both need the two signatures, and exit needs a registered amount, which only a dispute creates; getExitableAmount is 0 for both participants.
- Ruled out: a lapsed dispute paid on an old state: no dispute was ever stored (slots 3 to 8 zero), and the defund nonce for DAI is 0.
- Ruled out: an unused implementation: this is a clone with its own state and funds; the mastercopy refuses direct calls (ONLY_VIA_PROXY).
- Ruled out: a failure with nobody migrating: the mastercopy's call to the recovery forwards all gas (GAS, STATICCALL); no fixed amount.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: use: the latest transactions to this channel (a lead from the explorer list) are from 2021, block 12,333,061; alice's nonce is 6,244 at block 16,000,000 and at the block, bob's is 0.
- Ruled out: other copies: 1,647 addresses run this code; each is its own channel with its own participants and state, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-11: rule #1764 checks added (each received token; no sweep); no claim changed.
- 2026-12-12: value.whose set to users (task #2225).
