---
id: channelmastercopy-aff20d2a-signature-rechecked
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
  address: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 1099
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
  code: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105...0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  storage: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) stored in slot 1 is 0xe688...a910
  for:
  - evidence-3
- id: bob
  storage: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  slot: 2
  is: '0x000000000000000000000000f52388ddbc3b605d1e5e23a58a8dc62fee0a4526'
  says: the second participant (bob) stored in slot 2 is 0xf523...4526
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0xf52388ddbc3b605d1e5e23a58a8dc62fee0a4526'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: last-tx
  tx: '0x0c951b687d8a728384f9f6f87779c8281c61b1e6c75b7e9696ced623d6896f3c'
  to: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  ok: true
  says: a transaction to this channel in block 12,559,787 succeeded
  for:
  - evidence-3
- id: sig-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x90b6044637cc253195e08810ab4f1bf3ac47ffbec68d8e2b73c11b4a300cf1f8000000000000000000000000000000000000000000000000000000000000001b1a6fcf558810c68891740368d8724c80c7edee342dd84661608af41fd7aae3605d85fb3b325947fe7cc23702306687ddf21aee50150a3a27e2a6695cac44ef50'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: one signature over digest 0x90b6…f1f8 recovers to alice
  for:
  - evidence-3
- id: sig-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x90b6044637cc253195e08810ab4f1bf3ac47ffbec68d8e2b73c11b4a300cf1f8000000000000000000000000000000000000000000000000000000000000001cdda0af668c56e973d920a8dfdfe6790cf028dda853c1b817867df2eca3ac91890edd0c850204f088f9867fb6af461f13beff0c7a72cf707d7f5ed476fa131e8c'
  is: '0x000000000000000000000000f52388ddbc3b605d1e5e23a58a8dc62fee0a4526'
  says: a second signature on the same digest recovers to bob
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  is: '1100000000000000000000'
  says: the channel holds 1,100 DAI
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and no dispute phase is set: no dispute is open'
  for:
  - what
- id: no-exit-alice
  call: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xf52388ddbc3b605d1e5e23a58a8dc62fee0a4526'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - notes
- id: transferred
  call: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '21984165651644336175396'
  says: the channel has transferred out 21,984.17 DAI
  for:
  - notes
- id: deposits-alice
  call: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '21984165651644336175396'
  says: the code counts 21,984.17 DAI as deposited through depositAlice
  for:
  - notes
- id: deposits-bob
  call: '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '1100000000000000000000'
  says: the code counts 1,100 DAI as bob's deposits
  for:
  - notes
- id: bob-nonce
  nonce: '0xf52388ddbc3b605d1e5e23a58a8dc62fee0a4526'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: alice-nonce
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  says: alice's account has sent 6,244 transactions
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
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  is: '0'
  says: the channel's balance of token (070c0147) is 0 raw
  for:
  - notes
- id: tok-16d6fb8a
  call: '0x16d6fb8a5c736feb50579106a39f6e14798a3d22'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  is: '3999990000'
  says: the channel's balance of token (16d6fb8a) is 3999990000
    raw
  for:
  - notes
- id: tok-6545b409
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  is: '0'
  says: the channel's balance of token (6545b409) is 0 raw
  for:
  - notes
- id: tok-7cd6143b
  call: '0x7cd6143b8781dc7e0667e50db02eb6539799722f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  is: '40000000'
  says: the channel's balance of token (7cd6143b) is 40000000
    raw
  for:
  - notes
- id: tok-d3e8695d
  call: '0xd3e8695d2bef061eab38b5ef526c0f714108119c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  is: '100000000000000'
  says: the channel's balance of token (d3e8695d) is 100000000000000
    raw
  for:
  - notes
- id: tok-f5b2c59f
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  is: '0'
  says: the channel's balance of token (f5b2c59f) is 0 raw
  for:
  - notes
- id: nft-36f047ed-0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 36f047ed id 0 is 0
  for:
  - notes
- id: nft-9b6c4d59-0
  call: '0x9b6c4d59ce53c56902353a7625e3f66e74fccf62'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xaff20d2a78e9335c87f61c2db70b3e5c6f72137b'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 9b6c4d59 id 0 is 0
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel both need ECDSA.recover of alice and bob (CMCWithdraw 92-99, CMCAdjudicator 351-358); exit needs a dispute; clone immutable; no dispute open, 1,100 DAI"
  claims: "e9e245e21fc2c79f3b8457029e0b89a100e67e5058dc938c6542b6cb4fc35ba4"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel both need the two stored participants' ECDSA signatures; no dispute stored, 1,100 DAI held at the block; the fixed clone has no upgrade path"
  claims: "589e6d24321a0f5981bbaf9106a4e314940fdc6a13b12fc4e23a4ecf251838b1"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "8000ef0be8f1196cfb1ab65839ee63e3dc5025ef886acba31b237fee3e317df1"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358), no ERC-1271; fixed clone; node: no dispute, 1,100 DAI, nothing exitable"
  claims: "1956a2f18d5471e888dfe1572105490ed2050095d5b37a0c2842d64d63c83393"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "7958df9948356ef63e70aa5d2ca458d054f4af288504864d70a0ad75472be62c"
related: []
---

## What happens

This channel pays out only when both participants sign with ECDSA. If one account takes real code, no withdrawal or dispute passes and the other loses. Neither amended rule helps: only the migrated one's own code could vouch, which the other cannot make it do; warming changes only the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every state submitted, so a newer one cannot replace an older one once a signer has real code.
- A [transaction](https://etherscan.io/tx/0x0c951b687d8a728384f9f6f87779c8281c61b1e6c75b7e9696ced623d6896f3c) to the channel succeeded, and two signatures over one digest recover to both participants, accounts without code; the channel holds 1,100 DAI.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105...0476. alice (slot 1) and bob (slot 2) are set once in setup; nothing replaces them. withdraw (CMCWithdraw 52-100) and disputeChannel (CMCAdjudicator 85-122) require checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer, both after a state stored by disputeChannel. Under EIP-8151 a participant with real code recovers to nothing: withdraw and disputeChannel revert on its signature; with a dispute on an older state already open, the other's newer state is rejected and defundChannel pays by the older one. At the block: getChannelDispute all zero (no dispute stored), 1,100 DAI, no ETH, no DAI exitable for either participant. A transaction in block 12,559,787 succeeded. Two signatures over one digest recover to alice and bob through the precompile. The code counts as deposited through depositAlice the same amount as the total transferred out, and counts 1,100 DAI as bob's deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature only compares the ECDSA-recovered address; no ERC-1271 call.
- Ruled out: a way out without both signatures: no DAI is exitable for either participant, no dispute is stored, and the mastercopy has no owner(), transferOwnership, transferAnyERC20Token or withdraw() selector.
- Ruled out: taken back without migrating: one participant's dispute on an older state can be answered by the other's newer co-signed state (nonce rule).
- Ruled out: an unused implementation: this clone has its own initialized state; the mastercopy refuses direct calls.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas.
- Ruled out: whose money: the source calls both participants users who deposit (check whose).
- Ruled out: other copies: none other was read here.
- Ruled out: an unsigned way out: the mastercopy has no owner or sweep selector. Assets read: DAI, ETH, six other tokens and two ERC-1155 ids.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
