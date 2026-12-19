---
id: channelmastercopy-9ff1af9e-signature-rechecked
format: 2
title: 'Connext channel: withdraw before either account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a participant moves its own account to real code; both must withdraw first.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 1021
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Have both participants withdraw the 1,021.11 DAI with both signatures before either account takes real code.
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
  - what
- id: clone
  code: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - notes
- id: clone-target
  bytecode: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: alice-slot
  storage: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  slot: '1'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: storage slot 1 (alice) holds 0xe688…a910
  for:
  - evidence-2
  - what
- id: bob-slot
  storage: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  slot: '2'
  is: '0x000000000000000000000000f1790e224df46de78cffcdf8fcf0f387a14b8a48'
  says: storage slot 2 (bob) holds 0xf179…8a48
  for:
  - evidence-2
  - what
- id: alice
  call: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688…a910
  for:
  - notes
- id: bob
  call: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  fn: getBob()(address)
  is: '0xf1790e224df46de78cffcdf8fcf0f387a14b8a48'
  says: the second participant (bob) is 0xf179…8a48
  for:
  - notes
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-2
  - what
- id: bob-code
  code: '0xf1790e224df46de78cffcdf8fcf0f387a14b8a48'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-2
  - what
- id: last-tx
  tx: '0x5d0bb86b26d8d8c7aa364c50d8e0c70c27a1fd87b16278e022ce0b88fd9949bf'
  to: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  ok: true
  says: a withdrawal from this channel in block 12,578,832 succeeded
  for:
  - evidence-2
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x88c7cfb3e6954746bd6202568b50b6697ea7f4cb9f9b58375bc729f8d9a5433b000000000000000000000000000000000000000000000000000000000000001cb610f349dc37d3d5b4a914a0656d7eca01e99cf459e5501c5030544c91f68c7b19d9691f3ab7fe9f0a897a6974c5e6613b7d9d47fef9f4b84ec57d911ca1236e'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first signature of that withdrawal, over its Vector-prefixed commitment, recovers alice
  for:
  - evidence-2
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x88c7cfb3e6954746bd6202568b50b6697ea7f4cb9f9b58375bc729f8d9a5433b000000000000000000000000000000000000000000000000000000000000001ba0ab757fec4a0cc809917c7bf772a3542663345f3500b3a47ff921987d827d692a490fedb69ce97f197fb752d32f033a4705e04dcf388ad10d753b68dbb4a772'
  is: '0x000000000000000000000000f1790e224df46de78cffcdf8fcf0f387a14b8a48'
  says: the second signature of that withdrawal recovers bob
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
  nonce: '0xf1790e224df46de78cffcdf8fcf0f387a14b8a48'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: no-dispute
  call: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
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
  call: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - evidence-3
  - what
- id: no-exit-bob
  call: '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xf1790e224df46de78cffcdf8fcf0f387a14b8a48'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  is: '1021114647604752526319'
  says: the channel holds 1,021.11 DAI
  for:
  - evidence-3
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  is: '0'
  says: the channel holds no MANA
  for:
  - notes
- id: usdr
  call: '0x1114c48879386b3cd9e3ffb6a408a23eaaf81642'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  is: '3999990000'
  says: the channel holds 3,999.99 of an unpriced token (6 decimals) named as a rewards link
  for:
  - evidence-3
- id: yrise
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  is: '100000000000000'
  says: the channel holds 0.0001 of the unpriced token yRise
  for:
  - evidence-3
- id: asdai
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  is: '0'
  says: the channel holds none of token 0x070c…e229
  for:
  - notes
- id: daib
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  is: '0'
  says: the channel holds none of token 0x6545…2d02
  for:
  - notes
- id: mdai
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  is: '0'
  says: the channel holds none of token 0xf5b2…3384
  for:
  - notes
- id: n1155a
  call: '0xebef74d0d63c1a288e853c748552510aeb79726b'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  - '0'
  is: '0'
  says: the channel holds no ERC-1155 id 0 of 0xebef…726b
  for:
  - notes
- id: n1155b
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x9ff1af9ece6eddca484087129f05be3bcf0048f3'
  - '0'
  is: '0'
  says: the channel holds no ERC-1155 id 0 of 0x36f0…e469
  for:
  - notes
- id: no-owner
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: owner()
  absent: true
  says: the mastercopy has no owner() function
  for:
  - what
