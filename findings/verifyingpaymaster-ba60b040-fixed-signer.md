---
id: verifyingpaymaster-ba60b040-fixed-signer
format: 2
title: Paymaster's fixed signer key stops sponsoring once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Sponsoring stops if its signer moves to real code; the key is fixed and users submitting its signatures
  cannot vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  name: VerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xba60b04029be2bfd16d76e70290acfad3a8b582c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0297133b5dcec18af938da03f866dc3789589cd'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a paymaster with a new signer key and move the deposit to it before the signer's account moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  file: samples/VerifyingPaymaster.sol
  lines:
  - 91
  - 93
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the paymaster signature is recovered with ECDSA and must equal verifyingSigner, else validation fails
  for:
  - evidence-1
  - justification
  - what
- id: signerimm
  source: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  file: samples/VerifyingPaymaster.sol
  line: 23
  has: address public immutable verifyingSigner;
  says: the signer is immutable, set only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerbytes
  bytecode: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  has: d0297133b5dcec18af938da03f866dc3789589cd
  says: the signer address is embedded in the runtime code
  for:
  - justification
  - what
- id: signer
  call: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  fn: verifyingSigner()(address)
  is: '0xd0297133b5dcec18af938da03f866dc3789589cd'
  says: the trusted signer at the block
  for:
  - evidence-2
- id: signercode
  code: '0xd0297133b5dcec18af938da03f866dc3789589cd'
  is: empty
  says: the signer is an account without code at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0xd0297133b5dcec18af938da03f866dc3789589cd'
  min: 415
  says: 'the signer key has sent transactions: it is live'
  for:
  - evidence-2
- id: owner
  call: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  fn: owner()(address)
  is: '0xd0297133b5dcec18af938da03f866dc3789589cd'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - whose
- id: epgate
  source: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  file: core/BasePaymaster.sol
  line: 110
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: the signature check runs only inside the EntryPoint's handleOps, which bundlers send
  for:
  - justification
  - what
- id: entrypoint
  call: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the paymaster serves the ERC-4337 EntryPoint at 0x5FF137D4…2789
  for:
  - what
- id: deposit
  call: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  fn: getDeposit()(uint256)
  is: '130526778180962140'
  says: the paymaster's gas deposit at the EntryPoint is about 0.13 ETH
  for:
  - evidence-3
  - whose
- id: withdraw
  source: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  file: core/BasePaymaster.sol
  lines:
  - 72
  - 74
  has: function withdrawTo(address payable withdrawAddress, uint256 amount) public onlyOwner {
  says: only the owner withdraws the deposit, by a direct call
  for:
  - action
  - evidence-3
  - whose
- id: owner-is-signer
  call: '0xba60b04029be2bfd16d76e70290acfad3a8b582c'
  fn: owner()(address)
  is: '0xd0297133b5dcec18af938da03f866dc3789589cd'
  says: the owner is the signer
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba60b040, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the loser is the signer itself (the operator''s own deposit, owner == signer; users
    lose no funds), and the check runs in a bundler''s handleOps where the signer''s code has not run first, so
    by the owner''s 2026-12-19 ruling and the lead''s interim rule it is no-vouch, not third-party (the card was
    edited after this answer)'
- who: reader-199, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VerifyingPaymaster: sponsors ERC-4337 operations only when one ECDSA key, immutable from deployment,
    signs (no setter, not a proxy); the signer is also the owner, and the 0.13 ETH EntryPoint deposit is the operator''s
    own, withdrawn only by the owner (whose operator). PQ-17 INFORMATIONAL with unfixed: third-party. The refuter
    asked for no-vouch (the check runs in the EntryPoint''s validation in a bundler''s call); the reader kept third-party
    as on the confirmed tokenpaymaster-fb4f3f12, whose reader ruled the same shape third-party (the sponsored users
    submit the signature and cannot make the signer vouch). Both labels say unfixed. what-2 reworded; the refuter''s
    owner-is-signer check added.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. VerifyingPaymaster: sponsors ERC-4337 operations only when one ECDSA key, immutable from deployment, signs (no setter, not a proxy); the signer is also"
  claims: "564556e20e5f8cba2f01a4ded549fc00e9a185b76e6d23439cb5b86f621b340d"
related: []
---

## What happens

This paymaster pays gas for ERC-4337 operations that one key, fixed at deployment, signed with ECDSA. If that key's account takes real code, its signatures fail and sponsoring stops; bundlers submit them for the users, so the key cannot vouch.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0xba60b04029be2bfd16d76e70290acfad3a8b582c#code) compares the ECDSA-recovered address with the immutable verifyingSigner and fails on a mismatch.
- [verifyingSigner](https://etherscan.io/address/0xba60b04029be2bfd16d76e70290acfad3a8b582c#readContract) is 0xd0297133…89cd, an account without code that is also the owner.
- Its [deposit](https://etherscan.io/address/0xba60b04029be2bfd16d76e70290acfad3a8b582c#readContract) at the EntryPoint is about 0.13 ETH, which only the owner can withdraw.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (BasePaymaster.sol 26-30) runs only when the EntryPoint 0x5FF137D4…2789 calls it (line 110). _validatePaymasterUserOp (VerifyingPaymaster.sol 79-98) takes the signature from paymasterAndData, recovers it with OpenZeppelin ECDSA.recover over getHash and returns failed validation data when the result differs from verifyingSigner. verifyingSigner is immutable (line 23), set in the constructor (line 30) and embedded in the runtime code; the contract has no setter and no proxy, so only a new deployment changes the key. If the signer account takes real code, recovery returns nothing and every sponsored operation fails validation. The paymaster signature travels in the user's operation and a bundler sends handleOps, so the signer's code does not run first in that transaction and cannot vouch; the users who submit its signatures cannot make it vouch. The signer is also the owner; withdrawTo and withdrawStake are onlyOwner (msg.sender), so a migrated owner still withdraws the deposit and stake by a direct call: nothing locks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validatePaymasterUserOp has only ECDSA.recover (lines 87-97).
- Ruled out: a setter or upgrade for the key: verifyingSigner is immutable (line 23) and the tool finds no proxy; transferOwnership changes the owner, not the signer.
- Ruled out: locked funds: the address holds no ETH; the EntryPoint deposit and stake leave by withdrawTo and withdrawStake, onlyOwner calls that need no signature (BasePaymaster.sol 72-74, 104-106).
- Ruled out: the key already being a contract: the signer has no code and has sent 415 transactions at the block.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through Solidity's ecrecover with all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
