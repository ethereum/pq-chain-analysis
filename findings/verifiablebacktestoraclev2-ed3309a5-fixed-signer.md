---
id: verifiablebacktestoraclev2-ed3309a5-fixed-signer
format: 2
title: Backtest oracle's fixed Atlas signer must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, strategy owners lose the signed price and can''t make it vouch; nothing replaces it.'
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
  basis: held
activity:
  txs_90d: 36
impact: liveness
unfixed: third-party
action: Deploy a version that reads the Atlas signer from storage before that signer moves its account to real code.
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
  says: "commitStrategy acts for its sender: strategy owners send it with the signature"
  for:
  - what
  - justification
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Strategy owners bring the key's signature and lose the signed price; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "dad1d189711f60ed1baab36bbef6d7a82174394ad185aa4d3144d02bdfefcb28"
related: []
---

## What happens

The oracle needs an Atlas-signed price payload to commit a strategy or attest a result. It accepts one signer, written into the code. If that account takes real code, both calls revert. Strategy owners cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [The signer is a constant](https://etherscan.io/address/0xed3309a515ca607c4687f096d6e60e639e03d793#code), and only that address passes the check.
- [The recovery reverts](https://etherscan.io/address/0xed3309a515ca607c4687f096d6e60e639e03d793#code) when the precompile returns nothing.

## Reviewer notes

### Mechanism

commitStrategy and revealAndAttest both call _getVerifiedFeedDataLenient, which unpacks the trailing payload (reverts without the magic marker), recovers the signer with ecrecover and reverts unless it equals the constant ATLAS_SIGNER. 'Lenient' covers only a missing feed id. Under EIP-8151 ecrecover returns nothing for an account with real code, so both calls revert. No setter exists for the signer; the owner can only add attestors. slashExpired still pays pending bonds to the owner after the grace period. Amended text: strategy owners need the key's signature and lose the signed price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovery is a raw ecrecover staticcall with no fallback.
- Ruled out: a fixed gas amount: the staticcall forwards gas().
- Ruled out: the signer already has real code: it is an account with no code and nonce 0 at the block; the oracle is in use (36 calls in the 90 days to the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
