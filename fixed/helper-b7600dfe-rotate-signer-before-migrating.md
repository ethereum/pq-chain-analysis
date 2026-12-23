---
id: helper-b7600dfe-rotate-signer-before-migrating
format: 2
title: Oracle helper's owner and settings freeze if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner account takes real code; the owner can install a new key with changeOwner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  name: Helper
  project: multidata
  code: verified
  code_url: https://etherscan.io/address/0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new owner key with changeOwner, signed by the current key through privilegedCall, before the owner
  account takes real code.
evidence_level: source
checks:
- id: role
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/Helper.sol
  line: 31
  has: Helps to sync participants at the signing the oracle contract updates
  says: 'the contract''s own notice: it syncs the participants that sign the oracle contract''s updates'
  for:
  - what
- id: privcall
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/MultipartyCommons.sol
  lines:
  - 63
  - 71
  has: address(this).call(privilegedCallData)
  says: privilegedCall checks the signature of the call data, then calls the contract itself with it
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/MultipartyCommons.sol
  line: 85
  has: return ECDSA.recover(generateMessageHash(hashStruct), v, r, s) == mpOwner();
  says: the signature is recovered with ECDSA and must come from the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 79
  - 80
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: ECDSA.recover calls ecrecover with all remaining gas and reverts when it returns nothing
  for:
  - what
- id: selfcall
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/MultipartyCommons.sol
  line: 17
  has: 'require(msg.sender == address(this), "MP: NO_ACCESS");'
  says: functions marked selfCall accept only calls from the contract itself
  for:
  - evidence-1
  - what
- id: applic
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/MultipartyCommons.sol
  lines:
  - 22
  - 27
  has: 'require(!usedSalt[salt], "MP: DUPLICATE");'
  says: a privileged change needs only a deadline not yet passed and an unused salt besides the signature
  for:
  - evidence-2
- id: change
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/NonProxiedOwnerMultipartyCommons.sol
  lines:
  - 29
  - 53
  has: mpOwner_ = newOwner;
  says: changeOwner, a selfCall function, replaces the owner, the quorum and the participants
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setdur
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/Helper.sol
  lines:
  - 140
  - 148
  has: selfCall
  says: setDurations accepts only calls from the contract itself
  for:
  - what
- id: setban
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/Helper.sol
  lines:
  - 351
  - 357
  has: selfCall
  says: setBanDuration accepts only calls from the contract itself
  for:
  - what
- id: setthr
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/Helper.sol
  lines:
  - 368
  - 374
  has: selfCall
  says: setThresholdIntervalForBan accepts only calls from the contract itself
  for:
  - what
- id: owner
  call: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  fn: mpOwner()(address)
  is: '0x77708f4e94c79e3aa130bedfbe0492b7d61e0ddb'
  says: the stored owner key whose signature privilegedCall accepts
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: quorum
  storage: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the quorum is 1
  for:
  - evidence-2
- id: plen
  storage: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the participant list holds 1 address
  for:
  - evidence-2
  - whose
- id: part0
  storage: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x00000000000000000000000077708f4e94c79e3aa130bedfbe0492b7d61e0ddb'
  says: the only participant is the owner's address
  for:
  - evidence-2
  - whose
- id: deleg
  code: '0x77708f4e94c79e3aa130bedfbe0492b7d61e0ddb'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x77708f4e94c79e3aa130bedfbe0492b7d61e0ddb'
  is: 27
  says: the owner's account has sent 27 transactions
  for:
  - notes
- id: noup
  selector: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - what
- id: noup2
  selector: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - what
- id: team
  source: '0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28'
  file: contracts/MultipartyCommons.sol
  line: 48
  has: keccak256(bytes("Multidata.Multiparty.Protocol")),
  says: the signing domain names the Multidata multiparty protocol
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b7600dfe, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Multidata oracle Helper: the owner, participants and settings change only through privilegedCall,
    which needs an ECDSA signature from the stored owner (MultipartyCommons.sol line 85). No upgrade, no ERC-1271.
    Live: owner 0x7770 (an EIP-7702 delegation, 27 transactions) is the only participant, quorum 1, and can install
    a new key with changeOwner first. If it takes real code first, nothing can change these again. LOW -> INFORMATIONAL
    PQ-17, liveness. project multidata rests on the signing-domain string in the verified source (lead to confirm).
    The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified selfCall setters require the owner's ECDSA signature; pinned checks show a live delegated owner, and no alternative management path or duplicate was found."
  claims: "3a7cbea26895f31d8d975f775c00daf4e52fe2a140c6d39cab8f9467b97b834e"
related: []
---

## What happens

This helper coordinates the participants that sign an oracle's updates. Its owner key, participants and settings change only by a call that the stored owner key signs with ECDSA. If that account takes real code first, they can never change again; an EIP-7702 delegation keeps working.

## Evidence

- [privilegedCall](https://etherscan.io/address/0xb7600dfe45c64f31b49df345e0e4cd2a0cfb6d28#code) checks the owner's ECDSA signature and calls the contract itself; changeOwner and the setters take only that call.
- The [owner](https://etherscan.io/address/0x77708f4e94c79e3aa130bedfbe0492b7d61e0ddb) is the only participant, quorum one; it holds an EIP-7702 delegation, not real code, so the signed path is live.

## Reviewer notes

### Mechanism

privilegedCall hashes the call data under the contract's EIP-712 domain, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas and reverts on a zero result, and requires it to equal mpOwner(). It then calls the contract itself with that data, guarded only by a deadline and an unused salt. changeOwner, setDurations, setBanDuration and setThresholdIntervalForBan accept only calls from the contract itself, so the owner cannot call them directly. changeOwner_ replaces the owner, the quorum and the participant list. At the block the owner is 0x7770...0ddb, the quorum is 1 and the only participant is the same address; that account holds an EIP-7702 delegation and has sent 27 transactions, so the key is live. Under EIP-8151 its signature still recovers while it holds a delegation. Once it holds real code, ecrecover returns nothing, ECDSA.recover reverts, and the owner, participants and settings can no longer change; the code has no upgrade function. The participant functions check the caller, not a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the recovered address is compared directly with mpOwner() (MultipartyCommons.sol line 85).
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 79); the dossier lists no replay.
- Ruled out: a direct path: changeOwner and the setters require the contract itself as caller (MultipartyCommons.sol line 17); privilegedCall is the only call the contract makes to itself (line 67).
- Ruled out: other signature checks: reveal, revealSignature and acceptOperation take signature arguments but never read them (Helper.sol lines 218, 237, 328); commit and the other participant functions check the caller only (MutationsStorage.sol line 31).
- Ruled out: an unset key or a key with real code: mpOwner() is set and its account holds an EIP-7702 delegation, which still recovers.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
