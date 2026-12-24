---
id: channelmastercopy-693b0d92-signature-rechecked
format: 2
title: Channel participant loses its balance if the other's account takes real code
status: confirmed
severity: CRITICAL
justification: 'No update path: once one participant''s account takes real code, the other, who relied on its signature, loses.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 39920
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Ask both participants to withdraw the balance with both signatures before either account takes real code; the code
  cannot change.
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
  - notes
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
  - notes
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
  - notes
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
  - notes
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
  - notes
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
  - notes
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
  - notes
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
  - notes
- id: dispute-open
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 96
  - 113
  has: 'require(!inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: a new dispute is refused only during the defund phase; after it, a co-signed state with a higher nonce starts a new
    one
  for:
  - notes
- id: in-defund
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 376
  - 380
  has: block.timestamp < channelDispute.defundExpiry;
  says: the defund phase lasts from the consensus expiry to the defund expiry
  for:
  - evidence-3
  - notes
- id: defund-stored
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 136
  - 140
  has: hashChannelState(ccs) == channelDispute.channelStateHash
  says: defundChannel pays only by the state that disputeChannel stored
  for:
  - notes
- id: defund-phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 142
  - 143
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: defundChannel needs the defund phase, which only a dispute starts
  for:
  - notes
- id: defund-pays
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 215
  - 216
  has: makeBalanceExitable(assetId, balance);
  says: defundChannel registers the stored state's balances as exitable
  for:
  - notes
- id: transfer-phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 239
  - 240
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: disputeTransfer needs the channel's defund phase
  for:
  - notes
- id: transfer-started
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 276
  - 280
  has: transferDispute.transferDisputeExpiry != 0
  says: defundTransfer needs a transfer dispute already started by disputeTransfer
  for:
  - notes
- id: exit-amount
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 115
  - 122
  has: 'exitableAmount[assetId][owner] ); // Revert if amount is 0 require(amount > 0, "CMCAsset: NO_OP");'
  says: exit pays only an amount registered as exitable and reverts when there is none
  for:
  - notes
- id: exit-caller
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 110
  - 113
  has: msg.sender == owner || owner == recipient
  says: 'exit asks for no signature: the owner calls it, or anyone pays the owner'
  for:
  - notes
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
  - notes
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
  code: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
  - notes
- id: clone-target
  bytecode: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
  - notes
- id: alice
  call: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  fn: getAlice()(address)
  is: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the first participant (alice) is 0xe3cf…4492
  for:
  - evidence-3
- id: bob
  call: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  fn: getBob()(address)
  is: '0x121e9189e3b6d6be517d87090a5afdea1e11a104'
  says: the second participant (bob) is 0x121e…a104
  for:
  - evidence-3
- id: alice-code
  code: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x121e9189e3b6d6be517d87090a5afdea1e11a104'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: alice-nonce
  nonce: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 187
  says: alice's account has sent 187 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0x121e9189e3b6d6be517d87090a5afdea1e11a104'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '39930343069'
  says: the channel holds 39,930.343069 USDC
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: deposits-alice
  call: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '39930342969'
  says: alice deposited 39,930.342969 USDC through depositAlice
  for:
  - notes
- id: deposits-bob
  call: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 100
  says: the code attributes 0.0001 USDC to bob's deposits
  for:
  - notes
- id: dispute-stored
  call: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x2ea738dfcf0b3a0819e7d0401d0606ac3444d1324da63015e5647a3642baa06b'
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1618147190
  - 1618319990
  says: a state of nonce 1 is stored, its consensus phase ended 2021-04-11 and its defund phase 2021-04-13
  for:
  - evidence-3
  - notes
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is 1,794,969,479 (2026), after both expiries
  for:
  - evidence-3
  - notes
