---
id: contract-9b71a944-rotate-signer-before-migrating
format: 2
title: Smart account owners must be replaced here before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an owner's account takes real code; the account can swap owners before that.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  code: bytecode
  code_url: https://etherscan.io/address/0x9b71a9447053116f17d0e63ce289030d2b839588#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an owner here (enable a new one, disable the old one) before that owner's account takes real code.
evidence_level: bytecode
checks:
- id: sel-validate
  selector: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the code answers the ERC-4337 v0.6 validateUserOp selector
  for:
  - what
- id: sel-enable
  selector: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  fn: enable(bytes)
  says: the code has enable(bytes)
  for:
  - action
- id: sel-disable
  selector: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  fn: disable(bytes)
  says: the code has disable(bytes)
  for:
  - action
- id: recover-gas
  bytecode: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  has: 6020600160806000855afa
  says: the recovery is a STATICCALL to the ecrecover precompile given all remaining gas
  for:
  - justification
  - what
- id: rotate-add
  bytecode: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  has: 7fc82bdbbf677a2462f2a7e22e4ba9abd209496b69cd7b868b3b1d28f76e09a40a
  says: the code emits OwnerAdded(address,address), the event of the path that sets an owner for the caller
  for:
  - action
  - evidence-2
  - justification
- id: rotate-remove
  bytecode: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  has: 7fe594d081b4382713733fe631966432c9cea5199afb2db5c3c1931f9f93003679
  says: the code emits OwnerRemoved(address,address), the event of the path that clears an owner for the caller
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: accepts-owner
  call: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x333daf9211111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004162e28266ee8ed7bedd9b78eb41a610817faa84c5d5dd8c0a05239c6936d26ebe190a9a48689311d4964ce61e6b115f071faf844eac2633af0a9d15ff539c61e21c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x9b71a9447053116f17d0e63ce289030d2b839588':
      stateDiff:
        '0xcd064ee0c54b069e9446b0ab5728414747ae970a1d5a943fc6e2d2b7df9c3464': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with test key 0x7e5f...5bdf listed as owner of account 0x...aa, validateSignature accepts its ECDSA signature
    (returns 0)
  for:
  - evidence-1
  - justification
  - what
- id: refuses-other
  call: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x333daf9211111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004162e28266ee8ed7bedd9b78eb41a610817faa84c5d5dd8c0a05239c6936d26ebe190a9a48689311d4964ce61e6b115f071faf844eac2633af0a9d15ff539c61e21c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same signature is refused (returns 1) when the key is not listed for that account
  for:
  - evidence-1
  - justification
  - what
- id: valid-caller
  call: '0x9b71a9447053116f17d0e63ce289030d2b839588'
  from: '0x00000000000000000000000000000000000000aa'
  fn: validCaller(address,bytes)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - 0x
  override:
    '0x9b71a9447053116f17d0e63ce289030d2b839588':
      stateDiff:
        '0xcd064ee0c54b069e9446b0ab5728414747ae970a1d5a943fc6e2d2b7df9c3464': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: validCaller answers true for a listed owner calling the account directly
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b71a9447053116f17d0e63ce289030d2b839588'
  is: 0
  says: the validator holds no ETH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9b71a944, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: validCaller lets a listed owner act by calling the account directly with no signature,
    so an owner with real code does not ''stop counting''; the card should say signatures stop counting and the
    direct-call path remains; pattern: PQ-17 is fixed by a vouch but the card has no unfixed, while its userOp check
    runs in ERC-4337 validation where the owner cannot vouch (no-vouch); the card should state unfixed: no-vouch
    for userOps, or be sorted as fixed given the direct and ERC-1271 paths (the card was edited after this answer)'
- who: reader-178, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified smart-account validator keeping an ECDSA owner list per account: operations and signatures
    pass only when ECDSA recovers a listed owner, with no ERC-1271 call; the account rotates owners with enable/disable.
    PQ-17 INFORMATIONAL, covered, so no unfixed. Corrections by the reader: on the refuter''s objection What happens
    no longer says an owner stops counting altogether, and after the verify_card rejection it says only what the
    check shows: validCaller still answers yes for a listed owner (whether an account honours validCaller stays
    an open question, with which accounts list owners here).'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stubbed owner accept/refuse calls, enable/disable rotation for the caller, no 1271 selectors, and 'validCaller still answers yes', now limited to what valid-caller shows, back every claim"
  claims: "be8c5d56bf5d39e7824399d727dfd05c3ca6c8af1c65698556c82c5b2517310d"
related: []
---

## What happens

This validator checks operations and signatures for smart accounts against a list of ECDSA owners it keeps per account. An owner whose account takes real code stops counting for signatures, though validCaller still answers yes for it. EIP-7702 delegations keep working.

## Evidence

- With a test owner listed for an account, the [validator](https://etherscan.io/address/0x9b71a9447053116f17d0e63ce289030d2b839588#code) accepts its ECDSA signature; without it, it refuses.
- Its [unverified code](https://etherscan.io/address/0x9b71a9447053116f17d0e63ce289030d2b839588#code) adds owners (enable) and removes them (disable) for the calling account, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified bytecode (3,179 bytes), read from its disassembly and a decompiler. validateUserOp (0x3a871cdd) and validateSignature (0x333daf92) hash the given hash with the caller's address, recover the signer with the ecrecover precompile (STATICCALL to address 1 with all remaining gas; 64- and 65-byte signatures), then retry with the Ethereum signed-message prefix, and pass (return 0) only if isOwner[signer][msg.sender] is set in the mapping at slot 0; else they return 1. enable(bytes) (0x0c959556) reads a 20-byte address from its data, calls getOwners() (0xa0e67e2b) on it and sets isOwner[owner][msg.sender] for each, emitting OwnerAdded. disable(bytes) (0x8fc925aa) takes a list of addresses and clears isOwner[owner][msg.sender], emitting OwnerRemoved. Both act only for msg.sender, so the account itself rotates its owners through whatever authorises its own calls. validCaller(address,bytes) (0x9ea9bd59) returns isOwner[caller][msg.sender], so an account may also let an owner act by a direct call; whether one does depends on the account's code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile is given GAS (bytes 6020600160806000855afa), so nothing breaks at activation with nobody migrating.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and its only external calls are the precompile and getOwners().
- Ruled out: an upgrade path: the tool read no proxy slots, no DELEGATECALL and no owner() or admin().
- Ruled out: a direct-call path beside the signature: validCaller answers true for a listed owner, but whether an account routes direct calls through it is the account's own code, which is not identified here; this card stays a rotation notice.
- Ruled out: OwnerAdded and OwnerRemoved logs in the 2,000 blocks after deployment (20,726,934 to 20,728,933) and the 2,000 blocks up to block 26,438,999: none.

### Questions

- Has any account ever enabled this validator? OwnerAdded (topic 0xc82bdbbf677a2462f2a7e22e4ba9abd209496b69cd7b868b3b1d28f76e09a40a) logs of this address between blocks 20,726,934 and 26,438,999 would name the accounts and owners; I could read only two 2,000-block windows, both empty.
- Which smart account code uses this validator (it matches the selectors of a Kernel v2 style validator), and does that account let an owner act by a direct call through validCaller? If it does, the right notice is the signed-shortcut one.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
