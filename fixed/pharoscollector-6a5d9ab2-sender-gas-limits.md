---
id: pharoscollector-6a5d9ab2-sender-gas-limits
format: 2
title: Launch payments sent with a tight gas limit can run out of gas under EIP-8151
status: candidate
severity: LOW
justification: The signature check costs more under EIP-8151 and is paid from the sender's gas limit; a higher limit
  fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  name: PharosCollector
  code: verified
  code_url: https://etherscan.io/address/0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of pay transactions under EIP-8151 wherever it is set, and leave a margin above
  today's estimate.
evidence_level: source
checks:
- id: recover
  source: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  file: src/PharosCollector.sol
  line: 99
  has: address signer = ECDSA.recover(quoteDigest(salt, msg.sender, creator, fee, devBuy, deadline), signature);
  says: pay recovers the quote's signer with ECDSA, with the caller as payer
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  file: src/PharosCollector.sol
  line: 100
  has: if (signer == address(0) || signer != quoteSigner) revert BadQuote();
  says: pay reverts unless the recovered signer is the stored quote signer
  for:
  - evidence-1
  - what
- id: all-gas
  source: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the Solidity ecrecover builtin, which forwards all remaining gas; no gas amount is fixed
    in code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: payer
  source: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  file: src/PharosCollector.sol
  lines:
  - 98
  - 108
  has: 'payer: msg.sender,'
  says: the caller pays the fee plus dev buy and is recorded as the payer
  for:
  - what
  - whose
- id: refund
  source: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  file: src/PharosCollector.sol
  lines:
  - 137
  - 145
  has: _send(p.payer, amount);
  says: 'an unlaunched payment goes back to its payer after 7 days: the money is the payer''s'
  for:
  - whose
- id: signer
  call: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  fn: quoteSigner()(address)
  is: '0xfcb79eb0b74d5a63e5e87f14a4f6583b09931952'
  says: the stored quote signer at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xfcb79eb0b74d5a63e5e87f14a4f6583b09931952'
  is: empty
  says: the quote signer has no code at the block
  for:
  - notes
- id: cfg-admin
  call: '0x428f63fce81a9ed2ec67a0bd3f574f257b756668'
  fn: admin()(address)
  is: '0x124728710b9cf7488b1bb5f5213475182db9886f'
  says: the config's admin, who may call setQuoteSigner
  for:
  - notes
- id: admin-live
  nonce: '0x124728710b9cf7488b1bb5f5213475182db9886f'
  min: 1
  says: the config admin has sent transactions
  for:
  - notes
- id: set-signer
  source: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  file: src/PharosCollector.sol
  lines:
  - 77
  - 81
  has: if (msg.sender != config.admin()) revert NotAdmin();
  says: the config admin can replace the quote signer
  for:
  - notes
- id: tx
  tx: '0x18a470a0ff39c14be7d1bc608b4c62f9ed2abae0af44791eaa505d1640eeb4ac'
  to: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  ok: true
  says: a real pay to this address that succeeded
  for:
  - evidence-2
- id: landed
  call: '0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231'
  fn: payments(bytes32)(address,uint96,address,uint96,uint40,uint8)
  args:
  - '0x733e32e53d5b4f918213e6fb4616f03fac8bd4fae08f2ee682dd67f38b5311ae'
  is:
  - '0x5c57ca1c7a0ccf31be693cb5d0a116d5de0a9be0'
  - 0
  - '0x124728710b9cf7488b1bb5f5213475182db9886f'
  - 20000000000000000
  - 1793835431
  - 2
  says: the payment of that pay is recorded with status 2, launched
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6a5d9ab2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PharosCollector: pay checks the quote signature with ECDSA and gives the recovery all remaining gas,
    so EIP-8151''s extra recovery cost comes from the sender''s gas limit; the real pay 0x18a470a0 left 983 gas,
    below the ~3,100 extra. LOW (sender raises its limit). Refuter agreed. Candidate: no replay yet.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; no gas amount is fixed in code, so the sender's limit fixes it: LOW."
  claims: "890b2fc75e20108aa3b1bee8e06deee79198ba273ec5f74e139a4ddce6c107e4"
related: []
---

## What happens

Creators pay a launch fee and an optional dev buy here with a quote the platform signs; pay accepts it only if ECDSA recovers the stored quote signer. The recovery gets all remaining gas, so its higher cost under EIP-8151 comes from the sender's limit: a pay sent with a thin margin runs out of gas.

## Evidence

- [pay](https://etherscan.io/address/0x6a5d9ab261bf4370b4be651804c0ab0a9e0dd231#code) recovers the quote's signer with ECDSA, passing all remaining gas, and reverts unless it is the stored quote signer.
- [A real pay](https://etherscan.io/tx/0x18a470a0ff39c14be7d1bc608b4c62f9ed2abae0af44791eaa505d1640eeb4ac) to this address succeeded, and its launch is recorded as landed.

## Reviewer notes

### Mechanism

pay (PharosCollector.sol lines 92-110) checks the deadline and value, then line 99 recovers the signer of the EIP-712 Quote digest (payer = msg.sender) with OpenZeppelin ECDSA.recover, whose tryRecover calls the Solidity ecrecover builtin (ECDSA.sol line 190), which passes all remaining gas to the precompile; line 100 reverts BadQuote unless the result is the stored quoteSigner. No gas amount is fixed in code, so the extra cost of a recovery under EIP-8151 is paid from the transaction's own gas. Transaction 0x18a470a0... (block 26,344,784) is a pay to this address from 0x5c57...9be0 with a gas limit of 101,903; its receipt shows 100,920 used, 983 spare, below the about 3,100 more a recovery costs under EIP-8151. At the block its payment (salt 0x733e32e5...) has status 2 (launched). quoteSigner is 0xfcb7...1952 (no code, nonce 0); config is 0x428f...6668, whose admin is 0x1247...886f (no code, nonce 57).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery uses the ecrecover builtin (ECDSA.sol line 190), which forwards all gas.
- Ruled out: an ERC-1271 path for a quote signer with code: pay has none (lines 99-100); that is a separate notice, since the config admin can replace quoteSigner with setQuoteSigner (lines 77-81) and is a live account (nonce 57). Not folded here; the reader links the two.
- Ruled out: a closed path: pay has no pause, and quoteSigner is set at the block.
- Ruled out: the other PharosCollector 0x1c73a1be11848658a82bb01455c091471c879d57: the failing transaction the old row cited was sent to this address, not that one.

### Questions

- No replay of 0x18a470a0ff39c14be7d1bc608b4c62f9ed2abae0af44791eaa505d1640eeb4ac under EIP-8151 (run eip8151, nor eip8151_more_gas) is in this row's dossier or the study's replay record. Its receipt shows 100,920 gas used of a 101,903 limit (983 spare), below the about 3,100 more one recovery costs, so it should run out of gas at its limit and pass with more; please add the replay so the card can state it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
