---
id: fiscstaking-e3722754-signed-shortcut-lost
format: 2
title: FISCStaking permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  name: FISCStaking
  code: verified
  code_url: https://etherscan.io/address/0xe3722754b65dc251d8a17890c10741a0725f10a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfbd5d6f37e9aaa1bf243a93899866646fffa45d2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell stakers that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: asset
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: asset()(address)
  is: '0xE233ae94D1CBFa99AC13474673086eB459924B82'
  says: the vault's staked asset is the FISC token
  for:
  - what
- id: symbol
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: symbol()(string)
  is: sFISC
  says: the share token's symbol is sFISC
  for:
  - what
- id: fisc-symbol
  call: '0xe233ae94d1cbfa99ac13474673086eb459924b82'
  fn: symbol()(string)
  is: FISC
  says: the staked asset's symbol is FISC
  for:
  - what
- id: supply
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: totalSupply()(uint256)
  is: '0'
  says: the vault has issued no shares at the block
  for:
  - evidence-3
  - what
- id: total-assets
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: totalAssets()(uint256)
  is: '0'
  says: the vault's accounted assets are zero at the block
  for:
  - what
- id: max-deposit
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the deposit limit is the maximum, so deposits are open
  for:
  - evidence-3
  - what
- id: deposit-sim
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: deposit(uint256,address)(uint256)
  args:
  - '1000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xe233ae94d1cbfa99ac13474673086eb459924b82':
      stateDiff:
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7d': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xf5c9f5170cfea64b3ed2713cec272407e3b4072896ea7f0554552d4f62e82e3b': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '1000000000000000000'
  says: with a FISC balance and allowance set by override, a deposit of 1 FISC mints 1e18 shares
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: paused()
  absent: true
  says: the runtime code has no paused() function
  for:
  - notes
- id: no-1271
  bytecode: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 67
  has: _approve(owner, spender, value);
  says: permit writes the holder's allowance
  for:
  - notes
- id: ecdsa
  source: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the built-in ecrecover, given all gas
  for:
  - notes
- id: approve-body
  source: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 136
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: approve-call
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: an account with no shares sets an allowance by calling approve itself
  for:
  - evidence-2
  - justification
  - what
- id: permit-sim
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '1099511627776'
  - '28'
  - '0x58e3aeb6e78d8b2bc25aacda7f08fac447431e0fd048293b7bbb50b6425edbba'
  - '0x39ad7649b7cacce230250cd58ba1e7ee4db61e7f28c7ac56f8343ac4b28e0595'
  is: 0x
  says: a valid ECDSA permit from a holder succeeds at the block
  for:
  - what
- id: permit-bad-sig
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '1099511627776'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature that does not recover to the holder is refused
  for:
  - notes
- id: cooldown
  call: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  fn: cooldownDuration()(uint24)
  is: '0'
  says: the cooldown is 0, not the 7 days the constructor sets
  for:
  - notes
- id: ctor-cooldown
  source: '0xe3722754b65dc251d8a17890c10741a0725f10a0'
  file: src/FISCStaking.sol
  line: 184
  has: cooldownDuration = 7 days;
  says: the constructor sets a 7-day cooldown
  for:
  - notes
- id: other-asset
  call: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: asset()(address)
  is: '0xCad51A95aD91fe0912dF7B5F5150F622A7fAdaFd'
  says: the other FISCStaking stakes a different FISC token
  for:
  - notes
- id: other-owner
  call: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: owner()(address)
  is: '0xD27d6E576e1d9B65dcB4d30970Ba31fCEa7bb12E'
  says: the other FISCStaking has a different owner
  for:
  - notes
- id: other-supply
  call: '0x9bcafa98867bb972a9a2ae53bb228c96e3f71187'
  fn: totalSupply()(uint256)
  is: '0'
  says: the other FISCStaking has issued no shares either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e3722754, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FISCStaking''s sFISC share is an OpenZeppelin ERC20Permit: permit recovers with ECDSA and requires
    the holder, with no ERC-1271 selector, while approve is the plain public ERC20 body and returns true at the
    block; a real ECDSA permit succeeds. Re-rated LOW to INFORMATIONAL (migration notice, PQ-19). Dormant but open:
    totalSupply and totalAssets are 0 and maxDeposit is the maximum, and a 1 FISC deposit with balance and allowance
    set by override mints 1e18 shares. The vault holds /bin/bash. This address is its own row, not 0x9bcafa98''s
    card: different asset, owner and code immutables. Refuter agreed; no corrections. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with ECDSA and must equal the holder with no ERC-1271 selector, approve writes the same allowance directly, and the vault has no shares but takes deposits at the block."
  claims: "3858dc82e468b7c78bda14222d9deb24886e868fc728721a732bed2244427dfc"
related: []
---

## What happens

FISCStaking issues sFISC shares for FISC deposits; a holder approves a spender by ECDSA permit or a direct approve call. No shares exist at the block; the vault takes deposits. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xe3722754b65dc251d8a17890c10741a0725f10a0#code) recovers the signer with ECDSA and requires it to equal the holder; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xe3722754b65dc251d8a17890c10741a0725f10a0#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0xe3722754b65dc251d8a17890c10741a0725f10a0#code) is 0 and maxDeposit is the maximum; a deposit of 1 FISC from a funded test account mints 1e18 shares.

## Reviewer notes

### Mechanism

FISCStaking is an ERC-4626 vault (src/FISCStaking.sol, line 21) whose share token is OpenZeppelin's ERC20Permit; the constructor at line 162 passes the vault's name to it. permit (lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol, lines 49-68) builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 64), reverts unless it equals the holder (line 65) and writes the allowance (line 67). Nothing asks the holder's account: neither ERC-1271 selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol, line 136) sets the caller's own allowance with no signature, and FISCStaking does not override it; its before-transfer hook runs on share mints, burns and transfers, not on approvals. State at the block: totalSupply and totalAssets are 0; maxDeposit is the maximum and a deposit of 1 FISC with balance and allowance set by override mints 1e18 shares; cooldownDuration is 0 while the constructor sets 7 days, so the owner has configured the vault.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch.
- Ruled out: a pause or a closed deposit path: the source has no pause, `paused()` is absent from the runtime code, maxDeposit is the maximum, and a deposit of 1 FISC with balance and allowance set by override mints 1e18 shares.
- Ruled out: another signed entry point: the only recovery in this contract's source is permit's, through ECDSA.recover (ERC20Permit.sol, line 64); FISCStaking itself recovers nothing.
- Ruled out: a rated issue beside the notice: no gas amount is fixed in the code (the recovery is the built-in ecrecover, ECDSA.sol line 139) and nothing is locked (approve needs no signature); the dossier lists no replay of this code.
- Ruled out: a signature another party holds: permit is checked in the same call that sets the allowance, so no other party relies on it first.
- Ruled out: that this address is a dead deployment: the constructor sets a 7-day cooldown and the block shows 0, so its owner has called setCooldownDuration; deposits are open.
- Ruled out: the other FISCStaking the lead names, 0x9bcafa98867bb972a9a2ae53bb228c96e3f71187, is its own card: at the same block its asset() is 0xCad51A95aD91fe0912dF7B5F5150F622A7fAdaFd, its owner 0xD27d6E576e1d9B65dcB4d30970Ba31fCEa7bb12E and its totalSupply is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
