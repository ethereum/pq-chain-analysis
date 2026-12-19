---
id: custodian-4694a843-fixed-signer
format: 2
title: Custodian refuses unlocks from signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Unlocks stop only if signers move to real code; the signer set is fixed at deployment and no function
  changes it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4694a84398f5eed776c03033703c5caaa2ac6428'
  name: Custodian
  code: verified
  code_url: https://etherscan.io/address/0x4694a84398f5eed776c03033703c5caaa2ac6428#code
  copies: 3
  family: 6aa4c42501fb4af8478c9e5193487c91
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep at least two signer accounts free of real code, or move to a new custodian with other keys before signers
  migrate.
evidence_level: source
checks:
- id: rec1
  source: '0x4694a84398f5eed776c03033703c5caaa2ac6428'
  file: Custodian.sol
  lines:
  - 176
  - 177
  has: require(signerSet[signer1]);
  says: the first signature is recovered with ecrecover and its signer must be in the set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0x4694a84398f5eed776c03033703c5caaa2ac6428'
  file: Custodian.sol
  lines:
  - 179
  - 180
  has: require(signerSet[signer2]);
  says: the second signature is recovered with ecrecover and its signer must be in the set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0x4694a84398f5eed776c03033703c5caaa2ac6428'
  file: Custodian.sol
  line: 181
  has: require(signer1 != signer2);
  says: the two signers must differ
  for:
  - action
  - evidence-1
  - what
- id: ctor
  source: '0x4694a84398f5eed776c03033703c5caaa2ac6428'
  file: Custodian.sol
  lines:
  - 99
  - 101
  has: signerSet[_signers[i]] = true;
  says: the constructor writes the signer set; it is the only line that sets signerSet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: primary
  call: '0x4694a84398f5eed776c03033703c5caaa2ac6428'
  fn: primary()(address)
  is: '0xc27a72e63e2e9a0065563e0f96fc653169b371c0'
  says: the primary key is 0xc27a...71c0
  for:
  - evidence-2
- id: primary-signer
  call: '0x4694a84398f5eed776c03033703c5caaa2ac6428'
  fn: signerSet(address)(bool)
  args:
  - '0xc27a72e63e2e9a0065563e0f96fc653169b371c0'
  is: true
  says: the primary key is also in the signer set
  for:
  - evidence-2
- id: primary-eoa
  code: '0xc27a72e63e2e9a0065563e0f96fc653169b371c0'
  is: empty
  says: the primary key's account has no code
  for:
  - evidence-2
- id: count
  call: '0x4694a84398f5eed776c03033703c5caaa2ac6428'
  fn: requestCount()(uint256)
  is: 0
  says: no unlock request has ever been made
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4694a84398f5eed776c03033703c5caaa2ac6428'
  is: 0
  says: the custodian holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-4694a843, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Custodian (verified): an unlock runs only when two different keys of its signer set sign; the
    set is written only in the constructor, no ERC-1271 path. Migration notice (PQ-17), re-rated from MEDIUM to
    INFORMATIONAL. Never used (requestCount 0, 0 ETH); not GUSD''s custodian, contrary to the old note (the token
    names other custodians). Open questions on who names it as custodian and how many signers were installed keep
    it a candidate. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: source and checks settle it: signerSet written only in constructor (Custodian.sol:99-101), completeUnlock ecrecover-only needing two distinct set signers (176-181), requestCount 0, no ETH"
  claims: "b7e162c0f153363ba35e0bf1e2003af148f60a68fd379f566e5c882fa3d27b00"
related: []
---

## What happens

This custodian runs an unlock only when two different keys from its signer set sign the request with ECDSA. The set is fixed at deployment, so a signer whose account takes real code stops counting for good; an EIP-7702 delegation keeps working. No unlock has been requested here, and it holds no ETH.

## Evidence

- [completeUnlock](https://etherscan.io/address/0x4694a84398f5eed776c03033703c5caaa2ac6428#code) recovers two signatures with ECDSA and requires both signers in the set and different.
- The [constructor](https://etherscan.io/address/0x4694a84398f5eed776c03033703c5caaa2ac6428#code) is the only place that adds signers; the primary key, an account without code, is one of them.

## Reviewer notes

### Mechanism

Custodian (verified, Solidity 0.5). requestUnlock records a request (primary key, or anyone paying 1 ETH with a longer time lock). completeUnlock recovers two personal-sign signatures over the request hash with ecrecover (lines 176-180), requires each recovered address to be in signerSet and the two to differ (line 181), then after the time lock calls the stored callback with the lock id. signerSet is written only in the constructor (lines 99-101); the other functions (deleteUncompletableRequest, extendRequestTimeLock) do not touch it, and the contract is not a proxy. So a signer whose account takes real code no longer recovers, and unlocks keep working only while two signers without real code remain. requestCount is 0 at the block, so no request was ever made here.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: completeUnlock has none (lines 156-209).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards enough gas; nothing breaks with nobody migrating.
- Ruled out: a signature-rechecked rating: signatures approve a request at completion time; no other party holds one it acted on.
- Ruled out: the earlier MEDIUM rating: nothing breaks unless signers move their accounts to real code, which makes this a migration notice.
- Ruled out: a link to Gemini dollar: GUSD's proxy 0x056fd409... names custodian 0x39dc6ed3..., and its implementation names 0x342c1b88...; neither is this address.

### Questions

- Which contracts, if any, name this address as their custodian, and so rely on its unlocks? No dependent is known and requestCount is 0.
- How many signers the constructor installed (the set is a mapping; only the creation transaction or logs show it).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
