---
id: officialguardian-452579ff-rotate-signer-before-migrating
format: 2
title: Guardian managers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a manager moves its account to real code; the owner can swap that manager first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x452579ff98fe4380b75956d548d09f044dd06737'
  name: OfficialGuardian
  code: verified
  code_url: https://etherscan.io/address/0x452579ff98fe4380b75956d548d09f044dd06737#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfbbdec9bd33324b960195d9ff951377d41a35980'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a manager with removeManager and addManager before that manager's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x452579ff98fe4380b75956d548d09f044dd06737'
  file: OfficialGuardian.sol
  line: 865
  has: return isManager(_signHash.recoverECDSASigner(_signature))?
  says: isValidSignature approves only when the ECDSA-recovered signer is a manager
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x452579ff98fe4380b75956d548d09f044dd06737'
  file: OfficialGuardian.sol
  line: 635
  has: return ecrecover(signHash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x452579ff98fe4380b75956d548d09f044dd06737'
  file: OfficialGuardian.sol
  lines:
  - 814
  - 819
  has: function addManager(address manager)
  says: the owner adds a manager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x452579ff98fe4380b75956d548d09f044dd06737'
  file: OfficialGuardian.sol
  lines:
  - 823
  - 828
  has: removeAddressFromSet(MANAGER, manager);
  says: the owner removes a manager
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x452579ff98fe4380b75956d548d09f044dd06737'
  fn: owner()(address)
  args: []
  is: '0xfbbdec9bd33324b960195d9ff951377d41a35980'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xfbbdec9bd33324b960195d9ff951377d41a35980'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xfbbdec9bd33324b960195d9ff951377d41a35980'
  is: 501
  says: 'the owner has sent 501 transactions: a live key'
  for:
  - justification
- id: nummgr
  call: '0x452579ff98fe4380b75956d548d09f044dd06737'
  fn: numManagers()(uint256)
  args: []
  is: '0'
  says: no manager is set at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-452579ff, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OfficialGuardian (Loopring code): isValidSignature approves only an ECDSA signature from a manager;
    no manager at the block, owner can add one, so dormant not closed. Migration notice, INFORMATIONAL (was LOW);
    candidate, guarded wallets unknown. Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: isValidSignature (OfficialGuardian.sol:865) approves only isManager(ecrecover signer); addManager/removeManager are onlyOwner (814-828); the owner is a live no-code key, numManagers is 0 (dormant, reopenable)."
  claims: "2aa1a74c15ce0f9d1fce3d67cb23d802d3ebc6991977d72897916115cbeb234a"
related: []
---

## What happens

This guardian approves a signature for wallets only when ECDSA recovers one of its managers. A manager whose account takes real code stops counting; an EIP-7702 delegation keeps working. It has no manager now, so it approves nothing until the owner adds one.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x452579ff98fe4380b75956d548d09f044dd06737#code) accepts a signature only if the ECDSA signer is a manager.
- The [owner](https://etherscan.io/address/0xfbbdec9bd33324b960195d9ff951377d41a35980) can add and remove managers; the manager list is empty.

## Reviewer notes

### Mechanism

isValidSignature (lines 856-868) recovers the signer with recoverECDSASigner (lines 607-639, plain ecrecover on a 65-byte signature with v 27 or 28) and returns the ERC-1271 magic value only when that address is in the manager set. There is no ERC-1271 or code-size branch for a manager with code. addManager and removeManager (lines 814-828) are onlyOwner; the owner is an account with no code and 501 transactions at the block. transact (lines 879-894) lets a manager call whitelisted targets directly; it needs no signature. At the block numManagers is 0, so the signed path is dormant: the owner can reopen it by adding a manager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a manager with code: isValidSignature has none (lines 856-868).
- Ruled out: a fixed gas amount: the recovery is Solidity ecrecover, which forwards all gas.
- Ruled out: a closed path: no manager is set, but the owner is a live account with no code and can add one (addManager, lines 814-819).
- Ruled out: a takeover of initOwner: it requires owner to be zero, and owner is set (line 852).

### Questions

- Which wallets name this address as a guardian, and does any of them offer its guardians a direct on-chain approval beside the signature? That needs logs or the wallets' state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
