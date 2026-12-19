---
id: ovt-627f388e-signed-shortcut-lost
format: 2
title: OVT card holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed signed way, and only by moving its account to real code; direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x627f388e51247f15610a75e1af87fad12c8a9ba6'
  name: OVT
  code: verified
  code_url: https://etherscan.io/address/0x627f388e51247f15610a75e1af87fad12c8a9ba6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf8657ada5664cba05af3ef7ac7d507e8151bee85'
value:
  usd: 108
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed meta-transactions stop once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: exec
  source: '0x627f388e51247f15610a75e1af87fad12c8a9ba6'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  line: 34
  has: function executeMetaTransaction(
  says: the relayed entry point
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x627f388e51247f15610a75e1af87fad12c8a9ba6'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 100
  has: ecrecover(
  says: the recovered signer must equal the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x627f388e51247f15610a75e1af87fad12c8a9ba6'
  file: contracts/meta-transactions/ContentMixin.sol
  line: 7
  has: if (msg.sender == address(this)) {
  says: a self-call is run as the appended user
  for:
  - evidence-1
  - justification
  - what
- id: direct-fn
  selector: '0x627f388e51247f15610a75e1af87fad12c8a9ba6'
  fn: transferFrom(address,address,uint256)
  says: a direct transferFrom exists
  for:
  - action
  - justification
  - what
- id: approve-fn
  selector: '0x627f388e51247f15610a75e1af87fad12c8a9ba6'
  fn: setApprovalForAll(address,bool)
  says: a direct setApprovalForAll exists
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x627f388e51247f15610a75e1af87fad12c8a9ba6'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x627f388e51247f15610a75e1af87fad12c8a9ba6'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-627f388e-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMetaTransaction (NativeMetaTransaction.sol, line 34) calls verify, which recovers the
    signer with ecrecover (line 100) and requires it to equal userAddress (lines 98-99); it then calls the contract
    itself with userAddress appended, and ContextMixin.msgSender (ContentMixin.sol, line 7) reads that address as
    the sender. The relayed functions (transferFrom, approve, setApprovalForAll) are public and open to the user''s
    own direct call. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account
    still recovers. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block show executeMetaTransaction requires ecrecover to equal the named user, with no ERC-1271 path, while transferFrom and setApprovalForAll stay open to direct calls; PQ-19, migration-notice, INFORMATIONAL and liveness follow the rules."
  claims: "cb9a4ff2a82e5686f266fdf474b60b333e0d42f8d28455fad50165382b7656ec"
related: []
---

## What happens

The OVT card contract runs a call for a user when a relayer submits the user's ECDSA signature, and the user can make the same call directly. A user whose account takes real code can no longer use the relayed way; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x627f388e51247f15610a75e1af87fad12c8a9ba6#code) recovers the signer with ECDSA, requires it to equal the named user, then runs the call as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 34) calls verify, which recovers the signer with ecrecover (line 100) and requires it to equal userAddress (lines 98-99); it then calls the contract itself with userAddress appended, and ContextMixin.msgSender (ContentMixin.sol, line 7) reads that address as the sender. The relayed functions (transferFrom, approve, setApprovalForAll) are public and open to the user's own direct call. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: verify calls ecrecover directly in Solidity, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
