---
id: channelmastercopy-98b075c5-signature-rechecked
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
  address: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 12087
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
  code: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105...0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688...a910
  for:
  - evidence-3
- id: bob
  call: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  fn: getBob()(address)
  is: '0xc46f3939a9dbb87221268ec5c23a9a0bbf82a8ad'
  says: the second participant (bob) is 0xc46f...a8ad
  for:
  - evidence-3
- id: alice-slot
  storage: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  slot: '0x1'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: alice's address is stored in slot 1
  for:
  - notes
- id: bob-slot
  storage: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  slot: '0x2'
  is: '0x000000000000000000000000c46f3939a9dbb87221268ec5c23a9a0bbf82a8ad'
  says: bob's address is stored in slot 2
  for:
  - notes
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0xc46f3939a9dbb87221268ec5c23a9a0bbf82a8ad'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '12099000000'
  says: the channel holds 12,099 USDT
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '0'
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  - '0'
  says: 'no channel state is stored and no dispute phase is set: no dispute was ever stored'
  for:
  - evidence-3
  - what
- id: no-exit-alice
  call: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: '0'
  says: alice has no USDT registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xc46f3939a9dbb87221268ec5c23a9a0bbf82a8ad'
  is: '0'
  says: bob has no USDT registered as exitable
  for:
  - notes
- id: out
  call: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '19960000000'
  says: the channel has transferred out 19,960 USDT
  for:
  - notes
- id: deposits-alice
  call: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0'
  says: alice deposited no USDT through depositAlice
  for:
  - notes
- id: deposits-bob
  call: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '32059000000'
  says: the code counts 32,059 USDT as bob's deposits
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
  nonce: '0xc46f3939a9dbb87221268ec5c23a9a0bbf82a8ad'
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
- id: past-tx
  tx: '0x9a1275c49e3fc36bbf2affcb8fc91ffdd4e9bac85e0bcab970a02928808a7dea'
  to: '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  ok: true
  says: a withdraw to this channel in block 12,234,326 succeeded
  for:
  - notes
- id: tok-6b175474
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '0'
  says: the channel holds 0 DAI
  for:
  - notes
- id: tok-cdc94877
  call: '0xcdc94877e4164d2e915fc5e8310155d661a995f1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '0'
  says: the channel holds none of an unsolicited token it received
  for:
  - notes
- id: tok-7a6b87d7
  call: '0x7a6b87d7a874fce4c2d923b09c0e09e4936bcf57'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '7000'
  says: the channel holds 7000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-ba3454d0
  call: '0xba3454d0d9407467d4964a2dd808e9100d7ae0c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-2dbd330b
  call: '0x2dbd330bc9b7f3a822a9173ab52172bdddcace2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '100'
  says: the channel holds 100 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-bba2093f
  call: '0xbba2093ffdf7242ec8428c1395e3c051cb9a5360'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '3876230000'
  says: the channel holds 3876230000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-aca92e43
  call: '0xaca92e438df0b2401ff60da7e4337b687a2435da'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '100'
  says: the channel holds 100 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-94f31ac8
  call: '0x94f31ac896c9823d81cf9c2c93feceed4923218f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '10000000000000000'
  says: the channel holds 10000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  is: '90000000000000'
  says: the channel holds 90000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: nft-6a82a05b-0
  call: '0x6a82a05b7ff82b9f0c0043aacacf4cc967b2599e'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-4c3a15db-0
  call: '0x4c3a15dbba1d249cdc4a120901fdcb892b77d704'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-cca9b01d-0
  call: '0xcca9b01dd29f50b47b114a93d33b47124dade884'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x98b075c587da259d80e9f0be83b322d2ecef9270'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need ECDSA.recover of both stored participants (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); exit needs a defund; no dispute stored, 12,099 USDT held"
  claims: "86a0fdc69d37335c2a166715e780c5c7ae2b363c58d04daeb34b3e168f9cb15f"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel both check the stored participants' ECDSA signatures; nothing exitable, no dispute stored, 12,099 USDT held at the block; the 45-byte clone cannot be upgraded"
  claims: "281c6d966eb34364f510e5dd4ad9da1f6447583ac9bcfde4a3303fbc3f2581f6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw 92-99, CMCAdjudicator 351-358); node: 12,099 USDT held, no dispute ever stored, both keys codeless"
  claims: "e817ab1e6892e8798356b840f42aa8be03eac7bfc21f7024270c5a3f59eb8fdf"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "eb88485873b40cdda7bb4113a0b945e99ba7dc85661f727c552f652a3a7fe776"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs (CMCWithdraw 92-99, CMCAdjudicator 351-358); only the migrated party's code could vouch; recovery gets all gas; 12,099 USDT held, no dispute"
  claims: "5750df1c15c9055e196da6c41cf7ffd8a03a039bd89a3e0a47c7ebe9cb16f960"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "5075316eaa1fb7fcc9b26e9411d842d799b6e70278988245d17310a553c9cb06"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor answer an old dispute, and loses. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0x98b075c587da259d80e9f0be83b322d2ecef9270) holds 12,099 USDT; no dispute has been stored, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte EIP-1167 clone of ChannelMastercopy 0xd105b6b4...0476. alice and bob are set once in setup (CMCCore lines 44-52) in slots 1 and 2; nothing replaces them. withdraw (CMCWithdraw lines 52-99) and disputeChannel (CMCAdjudicator lines 85-122, 343-359) each require LibChannelCrypto.checkSignature for alice and bob: ECDSA.recover of a prefixed digest compared with the stored address, no ERC-1271 branch; ECDSA reverts when the precompile returns nothing. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. So every way out starts with both signatures. Under EIP-8151 a participant whose account has real code recovers to nothing: withdraw and disputeChannel revert for every state it signed, and the balance stays in the channel. If a dispute on an older state were opened before the account took real code, the other participant's newer state is rejected and defundChannel pays by the older one. At the block: getChannelDispute is all zero (no dispute ever stored, no phase set), 12,099 USDT held (32,059 USDT deposited for bob, 19,960 transferred out, none for alice), no exitable USDT, no ETH, both participants without code or delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto lines 13-19) only compares the ECDSA-recovered address; no ERC-1271 call.
- Ruled out: a way out without signatures: exit pays only registered amounts; getExitableAmount(USDT) is 0 for both participants and getChannelDispute is all zero; the source has no owner, admin or rescue function.
- Ruled out: a lapsed dispute that makes migration add nothing: no channel state was ever stored (getChannelDispute all zero), so neither party can already take the balance back alone.
- Ruled out: an unused address: this clone has its own participants and USDT; a transaction to it in block 12,234,326 (tx 0x9a1275c4...) succeeded. The other clones of the mastercopy are other channels, not read here.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas (gas-all); no replay is listed for this code.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-11: rule #1764 checks added (each received token; no sweep); no claim changed.
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
