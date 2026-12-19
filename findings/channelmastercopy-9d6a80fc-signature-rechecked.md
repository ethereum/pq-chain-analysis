---
id: channelmastercopy-9d6a80fc-signature-rechecked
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
  address: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 1990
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
  code: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688…a910
  for:
  - evidence-3
- id: bob
  call: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  fn: getBob()(address)
  is: '0x7a4a1aa9985a0a4b1d18df572494c832c3551ba2'
  says: the second participant (bob) is 0x7a4a…1ba2
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x7a4a1aa9985a0a4b1d18df572494c832c3551ba2'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  is: '1992156000'
  says: the channel holds 1,992.156 USDT
  for:
  - evidence-3
  - what
- id: usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  is: '100000000000000'
  says: the channel holds 0.0001 USDtb
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and both dispute expiries are 0: no dispute was started'
  for:
  - evidence-3
  - what
- id: no-exit-alice-usdt
  call: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no USDT registered as exitable
  for:
  - what
- id: no-exit-bob-usdt
  call: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x7a4a1aa9985a0a4b1d18df572494c832c3551ba2'
  is: 0
  says: bob has no USDT registered as exitable
  for:
  - what
- id: transferred
  call: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '274311840'
  says: the channel has paid out 274.31184 USDT in all
  for:
  - notes
- id: deposits-alice
  call: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '274311840'
  says: alice deposited 274.31184 USDT through depositAlice
  for:
  - notes
- id: deposits-bob
  call: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '1992156000'
  says: the code counts 1,992.156 USDT as bob's deposits
  for:
  - notes
- id: past-tx
  tx: '0xbdff36046ce710993bced2cc0677380e371c376e4e48e105940f0af2cd36c52a'
  to: '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  ok: true
  says: a transaction to this channel in block 13,027,264 succeeded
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
  nonce: '0x7a4a1aa9985a0a4b1d18df572494c832c3551ba2'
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
- id: tok-38715ab4
  call: '0x38715ab4b9d4e00890773d7338d94778b0dfc0a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  is: '0'
  says: the channel's balance of a token it received (38715ab4, an unsolicited airdrop or listed token) is 0 raw
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  is: '100000000000000'
  says: the channel's balance of a token it received (6051c135, an unsolicited airdrop or listed token) is 100000000000000
    raw
  for:
  - notes
- id: tok-7a6b87d7
  call: '0x7a6b87d7a874fce4c2d923b09c0e09e4936bcf57'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  is: '7000'
  says: the channel's balance of a token it received (7a6b87d7, an unsolicited airdrop or listed token) is 7000
    raw
  for:
  - notes
- id: tok-ba89375b
  call: '0xba89375bae9b3de92442e9c037d4303a6e4fb086'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  is: '0'
  says: the channel's balance of a token it received (ba89375b, an unsolicited airdrop or listed token) is 0 raw
  for:
  - notes
- id: tok-da18144e
  call: '0xda18144ed1d0492b649f73224b786def789f1cd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  is: '3876230000000000000000'
  says: the channel's balance of a token it received (da18144e, an unsolicited airdrop or listed token) is 3876230000000000000000
    raw
  for:
  - notes
- id: nft-2a2e3b1e-0
  call: '0x2a2e3b1e821590350a682caaf99f6385fe92eee4'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 2a2e3b1e id 0, an unsolicited airdrop, is 0
  for:
  - notes
- id: nft-92834b51-0
  call: '0x92834b51bf9935585e8a739c4b6e3cb33ab34853'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 92834b51 id 0, an unsolicited airdrop, is 0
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (CMCWithdraw:52-99) and disputeChannel (CMCAdjudicator:85-118,351-358) need both ECDSA-recovered signers; exit pays only exitable amounts, 0 here; no dispute open"
  claims: "b592adb47acecd140ffe7d03d0ad0fc55f8e7bb2e259679bd0eea3c7f693e0e9"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need the two stored participants' ECDSA signatures; no dispute stored, 1,992.156 USDT held at the block; fixed clone, no owner, sweep or unsigned withdraw"
  claims: "aa0b357ea6e1d2e941305d08e24f579ff428d90d5b632943dafbe5a83288dcce"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "bdeb479420c680d78d358d18b889e69dc796013c3cfe355b6b9c12e1b2513029"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (CMCWithdraw:52-99) and disputeChannel (CMCAdjudicator:85-122,351-358) need both ECDSA signers; gas-all shows no fixed gas; dispute record zero, 1,992.156 USDT held"
  claims: "7fe1e32ea26d473088dc0fa0f319d87637eb504621a955693d7e5f590c5effc2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "51366468c5edb2b9f41b7de4da0dc7567258bd5f568c2b06dbf77b8bd4a9a672"
related: []
---

## What happens

This channel pays out only when both participants sign with ECDSA. If one account takes real code, no withdrawal or dispute passes and the other loses. Neither amended rule helps: only the migrated one's own code could vouch, which the other cannot make it do; warming changes only the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0x9d6a80fc67b27d183d03b0d5cbd7a0c8f3f2f2b3) holds 1,992.156 USDT; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that delegates to ChannelMastercopy 0xd105b6b4…0476. alice (0xe688…a910) and bob (0x7a4a…1ba2) are set once in setup (CMCCore lines 44-52); nothing replaces them. withdraw (CMCWithdraw lines 52-83) and disputeChannel (CMCAdjudicator lines 85-122) each require checkSignature for alice and bob: ECDSA.recover of a prefixed digest compared with the stored address, no ERC-1271 branch; ECDSA reverts when the precompile returns no address. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing, so withdraw and disputeChannel revert for every state it signed, and the balance stays in the channel. At the block: the dispute record is all zero (no dispute open, nonce 0), nothing is exitable, the channel holds 1,992.156 USDT and 0.0001 USDtb and no ETH, and both participants are accounts without code or delegation. With no dispute started, none has lapsed.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto lines 13-19) only compares the ECDSA-recovered address; no ERC-1271 call.
- Ruled out: a way out without signatures: exit pays only registered amounts; getExitableAmount is 0 for both participants in USDT; the source has no owner, admin or rescue function.
- Ruled out: taken back without migrating: no dispute ever started, so no timeout has passed that would let one participant settle alone on an old state.
- Ruled out: an unused implementation: this is a clone with its own participants and state; the mastercopy refuses direct calls (ONLY_VIA_PROXY).
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is listed for this code.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: other copies: other clones were not read here.
- Ruled out: an unsigned way out or unseen asset: balanceOf checks cover every token it received; the mastercopy has no owner or sweep selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
