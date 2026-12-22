---
id: channelmastercopy-d6543e03-signature-rechecked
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
  address: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 3723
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
- id: defund-pays
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 215
  - 216
  has: makeBalanceExitable(assetId, balance);
  says: defundChannel registers the stored state's balances as exitable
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
- id: clone
  code: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
  - notes
- id: clone-target
  bytecode: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105...0476: no upgrade function'
  for:
  - action
  - justification
  - notes
- id: alice-slot
  storage: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  slot: '0x1'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the stored first participant (alice) is 0xe688...a910
  for:
  - evidence-3
- id: bob-slot
  storage: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  slot: '0x2'
  is: '0x00000000000000000000000040e6ebcde0c3b29397ba452e937d38c804b58574'
  says: the stored second participant (bob) is 0x40e6...8574
  for:
  - evidence-3
- id: last-tx
  tx: '0x601a8e47e7119af67c10dcf1895ac15989507db5fdbf0bf8559db2d39fb4e4d2'
  to: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  ok: true
  says: the channel's last withdraw, in block 12,312,838, succeeded
  for:
  - notes
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0c015251f88e9e8d70e34870506609383b8f3e3b5c428855a5f89494154e08d5000000000000000000000000000000000000000000000000000000000000001c42d6353b034ea49f104ffbd8836dae3ef591f0d44ee44fc73e6c0f29fee624da249449d39943c840dcf410bba01447c61b798798c7d91591e6efaed34fc7ec9a'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first signature of that withdraw recovers to alice
  for:
  - notes
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0c015251f88e9e8d70e34870506609383b8f3e3b5c428855a5f89494154e08d5000000000000000000000000000000000000000000000000000000000000001ceec25a9873d84897924d9d13a73bb967fcb3405d30b59b1c208fb15d3dba29a765fcb21f21a351225b884c84a01cdfce48df18e998a629e22c07699a53a883dc'
  is: '0x00000000000000000000000040e6ebcde0c3b29397ba452e937d38c804b58574'
  says: the second signature of that withdraw recovers to bob
  for:
  - notes
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x40e6ebcde0c3b29397ba452e937d38c804b58574'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '3725114668080257604692'
  says: the channel holds 3,725.11 DAI
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: out
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '11000000000000000000000'
  says: the channel has transferred out 11,000 DAI
  for:
  - notes
- id: no-dispute
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: no channel state was ever stored and no dispute phase is set
  for:
  - evidence-3
  - notes
- id: no-exit-alice
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - evidence-3
  - notes
- id: no-exit-bob
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x40e6ebcde0c3b29397ba452e937d38c804b58574'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - evidence-3
  - notes
- id: deposits-alice
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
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
  nonce: '0x40e6ebcde0c3b29397ba452e937d38c804b58574'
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
- id: tok-f5b2c59f
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-070c0147
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-cdbd4089
  call: '0xcdbd4089c2f98da715e52127680f87afdb183a2e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-7d1a6a4f
  call: '0x7d1a6a4f806a4a64ad32e7f2350e176ea6b9a1f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-6545b409
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-0f2e0a23
  call: '0x0f2e0a2323683dd67a0a98550cacd1a2b68c762d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-d5b0bd07
  call: '0xd5b0bd07864c0aacc3b6cd5e63c68c62c0f263d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '4800000'
  says: the channel holds 4800000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-7cd6143b
  call: '0x7cd6143b8781dc7e0667e50db02eb6539799722f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '40000000'
  says: the channel holds 40000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '100000000000000'
  says: the channel holds 100000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: nft-a9939a63-0
  call: '0xa9939a637f4e536c86f566152eec7acc8af21979'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-330b9379-0
  call: '0x330b937987f682380782a10df205629910cc0dfa'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-afa83e2a-1
  call: '0xafa83e2af808d5dfded18bd39767f28ca379c696'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  - '1'
  is: '1'
  says: the channel holds 1 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
- id: nft-a795cd32-0
  call: '0xa795cd32d8c40bab22e85279cbfae13c595ca953'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-36f047ed-0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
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
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need ECDSA sigs of both stored participants (CMCWithdraw.sol 92-99, CMCAdjudicator.sol 351-358), no ERC-1271; dispute record zero, 3,725.11 DAI held at the block"
  claims: "20f31fca9deda77e2a207e2ae3d86904c5cf7284f7cf9e6fcd7a39a7fe67654f"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need both participants' ECDSA signatures; nothing newer than the 2021 5,000-DAI withdrawal is recorded, so no signature another party can present is voided; a migration notice"
  claims: "0112bf92093f34d5a095f82df2792897c05f8da0a831318ff2c11b1ec025d98e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw 92-99, CMCAdjudicator 351-358); node: 3,725.11 DAI held, no dispute stored, both keys codeless, last withdraw recovers to both"
  claims: "a809a28c6ad11b0ae988032151317dbe62e0d5bc6f568693240e5c600d16c205"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs; no dispute stored, nothing exitable, no owner or sweep; DAI and each received token read"
  claims: "c28d8e3e572daf90e50c76592b9b993df9e4ace46fc0df89043ae21278742330"
- who: "skylenet:T-01a29f97-f9c9-72f9-a475-263d4f685f36, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:amp -x \"Read the file {prompt} and follow its instructions exactly\" --model ef/ergo: Both exits need both participants' ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); a migrated signer voids the state the other relies on; no upgrade path"
  claims: "a1f504441658a41c3eaeaf5f827ee91a5dbbcf22a981183f0561802d77c9c97f"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor answer an old dispute, and loses. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every state submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0xd6543e03e3b1518f083daa7ec99beba6c718ffac) holds 3,725 DAI; no dispute is open, nothing is exitable, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105…0476. alice (0xe688…a910) and bob (0x40e6…8574) are set once in setup. The withdraw in block 12,312,838 succeeded and its two signatures recover to alice and bob; 11,000 DAI was paid out in all and alice deposited none. The channel holds 3,725.11 DAI and no ETH. alice has sent nothing since block 16,000,000 (nonce 6,244); bob never sent a transaction. withdraw (CMCWithdraw.sol 52-99) and disputeChannel (CMCAdjudicator.sol 85-122, 343-359) require checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch. exit pays only amounts registered by defundChannel or defundTransfer, which need a stored dispute's defund phase. Under EIP-8151 a participant with real code recovers to nothing, so withdraw and disputeChannel revert for every state it signed, including the newer state the other holds off chain.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol 13-19) only compares the recovered address.
- Ruled out: a way out without both signatures: nothing is exitable for either; no owner, admin, rescue or upgrade function.
- Ruled out: taken back without migrating: no dispute is stored, so no timeout ran and none lapsed; an older state can be answered with a newer co-signed one.
- Ruled out: an unused implementation: this clone has its own participants and balance.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is listed.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: other copies: the other clones are separate channels; none was read here.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: rated INFORMATIONAL instead of CRITICAL, as a migration notice: nothing on chain records a state or withdrawal newer than the 2021 one, so no signature another party can still present is voided and only the holder's own act is lost. Confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-11: rule #1764 checks added (each received token; no sweep); no claim changed.
- 2026-12-19: #3673: re-read under the lead's ruling on this channel family; rated CRITICAL like its 18 siblings.
