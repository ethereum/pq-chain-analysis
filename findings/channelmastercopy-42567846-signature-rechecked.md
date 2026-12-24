---
id: channelmastercopy-42567846-signature-rechecked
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
  address: '0x42567846e7a813c05814df871da769b2d217d38d'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 5681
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
  code: '0x42567846e7a813c05814df871da769b2d217d38d'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x42567846e7a813c05814df871da769b2d217d38d'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x42567846e7a813c05814df871da769b2d217d38d'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688…a910
  for:
  - evidence-3
- id: bob
  call: '0x42567846e7a813c05814df871da769b2d217d38d'
  fn: getBob()(address)
  is: '0x75ddea059bccc3fcfc193d992afc14ebb49c1e9f'
  says: the second participant (bob) is 0x75dd…1e9f
  for:
  - evidence-3
- id: alice-slot
  storage: '0x42567846e7a813c05814df871da769b2d217d38d'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: storage slot 1 holds alice
  for:
  - notes
- id: bob-slot
  storage: '0x42567846e7a813c05814df871da769b2d217d38d'
  slot: 2
  is: '0x00000000000000000000000075ddea059bccc3fcfc193d992afc14ebb49c1e9f'
  says: storage slot 2 holds bob
  for:
  - notes
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x75ddea059bccc3fcfc193d992afc14ebb49c1e9f'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '5684106594942018120089'
  says: the channel holds 5,684.10 DAI
  for:
  - evidence-3
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '41375000000000000000'
  says: the channel also holds 41.375 MANA, a token without an on-chain price here
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x42567846e7a813c05814df871da769b2d217d38d'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and no dispute phase is set: no dispute was ever opened'
  for:
  - evidence-3
  - what
- id: no-exit-alice
  call: '0x42567846e7a813c05814df871da769b2d217d38d'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0x42567846e7a813c05814df871da769b2d217d38d'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x75ddea059bccc3fcfc193d992afc14ebb49c1e9f'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - notes
- id: out
  call: '0x42567846e7a813c05814df871da769b2d217d38d'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '48623664699393275186698'
  says: the channel has transferred out 48,623.66 DAI
  for:
  - notes
- id: deposits-alice
  call: '0x42567846e7a813c05814df871da769b2d217d38d'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '10645497481820646303780'
  says: alice deposited 10,645.49 DAI through depositAlice
  for:
  - notes
- id: deposits-bob
  call: '0x42567846e7a813c05814df871da769b2d217d38d'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '43662273812514647003007'
  says: the code counts 43,662.27 DAI as bob's deposits
  for:
  - notes
- id: last-withdraw
  tx: '0xec4f4fbfb97b1b6a9d00fc416070a56762eb2c129a22c8d8336d093e786d3946'
  to: '0x42567846e7a813c05814df871da769b2d217d38d'
  ok: true
  says: a withdraw to this channel in block 12,590,037 succeeded
  for:
  - notes
- id: sig-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x8af19024919cef7d4cd035dc99b371055ee2ac9f9e9b4bfd78f1d5a794c4ede4000000000000000000000000000000000000000000000000000000000000001b71819b4a6e0f12bc8ecaddc67823fb01f6322383588c8e21322ad2ffa4b923d7066ea6abc0baad89a6c872c5990419ed39257b310ac0aea1af5dd20c333325e2'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first signature of the withdraw in block 12,590,037, on its Vector-prefixed withdraw commitment, recovers to alice
  for:
  - notes
- id: sig-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x8af19024919cef7d4cd035dc99b371055ee2ac9f9e9b4bfd78f1d5a794c4ede4000000000000000000000000000000000000000000000000000000000000001b1eab05418ba42b2102102a87c12a330df9e1163461001688c60c424ad1e212431658351f88ba51209a633168bcc9babe92f2e65e5ed4fb1a0c3039542e4ea9ea'
  is: '0x00000000000000000000000075ddea059bccc3fcfc193d992afc14ebb49c1e9f'
  says: the second signature of that withdraw recovers to bob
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
  nonce: '0x75ddea059bccc3fcfc193d992afc14ebb49c1e9f'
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
- id: tok-0f5d2fb2
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '41375000000000000000'
  says: the channel holds 41.375 MANA
  for:
  - evidence-3
  - what
  - notes
- id: tok-f5b2c59f
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-070c0147
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-cdbd4089
  call: '0xcdbd4089c2f98da715e52127680f87afdb183a2e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-7d1a6a4f
  call: '0x7d1a6a4f806a4a64ad32e7f2350e176ea6b9a1f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-6545b409
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-0598bef8
  call: '0x0598bef845934d83463ceadd8c86f0801e2ee058'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-d5b0bd07
  call: '0xd5b0bd07864c0aacc3b6cd5e63c68c62c0f263d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '4800000'
  says: the channel holds 4800000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-7cd6143b
  call: '0x7cd6143b8781dc7e0667e50db02eb6539799722f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '40000000'
  says: the channel holds 40000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-d3e8695d
  call: '0xd3e8695d2bef061eab38b5ef526c0f714108119c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  is: '100000000000000'
  says: the channel holds 100000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: nft-067af335-0
  call: '0x067af335b5b1ae26eb7acf5e3e7e09cd63dc48b2'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-afa83e2a-1
  call: '0xafa83e2af808d5dfded18bd39767f28ca379c696'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  - '1'
  is: '1'
  says: the channel holds 1 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
