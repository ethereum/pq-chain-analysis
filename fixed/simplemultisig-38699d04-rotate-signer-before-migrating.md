---
id: simplemultisig-38699d04-rotate-signer-before-migrating
format: 2
title: Multisig owners must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Owners that move to real code stop counting; a quorum of the others can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38699d04656ff537ef8671b6b595402ebdbdf6f4'
  name: SimpleMultiSig
  label: 'PAXOS: PAXG Fees'
  code: verified
  code_url: https://etherscan.io/address/0x38699d04656ff537ef8671b6b595402ebdbdf6f4#code
  copies: 21
  family: f9810ce48fc335d2331639d97fe22a64
  upgradeable: 'no'
value:
  usd: 3228
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any owner key through setOwners, signed by three owners, before that owner's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x38699d04656ff537ef8671b6b595402ebdbdf6f4'
  file: SimpleMultiSig.sol
  lines:
  - 82
  - 83
  has: require(recovered > lastAdd && isOwner[recovered]);
  says: each signature is recovered with ECDSA and must be a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: setowners
  source: '0x38699d04656ff537ef8671b6b595402ebdbdf6f4'
  file: SimpleMultiSig.sol
  lines:
  - 65
  - 67
  has: setOwners_(threshold_, owners_);
  says: setOwners replaces the owner set and threshold
  for:
  - action
  - justification
- id: selfcall
  source: '0x38699d04656ff537ef8671b6b595402ebdbdf6f4'
  file: SimpleMultiSig.sol
  line: 66
  has: require(msg.sender == address(this));
  says: only the wallet itself, through execute, can call setOwners
  for:
  - action
  - what
- id: threshold
  call: '0x38699d04656ff537ef8671b6b595402ebdbdf6f4'
  fn: threshold()(uint256)
  args: []
  is: '3'
  says: three owner signatures are required
  for:
  - action
  - what
- id: owners
  call: '0x38699d04656ff537ef8671b6b595402ebdbdf6f4'
  fn: ownersArr(uint256)(address)
  args:
  - 19
  is: '0xea835d74f32bafb03d59040bb67cc028ce1e6c31'
  says: the wallet has a 20th owner (index 19)
  for:
  - what
- id: owners-end
  call: '0x38699d04656ff537ef8671b6b595402ebdbdf6f4'
  fn: ownersArr(uint256)(address)
  args:
  - 20
  reverts: true
  says: there is no 21st owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38699d04, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SimpleMultiSig (verified, tagged ''PAXOS: PAXG Fees''): moves funds when 3 of its 20 owners sign
    with ECDSA (threshold() = 3; no ERC-1271), and any 3 owners can replace an owner through execute -> setOwners
    (used 46 times): moved from wallets-fixed-signers to rotate-signer-before-migrating, INFORMATIONAL PQ-17 (re-rated
    from LOW). None of the owners has code. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass at the block: ECDSA owner recovery, setOwners callable only by the wallet itself, threshold 3 of 20. A key holder who rotates first fits PQ-17, an INFORMATIONAL migration notice with liveness impact."
  claims: "76e09236825858f241344e90dd156f7a71f2c2ec0e767fd265349dd5c78f8aa9"
related: []
---

## What happens

This multisig moves funds only when 3 of its 20 owners sign with ECDSA. An owner whose account moves to real code stops counting, since there is no other way to approve; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x38699d04656ff537ef8671b6b595402ebdbdf6f4#code) recovers each signature with ECDSA and requires a stored owner.

## Reviewer notes

### Mechanism

execute (lines 71-94) requires exactly threshold signatures, recovers each with ecrecover over an EIP-712 hash (line 82) and requires the recovered address to be an owner, in ascending order (line 83), then calls the destination. setOwners (lines 65-68) is callable only by the contract itself, so a quorum can replace owners through execute. At the block, the threshold is 3 of 20 owners and nonce is 46. The wallet holds about 0.85 PAXG.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 path: execute has none (lines 71-94).
- Ruled out: a direct-call path for owners: the only functions are execute, setOwners (self-call only) and the payable fallback.
- Ruled out: fixed gas: ecrecover is the Solidity builtin with all gas (line 82).
- Ruled out: no calls in the last 90 days; the dossier's leads show recoveries up to block 22,082,581, so it is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
