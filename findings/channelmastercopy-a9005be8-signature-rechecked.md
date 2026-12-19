---
id: channelmastercopy-a9005be8-signature-rechecked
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
  address: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  name: ChannelMastercopy
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 22071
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
  - notes
- id: clone
  code: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105...0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688...a910
  for:
  - notes
- id: bob
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getBob()(address)
  is: '0x2eec41edee00f4bc63d224f9e5240467da7ef997'
  says: the second participant (bob) is 0x2eec...f997
  for:
  - notes
- id: slot-alice
  storage: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: storage slot 1 (alice) holds 0xe688...a910
  for:
  - evidence-3
- id: slot-bob
  storage: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  slot: 2
  is: '0x0000000000000000000000002eec41edee00f4bc63d224f9e5240467da7ef997'
  says: storage slot 2 (bob) holds 0x2eec...f997
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x2eec41edee00f4bc63d224f9e5240467da7ef997'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: last-withdraw
  tx: '0xed4755ef1f2ef500dbc903a5483d48494a201f979580301177f6735a8ac7ef8b'
  to: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  ok: true
  says: a transaction to this channel in block 12,359,266 succeeded
  for:
  - notes
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x3f6df5bd52b88ea84f8a9bdf6986e59177a32a090d27f7f1c3fcfbe3daf65326000000000000000000000000000000000000000000000000000000000000001c4748037cbc06d07215a9df899ad10c785c2b76b90679adfaeaa30befde758d040dcea966e00bd59deb6a5a1dafb16949508dfac92aa3960bfedb1ef0263ee79d'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: one signature over digest 0x3f6d…5326 recovers alice
  for:
  - notes
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x3f6df5bd52b88ea84f8a9bdf6986e59177a32a090d27f7f1c3fcfbe3daf65326000000000000000000000000000000000000000000000000000000000000001c557065480f87e7db46960a02c3d0956905ad6d42ab4dc62c10e6f1e3bff2adbc75d69c257416bbf045e35dd16b60412909e7bbf74b9f645f439da917f6562d6c'
  is: '0x0000000000000000000000002eec41edee00f4bc63d224f9e5240467da7ef997'
  says: a second signature over the same digest recovers bob
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '22082032000000000000000'
  says: the channel holds 22,082.03 DAI
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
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
- id: no-exit-alice
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x2eec41edee00f4bc63d224f9e5240467da7ef997'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - notes
- id: none-out
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: 0
  says: the channel has transferred out no DAI
  for:
  - notes
- id: deposits-alice
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: 0
  says: alice deposited no DAI through depositAlice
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
  nonce: '0x2eec41edee00f4bc63d224f9e5240467da7ef997'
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
  says: the mastercopy refuses a direct call with ONLY_VIA_PROXY
  for:
  - notes
- id: tok-0f5d2fb2
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '13236135428019816635427'
  says: the channel holds 13,236.135428019816635427 MANA
  for:
  - evidence-3
  - what
  - notes
- id: tok-f660870b
  call: '0xf660870bd38d106e61f0d3539ed25b1320bc90e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '1000000000000000000'
  says: the channel holds 1000000000000000000 raw units of this token
  for:
  - notes
- id: tok-106eebf1
  call: '0x106eebf11f34ecccad59c1ca9398d828765f64f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '747000000000000000000'
  says: the channel holds 747000000000000000000 raw units of this token
  for:
  - notes
- id: tok-f5b2c59f
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '0'
  says: the channel holds none of this token
  for:
  - notes
- id: tok-070c0147
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '0'
  says: the channel holds none of this token
  for:
  - notes
- id: tok-cdbd4089
  call: '0xcdbd4089c2f98da715e52127680f87afdb183a2e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '0'
  says: the channel holds none of this token
  for:
  - notes
- id: tok-7d1a6a4f
  call: '0x7d1a6a4f806a4a64ad32e7f2350e176ea6b9a1f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '0'
  says: the channel holds none of this token
  for:
  - notes
- id: tok-6545b409
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '0'
  says: the channel holds none of this token
  for:
  - notes
- id: tok-b8ac53af
  call: '0xb8ac53afccebc44aac33d0c30e2ae0783e7fde5f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of this token
  for:
  - notes
- id: tok-4ffe125e
  call: '0x4ffe125e0b56f4dc67bf4ce1b42d47ecc1b07eb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '5000000000'
  says: the channel holds 5000000000 raw units of this token
  for:
  - notes
- id: tok-d5b0bd07
  call: '0xd5b0bd07864c0aacc3b6cd5e63c68c62c0f263d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '4800000'
  says: the channel holds 4800000 raw units of this token
  for:
  - notes
- id: tok-7cd6143b
  call: '0x7cd6143b8781dc7e0667e50db02eb6539799722f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '40000000'
  says: the channel holds 40000000 raw units of this token
  for:
  - notes
- id: tok-d3e8695d
  call: '0xd3e8695d2bef061eab38b5ef526c0f714108119c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '10000000000000'
  says: the channel holds 10000000000000 raw units of this token
  for:
  - notes
- id: nft-067af335-0
  call: '0x067af335b5b1ae26eb7acf5e3e7e09cd63dc48b2'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  - '0'
  is: '0'
  says: the channel holds 0 of this contract's token id 0
  for:
  - notes
- id: nft-3b3486ce-1
  call: '0x3b3486ced2a6a2459392cb1f345ab786f8a5bdf1'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  - '1'
  is: '1'
  says: the channel holds 1 of this contract's token id 1
  for:
  - notes
