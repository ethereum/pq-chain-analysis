---
id: channelmastercopy-3e8a3b7a-signature-rechecked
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
  address: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  name: ChannelMastercopy
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 6267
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
- id: clone
  code: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688…a910
  for:
  - evidence-3
- id: bob
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getBob()(address)
  is: '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  says: the second participant (bob) is 0x11ab…7cd0
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '6222380581'
  says: the channel holds 6,222.38 USDT
  for:
  - evidence-3
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '3444295270796744247391'
  says: the channel holds 3,444.30 MANA
  for:
  - evidence-3
  - what
- id: usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '100000000000000'
  says: the channel holds 0.0001 USDtb
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '50474459411817134328'
  says: the channel also holds 50.47 DAI
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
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
- id: no-exit-alice-usdt
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no USDT registered as exitable
  for:
  - notes
- id: no-exit-bob-usdt
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  is: 0
  says: bob has no USDT registered as exitable
  for:
  - notes
- id: no-exit-alice-mana
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no MANA registered as exitable
  for:
  - notes
- id: no-exit-bob-mana
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  - '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  is: 0
  says: bob has no MANA registered as exitable
  for:
  - notes
- id: deposits-alice-usdt
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '185940160'
  says: alice deposited 185.94 USDT through depositAlice
  for:
  - notes
- id: deposits-alice-mana
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  is: '787622127630293646954'
  says: alice deposited 787.62 MANA through depositAlice
  for:
  - notes
- id: alice-nonce
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  says: alice's account has sent 6,244 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: last-withdraw
  tx: '0xb7c3480a3c780a0a5bd26d11ab5d03c9c66ca5cf34f7e24027b9bdd3ad6bdd27'
  to: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  ok: true
  says: a transaction to this channel in block 13,010,559 succeeded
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
- id: tok-6b175474
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '50474459411817134328'
  says: the channel holds 50.474459411817134328 DAI
  for:
  - evidence-3
  - what
  - notes
- id: tok-f660870b
  call: '0xf660870bd38d106e61f0d3539ed25b1320bc90e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '1000000000000000000'
  says: the channel holds 1000000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-38715ab4
  call: '0x38715ab4b9d4e00890773d7338d94778b0dfc0a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-cdc94877
  call: '0xcdc94877e4164d2e915fc5e8310155d661a995f1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-ba89375b
  call: '0xba89375bae9b3de92442e9c037d4303a6e4fb086'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-7a6b87d7
  call: '0x7a6b87d7a874fce4c2d923b09c0e09e4936bcf57'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '7000'
  says: the channel holds 7000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-4ffe125e
  call: '0x4ffe125e0b56f4dc67bf4ce1b42d47ecc1b07eb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '5000000000'
  says: the channel holds 5000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '100000000000000'
  says: the channel holds 100000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-b4fb2fd9
  call: '0xb4fb2fd9c8786d3475a30e99934eb33bc4f89711'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '3876230000000000000000'
  says: the channel holds 3876230000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: nft-3b3486ce-1
  call: '0x3b3486ced2a6a2459392cb1f345ab786f8a5bdf1'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  - '1'
  is: '1'
  says: the channel holds 1 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
- id: nft-49818237-0
  call: '0x49818237ad1bc66c821b658b08f107de82cf01bf'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-5a9c7632-0
  call: '0x5a9c7632ad1d33cc68bf0b2632e444d964da57e2'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-5ae0a71d-0
  call: '0x5ae0a71de779f62fb232e9665a1e7abd5d1fd1cb'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-ebfbc901-0
  call: '0xebfbc901c9e4c1207c8ce63e9e2b04b2e6f3bfbd'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-6eec84f7-0
  call: '0x6eec84f75f0897b85a3717b868aeb212de8b2f8e'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel require ECDSA recovery of both stored participants (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); no dispute stored, keys codeless: path live"
  claims: "b98f5f8fbd200d702bf033d45e622c4022aef7b956cd7cae31470d80f906f03a"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel both need the two stored participants' ECDSA signatures; no dispute stored, nothing exitable, 6,222.38 USDT, 3,444.30 MANA and 50.47 DAI held at the block; fixed clone"
  claims: "dda48506f2a675ff5091942a99e535db1bb5e6688f7cc3a968de88c8499a4545"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both-signature ECDSA checks on withdraw and dispute, no dispute stored, no owner or sweep selector; USDT, MANA, DAI and USDtb balances all read at the block"
  claims: "73232ebb6175978e1f5946f878f3ba5718cc2c55bee556e4975954d5318fe17b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures with no ERC-1271 (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); fixed clone, no dispute, both keys codeless: path live"
  claims: "1557fb74fb35c47dc667b20c7cfd7aa828ae8571998f902aa8c072e24a4df251"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw 92-99, CMCAdjudicator 351-358); node: 6,222.38 USDT, 3,444.30 MANA, 50.47 DAI held, no dispute, both keys codeless"
  claims: "93a51f9b55876cb875b9defe87e7c2f66ec9490bc9fc653d430c6b94f25b3824"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures, no dispute is open, and 6,222.38 USDT, 3,444.30 MANA and 50.47 DAI read at their decimals."
  claims: "8f77aa88381b2ce112f4093acbcb34171e88611eedf2d13b4bd2c4472a427d5d"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "a60102362cf1bfec95cb94ea937d3bab0c544e65a732ada6fb398712e4393a80"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New clause holds: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol 92-99, CMCAdjudicator.sol 351-358), the other cannot make the signer vouch, gas-all; cuts drop unread facts"
  claims: "00fa1489c7d66469e2c39cebbfe3de313714d7e913dee1c64af4439fe626062d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "caeb942f385e92ec6703a05c81c8ba3f2e86fffeb334d518f96b149ccdba3209"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor enforce the last balance both signed. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so no state passes once a signer has real code.
- The [channel](https://etherscan.io/address/0x3e8a3b7affb52b7941c96c526347936e2c22162f) holds 6,222.38 USDT, 3,444.30 MANA and 50.47 DAI; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that delegates to ChannelMastercopy 0xd105b6b4…0476. alice and bob are set once in setup (CMCCore.sol line 44); nothing replaces them. withdraw (CMCWithdraw.sol lines 52-99) and disputeChannel (CMCAdjudicator.sol lines 85-122, 351-358) each require checkSignature for alice and bob: ECDSA.recover of a prefixed digest compared with the stored address, with no ERC-1271 branch; ECDSA reverts when the precompile returns no address. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing, so withdraw and disputeChannel revert for every state it signed, and the other's co-signed latest balance can no longer be enforced. At the block no dispute was ever stored (getChannelDispute all zero), nothing is exitable in USDT or MANA, and the channel holds 6,222.38 USDT, 3,444.30 MANA, 50.47 DAI and 0.0001 USDtb. The signed path is live: both keys are accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a way out without signatures: exit pays only registered amounts; getExitableAmount is 0 for both participants in USDT and MANA, and getChannelDispute is all zero, so no dispute ever ran or lapsed here. The source has no owner, admin or rescue function.
- Ruled out: taken back without migrating: neither participant can withdraw or defund alone; disputeChannel needs both signatures and a higher nonce replaces a stored state, so the holder of the latest co-signed state can still answer an old one today.
- Ruled out: an unused implementation: this is a clone with its own participants and balances; the mastercopy reverts ONLY_VIA_PROXY.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is listed.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM); the 50.47 DAI added to the named holdings.
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received, and absent owner and sweep selectors on the mastercopy; it also holds 50.47 DAI, now named; confirmed again by another family (DeepSeek).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
