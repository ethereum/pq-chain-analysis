---
id: contract-70802c98-fixed-signer
format: 2
title: Tokens locked in a bridge stay there once either fixed key's account has code
status: candidate
severity: CRITICAL
justification: "Every release needs two keys fixed in the code; users can't make them vouch, and nobody can replace them."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x70802c9881f975caaa4ef9a344317a1be5f7a4e8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x09d12b53ed0b91ce25584698d8d472e24cebe434"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Keep both keys' accounts free of code; move to a bridge whose keys can be replaced before users lock tokens here."
evidence_level: bytecode
checks:
- id: attester
  call: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  fn: attester()(address)
  is: "0x09d12b53ed0b91ce25584698d8d472e24cebe434"
  says: "the first key a release needs"
  for: [what, evidence-1, notes]
- id: cosigner
  call: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  fn: cosigner()(address)
  is: "0xefa0249438e1a1377583ff974a14243a811f421d"
  says: "the second"
  for: [what, evidence-1, notes]
- id: attester-fixed
  bytecode: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  has: "09d12b53ed0b91ce25584698d8d472e24cebe434"
  says: "the first key is a constant in the runtime code"
  for: [what, evidence-1, justification, action, notes]
- id: cosigner-fixed
  bytecode: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  has: "efa0249438e1a1377583ff974a14243a811f421d"
  says: "so is the second"
  for: [what, evidence-1, justification, action, notes]
- id: release
  selector: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  fn: "release(address,address,uint256,bytes32,bytes,bytes)"
  says: "release takes two signatures"
  for: [what, evidence-2, notes]
- id: no-1271
  selector: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code never asks a key's account for an ERC-1271 answer"
  for: [what, notes]
- id: no-set-attester
  selector: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  fn: "setAttester(address)"
  absent: true
  says: "no function replaces the first key"
  for: [justification, notes]
- id: no-set-cosigner
  selector: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  fn: "setCosigner(address)"
  absent: true
  says: "nor the second"
  for: [justification, notes]
- id: deposit
  selector: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  fn: "deposit(address,uint256,bytes32)"
  says: "users lock tokens with deposit"
  for: [what, evidence-2, notes]
- id: released
  tx: "0x946718a16630cb8c0b840be0f102ae39ddf90e3fa40e8df47f0c79f3159d1105"
  to: "0x70802c9881f975caaa4ef9a344317a1be5f7a4e8"
  ok: true
  says: "a release that paid out"
  for: [evidence-2, notes]
- id: attester-code
  code: "0x09d12b53ed0b91ce25584698d8d472e24cebe434"
  is: empty
  says: "the first key is a plain account today"
  for: [notes]
- id: cosigner-code
  code: "0xefa0249438e1a1377583ff974a14243a811f421d"
  is: empty
  says: "so is the second"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge locks tokens that users send to Solana and pays them out when they come back. Each payout needs the signatures of two keys fixed in the code, checked with ecrecover only. Once either key's account has real code, locked tokens stay: users can't make it vouch and no function replaces it.

## Evidence

- [Two addresses in the code](https://etherscan.io/address/0x70802c9881f975caaa4ef9a344317a1be5f7a4e8#code), returned by attester() and cosigner(), are the only ones a release accepts.
- [A release](https://etherscan.io/tx/0x946718a16630cb8c0b840be0f102ae39ddf90e3fa40e8df47f0c79f3159d1105) with both signatures paid tokens out in December 2026; users lock tokens with deposit.

## Reviewer notes

### Mechanism

Unverified code, 6,682 bytes, read from the bytecode. deposit pulls the caller's tokens and emits the Solana recipient. release (0xd1ea4c3f) takes a token, a recipient, an amount, a reference and two signatures; it recovers both and compares them with two constants, marks the reference used and transfers the tokens. The functions that write state are createToken, deposit, release, pause and unpause, so nothing replaces a key and nothing else moves a token. Anyone may submit the signatures. Under the amended EIP-8151 a signer whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party.

### Checks

- eth_getCode at block 26,720,000: 6,682 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,720,000: 0x09d12b53ed0b91ce25584698d8d472e24cebe434
- Sourcify and Etherscan for 0x70802c9881f975caaa4ef9a344317a1be5f7a4e8: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- An abstract run of the whole runtime code, every branch: only release reaches ecrecover; the recovered address is compared with the two constants, and no function writes a key.
- The admin and launcher are the first key's own account; they can pause and create tokens, no more.
- No user has deposited yet at the block; the two releases paid out tokens the bridge created. An address that holds nothing is filed like any other.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740.
