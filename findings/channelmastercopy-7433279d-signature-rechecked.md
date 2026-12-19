---
id: channelmastercopy-7433279d-signature-rechecked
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
  address: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 1000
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
  code: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105...0476: no upgrade function'
  for:
  - action
  - justification
  - what
- id: alice
  call: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688...a910
  for:
  - what
- id: bob
  call: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  fn: getBob()(address)
  is: '0xd19046dcb286e603f680e2861dfb81d639c843b2'
  says: the second participant (bob) is 0xd190...43b2
  for:
  - what
- id: slot-alice
  storage: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: slot 1 holds alice's address
  for:
  - evidence-2
- id: slot-bob
  storage: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  slot: 2
  is: '0x000000000000000000000000d19046dcb286e603f680e2861dfb81d639c843b2'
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
  code: '0xd19046dcb286e603f680e2861dfb81d639c843b2'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  is: '1000000000000000000000'
  says: the channel holds 1,000 DAI
  for:
  - evidence-3
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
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
  call: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - evidence-3
- id: no-exit-bob
  call: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xd19046dcb286e603f680e2861dfb81d639c843b2'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - evidence-3
- id: out
  call: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '1935989167077004658915'
  says: the channel has transferred out 1,935.99 DAI
  for:
  - notes
  - whose
- id: deposits-alice
  call: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '1935989167077004658915'
  says: alice deposited 1,935.99 DAI through depositAlice
  for:
  - notes
  - whose
- id: deposits-bob
  call: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '1000000000000000000000'
  says: the code counts 1,000 DAI as bob's deposits
  for:
  - notes
  - whose
- id: last-wd
  tx: '0xd3db59e48a490e22d4b42598d0d7850bea1e9e05bbe65a09c02acd37f161d982'
  to: '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  ok: true
  says: a withdrawal to this channel in block 12,148,979 succeeded
  for:
  - evidence-2
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0xa36d3466ba8ddbaaf284ccccf14d1095f3363826b3b3910dd0b9c3e8ffc88b9e000000000000000000000000000000000000000000000000000000000000001b34973af730871e416ef7f892fba941d0343e9e5434e63eae7ef6a3e533a9eaf1504f28abeea362114e2590d8e64e6dd4b23c8d763bd52b2b44b0c6c2aea87cf8'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the withdrawal's first signature on its channel digest recovers to alice
  for:
  - evidence-2
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0xa36d3466ba8ddbaaf284ccccf14d1095f3363826b3b3910dd0b9c3e8ffc88b9e000000000000000000000000000000000000000000000000000000000000001bbf3e7eea149979703f62ef9a502500252914485b8e6025a5270d9c3fc5d49d7d4e7115659ad87b4bf3b3752a7c1a44a757255de80e9679dac2d5a095bafe2603'
  is: '0x000000000000000000000000d19046dcb286e603f680e2861dfb81d639c843b2'
  says: the withdrawal's second signature on its channel digest recovers to bob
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
  nonce: '0xd19046dcb286e603f680e2861dfb81d639c843b2'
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
- id: tok-2dbd330b
  call: '0x2dbd330bc9b7f3a822a9173ab52172bdddcace2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  is: '10000'
  says: the channel's balance of a token a third party sent it (2dbd330b) is 10000 raw
  for:
  - what
- id: tok-7fba2056
  call: '0x7fba205673fa64ea3d2b0ad3b4daf1f7ce94ac6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  is: '3999990000'
  says: the channel's balance of a token a third party sent it (7fba2056) is 3999990000 raw
  for:
  - what
- id: tok-6545b409
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  is: '0'
  says: the channel's balance of a token a third party sent it (6545b409) is 0 raw
  for:
  - what
- id: tok-070c0147
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  is: '0'
  says: the channel's balance of a token a third party sent it (070c0147) is 0 raw
  for:
  - what
- id: tok-f5b2c59f
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  is: '0'
  says: the channel's balance of a token a third party sent it (f5b2c59f) is 0 raw
  for:
  - what
- id: nft-36f047ed-0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 36f047ed id 0, sent by a third party, is 0
  for:
  - what
- id: nft-9b6c4d59-0
  call: '0x9b6c4d59ce53c56902353a7625e3f66e74fccf62'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7433279de9ef26899816d8dbea36b6d307d31b22'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 9b6c4d59 id 0, sent by a third party, is 0
  for:
  - what
