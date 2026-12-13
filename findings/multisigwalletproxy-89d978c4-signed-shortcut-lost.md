---
id: multisigwalletproxy-89d978c4-signed-shortcut-lost
format: 2
title: MultiSigWalletProxy owners lose signed approval on real code
status: confirmed
severity: INFORMATIONAL
justification: 'An owner keeps the direct path: confirmTransaction by its own call still works.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8'
  name: MultiSigWalletProxy
  code: verified
  code_url: https://etherscan.io/address/0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8#code
  copies: 32
  family: ac6dda8cbb1f6e19498534e48949fcd8
value:
  usd: 1679
  basis: held
activity: {}
impact: liveness
action: Before an owner's account takes real code, have that owner confirm by calling confirmTransaction, or replace
  its key with addOwner.
evidence_level: source
checks:
- id: recover
  source: '0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8'
  file: MultiSigWalletImplementation.sol
  line: 485
  has: address currentOwner = ecrecover(digest, v, r, s);
  says: batchSignature recovers each signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8'
  file: MultiSigWalletImplementation.sol
  line: 488
  has: isOwner[currentOwner] && signer == currentOwner
  says: the recovered address must be on the owner list
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8'
  file: MultiSigWalletImplementation.sol
  lines:
  - 227
  - 231
  has: ownerExists(msg.sender)
  says: confirmTransaction lets a listed owner confirm by calling it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8'
  is: '930539227317142605'
  says: the wallet holds about 0.93 ETH
  for:
  - evidence-3
- id: required
  call: '0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8'
  fn: required()(uint256)
  is: '3'
  says: three confirmations are required
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchSignature ecrecovers owners (line 485, 488) while confirmTransaction (227) remains the direct call; no ERC-1271 path."
  claims: "27ff0e9cd6e1f8125d5013b7c52355c14c8c2aa849a892f950b3f68226a20afc"
related: []
---

## What happens

This wallet runs a transaction when owners sign it off chain with ECDSA. An owner whose account takes real code loses that path; an EIP-7702 delegation keeps working. Owners can still confirm by calling it.

## Evidence

- [batchSignature](https://etherscan.io/address/0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8#code) recovers each signature with ECDSA and accepts only an address on the owner list.
- [confirmTransaction](https://etherscan.io/address/0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8#code) lets an owner confirm by calling it, the same act without a signature.
- The wallet [holds ETH](https://etherscan.io/address/0x89d978c4de2dbf340d28389d87cd02f9af6d8bf8) and needs 3 confirmations.

## Reviewer notes

### Mechanism

batchSignature (MultiSigWalletImplementation.sol, lines 464-500) recovers each signature on line 485 and requires the result to be an owner on line 488; the account itself is never asked. confirmTransaction (lines 227-236) lets an owner confirm with msg.sender instead, and executes when enough have confirmed. The proxy delegatecalls the implementation named in its slot 0. Under EIP-8151 the recovery returns nothing for an account with real code, so only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 32 addresses run this code.
- Ruled out: Same code as the filed copy 0x139cfd93...: same code hash and same implementation in slot 0, but different owners and balance. The parent's PQ-17 reading is replaced by PQ-19 because owners can confirm directly.
- Ruled out: Whether anyone signs off chain here is not established: no check reads recent use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
