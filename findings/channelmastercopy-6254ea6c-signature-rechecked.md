---
id: channelmastercopy-6254ea6c-signature-rechecked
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
  address: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 929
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
  code: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: no-owner
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: owner()
  absent: true
  says: the mastercopy has no owner() function
  for:
  - justification
  - what
- id: no-transfer-owner
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferOwnership(address)
  absent: true
  says: the mastercopy has no transferOwnership function
  for:
  - justification
- id: no-sweep
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: the mastercopy has no token sweep function
  for:
  - justification
  - what
- id: no-withdraw-all
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: withdraw()
  absent: true
  says: the mastercopy has no argument-free withdraw function
  for:
  - justification
  - what
- id: slot-alice
  storage: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  slot: '0x1'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: alice, stored in slot 1, is 0xe688…a910
  for:
  - evidence-2
- id: slot-bob
  storage: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  slot: '0x2'
  is: '0x00000000000000000000000049ef64238753eb0be4d85e880b3a3b51e7747f63'
  says: bob, stored in slot 2, is 0x49ef…7f63
  for:
  - evidence-2
- id: past-tx
  tx: '0xc2215f160102a2605f2b57044d8eb123a02adf377447763cc4511d1d4767d864'
  to: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  ok: true
  says: a withdraw call to this channel in block 12,827,055 succeeded
  for:
  - evidence-2
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf8d44f53d687f38f3fe607b4f919466399feb4d79040c062f1edc3e49cae1ea4000000000000000000000000000000000000000000000000000000000000001c609b921db2754dd6ab3769eb274a06d9405dff0e7d596373a466b0fd48bd1f382e4c6a11ad66d53d1ed832ef694d2beecacb7e3488b22aadf020de5552c62366'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the withdrawal's first signature over its Vector digest recovers to alice
  for:
  - evidence-2
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf8d44f53d687f38f3fe607b4f919466399feb4d79040c062f1edc3e49cae1ea4000000000000000000000000000000000000000000000000000000000000001b811691aba06594c554545219155705bb6ab46ed70dadc45c31f04a8c6973158f5d164052c7864460e719f6dca517994d0ebdf4f3bc37601b31d6ad763d623a93'
  is: '0x00000000000000000000000049ef64238753eb0be4d85e880b3a3b51e7747f63'
  says: the withdrawal's second signature over its Vector digest recovers to bob
  for:
  - evidence-2
- id: dai-out
  call: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '300000000000000000000'
  says: the channel has transferred out 300 DAI in all
  for:
  - evidence-2
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x49ef64238753eb0be4d85e880b3a3b51e7747f63'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: alice-nonce-then
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  at: 16000000
  says: alice had sent 6,244 transactions by block 16,000,000
  for:
  - notes
- id: alice-nonce
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  says: alice has sent nothing since block 16,000,000
  for:
  - notes
- id: bob-nonce
  nonce: '0x49ef64238753eb0be4d85e880b3a3b51e7747f63'
  is: 0
  says: bob has never sent a transaction
  for:
  - notes
- id: no-dispute
  call: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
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
- id: exit-dai-alice
  call: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - what
- id: exit-dai-bob
  call: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x49ef64238753eb0be4d85e880b3a3b51e7747f63'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - what
- id: exit-mana-alice
  call: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no MANA registered as exitable
  for:
  - what
- id: exit-mana-bob
  call: '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  - '0x49ef64238753eb0be4d85e880b3a3b51e7747f63'
  is: 0
  says: bob has no MANA registered as exitable
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  is: '929803000000000000000'
  says: the channel holds 929.80 DAI
  for:
  - evidence-3
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  is: '1623965000000000000000'
  says: the channel holds 1,623.96 MANA
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: spam-1
  call: '0xf660870bd38d106e61f0d3539ed25b1320bc90e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  is: '1000000000000000000'
  says: the channel holds 1 unit of an airdropped spam token
  for:
  - notes
- id: spam-2
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  is: 0
  says: the channel holds none of the mdai.io spam token
  for:
  - notes
- id: spam-3
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  is: 0
  says: the channel holds none of the asdai spam token
  for:
  - notes
- id: spam-4
  call: '0x1114c48879386b3cd9e3ffb6a408a23eaaf81642'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  is: '3999990000'
  says: the channel holds a spam rewards token
  for:
  - notes
