---
id: bonfireclub-ff051891-signed-shortcut-lost
format: 2
title: BonfireClub holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for a holder whose account takes real code; direct calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff051891852525514eb01aecc3ff29a51e09647f'
  name: BonfireClub
  code: verified
  code_url: https://etherscan.io/address/0xff051891852525514eb01aecc3ff29a51e09647f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6cb8c2081a9fa586a1a44a0baa61b62df51878b6'
value:
  usd: 108
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Send NFT calls directly from your own account, not through executeMetaTransaction, once it takes real code.
evidence_level: source
checks:
- id: meta
  source: '0xff051891852525514eb01aecc3ff29a51e09647f'
  file: BonfireClub.sol
  line: 866
  has: function executeMetaTransaction(
  says: a relayer can submit a user's signed call
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xff051891852525514eb01aecc3ff29a51e09647f'
  file: BonfireClub.sol
  lines:
  - 931
  - 933
  has: ecrecover(
  says: the recovered address must equal the named user
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xff051891852525514eb01aecc3ff29a51e09647f'
  file: BonfireClub.sol
  line: 515
  has: if (msg.sender == address(this)) {
  says: a relayed call runs as the appended user
  for:
  - evidence-1
  - what
- id: approve
  source: '0xff051891852525514eb01aecc3ff29a51e09647f'
  file: BonfireClub.sol
  line: 1065
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: approvals are open by a direct call
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0xff051891852525514eb01aecc3ff29a51e09647f'
  file: BonfireClub.sol
  line: 1084
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transfers are open to the owner's direct call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ff051891-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMetaTransaction (line 866) recovers the signer with ecrecover (lines 931-933) and requires
    it to equal userAddress, then calls the contract itself with userAddress appended; msgSender (line 515) reads
    that appended address when the caller is the contract. approve, setApprovalForAll and transferFrom use _msgSender,
    so the holder can call them directly. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relayed path (executeMetaTransaction, ecrecover compared with the named user) is the only part lost when a holder's account takes real code, and approve, setApprovalForAll and transfers stay open by direct call through _msgSender, which is PQ-19 as an INFORMATIONAL migration notice with impact liveness. Every claim is backed by a source check that passed on the node."
  claims: "edf4d3606045732ff84f310921eb86ed581d99b9d27d7622bb87b94b4f9d27ae"
related: []
---

## What happens

BonfireClub is an NFT collection that runs any of its functions for a user when a relayer submits that user's ECDSA signature. A holder whose account takes real code can no longer sign these relayed calls; an EIP-7702 delegation keeps working, and the same calls stay open directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xff051891852525514eb01aecc3ff29a51e09647f#code) checks that ecrecover returns the user named in the call, then runs the call as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (line 866) recovers the signer with ecrecover (lines 931-933) and requires it to equal userAddress, then calls the contract itself with userAddress appended; msgSender (line 515) reads that appended address when the caller is the contract. approve, setApprovalForAll and transferFrom use _msgSender, so the holder can call them directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify compares the ecrecover result only (lines 931-933).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
