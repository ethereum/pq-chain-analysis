---
id: wadoozie-8a730da6-signed-shortcut-lost
format: 2
title: Wadoozie permit and delegateBySig stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only an account that moves to real code loses them, and approve and delegate stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  name: Wadoozie
  project: wadoozie
  code: verified
  code_url: https://etherscan.io/address/0x8a730da6d4f483917a53072d9a8e5eef4b105d72#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity:
  txs_90d: 103
impact: liveness
action: Tell WADZ holders who move their accounts to real code to approve and delegate by direct call; the signed
  ways then revert.
evidence_level: source
checks:
- id: name
  call: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: name()(string)
  is: Wadoozie
  says: the token's name is Wadoozie
  for:
  - evidence-3
- id: supply
  call: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: totalSupply()(uint256)
  is: '2000000000000000000000000000'
  says: the token has 2,000,000,000 WADZ in supply
  for:
  - evidence-3
- id: permit-recover
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 4687
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  lines:
  - 4688
  - 4690
  has: if (signer != owner) {
  says: permit accepts only the owner's own signature
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 4692
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - evidence-1
  - what
- id: permit-deadline
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 4679
  has: if (block.timestamp > deadline) {
  says: permit's time guard is the deadline the signer chooses
  for:
  - notes
- id: permit-nonce
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 4683
  has: _useNonce(owner)
  says: the signature must carry the owner's current nonce
  for:
  - notes
- id: approve
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  lines:
  - 453
  - 456
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  lines:
  - 5895
  - 5900
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: dbs-nonce
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 5901
  has: _useCheckedNonce(signer, nonce);
  says: the signature must carry the signer's current nonce
  for:
  - notes
- id: dbs-delegate
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 5902
  has: _delegate(signer, delegatee);
  says: a valid signature delegates the signer's votes
  for:
  - evidence-2
  - what
- id: dbs-expiry
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 5892
  has: if (block.timestamp > expiry) {
  says: delegateBySig's time guard is the expiry the signer chooses
  for:
  - notes
- id: delegate
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  lines:
  - 5876
  - 5878
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-write
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 5912
  has: _delegatee[account] = delegatee;
  says: the delegation is stored for the account the signature names
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 918
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile the change affects
  for:
  - what
- id: ecrecover-zero
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  lines:
  - 919
  - 921
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature, so the call reverts
  for:
  - action
  - justification
  - what
- id: contract-decl
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 6076
  has: contract Wadoozie is ERC20, ERC20Permit, ERC20Votes {
  says: the token inherits only ERC20, ERC20Permit and ERC20Votes
  for:
  - what
- id: no-owner
  selector: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-admin
  selector: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: admin()
  absent: true
  says: the code has no admin function
  for:
  - what
- id: no-pause
  selector: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-upgrade
  selector: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - what
- id: no-upgrade-call
  selector: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - what
- id: no-upgrade-plain
  selector: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: upgrade(address,address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
  - what
- id: slot-impl
  storage: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
  - upgradeable
  - what
- id: slot-admin
  storage: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
  - what
- id: slot-beacon
  storage: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0'
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
  - what
- id: code
  code: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  is: contract
  bytes: 14898
  says: the address runs its own 14,898 bytes, not a delegation or a proxy
  for:
  - evidence-3
  - upgradeable
  - what
- id: owner-revert
  call: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: owner()(address)
  reverts: true
  says: owner() reverts at the block
  for:
  - admin
  - upgradeable
  - what
- id: admin-revert
  call: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: admin()(address)
  reverts: true
  says: admin() reverts at the block
  for:
  - admin
  - what
- id: paused-revert
  call: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: paused()(bool)
  reverts: true
  says: paused() reverts at the block
  for:
  - what
- id: permit-call
  call: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  data: '0xd505accf000000000000000000000000b44703836097dcb7ec8b23884a3fe1cfa0466857000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c3d6752ce7317b9dab11e0c673d8d6d96a4f4bad7ce717883b766c78de3bc5f3038e89383a8ccf3c212918dc710f94ea36841a460bd5ecb0daaededb4d840f966'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a permit signed by one account executes when another address submits it
  for:
  - action
  - what
- id: dbs-call
  call: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  data: '0xc3cda520000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b7d9bb2dfac01bbde46cb762eafe30cc950c9c82cce58ab1562ca671d049ff5c75e8d3fe832f15279ad919d4e088d0a7e91e733ab94eb7052a04a67e4fb8f3ce0'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a delegateBySig signed by one account executes when another submits it
  for:
  - action
  - what
- id: approve-call
  call: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: approve works for the caller at the block
  for:
  - what
- id: delegate-call
  call: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: delegate works for the caller at the block
  for:
  - what
- id: no-1271
  bytecode: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  has: 1626ba7e
  absent: true
  says: the code has no final ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
- id: team
  source: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  file: Wadoozie-SC/contracts-flat/Wadoozie.sol
  line: 32
  has: https://github.com/wadoozie
  says: the verified source names the project's GitHub
  for:
  - project
- id: metadata
  bytecode: '0x8a730da6d4f483917a53072d9a8e5eef4b105d72'
  has: fea26469706673582212208ee5f45444e7c4a59c20de264f039f82cf60352aa64ff2abe7df7c5fb586866d64736f6c634300081c0033
  says: the compiler's 54-byte metadata tail is in the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a730da6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wadoozie''s permit and delegateBySig recover only with ECDSA and revert for an account that takes
    real code, while approve and delegate write the same state for the caller with no signature; no ERC-1271 selector,
    no proxy or upgrade. Re-rated LOW to INFORMATIONAL (migration notice, PQ-19). Both signed paths execute at the
    block. The study''s trace window saw no call to either, and the card says so. Refuter agreed; no corrections.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (4670-4693) and delegateBySig (5884-5903) recover only with ECDSA, both execute at the block, no 1271 selector, and approve/delegate write the same state unsigned; upgradeable no"
  claims: "d6cfff77696c33925dbac5fb07bd9a3e33309e950b4480e28759088d5a049279"
related: []
---

## What happens

Wadoozie lets a holder approve a spender or delegate votes by an ECDSA signature anyone can submit. An account that takes real code loses both signed paths; an EIP-7702 delegation keeps them, and approve and delegate stay open. Both are open at the block: no owner, pause or upgrade can close them.

## Evidence

- [permit](https://etherscan.io/address/0x8a730da6d4f483917a53072d9a8e5eef4b105d72#code) sets an allowance only when the ECDSA-recovered address is the owner; approve sets it for the caller.
- [delegateBySig](https://etherscan.io/address/0x8a730da6d4f483917a53072d9a8e5eef4b105d72#code) delegates only when the ECDSA-recovered address signs; delegate does the same for the caller.
- [Wadoozie](https://etherscan.io/address/0x8a730da6d4f483917a53072d9a8e5eef4b105d72#code) is the token itself, with 2,000,000,000 WADZ in supply and no proxy.

## Reviewer notes

### Mechanism

Wadoozie is ERC20, ERC20Permit and ERC20Votes (line 6076), with no proxy (EIP-1967 slots zero) and no owner, pause or upgrade function. permit (4670-4693) reverts when block.timestamp > deadline (4679), hashes with _useNonce(owner) (4683), recovers with ECDSA.recover (4687), reverts unless signer == owner (4688-4690) and calls _approve(owner, spender, value) (4692), which writes _allowances[owner][spender] (613). delegateBySig (5884-5903) reverts when block.timestamp > expiry (5892), recovers the signer (5895-5900), checks _useCheckedNonce(signer, nonce) (5901) and calls _delegate(signer, delegatee) (5902), which writes _delegatee[account] (5912) and moves vote checkpoints. ECDSA.tryRecover calls ecrecover (918) and turns a zero answer into InvalidSignature (919-921), so an account with real code makes both calls revert. The direct equivalents use msg.sender: approve (453-456) and delegate (5876-5879). Guards: the deadline and the expiry are arguments the signer puts in the signature, the nonce is per account and starts at 0, and no cap, phase, allowlist, pause or owner stands on either path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ECDSA.recover uses the ecrecover builtin (line 918), which takes no gas argument, and the study's scan records no gas constant here.
- Ruled out: An ERC-1271 path for owners with real code: permit compares only with ECDSA.recover (4687-4690) and delegateBySig only recovers (5895-5901); neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: A pause, owner or upgrade that could close the signed paths: the contract inherits only ERC20, ERC20Permit and ERC20Votes (6076); the owner, admin, pause and upgrade selectors are absent; the EIP-1967 slots are zero; owner(), admin() and paused() revert at the block.
- Ruled out: A closed or dormant path: both signed calls execute at the block for a plain account with no code and nonce 0; the study's trace window recorded no call to either function, so they are open but unused there.
- Ruled out: The tool left upgradeable empty because a DELEGATECALL byte appears in the code: I disassembled it, and the only one is at offset 14,857 of 14,898, inside the 54-byte CBOR metadata tail (never executed); no upgrade selector and no EIP-1967 slot is set.
- Ruled out: An unused address or a copy: this is the only address with this code (copies: 1), it runs its own 14,898 bytes and holds 2,000,000,000 WADZ in supply, so the card is about it alone.
- Ruled out: A duplicate: no card for this address is filed in findings/, and the row's old card is not there.
- Ruled out: A sender-gas-limits issue: the dossier has no replay of a transaction that fails here, so none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
