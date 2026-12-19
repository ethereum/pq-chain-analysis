---
id: channelmastercopy-e264811b-signature-rechecked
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
  address: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 6494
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
  code: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: slot-alice
  storage: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the stored first participant (alice) is 0xe688…a910
  for:
  - evidence-3
- id: slot-bob
  storage: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  slot: 2
  is: '0x000000000000000000000000fd78107f1704c497c69031ae4c5ffc6015396e29'
  says: the stored second participant (bob) is 0xfd78…6e29
  for:
  - evidence-3
- id: last-tx
  tx: '0x8fbd0fef49b99614115e49ff9392b42a310fc903a1915b6580858fbee38191cd'
  to: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  ok: true
  says: a transaction to this channel in block 12,822,476 succeeded
  for:
  - evidence-3
- id: wd-done
  call: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  fn: getWithdrawalTransactionRecord((address,address,address,uint256,uint256,address,bytes))(bool)
  args:
  - - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
    - '0xdac17f958d2ee523a2206206994597c13d831ec7'
    - '0x57a243c0df4c30efc64d7a4e94720b36d766fa3f'
    - 9900000000
    - 46
    - '0x0000000000000000000000000000000000000000'
    - 0x
  is: true
  says: a withdrawal of 9,900 USDT with nonce 46 is recorded as executed
  for:
  - evidence-3
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0xea91b80d9683f8c5d6ab31982db34bc6f9890badd54822f117eddb7c9241e03e000000000000000000000000000000000000000000000000000000000000001c616fc856c3602aeea951976b29eb80b732f517dcafbc57be32f3b53002e144c253581717e8d08db79b2ee0f06ab20d6b6640dbf8323569c9ad75e4c10a7c86e5'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: one signature over digest 0xea91…e03e recovers to the stored alice
  for:
  - evidence-3
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0xea91b80d9683f8c5d6ab31982db34bc6f9890badd54822f117eddb7c9241e03e000000000000000000000000000000000000000000000000000000000000001c2992dd77cd620e39f3f49de5223026a0807e5535aef1c9dd630425d1e192dbc35d63a281a99026f0e4aba67f8e3ae7e2ca4e22129fbc0a58c9cc85519ddc147f'
  is: '0x000000000000000000000000fd78107f1704c497c69031ae4c5ffc6015396e29'
  says: a second signature over the same digest recovers to the stored bob
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0xfd78107f1704c497c69031ae4c5ffc6015396e29'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  is: '6500000000'
  says: the channel holds 6,500 USDT
  for:
  - evidence-3
  - what
- id: tusd
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  is: '100000000000000'
  says: the channel holds 0.0001 TUSD
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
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
  call: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no USDT registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xfd78107f1704c497c69031ae4c5ffc6015396e29'
  is: 0
  says: bob has no USDT registered as exitable
  for:
  - notes
- id: out
  call: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '19900000000'
  says: the channel has transferred out 19,900 USDT
  for:
  - notes
- id: deposits-alice
  call: '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: the code counts no USDT as deposited through depositAlice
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
  nonce: '0xfd78107f1704c497c69031ae4c5ffc6015396e29'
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
- id: tok-cdc94877
  call: '0xcdc94877e4164d2e915fc5e8310155d661a995f1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  is: '0'
  says: the channel holds none of this token
  for:
  - notes
- id: tok-7a6b87d7
  call: '0x7a6b87d7a874fce4c2d923b09c0e09e4936bcf57'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  is: '7000'
  says: the channel holds 7000 raw units of this token
  for:
  - notes
- id: tok-d3e8695d
  call: '0xd3e8695d2bef061eab38b5ef526c0f714108119c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  is: '100000000000000'
  says: the channel holds 100000000000000 raw units of this token
  for:
  - notes
- id: tok-877aa7ad
  call: '0x877aa7ad109c37e2c6fb4c6920c06c9772a7169b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  is: '3876230000000000000000'
  says: the channel holds 3876230000000000000000 raw units of this token
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  is: '90000000000000'
  says: the channel holds 90000000000000 raw units of this token
  for:
  - notes
- id: nft-da59969d-0
  call: '0xda59969df77197254009dd0b8e6a17171e58f2cb'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  - '0'
  is: '0'
  says: the channel holds 0 of this contract's token id 0
  for:
  - notes
