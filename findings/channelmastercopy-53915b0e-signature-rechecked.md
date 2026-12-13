---
id: channelmastercopy-53915b0e-signature-rechecked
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
  address: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 1647
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 0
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
  code: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: slot-alice
  storage: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  slot: '0x1'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the stored first participant (alice) is 0xe688…a910
  for:
  - evidence-2
- id: slot-bob
  storage: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  slot: '0x2'
  is: '0x00000000000000000000000010cb5ad5cabe24e4814bfce688e6a4f9544a7dc8'
  says: the stored second participant (bob) is 0x10cb…7dc8
  for:
  - evidence-2
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x10cb5ad5cabe24e4814bfce688e6a4f9544a7dc8'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: last-tx
  tx: '0xcb59cee901413a8b09093bc09ec6e4e01b24a84b4a99ed53ddd9af8545c4e9e5'
  to: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  ok: true
  says: a withdraw to this channel in block 12,623,974 succeeded
  for:
  - evidence-2
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0xcfe3102d1a6587560b841b009005513447c23cd6e39621d13f87535124811e64000000000000000000000000000000000000000000000000000000000000001c14f106deae2d6ccf033e5505b0ba54348f950c2ca5468cd3a611ca31303851156db99c983c87bb470cc080582229ffdcf3a03535bfaf75bd6f41dd6ff0f2dcac'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the withdrawal's first signature, on its Vector-prefixed commitment digest, recovers to alice
  for:
  - evidence-2
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0xcfe3102d1a6587560b841b009005513447c23cd6e39621d13f87535124811e64000000000000000000000000000000000000000000000000000000000000001c2133cafb5428b8837fb733811797bec9eb3d11817920ba2b5310ea7c9af804a176c01836da288d3d11090f97f1c391e08036e0bbc352aa6eb584c7a729cfaa54'
  is: '0x00000000000000000000000010cb5ad5cabe24e4814bfce688e6a4f9544a7dc8'
  says: the withdrawal's second signature, on the same digest, recovers to bob
  for:
  - evidence-2
- id: out
  call: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  is: '24413931499927818680526'
  says: the channel has transferred out 24,413.93 MANA in all
  for:
  - evidence-2
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  is: '29906228400000000000000'
  says: the channel holds 29,906.2284 MANA
  for:
  - evidence-3
  - what
- id: mana-symbol
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: symbol()(string)
  is: MANA
  says: the token is MANA
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state, nonce or expiry is stored: no dispute was ever opened'
  for:
  - evidence-3
  - what
- id: no-exit-alice
  call: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no MANA registered as exitable
  for:
  - what
- id: no-exit-bob
  call: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  - '0x10cb5ad5cabe24e4814bfce688e6a4f9544a7dc8'
  is: 0
  says: bob has no MANA registered as exitable
  for:
  - what
- id: deposits-alice
  call: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  is: '24413931499927818680526'
  says: alice deposited 24,413.93 MANA through depositAlice
  for:
  - notes
- id: deposits-bob
  call: '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  is: '29906228400000000000000'
  says: the code counts 29,906.23 MANA as bob's deposits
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
  nonce: '0x10cb5ad5cabe24e4814bfce688e6a4f9544a7dc8'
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
- id: tok-4ffe125e
  call: '0x4ffe125e0b56f4dc67bf4ce1b42d47ecc1b07eb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  is: '5000000000'
  says: the channel's balance of a token it received (4ffe125e, an unsolicited airdrop or listed token) is 5000000000
    raw
  for:
  - notes
- id: tok-f660870b
  call: '0xf660870bd38d106e61f0d3539ed25b1320bc90e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  is: '1000000000000000000'
  says: the channel's balance of a token it received (f660870b, an unsolicited airdrop or listed token) is 1000000000000000000
    raw
  for:
  - notes
- id: nft-103743df-0
  call: '0x103743df584eb33b925668af951fb211850c0ba4'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  - '0'
  is: '1'
  says: the channel's balance of ERC-1155 103743df id 0, an unsolicited airdrop, is 1
  for:
  - notes
- id: nft-3b3486ce-1
  call: '0x3b3486ced2a6a2459392cb1f345ab786f8a5bdf1'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  - '1'
  is: '1'
  says: the channel's balance of ERC-1155 3b3486ce id 1, an unsolicited airdrop, is 1
  for:
  - notes
- id: nft-49818237-0
  call: '0x49818237ad1bc66c821b658b08f107de82cf01bf'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 49818237 id 0, an unsolicited airdrop, is 0
  for:
  - notes
