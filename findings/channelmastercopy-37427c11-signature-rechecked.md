---
id: channelmastercopy-37427c11-signature-rechecked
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
  address: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 100
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 4700
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Have both participants withdraw the 4,700.74 USDC with both signatures before either account takes real code.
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
  code: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: slot-alice
  storage: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  slot: '0x1'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: alice, the first participant, is 0xe3cf…4492
  for:
  - evidence-2
- id: slot-bob
  storage: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  slot: '0x2'
  is: '0x0000000000000000000000000e783b7b5272352167cef2c5ea05479cc79edac6'
  says: bob, the second participant, is 0x0e78…dac6
  for:
  - evidence-2
- id: alice-code
  code: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-2
- id: bob-code
  code: '0x0e783b7b5272352167cef2c5ea05479cc79edac6'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-2
- id: last-tx
  tx: '0xef9e47627d2a31663ffa32117e5c55ba662dd77a02055257d37984286edd3c27'
  to: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  ok: true
  says: the withdrawal of 4,670.036772 USDC (nonce 4) sent by alice in block 12,144,662 succeeded
  for:
  - evidence-2
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x187f80d153f75d1131a874847ff7418c86454a05033060d80a7c565bacfb39d0000000000000000000000000000000000000000000000000000000000000001c7bcb8d02247bcd0c9f859dfb23ce41eb88d35310ac3efff6908fb72aa69326835b8c70bf6e374f56959b1ea95fe90f3b6e3ab2aab17121dff1451ffd1f071c38'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the withdrawal's first signature, on its Vector-prefixed commitment, recovers to alice
  for:
  - evidence-2
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x187f80d153f75d1131a874847ff7418c86454a05033060d80a7c565bacfb39d0000000000000000000000000000000000000000000000000000000000000001bd1880ea0accff3b4e6779c81c9a04e7fcd5a962fe047d349e88b5d2ab0e956197a3ba69b70dc6d8ba48769e4e0936f349f8735c725fbb1f036872cad29d74d6a'
  is: '0x0000000000000000000000000e783b7b5272352167cef2c5ea05479cc79edac6'
  says: the withdrawal's second signature recovers to bob
  for:
  - evidence-2
- id: executed
  call: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  fn: getWithdrawalTransactionRecord((address,address,address,uint256,uint256,address,bytes))(bool)
  args:
  - - '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
    - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - '0x9325564ade7683706107685cf1993678b1163261'
    - 4670036772
    - 4
    - '0x0000000000000000000000000000000000000000'
    - 0x
  is: true
  says: the channel records that withdrawal (4,670.036772 USDC, nonce 4) as executed
  for:
  - evidence-2
- id: withdraw-executes
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCWithdraw.sol
  lines:
  - 63
  - 78
  has: isExecuted[wdHash] = true;
  says: withdraw marks the withdrawal executed in the same call that pays it, so an unexecuted one leaves no record
  for:
  - evidence-2
  - notes
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  is: '4700747797'
  says: the channel holds 4,700.747797 USDC
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: no channel state is stored and no dispute phase is set; nothing clears it, so no dispute was ever opened
  for:
  - evidence-3
  - what
- id: no-exit-alice
  call: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 0
  says: alice has no USDC registered as exitable
  for:
  - evidence-3
- id: no-exit-bob
  call: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x0e783b7b5272352167cef2c5ea05479cc79edac6'
  is: 0
  says: bob has no USDC registered as exitable
  for:
  - evidence-3
- id: transferred
  call: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '4670036772'
  says: the channel has paid out 4,670.036772 USDC in all
  for:
  - notes
- id: deposits-alice
  call: '0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '9370784469'
  says: alice deposited 9,370.784469 USDC through depositAlice
  for:
  - notes