- id: nft-61d5e0d1-0
  call: '0x61d5e0d1d12e33cfe2d72b01a40073b26739d01f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-36f047ed-0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-1eeb1aa5-0
  call: '0x1eeb1aa56eba6aa5b86197ab5f8e82873c2b23a1'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x42567846e7a813c05814df871da769b2d217d38d'
  - '0'
  is: '1'
  says: the channel holds 1 of an unsolicited airdrop NFT (id 0) it received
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both stored participants' ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); setup-once, 45-byte clone, no dispute stored: live"
  claims: "ade5a35deff1483a8fa7b36e0a184456c7eeda12b958f738b1c37c3a2f5053f2"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need the two stored participants' ECDSA signatures; no dispute stored, 5,684.10 DAI and 41.375 MANA held; the latest withdraw succeeded with both signatures; no upgrade path"
  claims: "b9000240b489d2f2054df811421b2e12e88d30ab2607d41dabc5948bae74c4c9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both-signature ECDSA checks on withdraw and dispute, dispute nonce rule (CMCAdjudicator 99-118), no dispute stored; 5,684.10 DAI and 41.375 MANA read at the block"
  claims: "3d008768a773bde205c136ac196504688e449894481492c032f649ab3be3ab34"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both-signature checks with no ERC-1271 (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358), nonce rule at 99-118, fixed clone; no dispute stored and both keys codeless: path live"
  claims: "aad63da2569ecc3d854d322302d249d2543ef9ee6d6c448e5c2c339d9ca53434"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw 92-99, CMCAdjudicator 351-358); node: 5,684.10 DAI and 41.375 MANA held, no dispute, both keys codeless"
  claims: "3bda139c7a2216bcfab279c8daef288d7c977ba39caf86a051d01f8144c63191"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures, no dispute is open, and 5,684.10 DAI plus 41.375 MANA read at 18 decimals."
  claims: "67f3c2b45db364187a8d342eadd893a4240adac558f34faa77e022f1401d2359"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "687f0dfc1e40e20621af1995b4153706279f0af90a02a85b0d639ed883105aef"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both stored participants' ECDSA signatures (withdraw-both, dispute-both); only the signer's code can vouch and recovery forwards all gas (gas-all)"
  claims: "48d5b02774dde88a459d02ff7be9b6055b9922d428309fbfd16f54647e428162"
- who: "skylenet:T-01a29f97-f9c9-72f9-a475-263d4f685f36, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:amp -x \"Read the file {prompt} and follow its instructions exactly\" --model ef/ergo: withdraw and disputeChannel re-check both participants' ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358) with no ERC-1271; no dispute stored and both accounts codeless, so the signed path is live"
  claims: "8fed7354403b23f6af285b85e1a04013780f29c9636662b7509bcdae1cdae0c3"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor answer an old dispute, and loses. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0x42567846e7a813c05814df871da769b2d217d38d) holds 5,684.10 DAI and 41.38 MANA; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that delegates to the mastercopy 0xd105…0476. alice and bob are set once in setup (CMCCore.sol line 44); nothing replaces them. withdraw (CMCWithdraw.sol lines 52-83) and disputeChannel (CMCAdjudicator.sol lines 85-122) each require checkSignature for alice and for bob: ECDSA.recover of a prefixed digest compared with the stored address, with no ERC-1271 branch; the library reverts when the precompile returns no address. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing: withdraw and disputeChannel revert for every state it signed. If a dispute on an older state was opened before, the other's newer state is rejected and defundChannel pays by the older one. At the block the signed path is live: no dispute was ever stored (getChannelDispute all zero), no exitable DAI for either participant, 5,684.10 DAI and 41.375 MANA held, both participants are accounts without code or delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a way out without both signatures: exit pays only registered amounts; getExitableAmount(DAI) is 0 for both participants and no dispute was ever stored. The source has no owner, admin or rescue function.
- Ruled out: taken back without migrating: with no dispute open, neither participant can withdraw or dispute alone; every path needs a state both signed, so the co-signed latest state is what the other relies on.
- Ruled out: an unused implementation: this is a clone with its own participants and state; the mastercopy refuses direct calls.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is listed.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: value: 5,684.10 DAI, 41.375 MANA (unpriced here), and no ETH at the block.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM); the 41.375 MANA added to the named holdings.
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received, and absent owner and sweep selectors on the mastercopy; it also holds 41.375 MANA, now named; confirmed again by another family (DeepSeek).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
