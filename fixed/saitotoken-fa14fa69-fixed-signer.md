---
id: saitotoken-fa14fa69-fixed-signer
format: 2
title: SAITO minting ends for good if any of its three owner keys moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when an owner moves its own account to real code; the three keys are fixed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa14fa6958401314851a17d6c5360ca29f74b57b'
  name: SaitoToken
  code: verified
  code_url: https://etherscan.io/address/0xfa14fa6958401314851a17d6c5360ca29f74b57b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5018
  basis: held
activity:
  txs_90d: 2072
impact: liveness
action: Mint any SAITO still needed before an owner moves its account to real code; keep the three owners code-free
  or delegated.
evidence_level: source
checks:
- id: sigs
  source: '0xfa14fa6958401314851a17d6c5360ca29f74b57b'
  file: home/clay/projects/saito-evm-token/contracts/SaitoToken.sol
  lines:
  - 42
  - 44
  has: == owner3, "Not approved by owner3");
  says: mint requires ECDSA signatures from owner1, owner2 and owner3
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0xfa14fa6958401314851a17d6c5360ca29f74b57b'
  file: home/clay/projects/saito-evm-token/contracts/SaitoToken.sol
  line: 41
  has: require(isOwner(), "Must be owner");
  says: only an owner can call mint
  for:
  - what
- id: fixed
  source: '0xfa14fa6958401314851a17d6c5360ca29f74b57b'
  file: home/clay/projects/saito-evm-token/contracts/SaitoToken.sol
  lines:
  - 17
  - 19
  has: owner3 = 0xA357D59D38dD963d1930efb55e1a262b42c53748;
  says: the constructor fixes the three owner keys; no other function writes them
  for:
  - action
  - evidence-1
  - justification
  - what
- id: o1code
  code: '0x41afad17a0b0e4135022ccc448d7fce0c6469d16'
  is: empty
  says: owner1 has no code
  for:
  - action
- id: o2code
  code: '0x5ac2f364482759c54c9a08b8a16f5723c8ed4cf0'
  is: empty
  says: owner2 has no code
  for:
  - action
- id: o3code
  code: '0xa357d59d38dd963d1930efb55e1a262b42c53748'
  is: empty
  says: owner3 has no code
  for:
  - action
- id: nonce
  call: '0xfa14fa6958401314851a17d6c5360ca29f74b57b'
  fn: mintingNonce()(uint32)
  is: 1
  says: one mint has happened
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-fa14fa69, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: no minter role exists, so a new minter cannot mint SAITO; say: mint needed supply before
    an owner migrates, keep owners code-free or 7702-delegated, or migrate to a new token (the card was edited after
    this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SaitoToken: mint needs ECDSA signatures from all three owner keys, fixed in the constructor;
    SAITO has no other minter, so if any owner takes real code minting ends for good; transfers are unaffected:
    liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The refuter''s one objection (the action named a new minter,
    which the token cannot have) was applied by the reader.'
related: []
---

## What happens

SAITO mints new tokens only when an owner calls mint with ECDSA signatures from all three owner keys, which the constructor fixed. If any of the three takes real code, its signature stops recovering and minting ends for good; an EIP-7702 delegation keeps working. Transfers are unaffected.

## Evidence

- [mint](https://etherscan.io/address/0xfa14fa6958401314851a17d6c5360ca29f74b57b#code) requires ECDSA signatures from owner1, owner2 and owner3, set once in the constructor.

## Reviewer notes

### Mechanism

mint (SaitoToken.sol lines 40-57) requires isOwner() of the caller, then recovers three signatures over the prefixed message with ecrecover and requires each to equal owner1, owner2 and owner3 in turn. The constructor (lines 13-20) writes the three addresses; no function writes them again. A signer whose account has real code recovers nothing under EIP-8151, so mint reverts for every later call. All three owners are accounts without code at the block; owner1 has sent 4 transactions, owner2 and owner3 none (they sign only). mintingNonce is 1: one mint happened.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or direct path for an owner with code: mint has none (lines 40-57).
- Ruled out: a closed path: there is no supply cap or pause, so minting stays open (lines 40-57).
- Ruled out: funds at stake: the 2 token balances the contract holds have no exit function in any case; existing balances and transfers do not use the owner keys.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