- id: no-owner
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: owner()
  absent: true
  says: 'the mastercopy the clone runs has no owner(): no owner or sweep moves funds out'
  for:
  - what
- id: no-transferownership
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferOwnership(address)
  absent: true
  says: 'the mastercopy the clone runs has no transferOwnership(address): no owner or sweep moves funds out'
  for:
  - what
- id: no-transferanyerc20token
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: 'the mastercopy the clone runs has no transferAnyERC20Token(address,uint256): no owner or sweep moves funds
    out'
  for:
  - what
- id: no-withdraw
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: withdraw()
  absent: true
  says: 'the mastercopy the clone runs has no withdraw(): no owner or sweep moves funds out'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358), no ERC-1271; clone fixed; no dispute open, 1,000 DAI held: path live"
  claims: "fdde11968b7e729ff046ee377d5dd39c4ec6b4a901dec59d978aefa9e32ead34"
- who: "skylenet:T-01a2880a-6cd6-7002-ae2d-5d9f6d66c435, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Withdraw and disputeChannel require both participants' ECDSA signatures, no ERC-1271, the clone cannot upgrade, no dispute is open, and the 1,000 DAI held is bob's deposit (users)."
  claims: "f33a65fff0aeca917e1ac13e402b9205591a9b199a5d2d4124bccc5b052e9dc2"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both signatures gate withdraw and disputeChannel; the other party loses, cannot make the signer vouch; gas-all: no fixed gas; amounts, path state and whose all checked"
  claims: "0dd87e0c05697b9c499d38e63d80ba7a1d25b1f0e9520b98c516297be92ff783"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "ddeacbac7a3522295bff376929095dc95870a5f9a7ec3902ee83f3e8bf48c42c"
related: []
---

## What happens

This two-party channel pays out only when both participants sign with ECDSA, and it cannot be upgraded. Once one account takes real code, the other loses its balance. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw and disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) need ECDSA signatures of both participants; an account with real code is never asked itself.
- A [withdrawal](https://etherscan.io/tx/0xd3db59e48a490e22d4b42598d0d7850bea1e9e05bbe65a09c02acd37f161d982) carries signatures that recover to both stored participants.
- The [channel](https://etherscan.io/address/0x7433279de9ef26899816d8dbea36b6d307d31b22) holds 1,000 DAI; no dispute is open, nothing is registered for exit, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105b6b4...0476. alice (0xe688...a910) and bob (0xd190...43b2) are set once in setup (CMCCore.sol line 44) in slots 1 and 2; nothing replaces them. withdraw (CMCWithdraw.sol lines 52-83) and disputeChannel (CMCAdjudicator.sol lines 85-122) each require checkSignature for alice and for bob: ECDSA only. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing, so withdraw and disputeChannel revert for every state it signed. At the block: getChannelDispute is all zero (no dispute was ever stored, so none lapsed), no DAI is exitable, 1,935.99 DAI has gone out and 1,000 DAI is held. The withdrawal in block 12,148,979 carries signatures that recover to the stored alice and bob.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol lines 13-19) only compares the ECDSA-recovered address; no ERC-1271 call, no code-size branch.
- Ruled out: a way out without both signatures: exit pays only registered amounts, none is registered for either participant, no dispute is stored, and the mastercopy has no owner, transferOwnership, transferAnyERC20Token or withdraw() selector.
- Ruled out: unseen assets: balanceOf checks cover every ERC-20 and ERC-1155 the explorer lists as received; besides 1,000 DAI it holds only two unpriced tokens sent by third parties.
- Ruled out: the signer taking back what the other relies on: neither participant can withdraw alone, and a dispute on an older state can be answered by a newer co-signed state within the dispute window.
- Ruled out: an unused implementation: this is a clone with its own state; the mastercopy refuses direct calls (ONLY_VIA_PROXY).
- Ruled out: a failure with nobody migrating: the recovery forwards all gas (GAS, STATICCALL); the dossier lists no replay for this code.
- Ruled out: value: the 1,000 DAI is this address's own; the other clones were not read. alice has sent nothing since block 16,000,000; bob never sent a transaction.
- Whose: the 1,000 DAI held equals bob's recorded deposits (deposits-bob), and alice's deposits equal what has been transferred out (deposits-alice, out), so the held DAI is a participant's deposit: users. The card does not depend on whether a newer co-signed state exists (off chain): the balance held and the path are read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed (#3520).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
