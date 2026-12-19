---
id: channelmastercopy-7de0b965-signature-rechecked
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
  address: '0x7de0b96547682824be0a40d9526b45b024067227'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 1499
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
  - evidence-2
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
  code: '0x7de0b96547682824be0a40d9526b45b024067227'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x7de0b96547682824be0a40d9526b45b024067227'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x7de0b96547682824be0a40d9526b45b024067227'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688…a910
  for:
  - evidence-3
- id: bob
  call: '0x7de0b96547682824be0a40d9526b45b024067227'
  fn: getBob()(address)
  is: '0x9da0aeb049b6ebbb8245fd1bde3789c256973839'
  says: the second participant (bob) is 0x9da0…3839
  for:
  - evidence-3
- id: alice-slot
  storage: '0x7de0b96547682824be0a40d9526b45b024067227'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: storage slot 1 holds alice
  for:
  - evidence-3
- id: bob-slot
  storage: '0x7de0b96547682824be0a40d9526b45b024067227'
  slot: 2
  is: '0x0000000000000000000000009da0aeb049b6ebbb8245fd1bde3789c256973839'
  says: storage slot 2 holds bob
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x9da0aeb049b6ebbb8245fd1bde3789c256973839'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: '1500000000000000000000'
  says: the channel holds 1,500 DAI
  for:
  - evidence-3
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: '100000000000000000000'
  says: the channel holds 100 MANA
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x7de0b96547682824be0a40d9526b45b024067227'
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
- id: no-exit-alice
  call: '0x7de0b96547682824be0a40d9526b45b024067227'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0x7de0b96547682824be0a40d9526b45b024067227'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x9da0aeb049b6ebbb8245fd1bde3789c256973839'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - notes
- id: deposits-alice
  call: '0x7de0b96547682824be0a40d9526b45b024067227'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: 0
  says: alice deposited no DAI through depositAlice
  for:
  - notes
- id: mana-out
  call: '0x7de0b96547682824be0a40d9526b45b024067227'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  is: '11142426663392418628'
  says: the channel has paid out 11.14 MANA in all
  for:
  - notes
- id: past-tx
  tx: '0xcfea27012d0b0a0021338779e4b7632a3d536ce3e680d3302d1ba38aaedc4d1d'
  to: '0x7de0b96547682824be0a40d9526b45b024067227'
  ok: true
  says: a transaction to this channel in block 13,349,555 succeeded
  for:
  - notes
- id: alice-nonce
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  says: alice's account has sent 6,244 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0x9da0aeb049b6ebbb8245fd1bde3789c256973839'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: 'the mastercopy''s call to the recovery forwards all gas: no constant amount'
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
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: '0'
  says: the channel's balance of a token it received (070c0147, an unsolicited airdrop or listed token) is 0 raw
  for:
  - notes
- id: tok-6051c135
  call: '0x6051c1354ccc51b4d561e43b02735deae64768b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: '100000000000000'
  says: the channel's balance of a token it received (6051c135, an unsolicited airdrop or listed token) is 100000000000000
    raw
  for:
  - notes
- id: tok-6545b409
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: '0'
  says: the channel's balance of a token it received (6545b409, an unsolicited airdrop or listed token) is 0 raw
  for:
  - notes
- id: tok-7cd6143b
  call: '0x7cd6143b8781dc7e0667e50db02eb6539799722f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: '40000000'
  says: the channel's balance of a token it received (7cd6143b, an unsolicited airdrop or listed token) is 40000000
    raw
  for:
  - notes
- id: tok-b8ac53af
  call: '0xb8ac53afccebc44aac33d0c30e2ae0783e7fde5f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: '3999990000'
  says: the channel's balance of a token it received (b8ac53af, an unsolicited airdrop or listed token) is 3999990000
    raw
  for:
  - notes
- id: tok-d5b0bd07
  call: '0xd5b0bd07864c0aacc3b6cd5e63c68c62c0f263d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: '4800000'
  says: the channel's balance of a token it received (d5b0bd07, an unsolicited airdrop or listed token) is 4800000
    raw
  for:
  - notes
- id: tok-f5b2c59f
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  is: '0'
  says: the channel's balance of a token it received (f5b2c59f, an unsolicited airdrop or listed token) is 0 raw
  for:
  - notes
- id: nft-330b9379-0
  call: '0x330b937987f682380782a10df205629910cc0dfa'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 330b9379 id 0, an unsolicited airdrop, is 0
  for:
  - notes