- id: defund-nonce
  call: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  fn: getDefundNonce(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: the USDC was never defunded
  for:
  - evidence-3
  - notes
- id: exit-alice
  call: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 0
  says: alice has no USDC registered as exitable
  for:
  - evidence-3
  - notes
- id: exit-bob
  call: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x121e9189e3b6d6be517d87090a5afdea1e11a104'
  is: 0
  says: bob has no USDC registered as exitable
  for:
  - evidence-3
  - notes
- id: none-out
  call: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: the channel has transferred out no USDC
  for:
  - notes
- id: dispute-tx
  tx: '0x83d034811b2a7976659651f68e85c462909e8d5afaad523b1a584a228d497506'
  to: '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  ok: true
  says: a disputeChannel call to this channel in block 12,205,870 (2021-04-09) succeeded
  for:
  - evidence-3
  - notes
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: 'the mastercopy''s call to the recovery forwards all gas (GAS, STATICCALL): no constant amount'
  for:
  - notes
- id: tok-956f824b
  call: '0x956f824b5a37673c6fc4a6904186cb3ba499349b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '7000'
  says: the channel holds 7000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-68ca006d
  call: '0x68ca006db91312cd60a2238ce775be5f9f738bba'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '7000'
  says: the channel holds 7000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-643695d2
  call: '0x643695d282f6ba237afe27ffe0acd89a86b50d3e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '7000'
  says: the channel holds 7000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-1114c488
  call: '0x1114c48879386b3cd9e3ffb6a408a23eaaf81642'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-14c1ad36
  call: '0x14c1ad36d4d0a969206f0511cd50cc6a77950b95'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '3999990000'
  says: the channel holds 3999990000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-2dbd330b
  call: '0x2dbd330bc9b7f3a822a9173ab52172bdddcace2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '10000'
  says: the channel holds 10000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-f0064964
  call: '0xf00649647f192e2b594119cc85694427f574f088'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '3876230000'
  says: the channel holds 3876230000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-4fbb3500
  call: '0x4fbb350052bca5417566f188eb2ebce5b19bc964'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '25000000000000000'
  says: the channel holds 25000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-94f31ac8
  call: '0x94f31ac896c9823d81cf9c2c93feceed4923218f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '10000000000000000'
  says: the channel holds 10000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  is: '90000000000000'
  says: the channel holds 90000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
- id: nft-9a04d786-0
  call: '0x9a04d7862c8342a614c4a35e0bd277e3d88b3f9b'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-e63ab65b-0
  call: '0xe63ab65b71f29db87b563d78ad75dc4d653905c8'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-08f1a388-1
  call: '0x08f1a3883927206d84575c03c2a4e2303cbd8b98'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  - '1'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
- id: nft-14dbedcd-1
  call: '0x14dbedcde7f6212ba112a233bcff10a93a5d3fe6'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  - '1'
  is: '1'
  says: the channel holds 1 of an unsolicited airdrop NFT (id 1) it received
  for:
  - notes
- id: nft-c793c3e9-0
  call: '0xc793c3e907c8ae97336306df4295ed1ed2d2f2b2'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-579ef291-0
  call: '0x579ef2910e84bc3dfa3ab8461aeca6847bebbaf2'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-4406becb-0
  call: '0x4406becbf94c4ab305a3dd347f7af393ae4d59d2'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  - '0'
  is: '0'
  says: the channel holds 0 of an unsolicited airdrop NFT (id 0) it received
  for:
  - notes
- id: nft-68526221-1
  call: '0x685262217f143f7fe37eab6d9ee85e04f3088d7e'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x693b0d925d3bccd46b90e036ef6756a452292d26'
  - '1'
  is: '1'
  says: the channel holds 1 of an unsolicited airdrop NFT (id 1) it received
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel require ECDSA.recover of both alice and bob (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); stored 2021 dispute's defund phase ended, nothing exitable"
  claims: "c46b758a783c9b660ea0b3126b771904c87a5a288bbd1e72e6683fef2975e15a"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both exit paths need alice's and bob's ECDSA signatures; the stored nonce-1 state lapsed in 2021 with nothing defunded and nothing above it is recorded, so a migration only locks the 39,930 USDC."
  claims: "69d387c265b42de05a90347a2256cbef6e85e8d9b5429fe3f38ddf024d9011f4"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both exit paths need alice's and bob's ECDSA signatures; the stored nonce-1 state lapsed in 2021 with nothing defunded and nothing above it is recorded, so only the holder's own act is lost."
  claims: "b9573bb1cedf691bdc5e797a5aa358695729940bd62c66a4b9d741448441312b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both-signature withdraw and dispute hold; nonce-1 dispute lapsed April 2021, USDC never defunded or paid out, 39,930 USDC held; path stated live; no owner or sweep"
  claims: "0eb889d32a8ee63c718e655d2d3371fca75fc0553c2892e52e14da0a97dc5dba"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both exits need both ECDSA signatures; the nonce-1 dispute lapsed with nothing defunded and nothing above it on record, so only the holder's own act is lost."
  claims: "9f52638e2e66f3b7cad6136c0f6cd333082407736be65df5eecccd597479fcc1"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs; nonce-1 dispute lapsed 2021-04-13, defund needs its phase, defundNonce 0, nothing exitable: neither takes it alone"
  claims: "c78f85b46c617b3e943218bf4887ab33f981dad3777b8488b12c093739a22280"
- who: "skylenet:T-01a29f97-f9c9-72f9-a475-263d4f685f36, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:amp -x \"Read the file {prompt} and follow its instructions exactly\" --model ef/ergo: both exits need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); the nonce-1 dispute lapsed in 2021 with nothing exitable, so the other's 39,930 USDC is stranded."
  claims: "9fab4783b19398987ae3f2b452f31afffccfcee63dd8561d0544be904ec32e00"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor answer an old dispute, and loses. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every state submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0x693b0d925d3bccd46b90e036ef6756a452292d26) holds 39,930 USDC; its [2021 dispute](https://etherscan.io/tx/0x83d034811b2a7976659651f68e85c462909e8d5afaad523b1a584a228d497506) at nonce 1 is past both windows with nothing defunded or exitable, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105…0476. alice (0xe3cf…4492) and bob (0x121e…a104) are set once in setup. A dispute in block 12,205,870 stored a state at nonce 1; its defund phase ended 2021-04-13, USDC's defundNonce is 0, nothing is exitable and nothing was transferred out. The channel holds 39,930.343069 USDC; alice deposited 39,930.342969 USDC and the code counts 0.0001 as bob's. alice's nonce is 187, bob's 0. withdraw (CMCWithdraw.sol 52-99) and disputeChannel (CMCAdjudicator.sol 85-122, 343-359) require checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch. exit pays only amounts registered by defundChannel or defundTransfer, which need a stored dispute's defund phase. Under EIP-8151 a participant with real code recovers to nothing, so withdraw and disputeChannel revert for every state it signed, including the newer state the other holds off chain.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol 13-19) only compares the recovered address.
- Ruled out: a way out without both signatures: nothing is exitable for either; no owner, admin, rescue or upgrade function.
- Ruled out: taken back without migrating: the nonce-1 dispute's windows passed with nothing defunded or exitable; defundChannel runs only in the defund phase, and a new dispute needs a newer state both signed, so neither takes the balance alone.
- Ruled out: an unused implementation: this clone has its own participants and balance.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is listed.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: other copies: the other clones are separate channels; none was read here.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: rated INFORMATIONAL instead of CRITICAL, as a migration notice: the only way the 39,930 USDC locks is a participant moving its own account to code, the same as refusing to sign, and nothing above nonce 1 is recorded. Confirmed by a reader of another model family (DeepSeek).
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received, and absent owner and sweep selectors on the mastercopy; no claim changed; checked again and confirmed by another model family (DeepSeek).
- 2026-12-19: #3673: re-read under the lead's ruling on this channel family; rated CRITICAL like its 18 siblings.