- id: nft-5ae0a71d-0
  call: '0x5ae0a71de779f62fb232e9665a1e7abd5d1fd1cb'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 5ae0a71d id 0, an unsolicited airdrop, is 0
  for:
  - notes
- id: no-owner
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: owner()
  absent: true
  says: 'the mastercopy the clone runs has no owner(): no owner or sweep moves funds out'
  for:
  - notes
- id: no-transferownership
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferOwnership(address)
  absent: true
  says: 'the mastercopy the clone runs has no transferOwnership(address): no owner or sweep moves funds out'
  for:
  - notes
- id: no-transferanyerc20toke
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: 'the mastercopy the clone runs has no transferAnyERC20Token(address,uint256): no owner or sweep moves funds
    out'
  for:
  - notes
- id: no-withdraw
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: withdraw()
  absent: true
  says: 'the mastercopy the clone runs has no withdraw(): no owner or sweep moves funds out'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs (CMCWithdraw.sol 92-99, CMCAdjudicator.sol 351-358), no ERC-1271; exit needs a stored dispute, none at block; no owner/sweep"
  claims: "a9440980c80f2ddbddde2dced9a37b4c010cfe8a6f04c85bd58d67d0ff06a1ad"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need the two stored participants' ECDSA signatures; no dispute stored, nothing exitable, 29,906.23 MANA held (unpriced) at the block; fixed 45-byte clone"
  claims: "edd05aec2adf9b418ef443b5acbaa12e216b6f191a6ce6ba9933cc193f919725"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "205d499e90539e1b1ba0aede1fb9cf1148ab010714de4169082b0dd87e8ef3fc"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "2e2ebcd5ac787a9ff945881c9afd06fbb2dfd82eef33d1b6fccf537f9a8b0b7f"
related: []
---

## What happens

This two-party channel pays out only on ECDSA signatures of both participants. Once one account takes real code, no withdrawal or dispute passes, and an earlier dispute on an old balance cannot be answered: the other loses. The path is live: no dispute was ever opened and it holds 29,906 MANA.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) and disputeChannel need both participants' signatures, recovered with ECDSA; an account with real code is never asked.
- The latest [withdrawal](https://etherscan.io/tx/0xcb59cee901413a8b09093bc09ec6e4e01b24a84b4a99ed53ddd9af8545c4e9e5) carried signatures that recover to the two stored participants and paid out 24,413 MANA.
- The [channel](https://etherscan.io/address/0x53915b0e8ffd7adbc4e60334c747cdc30d6c8dc6) holds 29,906 MANA; no dispute is stored, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105b6b4…0476. alice (slot 1) and bob (slot 2) are set once in setup (CMCCore.sol 44-52). withdraw (CMCWithdraw.sol 52-99) and disputeChannel (CMCAdjudicator.sol 85-118, 343-359) require checkSignature for both: ECDSA.recover of the Vector-prefixed digest compared with the stored address, no ERC-1271 branch; recover reverts on no address. exit pays only amounts registered by defundChannel or defundTransfer, which need a state stored by disputeChannel. Under EIP-8151 a participant with real code recovers to nothing, so withdraw and disputeChannel revert for every state it signed; a dispute it opened earlier on an older state cannot be answered, and defundChannel pays by that state. At the block: dispute struct all zero (never stored), no exitable MANA, 29,906.2284 MANA held, 24,413.93 MANA paid out by the one withdrawal (nonce 25), whose two signatures recover through precompile 0x01 to the stored alice and bob.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,647 addresses run this code.
- Ruled out: an ERC-1271 or code-size path: checkSignature (LibChannelCrypto.sol 13-19) only compares the recovered address.
- Ruled out: an exit without signatures: getExitableAmount(MANA) is 0 for both; no owner, admin or rescue function.
- Ruled out: a lapsed dispute: none was ever stored, so both still hold their latest co-signed state and can dispute with it today.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas (gas-all); no replay is listed.
- Ruled out: value: MANA is unpriced in the registry, so value is 0 USD; no ETH, DAI, USDC, USDT or WETH held.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: use: alice's nonce is 6,244 at block 16,000,000 and at the block; bob has never sent a transaction (presumed live).
- Ruled out: an unsigned way out or unseen asset: balanceOf checks cover every token it received (any other non-zero ones are unsolicited airdrops); the mastercopy has no owner or sweep selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
