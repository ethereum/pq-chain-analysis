---
id: channelmastercopy-77601f7c-signature-rechecked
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
  address: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 2999
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Have both participants withdraw the 3,000 USDC with both signatures before either account takes real code.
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
  has: 'require(amount > 0, "CMCAsset: NO_OP");'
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
- id: clone-target
  bytecode: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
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
  says: 'the mastercopy refuses direct calls: it is used only through clones'
  for:
  - notes
- id: alice
  storage: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  slot: '0x1'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the first participant (alice) stored in slot 1 is 0xe3cf…4492
  for:
  - evidence-2
- id: bob
  storage: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  slot: '0x2'
  is: '0x0000000000000000000000003aaef38e0b21ce819c81218698c0ad357f240107'
  says: the second participant (bob) stored in slot 2 is 0x3aae…0107
  for:
  - evidence-2
- id: alice-code
  code: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-2
- id: bob-code
  code: '0x3aaef38e0b21ce819c81218698c0ad357f240107'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-2
- id: alice-nonce
  nonce: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 187
  says: alice's account has sent 187 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0x3aaef38e0b21ce819c81218698c0ad357f240107'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  is: '3000000100'
  says: the channel holds 3,000.0001 USDC
  for:
  - action
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: dispute-state
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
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
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getDefundNonce(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: USDC was never defunded
  for:
  - what
- id: no-exit-alice
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 0
  says: alice has no USDC registered as exitable
  for:
  - what
- id: no-exit-bob
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x3aaef38e0b21ce819c81218698c0ad357f240107'
  is: 0
  says: bob has no USDC registered as exitable
  for:
  - what
- id: transferred
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: the channel has paid out no USDC
  for:
  - evidence-2
  - what
- id: deposits-bob
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '3000000100'
  says: the code counts 3,000.0001 USDC as bob's deposits
  for:
  - notes
- id: deposits-alice
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: alice deposited no USDC through depositAlice
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358, no ERC-1271); node: no dispute, no exitable, 3,000 USDC held, path live"
  claims: "20f0b33de928009e3839fd642e84de02afc377ed5076d5c4ffd005e063491844"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no transaction ever called the channel and nothing co-signed is recorded; every exit needs both fresh ECDSA signatures, so a migration only stops the holders' own future act"
  claims: "75d4342c4289780fc6a2a0966ed13d3b0ada5daa7132c12b0e4046ba24d26116"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both exits need both ECDSA signatures; no dispute, withdrawal or deposit is recorded and no state was ever stored, so only the holder's own act is lost."
  claims: "c755337c14e5d7df036f596f34ad6f2c0cdb6c80df937e6b28dc3b24fda4956d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "2fd42a72d7723348140ab6fc181be7853b13507bd653399e06327e6a0fe9bb3a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; copies 100 matches the family list; whose users rests on CMCCore.sol 37-38 of the shared implementation"
  claims: "9b843e4852eccf5536cdf880409d1dc91a730b8ef9c51ded5bb86ac625e78d0f"
related: []
---

## What happens

This channel holds 3,000 USDC and pays out only on both participants' ECDSA signatures. No dispute, withdrawal or deposit is recorded, so nothing co-signed is on record. Each must co-sign a withdrawal before migrating; a participant that migrates first can no longer sign.

## Evidence

- [withdraw and disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) need both participants' ECDSA signatures; an account with real code is never asked itself.
- The [channel](https://etherscan.io/address/0x77601f7c9d324442a36af975a73414e18e7fd50b) holds 3,000 USDC and has paid out none; no dispute, withdrawal or deposit is recorded, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105…0476. alice (slot 1) and bob (slot 2) are set once in setup and never replaced. withdraw and disputeChannel require checkSignature for both: ECDSA.recover of a prefixed digest compared with the stored address, with no ERC-1271 branch; ECDSA reverts on a zero result. exit pays only amounts registered by defundChannel or defundTransfer, which need a state stored by disputeChannel and its defund phase. At the block slots 3 to 8 and getChannelDispute are zero (no dispute ever stored), getDefundNonce(USDC) and both exitable amounts are 0, getTotalTransferred(USDC) is 0, and the channel holds 3,000.0001 USDC, which the code counts as bob's deposits. Under EIP-8151 a participant whose account has real code recovers to nothing, so it can no longer co-sign a fresh state or withdrawal; nothing co-signed is recorded on chain (no state was ever stored, and a withdrawal executes in the call that presents it), so no signature another party can still present is voided, and both must sign afresh.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: ERC-1271 or another way to ask a signer with code: checkSignature (LibChannelCrypto lines 13-19) only compares the recovered address.
- Ruled out: A way out without signatures: exit pays only registered amounts, both 0; no dispute is stored; the source has no owner, admin or rescue function and the clone cannot be upgraded.
- Ruled out: An unused implementation: this clone has its own parties and USDC; the mastercopy refuses direct calls.
- Ruled out: A failure with nobody migrating: the recovery forwards all gas; no replay is recorded for this code.
- Ruled out: Whose money: the code counts the 3,000.0001 USDC as bob's deposits, but the split is set by states signed off chain and who holds the keys is not shown, so whose is left empty.
- Ruled out: use: alice's nonce is 187 and bob's 0; nothing it stores shows a call beyond setup. alice is also alice of the channel 0x0885…1ae7, a separate card.
- Ruled out: a newer co-signed state or an unexecuted withdrawal: no state was ever stored and a withdrawal is executed in the call that presents it, so nothing co-signed is recorded on chain.
- Ruled out: The other copies are other channels with their own state; none was read for this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: rated INFORMATIONAL instead of CRITICAL, as a migration notice: no transaction ever called the channel and nothing co-signed is recorded, so no signature another party can still present is voided; only the holder's own act is lost. Confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-11: objection settled: the card no longer says no transaction ever called it (no check backs it); the rating rests on the state read. The rating stands.
