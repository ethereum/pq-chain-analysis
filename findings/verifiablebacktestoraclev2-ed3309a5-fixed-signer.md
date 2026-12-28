---
id: verifiablebacktestoraclev2-ed3309a5-fixed-signer
format: 2
title: 'Strategy bonds are lost if the oracle''s fixed price signer takes real code'
status: confirmed
severity: CRITICAL
justification: 'If the price signer takes real code, no result can be attested and bonds go to the owner; nothing replaces the key.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  name: VerifiableBacktestOracleV2
  code: verified
  code_url: https://etherscan.io/address/0xed3309a515ca607c4687f096d6e60e639e03d793#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcec009f44c3d3074a20094ee5188cd918fc768a0'
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d: 36
impact: funds-loss
unfixed: third-party
action: 'Move to an oracle whose price signer can be replaced, and attest every open strategy before the signer''s account takes real code.'
evidence_level: source
checks:
- id: const
  source: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  file: contracts/VerifiableBacktestOracleV2.sol
  line: 23
  has: address internal constant ATLAS_SIGNER = 0x59eD4701224fD9e2a85Ef2946c2ab828C1dDC600;
  says: the accepted signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hook
  source: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  file: contracts/VerifiableBacktestOracleV2.sol
  line: 124
  has: return recoveredSigner == ATLAS_SIGNER;
  says: only that address is authorised
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  file: contracts/atlas-oracle/libraries/PullOracleSignature.sol
  lines:
  - 65
  - 68
  has: SIGNATURE_RECOVERY_FAILED_SELECTOR
  says: an empty ecrecover result reverts
  for:
  - evidence-2
  - justification
  - what
- id: commit
  source: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  file: contracts/VerifiableBacktestOracleV2.sol
  line: 176
  has: _getVerifiedFeedDataLenient(BTC_USD_FEED_ID)
  says: commitStrategy authenticates the payload
  for:
  - what
- id: attest
  source: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  file: contracts/VerifiableBacktestOracleV2.sol
  line: 237
  has: _getVerifiedFeedDataLenient(BTC_USD_FEED_ID)
  says: revealAndAttest authenticates the payload
  for:
  - what
- id: marker
  source: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  file: contracts/atlas-oracle/libraries/PullOracleCodec.sol
  lines:
  - 52
  - 54
  has: INVALID_MARKER_SELECTOR
  says: a call without the payload marker reverts
  for:
  - what
- id: signer-eoa
  code: '0x59ed4701224fd9e2a85ef2946c2ab828c1ddc600'
  is: empty
  says: the signer is an account with no code
  for:
  - what
- id: "who-sends"
  source: "0xed3309a515ca607c4687f096d6e60e639e03d793"
  file: "contracts/VerifiableBacktestOracleV2.sol"
  line: 158
  has: "require(agentIdentity.getAgentByAddress(msg.sender) != 0, \"Must register agent before committing\");"
  says: "commitStrategy acts for its sender, who posts the bond"
  for:
  - what
  - justification
  - notes
- id: "bond-back"
  source: "0xed3309a515ca607c4687f096d6e60e639e03d793"
  file: "contracts/VerifiableBacktestOracleV2.sol"
  line: 270
  has: "(bool success, ) = payable(commitment.submitter).call{value: bondToReturn}(\"\");"
  says: "revealAndAttest returns the bond, after the price payload is checked"
  for:
  - whose
  - what
  - justification
  - notes
- id: "bond-lost"
  source: "0xed3309a515ca607c4687f096d6e60e639e03d793"
  file: "contracts/VerifiableBacktestOracleV2.sol"
  line: 288
  has: "(bool sent, ) = payable(owner).call{value: bond}(\"\");"
  says: "slashExpired sends the bond to the owner"
  for:
  - what
  - justification
  - notes
- id: "slash-open"
  source: "0xed3309a515ca607c4687f096d6e60e639e03d793"
  file: "contracts/VerifiableBacktestOracleV2.sol"
  line: 277
  has: "function slashExpired(uint256 commitmentId) external nonReentrant {"
  says: "anyone can call slashExpired"
  for:
  - what
- id: "grace"
  source: "0xed3309a515ca607c4687f096d6e60e639e03d793"
  file: "contracts/VerifiableBacktestOracleV2.sol"
  line: 281
  has: "require(block.timestamp >= commitment.windowEnd + 30 days, \"Grace period not expired\");"
  says: "the bond can be taken 30 days after the strategy window ends"
  for:
  - what
- id: "attest-refused"
  call: "0xed3309a515ca607c4687f096d6e60e639e03d793"
  data: "0x7e2a2b07000000000000000000000000000000000000000000000000000000000000000122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001610000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016200000000000000000000000000000000000000000000000000000000000000"
  from: "0x422f6f0755bd784d64416701a552344c8749e617"
  reverts_with: "0x86c92a85"
  says: "an approved attestor's result for a pending commitment is refused without a signed payload"
  for:
  - what
  - justification
  - notes
- id: "pending"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xed3309a515ca607c4687f096d6e60e639e03d793"]
  is: "7000000000000000"
  says: "the contract holds 0.007 ETH, seven bonds of 0.001 ETH"
  for:
  - whose
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed3309a5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Refuter agreed. Issue changed from rotate-signer-before-migrating to fixed-signer: the signer is
    a constant with no setter.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ATLAS_SIGNER is a constant (VerifiableBacktestOracleV2.sol:23,124); commit/attest always authenticate via raw ecrecover that reverts on empty result; no setter or ERC-1271 path."
  claims: "b2b4ca94f42271a8b917a55360390189f79d35452bc274a6fb36e03bd556594c"
- who: "skylenet:T-01a2bdbf-3570-7270-af83-b1cc2c0808c3, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ATLAS_SIGNER is a constant; an empty ecrecover reverts; revealAndAttest returns the bond, and slashExpired sends it to the owner after 30 days; 0.007 ETH held."
  claims: "9eb1ec0b0c57222b08090a6c3b203e81a5e749650e658707384c7cf42b821168"
related: []
---

## What happens

Strategy owners post a bond, returned when their result is attested; that call needs a price payload signed by one key fixed in the code. If its account takes real code, no attestation passes, and after 30 days anyone can send the bond to the oracle's owner. Strategy owners can't make it vouch.

## Evidence

- [The signer is a constant](https://etherscan.io/address/0xed3309a515ca607c4687f096d6e60e639e03d793#code), and only that address passes the check.
- [The recovery reverts](https://etherscan.io/address/0xed3309a515ca607c4687f096d6e60e639e03d793#code) when the precompile returns nothing.

## Reviewer notes

### Mechanism

commitStrategy and revealAndAttest both call _getVerifiedFeedDataLenient, which unpacks the trailing payload (reverts without the magic marker), recovers the signer with ecrecover and reverts unless it equals the constant ATLAS_SIGNER. 'Lenient' covers only a missing feed id. Under EIP-8151 ecrecover returns nothing for an account with real code, so both calls revert. No setter exists for the signer; the owner can only add attestors.  Who loses: strategy owners with a bond posted. Seven bonds of 0.001 ETH were pending at the block, the whole 0.007 ETH held. revealAndAttest is the only call that returns a bond; slashExpired sends it to the owner. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: people who did nothing lose their bonds, and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovery is a raw ecrecover staticcall with no fallback.
- Ruled out: a fixed gas amount: the staticcall forwards gas().
- Ruled out: the signer already has real code: it is an account with no code and nonce 0 at the block; the oracle is in use (36 calls in the 90 days to the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
