---
id: channelmastercopy-b86da47e-signature-rechecked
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
  address: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 1860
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
  - evidence-1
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
  code: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105...0476: no upgrade function'
  for:
  - action
  - justification
  - what
- id: alice
  call: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688...a910
  for:
  - what
- id: bob
  call: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  fn: getBob()(address)
  is: '0xbe7a09ad796b113907f43a9b9c785334fadcd4f0'
  says: the second participant (bob) is 0xbe7a...d4f0
  for:
  - what
- id: slot-alice
  storage: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: slot 1 holds alice's address
  for:
  - evidence-2
- id: slot-bob
  storage: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  slot: 2
  is: '0x000000000000000000000000be7a09ad796b113907f43a9b9c785334fadcd4f0'
  says: slot 2 holds bob's address
  for:
  - evidence-2
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0xbe7a09ad796b113907f43a9b9c785334fadcd4f0'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: '1860497791840000000000'
  says: the channel holds 1,860.50 DAI
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and no dispute phase is set: no dispute is open, and none was ever stored'
  for:
  - evidence-3
  - what
- id: no-exit-alice
  call: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - evidence-3
- id: no-exit-bob
  call: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xbe7a09ad796b113907f43a9b9c785334fadcd4f0'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - evidence-3
- id: out
  call: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '4409632337282058000000'
  says: the channel has transferred out 4,409.63 DAI
  for:
  - notes
- id: deposits-bob
  call: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '6270130129122058000000'
  says: the code counts 6,270.13 DAI as bob's deposits
  for:
  - notes
- id: deposits-alice
  call: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: 0
  says: the code counts no DAI as deposited through depositAlice
  for:
  - notes
- id: last-wd
  tx: '0x3512a9dcd7b9f00ff913427b02d1e44b188a370ae83be8482f0720ef9e7cf043'
  to: '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  ok: true
  says: a transaction to this channel in block 12,560,528 succeeded
  for:
  - evidence-2
  - what
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf08bf0b59360b4691ffb1a5afd0f830871143ae04cb1f94e52032b9b80c24913000000000000000000000000000000000000000000000000000000000000001b8e64635545cc04cd4fbac59e559b18d810a9b28438ec60ae26e4767fb09d08220fa8054e1020eb7061fa6ac469223c482e81dab02067126dbeb2f0c42d65815e'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: one signature over a digest recovers to alice
  for:
  - evidence-2
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf08bf0b59360b4691ffb1a5afd0f830871143ae04cb1f94e52032b9b80c24913000000000000000000000000000000000000000000000000000000000000001cefab16528fa2a32b34476de3e161ad0218dbd7b6086f9318bf63b95bcf3eee785cac5850ef20c27a73595dbc784bb7cfaf4c829d447e110a0c139a725bb430b7'
  is: '0x000000000000000000000000be7a09ad796b113907f43a9b9c785334fadcd4f0'
  says: a second signature on the same digest recovers to bob
  for:
  - evidence-2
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
  nonce: '0xbe7a09ad796b113907f43a9b9c785334fadcd4f0'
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
- id: tok-070c0147
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: '0'
  says: the channel's balance of token (070c0147) is 0 raw
  for:
  - notes
- id: tok-1114c488
  call: '0x1114c48879386b3cd9e3ffb6a408a23eaaf81642'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: '3999990000'
  says: the channel's balance of token (1114c488) is 3999990000
    raw
  for:
  - notes
- id: tok-6545b409
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: '0'
  says: the channel's balance of token (6545b409) is 0 raw
  for:
  - notes
- id: tok-7cd6143b
  call: '0x7cd6143b8781dc7e0667e50db02eb6539799722f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: '40000000'
  says: the channel's balance of token (7cd6143b) is 40000000
    raw
  for:
  - notes
- id: tok-d3e8695d
  call: '0xd3e8695d2bef061eab38b5ef526c0f714108119c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: '10000000000000'
  says: the channel's balance of token (d3e8695d) is 10000000000000
    raw
  for:
  - notes
- id: tok-d5b0bd07
  call: '0xd5b0bd07864c0aacc3b6cd5e63c68c62c0f263d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: '4800000'
  says: the channel's balance of token (d5b0bd07) is 4800000
    raw
  for:
  - notes
- id: tok-f5b2c59f
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  is: '0'
  says: the channel's balance of token (f5b2c59f) is 0 raw
  for:
  - notes
- id: nft-330b9379-0
  call: '0x330b937987f682380782a10df205629910cc0dfa'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 330b9379 id 0 is 0
  for:
  - notes
- id: nft-36f047ed-0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 36f047ed id 0 is 0
  for:
  - notes
- id: nft-61d5e0d1-0
  call: '0x61d5e0d1d12e33cfe2d72b01a40073b26739d01f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 61d5e0d1 id 0 is 0
  for:
  - notes
