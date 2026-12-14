---
id: idrp-32af1bf3-signed-shortcut-lost
format: 2
title: IDRP token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works, and no IDRP exist
  at the block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  name: IDRP
  code: verified
  code_url: https://etherscan.io/address/0x8c2115e3585d553e87294ff647878293a73fe1fe#code
  proxy_of: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  copies: 6
  family: e12b2c07b129e61e8fffa76c77154a71
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to approve spenders with a direct approve call; permit stops
  for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: zero-recovery
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: contracts/IDRP.sol
  lines:
  - 151
  - 156
  has: return super.approve(spender, amount);
  says: approve sets the caller's allowance with no signature, for callers and spenders that are not blacklisted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause-guard
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PausableUpgradeable.sol'
  line: 36
  has: whenNotPaused
  says: the pause guard sits on _update, which moves balances
  for:
  - notes
- id: approve-internal
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 311
  has: $._allowances[owner][spender] = value;
  says: _approve writes the allowance without calling _update
  for:
  - notes
- id: not-paused
  call: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: name
  call: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  fn: name()(string)
  is: IDRP
  says: the token is named IDRP
  for:
  - what
- id: supply
  call: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  fn: totalSupply()(uint256)
  is: '0'
  says: no IDRP exist at the block
  for:
  - justification
  - what
- id: self-bal
  call: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  is: '0'
  says: the proxy holds no IDRP
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
- id: depository
  call: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  fn: depositoryWallet()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no depository wallet is set
  for:
  - what
- id: mint
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: contracts/IDRP.sol
  lines:
  - 84
  - 87
  has: _mint(depositoryWallet, amount);
  says: the minter role mints new IDRP to the depository wallet
  for:
  - what
- id: mint-zero
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 245
  - 246
  has: revert ERC20InvalidReceiver(address(0));
  says: minting to the zero address reverts
  for:
  - notes
- id: set-depository
  source: '0x8c2115e3585d553e87294ff647878293a73fe1fe'
  file: contracts/IDRP.sol
  lines:
  - 174
  - 179
  has: depositoryWallet = wallet;
  says: the default admin sets the depository wallet
  for:
  - what
- id: admin-role
  call: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x24416e80bdafee83dfffcc13a4fd0726a176823b'
  is: 'true'
  says: 0x2441...823b holds the default admin role
  for:
  - what
- id: minter-role
  call: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x24416e80bdafee83dfffcc13a4fd0726a176823b'
  is: 'true'
  says: 0x2441...823b holds keccak256("MINTER_ROLE")
  for:
  - what
- id: pauser-role
  call: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x24416e80bdafee83dfffcc13a4fd0726a176823b'
  is: 'true'
  says: 0x2441...823b holds keccak256("PAUSER_ROLE")
  for:
  - notes
- id: upgrader-role
  call: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x24416e80bdafee83dfffcc13a4fd0726a176823b'
  is: 'true'
  says: 0x2441...823b holds keccak256("UPGRADER_ROLE")
  for:
  - notes
- id: admin-code
  code: '0x24416e80bdafee83dfffcc13a4fd0726a176823b'
  is: delegation
  target: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  says: the admin's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: admin-nonce
  nonce: '0x24416e80bdafee83dfffcc13a4fd0726a176823b'
  is: 31
  says: the admin account has sent 31 transactions
  for:
  - what
- id: impl-slot
  storage: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008c2115e3585d553e87294ff647878293a73fe1fe'
  says: the proxy runs IDRP at 0x8c21...e1fe
  for:
  - notes
- id: initialized
  storage: '0x32af1bf347b9cbab6978fc9c85a45c7c22d6cced'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy was initialized (version 1)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-32af1bf3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDRP token, UUPS proxy 0x32af1bf3 running implementation 0x8c2115e3 (initialized version 1).
    permit (OZ ERC20PermitUpgradeable) recovers the signer with ECDSA.recover and sets the allowance only if the
    signer is the owner. It has no ERC-1271 branch. Under EIP-8151 a zero recovery makes ECDSA revert with ECDSAInvalidSignature,
    so permit stops working for holders whose accounts take real code. Direct approve still works for them, and
    EIP-7702 delegations keep working. 0x2441...823b holds the admin, minter, pauser and upgrader roles; it is an
    EOA with an EIP-7702 delegation. State at block 26438999: not paused, totalSupply 0, no depository wallet set,
    the proxy holds no ETH and no IDRP. Dormant: the admin can set a depository wallet and mint. Rated INFORMATIONAL
    PQ-19 (liveness), whose null. Corrected action: tell holders whose accounts take real code to approve spenders
    with a direct approve call. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; pinned checks confirm the proxy, open permit path, zero supply and live admin roles; no duplicate is listed."
  claims: "d23105ce8d71098c3b838acc579d68dfed6a3f186be483672562a477c8299c57"
related: []
---

## What happens

The IDRP token lets holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No IDRP exist yet; its admin can set a mint wallet and mint.

## Evidence

- [permit](https://etherscan.io/address/0x8c2115e3585d553e87294ff647878293a73fe1fe#code) sets an allowance only when ECDSA recovery returns the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

The address is a UUPS proxy (EIP-1967 slot 0x8c21...e1fe) running IDRP, initialized at version 1. permit (ERC20PermitUpgradeable lines 58-71) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with ECDSA.recover and requires the result to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover reports a zero result as InvalidSignature (ECDSA lines 149-150) and recover reverts with ECDSAInvalidSignature() (line 173), so that owner's permits fail. There is no ERC-1271 branch. IDRP's approve (lines 151-156) sets the caller's allowance with no signature, for callers and spenders that are not blacklisted. The pause guard sits on _update, which moves balances, and _approve writes the allowance without calling _update, so permit is open while the token is not paused (it is not). At the block totalSupply is 0 and depositoryWallet is the zero address, so mint (which mints to depositoryWallet) reverts in _mint until the default admin sets a wallet with setDepositoryWallet. 0x2441...823b holds the default admin, minter, pauser and upgrader roles; its account holds an EIP-7702 delegation, and its nonce is 31.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit recovers with ECDSA only (ERC20PermitUpgradeable lines 66-69).
- Ruled out: a rated issue: the recovery forwards all gas to the precompile, and no party holds a permit the token checks later; nothing breaks with nobody migrating.
- Ruled out: an unused implementation: this address is the proxy; its initialized version is 1 and its admin roles are held by 0x2441...823b.
- Ruled out: a closed path: the token is not paused, pausing stops balance moves in _update and not approvals, and the minter can start supply once the admin sets a depository wallet.
- Ruled out: value at stake today: the proxy holds no ETH and no IDRP, and totalSupply is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