- id: alice-nonce
  nonce: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 187
  says: alice's account has sent 187 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0x0e783b7b5272352167cef2c5ea05479cc79edac6'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA recoveries (CMCWithdraw 92-99, CMCAdjudicator 351-358, LibChannelCrypto 13-28); node shows live path: no dispute, nothing exitable, 4,700.75 USDC"
  claims: "b6cb76482d7e35c5cfb56b120507919c15de5b661719cb4df5b52e75e23437b6"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need both participants' ECDSA signatures; nothing newer than the 2021 nonce-4 withdrawal is recorded and a withdrawal executes in the call that presents it, so only the holder's own act is lost"
  claims: "7c1c4633b4a85d85b3c03d2e94dd8753064b4db81c35f1e44ef4cf41b194488f"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both exits need both ECDSA signatures; no state was ever stored, the one payout executed, and no unexecuted withdrawal another party acted on is recorded."
  claims: "e92be5ed85cecd15b2dbc89099e3934507230cede6760cd975cee2cdf5fb5b93"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 100, which matches the family's published in-use list"
  claims: "c0a80798711db5cd6d7efc5f30c6a69ca67c2b15f691a814ac84a51fca68a80a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; copies 100 matches the family list; whose users rests on CMCCore.sol 37-38 of the shared implementation"
  claims: "bcc77f40bba287f77a6ca7a365690ab38b46d1b7880d55ee6011873a5d3c8f9e"
related: []
---

## What happens

This channel holds 4,700.74 USDC and pays out only on both participants' ECDSA signatures. No co-signed state is stored and no unexecuted withdrawal is on record, so a migration costs each holder only its own future co-signing. Both must withdraw first.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- The [last withdrawal](https://etherscan.io/tx/0xef9e47627d2a31663ffa32117e5c55ba662dd77a02055257d37984286edd3c27) carries both signatures; they recover to the two participants, accounts without code, and it is the only payout the channel ever made.
- The [channel](https://etherscan.io/address/0x37427c1187fc6c5a8ea6cdf5b713551e3bc19f22) holds 4,700.74 USDC; no dispute is open and nothing is registered for exit.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105…0476. alice (slot 1) and bob (slot 2) are set once in setup (CMCCore 44-52). withdraw (CMCWithdraw 52-83) and disputeChannel (CMCAdjudicator 85-122) each require checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch; ECDSA reverts on a zero recovery. exit pays only amounts registered by defundChannel/defundTransfer, which need a state stored by disputeChannel and its defund phase. At the block: dispute slots 3-8 zero (nothing deletes them), nothing exitable, 4,700.747797 USDC and 0 ETH held. alice deposited 9,370.784469 USDC; 4,670.036772 USDC left by the 2021 withdrawal, recorded as executed, whose signatures recover to alice and bob. Neither has code; alice sent 187 transactions, bob none. Under EIP-8151 a participant whose account has real code recovers to nothing, so it can no longer co-sign a fresh state or withdrawal. Nothing co-signed is on record: no dispute was ever opened, so no state is stored, and the one payout, the 2021 withdrawal, executed in the call that presented it. No signature another party acted on is recorded, so a migration takes only the holders' own future co-signing, and both must sign afresh.

### Checks

- Header facts: this address alone, at block 26,438,999; 100 addresses run this code.
- Ruled out: ERC-1271 or another path for a signer with code: checkSignature (LibChannelCrypto 13-19) only compares the recovered address.
- Ruled out: an exit without both signatures: nothing exitable, no dispute stored, no owner, admin or rescue function.
- Ruled out: the signer taking it back alone: a dispute needs a state both signed and can be answered by a newer one; no timeout lets one party leave alone.
- Ruled out: an unused implementation: this clone is set up and has paid out USDC; the mastercopy refuses direct calls.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is listed.
- Ruled out: whose money: alice deposited all but 0.0001 USDC, but the split is set by the latest state both signed off chain; left empty.
- Ruled out: a co-signed state or an unexecuted withdrawal another party acted on: no dispute was ever opened, and the only payout is the 2021 withdrawal, recorded as executed; a withdrawal executes in the call that presents it, so an unexecuted one leaves no record.
- Ruled out: other copies: 1,647 addresses run this code; none was read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: rated INFORMATIONAL instead of CRITICAL, as a migration notice: nothing on chain records a state or withdrawal newer than the 2021 one, so only the holder's own act is lost. Confirmed by a reader of another model family (Z.ai GLM).
- 2026-12-11: objection settled: the rating rests on what is on record, not on excluding a state held off chain. The rating stands.