- id: nft-afa83e2a-1
  call: '0xafa83e2af808d5dfded18bd39767f28ca379c696'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  - '1'
  is: '1'
  says: the channel holds 1 of this contract's token id 1
  for:
  - notes
- id: nft-49818237-0
  call: '0x49818237ad1bc66c821b658b08f107de82cf01bf'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  - '0'
  is: '0'
  says: the channel holds 0 of this contract's token id 0
  for:
  - notes
- id: nft-98427ec7-0
  call: '0x98427ec763f93a724cc4f26e2309114623155bad'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  - '0'
  is: '0'
  says: the channel holds 0 of this contract's token id 0
  for:
  - notes
- id: nft-bd3d4d4d-0
  call: '0xbd3d4d4dde2a3cc09a6963fd7d4e1e5ccad1ef7e'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  - '0'
  is: '0'
  says: the channel holds 0 of this contract's token id 0
  for:
  - notes
- id: nft-5ae0a71d-0
  call: '0x5ae0a71de779f62fb232e9665a1e7abd5d1fd1cb'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  - '0'
  is: '0'
  says: the channel holds 0 of this contract's token id 0
  for:
  - notes
- id: nft-36f047ed-0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  - '0'
  is: '0'
  says: the channel holds 0 of this contract's token id 0
  for:
  - notes
- id: nft-9d43177b-0
  call: '0x9d43177b0330936462aa626a06cda3f82e0a86cf'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  - '0'
  is: '1'
  says: the channel holds 1 of this contract's token id 0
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
  says: the verified source calls both channel participants users who deposit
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358), no ERC-1271; fixed clone; no dispute open, 22,082 DAI held"
  claims: "5af1c75fb769ffbfc09f6fac1eaace0dc2946a0a0a814203bdafc2394082df60"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both participants' ECDSA signatures; no dispute is open, nothing is exitable, and the fixed clone has no upgrade path."
  claims: "ff4d2cd74674effea74ee2b787152bd24d0bde4b6c67c08fb163c398802e255b"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both participants' ECDSA signatures; no dispute is open, nothing is exitable, and the fixed clone has no upgrade path."
  claims: "bf8038cc1f9ba64bea2791b355e6745e007ff7ca07b5fa6a4c5aceda96497f8c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw/disputeChannel need both ECDSA sigs (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); last withdraw recovers both; node: no dispute, 22,082 DAI and 13,236 MANA held"
  claims: "fabd18b1c5cc73c43fb84b4d20a4c4fe6bfb2056be184b104482db184fb23b73"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures, no dispute is open, and 22,082.03 DAI and 13,236.14 MANA read at 18 decimals."
  claims: "5d17698bb3fcd3c032c8f7569f5338afc9afca070cdf52665988c46a4a74dc50"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "ea8ac68ed6c5eebd46a470b2c2014c4b9b5b442d237a9a9f5b44750e3e06bf15"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358), no ERC-1271; fixed clone; node: no dispute, 22,082 DAI, 13,236 MANA"
  claims: "7a0395b732bcb48d52897c095757c1440e6561df4f23dafbbd6834fe6bfd9509"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "b5ec1dbdaf7d2a7b8eb46e0d996aa5f2a367e46ebe11ab606f01871c058a9e0c"
related: []
---

## What happens

This channel pays out only when both participants sign with ECDSA. If one account takes real code, no withdrawal or new dispute passes and the other loses. Neither amended rule helps: only the migrated one's own code could vouch, which the other cannot make it do; warming changes only the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0xa9005be80aebc603b6335d873d5677cebc9b415e) holds 22,082 DAI and 13,236 MANA; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105...0476, no upgrade. alice (slot 1) and bob (slot 2) are set once in setup (CMCCore.sol line 44). withdraw (CMCWithdraw.sol lines 52-100) and disputeChannel (CMCAdjudicator.sol lines 85-122, 343-359) require LibChannelCrypto.checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch; ECDSA reverts when the precompile returns no address. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing: withdraw and disputeChannel revert on its signature. If a dispute on an older state was opened before, the other's newer state is rejected and defundChannel pays by the older one. At the block: getChannelDispute all zero, 22,082.03 DAI and 13,236.14 MANA held, no ETH. A transaction in block 12,359,266 succeeded. Two signatures over one digest recover to alice 0xe688...a910 and bob 0x2eec...f997 through precompile 0x01.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a way out without signatures: exit pays only registered amounts; getExitableAmount(DAI) is 0 for both participants; the mastercopy has no owner(), transferOwnership, transferAnyERC20Token or withdraw() selector.
- Ruled out: an unused implementation: this address is a clone with its own participants and state; the mastercopy reverts ONLY_VIA_PROXY.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas.
- Ruled out: the signer taking the state back without migrating: no timeout or single-signature withdrawal releases funds; a dispute by either party needs the co-signed state, and the newer nonce wins.
- Ruled out: whose money: the source calls both participants users who deposit (check whose).
- Ruled out: use: alice's nonce is 6,244 at block 16,000,000 and at the block; bob's is 0; no DAI transferred out.
- Ruled out: value: the DAI is this address's own; the other clones were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (DeepSeek).
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received, and absent owner and sweep selectors on the mastercopy; it also holds 13,236.14 MANA, now named; checked again and confirmed by another model family (DeepSeek).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
