---
id: aidollarlock-3167d528-signed-shortcut-lost
format: 2
title: AIDollarLock holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; a direct approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  name: AIDollarLock
  code: verified
  code_url: https://etherscan.io/address/0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a#code
  copies: 5
  family: 8f9e8f645c7c8534c9e32ca071a50a22
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-selector
  selector: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed vault has the permit function
  for:
  - what
- id: approve-selector
  selector: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: approve(address,uint256)
  says: the deployed vault has a direct approve function
  for:
  - what
- id: permit-recover
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 64
  has: if (signer != owner)
  says: permit requires the recovered address to be the owner named in the call
  for:
  - evidence-1
- id: ecrecover-zero
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0))
  says: the library calls ecrecover directly and reads an empty answer as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: an invalid recovery reverts instead of returning a signer
  for:
  - justification
  - what
- id: approve-src
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 132
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call that takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: spend-allowance
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC4626.sol
  lines:
  - 267
  - 268
  has: if (caller != owner) { _spendAllowance(owner, caller, shares);
  says: a redemption by anyone but the owner spends that owner's allowance
  for:
  - evidence-2
  - what
- id: redeem-gated
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: contracts/pre-vaults/BaseAIDollarAlpha.sol
  line: 103
  has: require(withdrawEnabled, "Withdraw is disabled");
  says: withdraw and redeem need withdrawEnabled
  for:
  - what
- id: redeem-pays-owner
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC4626.sol
  lines:
  - 277
  - 278
  has: _burn(owner, shares); SafeERC20.safeTransfer(_asset, receiver, assets);
  says: a redemption burns the owner's shares and pays the asset to the receiver the owner named
  for:
  - what
  - whose
- id: transfers-disabled
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: contracts/pre-vaults/AIDollarLock.sol
  lines:
  - 34
  - 35
  has: if (from != address(0) && to != address(0)) { revert("Transfers disabled");
  says: share transfers between holders are disabled; mint and burn stay open
  for:
  - notes
- id: validate-fn
  source: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  file: contracts/pre-vaults/BaseAIDollarAlpha.sol
  lines:
  - 117
  - 122
  has: hasRole(MANAGER_ROLE, ECDSA.recover(hash, signature))
  says: the vault's other recovery accepts only a signature of the stored manager role
  for:
  - notes
- id: withdraw-enabled
  call: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: withdrawEnabled()(bool)
  is: true
  says: withdrawals are enabled at the block
  for:
  - what
- id: asset-fn
  call: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: asset()(address)
  is: '0xB3B3c527BA57cd61648e2EC2F5e006A0B390A9F8'
  says: the vault's deposit asset is the sAID token
  for:
  - evidence-3
- id: supply
  call: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: totalSupply()(uint256)
  is: 70280070000000000000000
  says: shares outstanding at the block, equal to the deposit total
  for:
  - evidence-3
  - whose
- id: total-deposit
  call: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: totalAssets()(uint256)
  is: 70280070000000000000000
  says: the recorded deposit total, equal to the shares outstanding
  for:
  - whose
- id: asset-balance
  call: '0xb3b3c527ba57cd61648e2ec2f5e006a0b390a9f8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  is: 70280070000000000000000
  says: the vault's balance of its deposit asset, equal to the shares outstanding
  for:
  - evidence-3
  - whose
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  is: 0
  says: the vault holds no ETH
  for:
  - notes
- id: manager-count
  call: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: 1
  says: the manager role has one member
  for:
  - notes
- id: manager-role
  call: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - 0
  is: '0xb2627f8c85014a0298ec272a7cc83a490b53b52e'
  says: the manager role's member at the block
  for:
  - notes
- id: manager-code
  code: '0xb2627f8c85014a0298ec272a7cc83a490b53b52e'
  is: empty
  says: the manager key is a plain account, with no code
  for:
  - notes
- id: admin-count
  call: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has one member
  for:
  - notes
- id: admin-role
  call: '0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x3885be006eba7a7f5d555b4f78f237536700d1b1'
  says: the admin role's member at the block
  for:
  - notes
- id: admin-code
  code: '0x3885be006eba7a7f5d555b4f78f237536700d1b1'
  is: empty
  says: the admin key is a plain account, with no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3167d528, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AIDollarLock ERC-4626 vault (verified source): the share token''s permit (ERC20Permit.sol 61-66)
    recovers with plain ECDSA beside a direct approve — the PQ-19 shape — with no ERC-1271 branch (the second recovery,
    isValidateSignature, serves only the single MANAGER_ROLE member, a codeless EOA; a stored-key shape of a different
    root issue, named in ruled_out for its own row). Re-rated LOW to INFORMATIONAL: PQ-19 migration notice — a holder
    whose account takes real code loses the permit shortcut while approve and EIP-7702 delegations keep working,
    and a holder redeeming alone needs no allowance at all (caller == owner skips _spendAllowance). The vault is
    in use at the block: 70,280.07 sAID against shares outstanding (1:1 with totalDeposit), withdrawals enabled,
    1 call in the last 90 days — whose is users. 0 ETH held; no replay for this family (evidence level source).
    Nothing verified names a team, so project stays empty. Author and refuter agree (16 re-run checks); no correction
    to the draft.'
- who: "reader-88"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: permit recovers via ECDSA and reverts on an empty answer, so code-bearing owners lose it; approve needs no signature; withdrawEnabled true and no ERC-1271 path; no duplicate card."
  claims: "de0aa22d6a2306af3a726ca5146fca30158bf54e54628bfb303c430f6d422971"
related: []
---

## What happens

This vault's shares allow approvals by an ECDSA permit or a direct approve call. Withdrawals are on at the block, so an approved spender can redeem a holder's shares. A holder whose account takes real code loses permit; a 7702 delegation keeps it, and approve still works, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a#code) requires the recovered address to equal the owner named in the call before it sets the allowance.
- [approve](https://etherscan.io/address/0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a#code) sets the allowance by a direct call; a spender redeeming for a holder spends it.
- At the block the [vault](https://etherscan.io/address/0x3167d5285bb3463d9d66e5d4965ff3e33e7f821a) holds 70,280.07 sAID (its deposit asset) against the same shares outstanding.

## Reviewer notes

### Mechanism

permit comes from ERC20Permit (lines 44-67): it hashes the vault's EIP-712 domain with the Permit typehash, consumes the owner's stored nonce and recovers the signature with ECDSA.recover (line 61); the recovered address must equal the owner named in the call (lines 62-63), and a valid one sets the owner's allowance (line 66). ECDSA.recover (ECDSA.sol) calls the ecrecover precompile with all gas (lines 142-145), reads an empty answer as address(0) and reverts with ECDSAInvalidSignature (lines 166-167), so under EIP-8151 a permit whose owner's account has real code reverts; an EIP-7702 delegation still recovers. approve (ERC20.sol line 132) sets the same allowance by a direct call with no signature. The allowance is spent by redemption: ERC4626._withdraw spends it when the caller is not the owner (ERC4626.sol lines 267-268), burns the owner's shares and pays the asset to the receiver the owner named (lines 277-278). This vault gates withdrawal and redemption behind withdrawEnabled (BaseAIDollarAlpha.sol line 103), true at the block, and forbids share transfers (AIDollarLock.sol lines 34-35), so an allowance is spent only through redeem or withdraw. At the block the vault holds 70,280.07 sAID against the same totalDeposit and shares outstanding, and no ETH, with withdrawals on; the manager and admin roles each have one member, both accounts with no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: No ERC-1271 way for a permit's owner with code: permit recovers and compares with the owner itself (ERC20Permit.sol lines 61-63), and the vault's only other recovery, isValidateSignature (BaseAIDollarAlpha.sol lines 117-122), checks the stored manager role, not the permit's owner.
- Ruled out: That manager check is its own stored-key shape, not this row: it accepts only the manager role's one member, 0xb2627f8c85014a0298ec272a7cc83a490b53b52e, an account with no code at the block; the reader can file it as its own row of a different root issue.
- Ruled out: Not the fixed-gas issue: the recovery is a plain ecrecover call with no gas amount (ECDSA.sol line 142), and the study's tables record no replay for this code's family.
- Ruled out: Not a signature re-checked after others relied on it: permit consumes its signature inside the call that sets the allowance, and nothing in the vault stores it for a later on-chain check.
- Ruled out: In use at the block: shares outstanding equal the deposit total and the asset balance, withdrawals are enabled, and one transaction called the vault in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
