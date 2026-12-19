---
id: channelmastercopy-d47b214c-signature-rechecked
format: 2
title: Channel participant loses its balance if the other's account takes real code
status: confirmed
severity: CRITICAL
justification: 'No update path: once one participant''s account takes real code, the co-signed state the other holds
  stops counting.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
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
action: Ask both participants to withdraw the DAI with both signatures before either account takes real code; the
  code cannot change.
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
  has: commitment.checkSignature(bobSignature, bob)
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
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovery uses the precompile and reverts when it returns no address
  for:
  - evidence-1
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
  - what
- id: dispute-both
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 351
  - 358
  has: commitment.checkSignature(bobSignature, ccs.bob)
  says: a channel state is rejected unless alice's and bob's signatures on it both recover
  for:
  - evidence-1
  - what
- id: dispute-nonce
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 99
  - 113
  has: channelDispute.nonce < ccs.nonce
  says: a dispute needs a co-signed state with a higher nonce than the stored one, and then sets its expiries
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
  has: 'require(amount > 0, "CMCAsset: NO_OP");'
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
- id: clone-target
  bytecode: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: the mastercopy's call to the recovery forwards all gas
  for:
  - notes
- id: direct
  call: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: getAlice()(address)
  reverts_with: ONLY_VIA_PROXY
  says: the mastercopy refuses a direct call with ONLY_VIA_PROXY
  for:
  - notes
- id: no-owner
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: owner()
  absent: true
  says: the channel code has no owner function
  for:
  - notes
- id: no-transfer-ownership
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferOwnership(address)
  absent: true
  says: the channel code has no transferOwnership function
  for:
  - notes
- id: no-sweep
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: the channel code has no token sweep
  for:
  - notes
- id: no-withdraw-all
  selector: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: withdraw()
  absent: true
  says: the channel code has no withdraw() without arguments
  for:
  - notes
- id: alice
  storage: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  slot: '0x1'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) stored in slot 1 is 0xe688…a910
  for:
  - evidence-3
- id: bob
  storage: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  slot: '0x2'
  is: '0x00000000000000000000000060094e8a8ac2f179f0ce8bfcf20bd420312a1962'
  says: the second participant (bob) stored in slot 2 is 0x6009…1962
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x60094e8a8ac2f179f0ce8bfcf20bd420312a1962'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: alice-nonce
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  says: alice's account has sent 6,244 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0x60094e8a8ac2f179f0ce8bfcf20bd420312a1962'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  is: '1000000000000000000000'
  says: the channel holds 1,000 DAI
  for:
  - action
  - evidence-3
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  is: 0
  says: the channel holds no MANA
  for:
  - notes
- id: tok-f5b2
  call: '0xf5b2c59f6db42ffcdfc1625999c81fdf17953384'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  is: 0
  says: the channel holds none of token 0xf5b2…3384
  for:
  - notes
- id: tok-070c
  call: '0x070c0147884d7cf984afbc2eb6f3428a39b5e229'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  is: 0
  says: the channel holds none of token 0x070c…e229
  for:
  - notes
- id: tok-6545
  call: '0x6545b409acdd7e1be14c835b5c3b826c5d312d02'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  is: 0
  says: the channel holds none of token 0x6545…2d02
  for:
  - notes
- id: tok-0f2e
  call: '0x0f2e0a2323683dd67a0a98550cacd1a2b68c762d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  is: '3999990000'
  says: the channel holds 3,999,990,000 base units of token 0x0f2e…762d
  for:
  - notes
- id: tok-d3e8
  call: '0xd3e8695d2bef061eab38b5ef526c0f714108119c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  is: '100000000000000'
  says: the channel holds 100,000,000,000,000 base units of token 0xd3e8…119c
  for:
  - notes
- id: nft-9842
  call: '0x98427ec763f93a724cc4f26e2309114623155bad'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  - 0
  is: 0
  says: the channel holds no ERC-1155 token 0 of 0x9842…5bad
  for:
  - notes
- id: nft-36f0
  call: '0x36f047edc9cc620d9fb19612bc880cc93cc7e469'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  - 0
  is: 0
  says: the channel holds no ERC-1155 token 0 of 0x36f0…e469
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and no dispute phase is set: no dispute was ever opened'
  for:
  - evidence-2
  - what