- id: no-transfer-ownership
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferOwnership(address)
  absent: true
  says: the mastercopy has no transferOwnership(address) function
  for:
  - what
- id: no-sweep
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: the mastercopy has no transferAnyERC20Token(address,uint256) function
  for:
  - what
- id: no-withdraw0
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: withdraw()
  absent: true
  says: the mastercopy has no withdraw() function
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel require ECDSA.recover of both stored participants (CMCWithdraw 92-99, CMCAdjudicator 351-358); exit only pays defund amounts; node: keys codeless, no dispute, 1,021 DAI"
  claims: "7aa89628cba0497c2b26fc30f642944bea98c5e952599fb1f08f7843beff6302"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need both participants' ECDSA signatures; nothing newer than the 2021 withdrawal is recorded, so no signature another party can present is voided; a migration notice"
  claims: "cd0fc3c645635d5515db12c312478871fcbd0052a86c50466484d3738eda8ba6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "73acf2a6389d7a1be559ea4d8e40204cf44c398128ec22525a2146b6edb523c3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; copies 100 matches the family list; whose users rests on CMCCore.sol 37-38 of the shared implementation"
  claims: "7f0e29eff80f9c8f32b32ef42fe64534d60664be2c9f4191996dc59168b17121"
related: []
---

## What happens

This channel holds 1,021 DAI and pays out only on both participants' ECDSA signatures. Its last recorded co-signed act is a 2021 withdrawal and nothing newer is on record. Each must co-sign a withdrawal before migrating; a participant that migrates first can no longer sign.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) and disputeChannel need both participants' ECDSA signatures; an account with real code is never asked itself.
- A [withdrawal](https://etherscan.io/tx/0x5d0bb86b26d8d8c7aa364c50d8e0c70c27a1fd87b16278e022ce0b88fd9949bf) carried signatures that recover to the channel's two participants, who still have no code, and no state or withdrawal newer than it is recorded.
- The [channel](https://etherscan.io/address/0x9ff1af9ece6eddca484087129f05be3bcf0048f3) holds 1,021 DAI and two unpriced tokens; no dispute is open and no DAI is registered for exit.

## Reviewer notes

### Mechanism

A 45-byte clone fixed to ChannelMastercopy 0xd105…0476; alice and bob are set once in setup (CMCCore 44-52, slots 1 and 2). withdraw (CMCWithdraw 52-99) and disputeChannel (CMCAdjudicator 85-122, 343-359) require LibChannelCrypto.checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch. exit pays only amounts registered by defundChannel or defundTransfer, which need a state stored by disputeChannel and its defund phase. At the block no dispute is stored, nothing is exitable, and 1,021.11 DAI is held; the latest withdrawal (block 12,578,832) carries signatures that recover to the two stored participants. Under EIP-8151 a participant whose account has real code recovers to nothing, so it can no longer co-sign a fresh state or withdrawal; nothing newer than that withdrawal is on chain, and a withdrawal is executed in the call that presents it, so no signature another party can still present is voided, and both must sign afresh to move the DAI.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: an ERC-1271 or code-size path: checkSignature only compares the ECDSA-recovered address (LibChannelCrypto 13-19).
- Ruled out: an owner or sweep exit: owner(), transferOwnership(address), transferAnyERC20Token(address,uint256) and withdraw() are absent from the mastercopy; exit has no registered DAI.
- Ruled out: other holdings: of every token Etherscan lists as received, MANA, three link-named tokens and both ERC-1155 airdrops are at 0; ETH is 0; only DAI and two unpriced tokens remain.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is listed for this code.
- Ruled out: keys: the latest withdrawal's signatures recover to the stored alice and bob; alice (the same address as in the filed channel 0x617a…8775) has sent nothing since block 16,000,000, bob never sent a transaction; neither has code.
- Ruled out: whose: the split is set by the latest state signed off chain, so whose is left empty.
- Ruled out: a newer co-signed state or an unexecuted withdrawal: the last co-signed act recorded is the 2021 withdrawal, a withdrawal is executed in the call that presents it, and nothing newer is on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: rated INFORMATIONAL instead of CRITICAL, as a migration notice: nothing on chain records a state or withdrawal newer than the 2021 one, so no signature another party can still present is voided and only the holder's own act is lost. Confirmed by a reader of another model family (Z.ai GLM).
