---
id: cryptobird-1d374037-signed-shortcut-lost
format: 2
title: Crypto Bird signed relayed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A signed relayed call stops for holders whose accounts take real code; the same call made directly
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d3740379db7b86999d2ef60ca745f213e25684a'
  name: CryptoBird
  code: verified
  code_url: https://etherscan.io/address/0x1d3740379db7b86999d2ef60ca745f213e25684a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e5fa1ccae91b7e0a510e0109650c981517a1dc2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0x1d3740379db7b86999d2ef60ca745f213e25684a'
  file: CryptoBird.sol
  line: 1639
  has: ecrecover(
  says: the signed path recovers the signer with ecrecover and compares it with the named user
  for:
  - evidence-1
  - justification
  - what
- id: open
  source: '0x1d3740379db7b86999d2ef60ca745f213e25684a'
  file: CryptoBird.sol
  line: 1573
  has: function executeMetaTransaction(
  says: executeMetaTransaction is public with no pause or window guard in its head
  for:
  - what
- id: name
  call: '0x1d3740379db7b86999d2ef60ca745f213e25684a'
  fn: name()(string)
  is: Crypto Bird
  says: the contract's name
  for:
  - notes
- id: ok
  call: '0x1d3740379db7b86999d2ef60ca745f213e25684a'
  data: '0x0c53c51c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a0515902455873378d2f30772efac02d1d888be15556526b6dd8267ac4227186b12362fb5c4ea86fb0a330b882d92556d07eb84eb28a76aa7fa830c792b8dc25de000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a valid signature of a throwaway key for that key as user is accepted
  for:
  - justification
  - what
- id: wrong
  call: '0x1d3740379db7b86999d2ef60ca745f213e25684a'
  data: '0x0c53c51c000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000a0515902455873378d2f30772efac02d1d888be15556526b6dd8267ac4227186b12362fb5c4ea86fb0a330b882d92556d07eb84eb28a76aa7fa830c792b8dc25de000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: the same signature with another user is refused
  for:
  - evidence-1
  - what
- id: direct
  call: '0x1d3740379db7b86999d2ef60ca745f213e25684a'
  data: '0xa22cb46500000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: the user can make the same call directly
  for:
  - justification
  - what
- id: no-1271
  call: '0x1d3740379db7b86999d2ef60ca745f213e25684a'
  data: '0x0c53c51c000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000a0515902455873378d2f30772efac02d1d888be15556526b6dd8267ac4227186b12362fb5c4ea86fb0a330b882d92556d07eb84eb28a76aa7fa830c792b8dc25de000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Signer and signature do not match
  says: a user with code that answers the ERC-1271 magic value does not make a bad signature pass
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d374037, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): executeMetaTransaction recovers the signer with ecrecover
    only (no ERC-1271 branch: a stub is refused) and has no guard, live as read; the direct call still works.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (CryptoBird.sol:1573-1640) needs signer==ecrecover, has no guard and ran live at the block (ok); direct setApprovalForAll works; 1271 stub refused."
  claims: "5b7d3c9466f044fa67547329a85616ddd929097321038df827616c43b4b74309"
related: []
---

## What happens

Crypto Bird runs a relayed call only when an ECDSA signature recovers to the named user. A user whose account takes real code loses the signed path;. The same call made directly by the holder still works; nothing blocks the signed path.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x1d3740379db7b86999d2ef60ca745f213e25684a#code) compares the user with the ECDSA recovery of the signature.

## Reviewer notes

### Mechanism

recover: the signed path compares the named user with ecrecover. open: executeMetaTransaction carries no pause or window guard. ok: a throwaway key's valid signature is accepted and wrong: a signature for another user reverts. direct: the holder calls the same function itself. no-1271: a stub with code answering the ERC-1271 magic value does not make a bad signature pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: with stub code answering the magic value at the user, the bad signature is still refused (no-1271).
- Ruled out: Whether any holder has moved to real code is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
