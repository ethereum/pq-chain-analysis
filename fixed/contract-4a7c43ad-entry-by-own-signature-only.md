---
id: contract-4a7c43ad-entry-by-own-signature-only
format: 2
title: Traders whose accounts take real code can no longer sign trades on this contract
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a trader moves its own account to real code; the trade call needs that trader's own
  signature.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  code: bytecode
  code_url: https://etherscan.io/address/0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c#code
  copies: 2
  family: eacbd19c04c1bbac48ef91f6eda6b9c8
  upgradeable: 'no'
  admin: '0x7136930c8e993909d994541704ac3b14eba5a458'
value:
  usd: 16169
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: sel-submit
  bytecode: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  has: 63508ad2561461073357
  says: the dispatcher routes the trade function 0x508ad256
  for:
  - justification
  - what
- id: operator-gate
  bytecode: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  has: 6f6e6c79206f776e6572206f72206f70656172746f7220616c6c6f776564
  says: the code holds the revert text 'only owner or opeartor allowed' for the operator gate
  for:
  - what
- id: ecrec
  bytecode: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  has: 5b600060018580519060200120604051
  says: the check starts by hashing the ticket and recovering with the precompile at address 1
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the hashed ticket carries the Ethereum signed-message prefix
  for:
  - notes
- id: eq
  bytecode: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  has: 602060405103516001600160a01b0316866001600160a01b031614905095945050505050565b
  says: the check returns whether the recovered address equals the address passed in
  for:
  - evidence-1
  - justification
  - what
- id: trader-cmp
  bytecode: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  has: 8c8c8c61264b565b612a68576040805162461bcd60e51b8152602060048201
  says: the trade function calls that check and reverts when it is false
  for:
  - evidence-1
  - justification
  - what
- id: trader-msg
  bytecode: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  has: 696e76616c6964206465636f64656420747261646572207369676e6174757265
  says: the revert text is 'invalid decoded trader signature'
  for:
  - evidence-1
  - justification
  - what
- id: conn-slot
  storage: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  slot: '0x5'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: storage slot 5 holds the oracle connector address 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
  for:
  - evidence-2
  - what
- id: cb-sel
  selector: '0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c'
  fn: cbAddress()(address)
  says: the code carries the selector of cbAddress(), which it calls on the connector
  for:
  - evidence-2
  - what
- id: cb-zero
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the connector's cbAddress() is the zero address
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a7c43ad, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1/title: submit also needs a matcher signature (revert ''invalid decoded matcher signature'');
    the card names only the trader; what-3: says the connector has no callback address but not what it means (no
    trade can settle; oracle looks silent since early 2022), the dormancy rule of the registry; evidence-2 and what-3
    would read better as one dormancy sentence; the card does not say the owner has not sent a transaction since
    before block 24,000,000'
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trade contract (decompile and disassembly): an operator submits each trade, which reverts
    unless the signatures recover to the trader (and matcher) named in the call; no stored signer, so not PQ-17;
    no direct entry path, no ERC-1271 selector, all gas forwarded: candidate INFORMATIONAL PQ-21. Dormant (oracle
    connector reports no callback address; no recovery since 2020; owner an idle plain account): the card states
    the connector fact, the rest is in the notes; action left empty. Refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: trade fn 0x508ad256 recovers via precompile and requires equality with the trader in call data"
  claims: "474a397de1866303d9e8b7edda67a1ef440d2bb41e319373256bdf59353afa19"
related: []
---

## What happens

An operator submits each trade; the call reverts unless the signature recovers to the trader named in it. A trader whose account takes real code no longer passes that check; an EIP-7702 delegation keeps working. At the block its oracle connector reports no callback address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x4a7c43add8aecb827e2d3b0a89d5cd2d7b28539c#code) recovers each trade signature and reverts with 'invalid decoded trader signature' unless it equals the trader.
- The [oracle connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6#readContract) it calls returns the zero address from cbAddress().

## Reviewer notes

### Mechanism

Unverified code, read from a decompiler and the disassembly. Selector 0x508ad256 is gated to operators ('only owner or opeartor allowed'). It passes two (address, v, r, s) tuples, a trader and a matcher, to the internal check at 0x264b, which hashes the ticket with the Ethereum signed-message prefix, calls the recovery precompile with all remaining gas and returns recovered == the address in the call; a false result reverts with 'invalid decoded trader signature' or 'invalid decoded matcher signature'. Both addresses come from the call data, not from storage. A real call in block 10,423,419 pulled ERC-20 stakes from both parties into the contract. No dispatcher entry registers the caller itself. The owner (nonce 385, no code) can add operators; the ETH balance is 8.96 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a stored signer: both recovered addresses are compared with call arguments, so this is not PQ-17 (the row's old issue)
- Ruled out: a direct entry path: none of the 44 dispatcher selectors enters the caller itself
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS before STATICCALL), so no PQ-14
- Ruled out: ERC-1271: the check has no code-size branch and no signer-contract call

### Questions

- Does any operator still submit trades? The study's tables show recoveries here only up to 2020 and none in the last 90 days; older logs need a wide scan the reviewer cannot run.
- Which team runs it: the contract is unverified and names no project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
