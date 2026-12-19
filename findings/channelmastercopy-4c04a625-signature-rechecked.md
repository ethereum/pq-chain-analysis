---
id: channelmastercopy-4c04a625-signature-rechecked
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
  address: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  name: ChannelMastercopy
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 1033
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
  code: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688…a910
  for:
  - evidence-3
- id: bob
  call: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  fn: getBob()(address)
  is: '0xc9bd24cafea3859812641a4fc906b50f00e1c218'
  says: the second participant (bob) is 0xc9bd…c218
  for:
  - evidence-3
- id: alice-slot
  storage: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: storage slot 1 holds alice's address
  for:
  - notes
- id: bob-slot
  storage: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  slot: 2
  is: '0x000000000000000000000000c9bd24cafea3859812641a4fc906b50f00e1c218'
  says: storage slot 2 holds bob's address
  for:
  - notes
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0xc9bd24cafea3859812641a4fc906b50f00e1c218'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: last-tx
  tx: '0x17638ffabae1ca37780a0f26dd9499ffcda90d205e5657eef4d317b9c7dc2227'
  to: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  ok: true
  says: a withdraw call to this channel in block 13,045,358 succeeded
  for:
  - evidence-3
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x32e49f1a0909cd2b11bf50e22a33959a3fb6b3e09c0152418ed231a34a0b4548000000000000000000000000000000000000000000000000000000000000001c67a907b46d4844bd617e9f90a4e929a60e5163ba518a45a1ea6a47660382724c6451a9c46d376ffe5654a618f6b0d1f192a1c8beee59e30898588d924d22b1e8'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first signature of that withdrawal, on its Vector-prefixed digest, recovers alice
  for:
  - evidence-3
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x32e49f1a0909cd2b11bf50e22a33959a3fb6b3e09c0152418ed231a34a0b4548000000000000000000000000000000000000000000000000000000000000001cb691ffe7117e505291749b770def9a84f4ef6fd0c946e013eafec0383da529e01042053f093d26cd66e779c3dff6384cb767527ea562285efac22961d2f037ff'
  is: '0x000000000000000000000000c9bd24cafea3859812641a4fc906b50f00e1c218'
  says: the second signature of that withdrawal recovers bob
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  is: '1034000000000000000000'
  says: the channel holds 1,034 DAI
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state was ever stored and no dispute phase is set: no dispute is open or lapsed'
  for:
  - what
- id: no-exit-alice
  call: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - what
- id: no-exit-bob
  call: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xc9bd24cafea3859812641a4fc906b50f00e1c218'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - what
- id: out
  call: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '22104060000000000000000'
  says: the channel has transferred out 22,104.06 DAI
  for:
  - notes
- id: deposits-alice
  call: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: 0
  says: alice deposited no DAI through depositAlice
  for:
  - notes
- id: deposits-bob
  call: '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '23138060000000000000000'
  says: the code counts 23,138.06 DAI as bob's deposits
  for:
  - notes
- id: alice-nonce
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  says: alice's account has sent 6,244 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0xc9bd24cafea3859812641a4fc906b50f00e1c218'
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
- id: tok-070c0147
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  is: '0'
  says: the channel's balance of a token it received (070c0147, an unsolicited airdrop or listed token) is 0 raw
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  is: '100000000000000'
  says: the channel's balance of a token it received (6051c135, an unsolicited airdrop or listed token) is 100000000000000
    raw
  for:
  - notes
- id: tok-6545b409
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  is: '0'
  says: the channel's balance of a token it received (6545b409, an unsolicited airdrop or listed token) is 0 raw
  for:
  - notes
- id: tok-ba3454d0
  call: '0xba3454d0d9407467d4964a2dd808e9100d7ae0c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  is: '3999990000'
  says: the channel's balance of a token it received (ba3454d0, an unsolicited airdrop or listed token) is 3999990000
    raw
  for:
  - notes
- id: tok-f5b2c59f
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  is: '0'
  says: the channel's balance of a token it received (f5b2c59f, an unsolicited airdrop or listed token) is 0 raw
  for:
  - notes
- id: nft-36f047ed-0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 36f047ed id 0, an unsolicited airdrop, is 0
  for:
  - notes
- id: nft-9b6c4d59-0
  call: '0x9b6c4d59ce53c56902353a7625e3f66e74fccf62'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x4c04a625d673f0ac6a61d44b752ed0998778eb52'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 9b6c4d59 id 0, an unsolicited airdrop, is 0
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel both require ECDSA recovery of alice and bob (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); exit needs a stored dispute, none at the block: path live"
  claims: "c17e72cfcd5f8f5d6b519768d3448e13253af1efb13c1137bc08b7d9152615b2"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel both need the two stored participants' ECDSA signatures; no dispute stored, nothing exitable, 1,034 DAI held at the block; the fixed clone has no upgrade path"
  claims: "c47a01d296278ad8bcb971d0633a0268461343217223b6be88a81453d914b9c2"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "2ad301fcde1494ea159bd52404cb6da96029fd5c4527e2afd0377fa6f526065a"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both signatures gate withdraw and disputeChannel (CMCWithdraw 92-99, CMCAdjudicator 351-358); the other party loses, cannot make the signer vouch; gas-all: no fixed gas"
  claims: "823b899b490e9fd2304f06aacc8a3b4999bdd95f1efd12dd4b3ae4ae0ee033d0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "a25826a7eebbd90bb006e61d44541147cbe3573b0ed19d0f3d1b06113a7042ae"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor dispute for its share. No dispute is stored. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so a newer one cannot replace an old one once a signer has real code.
- Both participants, accounts without code, signed a [withdrawal](https://etherscan.io/tx/0x17638ffabae1ca37780a0f26dd9499ffcda90d205e5657eef4d317b9c7dc2227) from this channel, which holds 1,034 DAI.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that delegates to ChannelMastercopy 0xd105b6b4…0476. alice and bob are set once in setup (CMCCore.sol line 44); nothing replaces them. withdraw (CMCWithdraw.sol lines 52-99) and disputeChannel (CMCAdjudicator.sol lines 85-122, 343-359) each require LibChannelCrypto.checkSignature for alice and for bob: ECDSA.recover of a Vector-prefixed digest, compared with the stored address. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. So every way out starts with both signatures. Under EIP-8151 a participant whose account has real code recovers to nothing: withdraw and disputeChannel revert for every state it signed, and the other participant can no longer enforce the latest co-signed balance. At the block: no dispute was ever stored (getChannelDispute all zero, so no dispute lapsed), no exitable DAI, 1,034 DAI held, both participants are accounts without code or delegation. The two signatures of the withdrawal in block 13,045,358 recover to alice and bob through the precompile.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol lines 13-19) only compares the ECDSA-recovered address; no ERC-1271 call, no code-size branch.
- Ruled out: a way out without signatures: exit pays only registered amounts; getExitableAmount is 0 for both participants and getChannelDispute is all zero. The source has no owner, admin or rescue function.
- Ruled out: an unused implementation: this address is a clone with its own participants and state; the mastercopy reverts ONLY_VIA_PROXY on direct calls.
- Ruled out: a signer that can take the balance back without migrating: a dispute needs both signatures on a state and a newer co-signed nonce replaces an older one, so neither participant alone can undo the latest co-signed balance.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas (check gas-all); no replay is listed for this code.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: an unsigned way out or unseen asset: balanceOf checks cover every token it received (non-zero beyond DAI: only unsolicited airdrops); the mastercopy has no owner or sweep selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