- id: nft-a9939a63-0
  call: '0xa9939a637f4e536c86f566152eec7acc8af21979'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 a9939a63 id 0 is 0
  for:
  - notes
- id: nft-afa83e2a-1
  call: '0xafa83e2af808d5dfded18bd39767f28ca379c696'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xb86da47ecfdaae084c282830f51e2403b1597c7c'
  - '1'
  is: '1'
  says: the channel's balance of ERC-1155 afa83e2a id 1 is 1
  for:
  - notes
- id: no-owner
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: owner()
  absent: true
  says: 'the mastercopy the clone runs has no owner() selector'
  for:
  - notes
- id: no-transferownership
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferOwnership(address)
  absent: true
  says: 'the mastercopy the clone runs has no transferOwnership(address) selector'
  for:
  - notes
- id: no-transferanyerc20toke
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: 'the mastercopy the clone runs has no transferAnyERC20Token(address,uint256) selector'
  for:
  - notes
- id: no-withdraw
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: withdraw()
  absent: true
  says: 'the mastercopy the clone runs has no withdraw() selector'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need ECDSA sigs of both stored participants (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); exit needs a dispute; getChannelDispute is zero: live, no update path"
  claims: "3755e5dcfdc6bd3a7cf133295bba7dc9e598d3725cd34dc1506c0b3e528adb34"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need the two stored participants' ECDSA signatures; no dispute stored, nothing exitable, 1,860.50 DAI held; the latest withdrawal's signatures recover to both; no upgrade path"
  claims: "6abc88513a77584b315c56269447406969711cec05f1d81eb3388e0b5afa4b8f"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "856f4fc1cefec07316795816547a10d1b8f39e82006419a31e3e438947f0a112"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358), no ERC-1271; fixed clone; node: no dispute, 1,860.50 DAI"
  claims: "3f377659b95b353a5238927c559a1106fc341e97a7db64da95ffe0d2fc871911"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "f969303bc5a48108401c04be1aae9642b241ddcd803b5a09c055122d320df64a"
related: []
---

## What happens

This channel pays out only when both participants sign with ECDSA. If one account takes real code, no withdrawal or dispute passes and the other loses. Neither amended rule helps: only the migrated one's own code could vouch, which the other cannot make it do; warming changes only the price.

## Evidence

- [withdraw and disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) need ECDSA signatures of both participants; an account with real code is never asked itself.
- A [transaction](https://etherscan.io/tx/0x3512a9dcd7b9f00ff913427b02d1e44b188a370ae83be8482f0720ef9e7cf043) to the channel succeeded. Two signatures over one digest recover to both stored participants.
- The [channel](https://etherscan.io/address/0xb86da47ecfdaae084c282830f51e2403b1597c7c) holds 1,860 DAI; no dispute is open, no DAI is registered for exit, and both participants are accounts without code.

## Reviewer notes

### Mechanism

The address is a 45-byte clone delegating to ChannelMastercopy 0xd105b6b4...0476. alice (0xe688...a910) and bob (0xbe7a...d4f0) are set once in setup (CMCCore.sol line 44) and stored in slots 1 and 2; nothing replaces them. withdraw (CMCWithdraw.sol lines 52-83) and disputeChannel (CMCAdjudicator.sol lines 85-122) each require checkSignature for alice and for bob: ECDSA only, no ERC-1271 branch. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing, so withdraw and disputeChannel revert on its signature. At the block: getChannelDispute is all zero (no dispute was ever stored, so none lapsed), no DAI is exitable, 4,409.63 DAI has gone out and 1,860.50 DAI is held; the code counts 6,270.13 DAI as bob's deposits and none as deposited through depositAlice. A transaction in block 12,560,528 succeeded. Two signatures over one digest recover, through the precompile, to the stored alice and bob.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol lines 13-19) only compares the ECDSA-recovered address; no ERC-1271 call, no code-size branch.
- Ruled out: a way out without both signatures: exit pays only registered amounts, no DAI is registered for either participant, and no dispute is stored; the mastercopy has no owner(), transferOwnership, transferAnyERC20Token or withdraw() selector.
- Ruled out: the signer taking back what the other relies on: alice alone cannot withdraw, and a dispute she opens on an older state can be answered by bob's newer co-signed state before the defund phase (CMCAdjudicator.sol lines 96-103); no dispute is open now.
- Ruled out: an unused implementation: this is a clone with its own state; the mastercopy refuses direct calls (ONLY_VIA_PROXY).
- Ruled out: a failure with nobody migrating: the recovery forwards all gas (GAS, STATICCALL).
- Ruled out: value: the DAI is this address's own; the other clones were not read.
- Ruled out: an unsigned way out: the mastercopy has no owner or sweep selector. Assets read: DAI, ETH, seven other tokens and five ERC-1155 ids.
- Ruled out: whose money: the source calls both participants users who deposit (check whose).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
