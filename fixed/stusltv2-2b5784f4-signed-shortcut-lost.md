---
id: stusltv2-2b5784f4-signed-shortcut-lost
format: 2
title: stUSLTv2 holders whose accounts take real code lose permit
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
  address: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  name: stUSLTv2
  code: verified
  code_url: https://etherscan.io/address/0x2b5784f4ebf33791db00950e784ee63288da800e#code
  copies: 4
  family: 1bb3284e2ae186c3139c17d15b7ee190
  upgradeable: 'no'
  admin: '0x00fb9dca372c5b74dd8a19a947aade35273693c7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: vault-contract
  source: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  file: contracts/stUSLTv2.sol
  line: 15
  has: contract stUSLTv2 is IstUSLTCooldown, stUSLT {
  says: the verified contract at this address is stUSLTv2
  for:
  - what
- id: vault-inherits
  source: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  file: contracts/stUSLT.sol
  line: 20
  has: contract stUSLT is SingleAdminAccessControl, ReentrancyGuard, ERC20Permit, ERC4626, IstUSLT {
  says: stUSLT inherits ERC20Permit and ERC4626
  for:
  - what
- id: permit-fn
  selector: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 49
  - 57
  has: function permit(
  says: permit is defined in ERC20Permit
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the permit
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 67
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: ecrecover
  source: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover takes the signer from the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
- id: supply
  call: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares are outstanding at the block
  for:
  - what
- id: asset
  call: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  fn: asset()(address)
  is: '0x8885d5d34a0d5e34b3dae59c0b8dbdb4179b2b96'
  says: the vault's asset token is 0x8885...2b96
  for:
  - what
- id: asset-symbol
  call: '0x8885d5d34a0d5e34b3dae59c0b8dbdb4179b2b96'
  fn: symbol()(string)
  is: USLT
  says: the asset token's symbol is USLT
  for:
  - what
- id: permit-live
  call: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x000000000000000000000000000000000000dead'
  - 123
  - 2000000000
  - 27
  - '0xfb5221420d78eafd2eb9a97f656581eb1f72cde1be4c33e51ee690159e19b937'
  - '0x4b5fd4f91c11ff815b4b4f53a9e12cecdece5cbf581d890d18e443046632c050'
  is: 0x
  says: a valid ECDSA permit for a fresh owner succeeds at the block
  for:
  - what
- id: approve-live
  call: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: a direct approve from a fresh account succeeds at the block
  for:
  - notes
- id: cooldown
  call: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  fn: cooldownDuration()(uint24)
  is: 432000
  says: the admin has set a cooldown duration of 432,000 seconds
  for:
  - notes
- id: name-call
  call: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  fn: name()(string)
  is: stUSLT
  says: the on-chain token name is stUSLT
  for:
  - notes
- id: no-proxy
  storage: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x2b5784f4ebf33791db00950e784ee63288da800e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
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
- who: r-2b5784f4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: stUSLTv2 at 0x2b5784f4ebf33791db00950e784ee63288da800e: ERC-4626 staking vault for USLT whose
    share token inherits OpenZeppelin ERC20Permit. permit recovers the signer with ECDSA/ecrecover and requires
    signer == owner (ERC20Permit.sol lines 64-67; ECDSA.sol line 139); approve sets the caller''s own allowance
    directly (ERC20.sol lines 136-140). No ERC-1271 selector exists and the recovery forwards all gas. A valid permit
    succeeds at the block and a mismatched signer reverts ERC20Permit: invalid signature. A holder whose account
    takes real code loses permit, while an EIP-7702 delegation keeps working and direct approve still works. LOW
    -> INFORMATIONAL PQ-19, liveness. totalSupply and totalAssets are 0, owner 0x00fb...93c7 and cooldownDuration
    432000 are set in this address''s own storage; not a proxy, holds no ETH or USLT. The refuter agreed with no
    objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the holder, approve sets the caller's allowance directly, no ERC-1271 selector exists, and supply/asset/owner facts match the node."
  claims: "1e8a5bf3d32ca4d915277839d2fc82f2d08760e1e8451e67046d3c14af16ce03"
related: []
---

## What happens

stUSLTv2 is an ERC-4626 staking vault for USLT; its share token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. No shares are outstanding at the block; a holder whose account takes real code loses permit, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2b5784f4ebf33791db00950e784ee63288da800e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2b5784f4ebf33791db00950e784ee63288da800e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

stUSLTv2 inherits stUSLT, which is SingleAdminAccessControl, ReentrancyGuard, ERC20Permit, ERC4626 and IstUSLT (contracts/stUSLT.sol line 20); stUSLTv2 adds the cooldown wrapper (contracts/stUSLTv2.sol line 15). permit (lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 49-68) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 64), requires signer == owner (line 65), and sets the allowance (line 67). ECDSA.tryRecover calls ecrecover (lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol line 139). Nothing on the path checks the owner's account code or calls ERC-1271. Under EIP-8151 ecrecover returns no address when the recovered account has real code, so permit reverts for such an owner; an EIP-7702 delegation still recovers. approve (lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol lines 136-140) sets msg.sender's own allowance with no signature. No other function in the verified source recovers a signature. At the block totalSupply() is 0, asset() is the USLT token 0x8885d5d34a0d5e34b3dae59c0b8dbdb4179b2b96, cooldownDuration() is 432000, and owner() is 0x00fb9dca372c5b74dd8a19a947aade35273693c7.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the verified source has no isValidSignature call, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: another signed function: the only recovery in the verified source is ECDSA.recover, called by permit alone; there is no delegateBySig or other signature entry point.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover is an ordinary internal call and ecrecover is called with all remaining gas, so nothing fails on activation day with nobody migrating.
- Ruled out: the signed path closed: permit has no pause, feature flag or owner check on the path, and a valid ECDSA permit for a fresh owner succeeds in a call at the block.
- Ruled out: an unused implementation or retired copy: this address is a directly deployed, non-proxy vault with its own asset, silo, owner and a cooldownDuration of 432000 set by the admin; its totalSupply is 0 at the block.
- Ruled out: a different token: the verified contract is stUSLTv2 and the on-chain name() and symbol() are stUSLT; asset() is the USLT token at 0x8885d5d34a0d5e34b3dae59c0b8dbdb4179b2b96.
- Ruled out: another copy's card: the row's family has 4 addresses; this card states only this address's state at the block.
- Ruled out: a replay: the dossier lists no replay for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