- id: spam-5
  call: '0xd3e8695d2bef061eab38b5ef526c0f714108119c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  is: '10000000000000'
  says: the channel holds a dust amount of the YFIVE spam token
  for:
  - notes
- id: spam1155-1
  call: '0x61d5e0d1d12e33cfe2d72b01a40073b26739d01f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  - 0
  is: 0
  says: the channel holds none of this spam ERC-1155
  for:
  - notes
- id: spam1155-2
  call: '0xdd130892224be68028bf6590c288c3bf6ac253f1'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  - 0
  is: 0
  says: the channel holds none of this spam ERC-1155
  for:
  - notes
- id: spam1155-3
  call: '0x6e77e101ac73466157f4330abc9b5a26781ad5fd'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  - 0
  is: 0
  says: the channel holds none of this spam ERC-1155
  for:
  - notes
- id: spam1155-4
  call: '0x6a8735a993c8217b748ee35056594dd62c3e806a'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9'
  - 0
  is: 1
  says: the channel holds one unit of this spam ERC-1155
  for:
  - notes
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: 'the mastercopy''s call to the recovery forwards all gas (GAS, STATICCALL): no constant amount'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (CMCWithdraw.sol:92-99) and disputeChannel (CMCAdjudicator.sol:351-358) need both ECDSA sigs, no ERC-1271; getChannelDispute all zero, no exitable: path live"
  claims: "54a08a800a1d32ba2b64a3f56b09da7f6155a9b7385b1e53155f02f4184020f1"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel both need the two stored participants' ECDSA signatures; no dispute stored, 929.80 DAI and 1,623.96 MANA held at the block; fixed clone, no owner or sweep"
  claims: "9b7416877efb648255789f494ae29ef9ba899ed88379b7c85b3328de7ecda553"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "836fbb0f419266ed877109f3ac95d35292e1a96effe136dc82f7b42eb599cf1a"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both-signature ECDSA checks (withdraw-both, dispute-both), no dispute or exitable DAI/MANA, no owner or sweep selectors; vouch is the signer's own code alone and gas-all rules out fixed gas"
  claims: "b88cb8da684191f0db3d8909af056a2a80facb53b758d6c664a404539d0d4858"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "5acb4c2cc55bc4a21d85b697bf1859f24830caf0978f60c8b9437efa1f5a001e"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor dispute, and loses; there is no owner sweep. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- A [withdrawal](https://etherscan.io/tx/0xc2215f160102a2605f2b57044d8eb123a02adf377447763cc4511d1d4767d864) carried signatures that recover to the two stored participants.
- The [channel](https://etherscan.io/address/0x6254ea6c1bf835ee2cd55d98659ad705dc818aa9) holds 929.80 DAI and 1,623.96 MANA; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone delegating to ChannelMastercopy 0xd105…0476. alice (slot 1, 0xe688…a910) and bob (slot 2, 0x49ef…7f63) are set once in setup; nothing replaces them. withdraw (CMCWithdraw 52-99) and disputeChannel (CMCAdjudicator 85-122, 343-358) require checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch; OZ ECDSA reverts on a zero recovery. exit pays only amounts registered by defundChannel/defundTransfer, which need a stored dispute and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing, so every withdrawal and dispute it signed reverts, and a newer co-signed state or withdrawal held by the other is void. At the block: getChannelDispute all zero (no dispute ever stored), nothing exitable, no guard besides the signatures, so the signed path is live. Withdrawal tx 0xc221…d864 (block 12,827,055): its two signatures, over the digest rebuilt from its calldata, recover through the precompile to alice and bob.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: An ERC-1271 or code-size path: checkSignature (LibChannelCrypto 13-19) only compares the recovered address.
- Ruled out: Another exit: exitable amounts are 0 for both parties in DAI and MANA; the mastercopy has no owner(), transferOwnership, transferAnyERC20Token or withdraw() selector; the clone has no upgrade.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: Taken back: neither party can void the other's co-signed state alone; every dispute needs both signatures, and no dispute was ever opened.
- Ruled out: A fault with nobody migrating: the recovery forwards all gas (gas-all).
- Ruled out: Keys: alice's nonce is 6,244 at block 16,000,000 and at the block; bob has never sent a transaction (presumed live). Other clones of this code were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
