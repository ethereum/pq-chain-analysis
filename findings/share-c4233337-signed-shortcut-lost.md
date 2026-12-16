---
id: share-c4233337-signed-shortcut-lost
format: 2
title: Share token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only holders that move their accounts to real code lose permit, and approve stays open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc42333379b446b6f7697a70358d96218daa1c851'
  name: Share
  code: verified
  code_url: https://etherscan.io/address/0x581520e037f23c0d42b125d989206b12374f7ebd#code
  proxy_of: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdd67c01beaafc1980fdd354fa2f9566366d259d4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders directly instead of signing permits.
evidence_level: source
checks:
- id: permit-recover
  source: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 message with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-gate
  source: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PausableUpgradeable.sol
  line: 36
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: pause stops balance changes (transfers, transferFrom, mint, burn), not approvals
  for:
  - notes
- id: pause-owner
  source: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  file: project/contracts/Share.sol
  lines:
  - 135
  - 141
  has: function pause() public onlyOwner {
  says: the owner can pause and unpause the token
  for:
  - notes
- id: upgrade-auth
  source: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  file: project/contracts/Share.sol
  lines:
  - 86
  - 88
  has: ) internal override onlyOwner {}
  says: only the owner can upgrade the proxy's code
  for:
  - notes
- id: impl-slot
  storage: '0xc42333379b446b6f7697a70358d96218daa1c851'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000581520e037f23c0d42b125d989206b12374f7ebd'
  says: the proxy runs the Share implementation
  for:
  - evidence-3
  - what
- id: permit-selector
  selector: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has permit
  for:
  - what
- id: no-1271
  bytecode: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted compiled form
  for:
  - evidence-1
  - justification
  - what
- id: paused
  call: '0xc42333379b446b6f7697a70358d96218daa1c851'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xc42333379b446b6f7697a70358d96218daa1c851'
  fn: owner()(address)
  is: '0xdd67c01beaafc1980fdd354fa2f9566366d259d4'
  says: the proxy has an owner at the block, who can set vaults, pause and upgrade
  for:
  - what
- id: supply
  call: '0xc42333379b446b6f7697a70358d96218daa1c851'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block
  for:
  - what
- id: mint-vault
  source: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  file: project/contracts/Share.sol
  lines:
  - 147
  - 151
  has: ) public onlyVault onlyIfAccrued {
  says: only a vault can mint shares
  for:
  - what
- id: set-vault
  source: '0x581520e037f23c0d42b125d989206b12374f7ebd'
  file: project/contracts/Share.sol
  line: 129
  has: function updateVault(address vault, bool isVault) public onlyOwner {
  says: the owner names the vaults
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c4233337, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this share token proxy runs Share 0x581520e037f23c0d42b125d989206b12374f7ebd,
    whose permit checks ECDSA only; approve stays open. Live, not paused, no shares yet. The refuter agreed; the
    card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20PermitUpgradeable:64-67), no 1271 selector in code, approve is the direct twin (ERC20Upgradeable:143-146)"
  claims: "91903679efff6a34a59df78c594d384fd9db09326669f0945f2e8da3ef608789"
related: []
---

## What happens

This share token lets a holder approve a spender by calling approve or by signing a permit, which it checks with ECDSA. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. No shares exist at the block; vaults the owner names mint them.

## Evidence

- [permit](https://etherscan.io/address/0x581520e037f23c0d42b125d989206b12374f7ebd#code) recovers the signer with ECDSA and requires it to equal the owner; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x581520e037f23c0d42b125d989206b12374f7ebd#code) sets the caller's own allowance by a direct call, with no signature.
- The [proxy](https://etherscan.io/address/0xc42333379b446b6f7697a70358d96218daa1c851#code) runs this code: its EIP-1967 implementation slot holds the Share implementation.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable, lines 47-70, run by the proxy through the Share implementation) checks the deadline, hashes the EIP-712 message with the owner's next nonce, recovers the signer with ECDSA.recover (line 64) and reverts unless it equals the owner (lines 65-67), then sets the allowance with _approve. approve (ERC20Upgradeable, lines 143-146) sets the caller's own allowance with no signature: the direct twin. Pause gates _update (ERC20PausableUpgradeable, line 36), so it stops transfers and the spending of an allowance, not approve or permit. The owner can pause and unpause (Share.sol, lines 135-141) and upgrade (Share.sol, lines 86-88). Guards on the signed path: the deadline and the nonce, both per signature; no flag, window or cap; the token is not paused at the block. Shares are minted only by vaults (Share.sol, lines 147-155), which the owner sets with updateVault (lines 129-133); the total supply is 0 at the block, so permit is open but no holder has shares to spend.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls only ECDSA.recover (line 64) and the implementation's code has neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a pause closing permit: pause gates _update only (ERC20PausableUpgradeable, line 36), and the token is not paused at the block.
- Ruled out: the address not in use: the proxy's EIP-1967 slot points to the Share implementation and it is initialized with an owner set; its supply is 0 at the block, so the card states that no shares exist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