- id: defund-nonce
  call: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  fn: getDefundNonce(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: 0
  says: DAI was never defunded
  for:
  - notes
- id: no-exit-alice
  call: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x60094e8a8ac2f179f0ce8bfcf20bd420312a1962'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - notes
- id: transferred
  call: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '18695127498163509475290'
  says: the channel has paid out 18,695.127… DAI
  for:
  - notes
- id: deposits-alice
  call: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '5909500000000000000000'
  says: the code counts 5,909.5 DAI as alice's deposits
  for:
  - notes
- id: deposits-bob
  call: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '13785627498163509475290'
  says: the code counts 13,785.627… DAI as bob's deposits
  for:
  - notes
- id: last-tx
  tx: '0x37471ba81c93d9190f6dc41c82ef36cae7a79893326d27802136c76789d751b3'
  to: '0xd47b214cb2b016d530bec9059a67a9fcf529b526'
  ok: true
  says: a transaction to this channel in block 12,000,532 succeeded
  for:
  - evidence-2
  - what
- id: sig-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x6261f3d51cb2e4ee5cc7e5ecea33df84dc6b4bdc8a19f0ca46f6bac2b810665a000000000000000000000000000000000000000000000000000000000000001b577257c8c80aaf60efc22416658861e8560333d8493659ea40434f1c55046dee75d7f4171264d27c58294a1c538dbd3f2e088c75e076b622fb763dc423ba1f8a'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: one signature over a digest recovers to alice
  for:
  - evidence-2
- id: sig-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x6261f3d51cb2e4ee5cc7e5ecea33df84dc6b4bdc8a19f0ca46f6bac2b810665a000000000000000000000000000000000000000000000000000000000000001b14a75016d5b9aa5a64d78b69642f294d210577753480303ea451ad86c0c03abe4189bfaccf14ca2f34ec6f2f072f253493765e440b405e273f28beaf21437b0c'
  is: '0x00000000000000000000000060094e8a8ac2f179f0ce8bfcf20bd420312a1962'
  says: a second signature over the same digest recovers to bob
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel require both ECDSA recoveries (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358), no ERC-1271; no dispute stored, 1,000 DAI held: path live"
  claims: "88a6c16c773e00faa6aab40d8e1ce70dcce6e93a1bcac645b3f5a9fab2410d7f"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need the two stored participants' ECDSA signatures; no dispute stored, 1,000 DAI held at the block; fixed 45-byte clone, no owner or sweep selector"
  claims: "d02062cc2f80a8dc6918a0d71bade4926292a7d53474bbcc00d26b424d935798"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified source calls both channel participants users who deposit their own funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "cfeec3536da2f52a869ddacb7797724f52ea2eae956435d72c9ca80ede95ef70"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); no dispute ever stored (never reset in source), 1,000 DAI held"
  claims: "a9fa3ef31c3d0de17123c4534b621f7b9dce381ae4aeda299bdb3fa5a80e212b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "e15d6df8e968550a11303178aae08a91c2742a7c1fc18c939508b27cef71393f"
related: []
---

## What happens

This channel pays out only when both participants sign with ECDSA. If either account takes real code, no withdrawal or dispute passes and the other loses. Neither amended rule helps: only the migrated one's own code could vouch, which the other cannot make it do; warming changes only the price.

## Evidence

- [withdraw and disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) need both participants' ECDSA signatures; an account with real code is never asked itself.
- A [transaction](https://etherscan.io/tx/0x37471ba81c93d9190f6dc41c82ef36cae7a79893326d27802136c76789d751b3) to the channel succeeded. Two signatures over one digest recover to both participants; no dispute was ever stored.
- The [channel](https://etherscan.io/address/0xd47b214cb2b016d530bec9059a67a9fcf529b526) holds 1,000 DAI; both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105…0476 with no upgrade function. alice (slot 1, 0xe688…a910) and bob (slot 2, 0x6009…1962) are set once in setup. withdraw and disputeChannel require checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch; ECDSA reverts on a zero result. exit asks no signature but pays only amounts registered by defundChannel or defundTransfer, which need a dispute's defund phase. At the block no dispute was ever stored (getChannelDispute all zero, getDefundNonce(DAI) 0), no DAI is exitable for either participant, and 1,000 DAI is held. Either party holding a state both signed can today open a dispute alone, and defund it after the timeouts. Under EIP-8151 a participant with real code recovers to nothing, so that state and any co-signed withdrawal the other holds are void, and the DAI stays. A transaction in block 12,000,532 succeeded. Two signatures over one digest recover to alice and bob.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: ERC-1271 or another way to ask a signer with code: checkSignature only compares the recovered address.
- Ruled out: an owner or rescue exit: the mastercopy has no owner(), transferOwnership, transferAnyERC20Token or withdraw() selector; exit pays only registered amounts, and no DAI is registered for either participant.
- Other assets read: MANA and tokens 0xf5b2…3384, 0x070c…e229 and 0x6545…2d02 read 0, and two ERC-1155 ids read 0; token 0x0f2e…762d holds 3,999,990,000 base units and token 0xd3e8…119c 100,000,000,000,000 base units. No ETH.
- Ruled out: a timed exit one signer takes alone: no dispute was ever stored, so nothing was or can be defunded without a co-signed state.
- Ruled out: an unused implementation: this clone has its own parties and DAI; the mastercopy refuses direct calls.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas.
- Ruled out: whose money: the source calls both participants users who deposit (check whose).
- Ruled out: use: alice's nonce is 6,244, bob's 0. Other copies were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-12: value.whose set to users and backed by a check (task #2225).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 100, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