- id: nft-ebfbc901-0
  call: '0xebfbc901c9e4c1207c8ce63e9e2b04b2e6f3bfbd'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xe264811b1816bf6cf3a5d9d4ce9768e7a5e90f85'
  - '0'
  is: '0'
  says: the channel holds 0 of this contract's token id 0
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (CMCWithdraw.sol 92-99) and disputeChannel (CMCAdjudicator.sol 351-358) require ECDSA recovery of both stored participants; getChannelDispute all zero shows the path dormant but open"
  claims: "5757389e0952216611ca6dec1d8973a0c054ab9fddcfe923b38739122c135614"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need the stored participants' ECDSA signatures; no dispute stored, 6,500 USDT held; the latest call was a withdraw whose signatures recover to both; fixed clone"
  claims: "36054c692eaefa9278774ef5f7466296c7cb88b66dab3d61b2522d87b0677791"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw 92-99, CMCAdjudicator 351-358); node: 6,500 USDT held, no dispute stored, both keys codeless"
  claims: "84e90e65f427326cea50aa40c2502121d5c6f0fc28dec20b2153f2c0ed21a63c"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "0d52624d30c34f9f931fcad816544459da01c42a755d7c33e7b649bd38b15d54"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); withdraw has no window; node: no dispute, 6,500 USDT held"
  claims: "4a797a7ccb55de7512dba1cdcc7527a5aaaf36daaa7d0f89df951f75c4a27f56"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "0022f8f1dafe004978a76b4fa670f0dcf053cc802e105c1be11b0639170f4e05"
related: []
---

## What happens

This channel pays out only when both participants sign with ECDSA. If one account takes real code, no withdrawal or new dispute passes and the other loses. Neither amended rule helps: only the migrated one's own code could vouch, which the other cannot make it do; warming changes only the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so a newer one cannot replace an old one once a signer has real code.
- A [transaction](https://etherscan.io/tx/0x8fbd0fef49b99614115e49ff9392b42a310fc903a1915b6580858fbee38191cd) to the channel succeeded. Two signatures over one digest recover to both participants; the channel holds 6,500 USDT, no dispute is open, and both are accounts without code.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of ChannelMastercopy 0xd105…0476. alice (slot 1) and bob (slot 2) are set once in setup (CMCCore.sol line 44). withdraw (CMCWithdraw.sol 52-83) and disputeChannel (CMCAdjudicator.sol 85-122) require LibChannelCrypto.checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch. Funds otherwise leave only by exit, which pays amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing, so withdraw and disputeChannel revert on its signature; a dispute opened on an older state before that cannot be answered with the newer one, and defundChannel pays by the older. At the block: no dispute stored (getChannelDispute all zero, so the path is dormant but open: withdraw has no window, disputeChannel needs only a nonce above 0), 6,500 USDT and 0.0001 TUSD held, 19,900 USDT already transferred out, no exitable USDT for either party. Tx 0x8fbd…91cd to the channel succeeded in block 12,822,476. Two signatures over one digest recover to alice 0xe688…a910 and bob 0xfd78…6e29, matching slots 1 and 2. A withdrawal of 9,900 USDT with nonce 46 is recorded as executed.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol 13-19) only compares the ECDSA-recovered address; no ERC-1271 call.
- Ruled out: a way out without both signatures: exit pays only registered amounts, and no USDT is registered for either participant; the mastercopy has no owner(), transferOwnership, transferAnyERC20Token or withdraw() selector.
- Ruled out: the signer taking the balance back alone without migrating: no dispute is open, and a dispute on an older co-signed state can be answered by the other with a newer one (nonce rule, lines 99-103).
- Ruled out: an unused implementation: this clone has its own participants and state; the mastercopy refuses direct calls. Other clones were not read here.
- Ruled out: a failure with nobody migrating: the mastercopy's recovery forwards all gas (gas-all).
- Ruled out: whose money: the source calls both participants users who deposit (check whose).
- Ruled out: use: alice's nonce is 6,244 at block 16,000,000 and at the block; bob's is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-11: rule #1764 checks added (each received token; no sweep); no claim changed.
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
