---
id: beth-13f387cc-signed-shortcut-lost
format: 2
title: BETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13f387cc27021397ced4b7aca4666628a4f55474'
  name: BETH
  project: okx
  code: verified
  code_url: https://etherscan.io/address/0x329dea6b15a75be9b512be220d4a54b24a1a26d9#code
  proxy_of: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  copies: 4
  family: b55513fcd58c94111bbc9b2acb28a364
  upgradeable: 'yes'
  admin: '0xf6eb7c595b4fe592b71d16de1977cc3402f32b9a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell anyone who holds BETH that permit stops once their account takes real code; a direct approve keeps
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  file: src/contracts/beth/ERC20Rebase.sol
  line: 89
  has: 'require(ECRecover.recover(digest, v, r, s) == from, "EIP2612: invalid signature");'
  says: permit accepts the signature only when the ECDSA signer is the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  file: src/contracts/beth/ERC20Rebase.sol
  line: 90
  has: _approve(from, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve-direct
  source: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  file: src/contracts/beth/ERC20Rebase.sol
  line: 61
  has: return _approve(msg.sender, _spender, _amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  file: src/contracts/beth/ECRecover.sol
  lines:
  - 34
  - 35
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer comes from the ecrecover precompile and a zero result is rejected
  for:
  - evidence-1
  - what
- id: pause-guard
  source: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  file: src/contracts/beth/OkStorage.sol
  lines:
  - 235
  - 238
  has: 'require(!paused(), "Pausable: paused");'
  says: permit and approve stop while the token is paused
  for:
  - what
- id: team
  source: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  file: src/contracts/beth/OkStorage.sol
  line: 28
  has: keccak256("org.okx.stakedToken.totalShare")
  says: the verified source names its storage under OKX's namespace
  for:
  - project
  - what
- id: permit-sel
  selector: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has permit
  for:
  - what
- id: approve-sel
  selector: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  fn: approve(address,uint256)
  says: the running code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x329dea6b15a75be9b512be220d4a54b24a1a26d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: paused
  call: '0x13f387cc27021397ced4b7aca4666628a4f55474'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: domain
  call: '0x13f387cc27021397ced4b7aca4666628a4f55474'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x0b67d183ef9ecd98199379d0c186acd6138e804318528d6c6dc703accd2fe077'
  says: 'the proxy was initialized: its permit domain is set'
  for:
  - what
- id: shares
  call: '0x13f387cc27021397ced4b7aca4666628a4f55474'
  fn: getTotalShares()(uint256)
  is: 0
  says: 'no BETH shares exist at the block: nobody holds the token'
  for:
  - what
- id: impl-slot
  storage: '0x13f387cc27021397ced4b7aca4666628a4f55474'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000329dea6b15a75be9b512be220d4a54b24a1a26d9'
  says: the proxy runs the verified implementation 0x329dea6b
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13f387cc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. OKX BETH proxy, verified source; no shares exist at the
    block, so whose is empty. Refuter agreed; reader added the implementation-slot check to back the reviewer notes,
    and the card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Rebase.permit line 89 checks the ECDSA signer against from, approve line 61 is direct; impl slot and zero total shares read at the block"
  claims: "d75b9e490fca9d14ed6385e34e790164e1d2036b98b3d450ac8436d8751f9c6e"
related: []
---

## What happens

BETH, an OKX token, lets a holder approve a spender by an ECDSA signature (permit) or by calling approve itself. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation and a direct approve keep working. The token is not paused; nobody holds BETH at the block.

## Evidence

- [permit](https://etherscan.io/address/0x329dea6b15a75be9b512be220d4a54b24a1a26d9#code) accepts only an ECDSA signature by the holder; it never asks an account with code.
- [approve](https://etherscan.io/address/0x329dea6b15a75be9b512be220d4a54b24a1a26d9#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

The proxy at 0x13f387cc runs BETH (implementation 0x329dea6b). ERC20Rebase.permit (lines 77-91) builds the EIP-712 Permit digest with the holder's nonce and requires ECRecover.recover(digest, v, r, s) == from (line 89), then calls _approve(from, spender, value). ECRecover.recover (ECRecover.sol lines 15-38) checks s and v, calls the ecrecover precompile with all gas and rejects a zero result. There is no ERC-1271 branch. approve (lines 54-62) and increaseAllowance (lines 93-101) call _approve(msg.sender, ...) directly. permit, approve and increaseAllowance share the same guards: whenNotPaused and notBlacklisted on both parties (OkStorage lines 234-243). Under EIP-8151 a holder whose account has real code makes ecrecover return nothing, so permit reverts for that holder; the holder still approves by calling approve or increaseAllowance from its own account. Nothing is locked: transfer, transferShares and transferFrom need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Rebase.sol lines 77-91), and the implementation's code holds neither isValidSignature selector (checks no-1271, no-1271-legacy).
- Ruled out: a fixed gas amount to the precompile: ECRecover.recover uses Solidity's ecrecover, which forwards all gas (ECRecover.sol line 34). The gas 5000 in moveToStakingAddress (BETH.sol line 100) is an ETH send to the stored ethReceiver, not a recovery, and EIP-8151 does not change it.
- Ruled out: a signature another party holds and acts on later: a permit is used once, in the same call that sets the allowance, and the holder can always set the allowance directly; not PQ-15.
- Ruled out: an unused implementation: this row's address is the proxy, initialized with its own permit domain (check domain) and not paused (check paused); it has no shares at the block (check shares), so no holder is affected today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
