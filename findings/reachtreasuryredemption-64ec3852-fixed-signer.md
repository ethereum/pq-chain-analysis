---
id: reachtreasuryredemption-64ec3852-fixed-signer
format: 2
title: 'ReachTreasuryRedemption: its fixed signer must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the redemption and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  name: ReachTreasuryRedemption
  code: verified
  code_url: https://etherscan.io/address/0x64ec3852be38ee1252d828f55c9c898e1c132172#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda68602c9d65337c75bf0593972d9731895592e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  file: contracts/ReachTreasuryRedemption.sol
  line: 81
  has: if (ECDSA.recover(digest, signature) != quoteSigner) revert InvalidQuote();
  says: redeem recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  file: contracts/ReachTreasuryRedemption.sol
  line: 53
  has: quoteSigner = quoteSigner_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  fn: quoteSigner()(address)
  is: '0xa26c71326fac07469c2af7cfea49641660ab66dc'
  says: A signer fixed at deployment is 0xa26c71326fac07469c2af7cfea49641660ab66dc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa26c71326fac07469c2af7cfea49641660ab66dc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x0a1924b64c26fbe8712a5ca7a0645dc0f41a401d0a3ad7dc2ed297abe2102f83'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  file: 'contracts/ReachTreasuryRedemption.sol'
  line: 75
  has: 'QUOTE_TYPEHASH, msg.sender, amount, creditUsdMicros, redemptionId, issuedAt, deadline'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  data: '0x6b291987000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000006afd0f7d000000000000000000000000000000000000000000000000000000006afd10b300000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "0xf8618030"
  says: "a redemption with a wrong signature is refused (InvalidQuote)"
  for: [notes]
- id: state-1
  call: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  fn: paused()(bool)
  is: false
  says: "the pause is off"
  for: [notes]
- id: state-2
  call: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  fn: MAX_QUOTE_SECONDS()(uint256)
  is: "900"
  says: "a quote lasts at most 900 seconds"
  for: [notes]
- id: guard-1
  source: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  file: "contracts/ReachTreasuryRedemption.sol"
  line: 58
  has: "function unpause() external onlyOwner { _unpause(); }"
  says: "the owner lifts the pause"
  for: [notes]
- id: guard-2
  source: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  file: "contracts/ReachTreasuryRedemption.sol"
  line: 73
  has: "if (usedRedemptionIds[redemptionId]) revert RedemptionAlreadyUsed(redemptionId);"
  says: "a redemption works once"
  for: [notes]
- id: owner-now
  call: '0x64ec3852be38ee1252d828f55c9c898e1c132172'
  fn: owner()(address)
  is: '0xda68602c9d65337c75bf0593972d9731895592e3'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0xda68602c9d65337c75bf0593972d9731895592e3'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: "the owner is an account with an EIP-7702 delegation"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders need the key's signature and lose the redemption; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "c846687bf9d0453be7b0a5c755b4aca8d2869f9ebe76af879345c83c1473a83a"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the full run of runs.json at 445367fc passes on a fork of the block with ecrecover answered as the signer, and the same call without that stops at the signature; the guards named match the source"
  claims: "7e7e8aabc226cd06847d4c01100238b80f872fb2b5a3c39d62fbf3bf74758e5b"
related: []
---

## What happens

ReachTreasuryRedemption accepts a call to redeem only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Holders can't make the key vouch.

## Evidence

- [redeem](https://etherscan.io/address/0x64ec3852be38ee1252d828f55c9c898e1c132172#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x64ec3852be38ee1252d828f55c9c898e1c132172#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xa26c…66dc](https://etherscan.io/address/0xa26c71326fac07469c2af7cfea49641660ab66dc), an account without code.

## Reviewer notes

### Mechanism

redeem (contracts/ReachTreasuryRedemption.sol, line 60) recovers a signer on line 81 and tests it on line 81 against a signer fixed at deployment (quoteSigner() returns 0xa26c71326fac07469c2af7cfea49641660ab66dc). Neither isValidSignature selector is in the code, so that account is never asked. quoteSigner is written on line 53 of contracts/ReachTreasuryRedemption.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Holders lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: redeem needs the pause off, as it is now. A signed quote names a redemption that works once and lasts at most 900 seconds. Only the owner, the account 0xda68602c (it holds an EIP-7702 delegation), can change that (pause, unpause). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2026-09-28, recovering 0xa26c…66dc; 6 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