- id: nft-36f047ed-0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 36f047ed id 0, an unsolicited airdrop, is 0
  for:
  - notes
- id: nft-5c518356-0
  call: '0x5c51835653ed860b8c98a6e6f8fdae22b6172843'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  - '0'
  is: '1'
  says: the channel's balance of ERC-1155 5c518356 id 0, an unsolicited airdrop, is 1
  for:
  - notes
- id: nft-9c3d5839-0
  call: '0x9c3d5839e84c398b34ba1d5aa93cae7573ab0dd1'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 9c3d5839 id 0, an unsolicited airdrop, is 0
  for:
  - notes
- id: nft-a9939a63-0
  call: '0xa9939a637f4e536c86f566152eec7acc8af21979'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  - '0'
  is: '0'
  says: the channel's balance of ERC-1155 a9939a63 id 0, an unsolicited airdrop, is 0
  for:
  - notes
- id: nft-afa83e2a-1
  call: '0xafa83e2af808d5dfded18bd39767f28ca379c696'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x7de0b96547682824be0a40d9526b45b024067227'
  - '1'
  is: '1'
  says: the channel's balance of ERC-1155 afa83e2a id 1, an unsolicited airdrop, is 1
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); exit only after a dispute; no dispute stored, 1,500 DAI held: live"
  claims: "1c59afa0ea296fb95d139524c4d901285939ca52a0697a4603dc52119545fcb8"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need the two stored participants' ECDSA signatures; no dispute stored, 1,500 DAI and 100 MANA held at the block; the fixed clone has no upgrade path"
  claims: "f84edae0a4565beb5e90b558fbe79bc268709a39a1882e15ca5c23733a940616"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "58bb6556c852e459579fe8aee0ad282d906d438ed5f3350703b58c14592583cd"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs (CMCWithdraw 92-99, CMCAdjudicator 351-358); only the migrated party's code could vouch; recovery gets all gas (gas-all); 1,500 DAI held"
  claims: "3c3d988493cd1c67b9a364a1507c317a93858521899a6e3a4fb7f9abd0559a4b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "c3403ddc6780418217a0fe31446968c63a3162ea8ada5ebcc9994ae212b932e2"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, no withdrawal or dispute passes and the other loses the balance it holds signed. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted.
- The [channel](https://etherscan.io/address/0x7de0b96547682824be0a40d9526b45b024067227) holds 1,500 DAI and 100 MANA; no dispute is stored, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105…0476. alice (slot 1) and bob (slot 2) are set once in setup (CMCCore.sol lines 44-52); nothing replaces them. withdraw (CMCWithdraw.sol 52-99) and disputeChannel (CMCAdjudicator.sol 85-122, 343-359) each require checkSignature for alice and for bob: ECDSA.recover of a prefixed digest compared with the stored address, no ERC-1271 branch; the library reverts when the precompile returns no address. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. So every way out starts with both signatures. Under EIP-8151 a participant whose account has real code recovers to nothing, so withdraw and disputeChannel revert for every state it signed, and the other participant's co-signed balance becomes worthless. At the block: getChannelDispute and slots 3-10 are all zero (no dispute ever stored, none lapsed), no exitable DAI, 1,500 DAI and 100 MANA held, both participants without code or delegation. The channel has paid out 11.14 MANA in all.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol lines 13-19) only compares the ECDSA-recovered address; no ERC-1271 call.
- Ruled out: the signer taking back alone what the other relies on: withdraw and disputeChannel both need both signatures, and exit pays only registered amounts (getExitableAmount 0 for both); there is no timeout path for one party and no owner, admin or rescue function.
- Ruled out: an unused implementation: this is a clone with its own state, set up (participants set) and used (a transaction in block 13,349,555 succeeded; 11.14 MANA paid out in all). The mastercopy refuses direct calls. The other clones of this code are other channels, not read here.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas (gas-all); no replay is listed for this code.
- Ruled out: whose money: the source calls both participants users who deposit their own funds (check whose); the off-chain split only decides how much each owns.
- Ruled out: value: MANA is not a priced token, so the value figure counts only the 1,500 DAI.
- Ruled out: an unsigned way out or unseen asset: balanceOf checks cover every token it received (any other non-zero ones are unsolicited airdrops); the mastercopy has no owner or sweep selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
