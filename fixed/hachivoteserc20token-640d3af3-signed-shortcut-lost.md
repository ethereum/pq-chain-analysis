---
id: hachivoteserc20token-640d3af3-signed-shortcut-lost
format: 2
title: HachiVotes holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x640d3af3c570cfdace175a46a0dd1e102e780356'
  name: HachiVotesERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x640d3af3c570cfdace175a46a0dd1e102e780356#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3a130d7fe0ae83ceed2768ebe48b2e769ea66064'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by a direct call from your own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x640d3af3c570cfdace175a46a0dd1e102e780356'
  file: HachiVotesERC20Token.sol
  lines:
  - 1140
  - 1141
  has: 'require(signer != address(0) && signer == owner, "ZeroSwapPermit: Invalid signature");'
  says: permit recovers the signer with ecrecover and accepts it only if it equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x640d3af3c570cfdace175a46a0dd1e102e780356'
  file: HachiVotesERC20Token.sol
  lines:
  - 848
  - 849
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: permit-sel
  selector: '0x640d3af3c570cfdace175a46a0dd1e102e780356'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: supply
  call: '0x640d3af3c570cfdace175a46a0dd1e102e780356'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: vault
  call: '0x640d3af3c570cfdace175a46a0dd1e102e780356'
  fn: vault()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no vault (minter) is set at the block
  for:
  - evidence-2
  - what
- id: mint
  source: '0x640d3af3c570cfdace175a46a0dd1e102e780356'
  file: HachiVotesERC20Token.sol
  line: 1319
  has: function mint(address account_, uint256 amount_) external onlyVault()
  says: only the vault can mint
  for:
  - evidence-2
  - what
- id: setvault
  source: '0x640d3af3c570cfdace175a46a0dd1e102e780356'
  file: HachiVotesERC20Token.sol
  line: 1220
  has: function setVault( address vault_ ) external onlyOwner()
  says: the owner can set the vault
  for:
  - what
- id: owner
  call: '0x640d3af3c570cfdace175a46a0dd1e102e780356'
  fn: owner()(address)
  is: '0x3a130d7fe0ae83ceed2768ebe48b2e769ea66064'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0x3a130d7fe0ae83ceed2768ebe48b2e769ea66064'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-live
  nonce: '0x3a130d7fe0ae83ceed2768ebe48b2e769ea66064'
  is: 41
  says: the owner has sent 41 transactions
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
- who: r-640d3af3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: HachiVotes (vCHI) permit ECDSA-only, approve and increaseAllowance open; supply
    0, live owner can set the minter vault. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hachivoteserc20token-640d3af3-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "77a6662b6adfe703e24e39235bedc12fed6df3b9559a0eefd7fef45bc35905c5"
related: []
---

## What happens

The HachiVotes token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve itself. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens exist yet; its owner can still set a minter.

## Evidence

- [permit](https://etherscan.io/address/0x640d3af3c570cfdace175a46a0dd1e102e780356#code) recovers the signer with ecrecover and requires it to equal the owner.
- The [token](https://etherscan.io/address/0x640d3af3c570cfdace175a46a0dd1e102e780356#readContract) reports a total supply of 0 and no vault, the only address allowed to mint.

## Reviewer notes

### Mechanism

permit (lines 1124-1145) requires block.timestamp <= deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ecrecover and requires signer != 0 and signer == owner, then increments the nonce and sets the allowance. There is no pause, role or other guard on this path. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (lines 848-851) sets the caller's own allowance with no signature, so the same right stays open by a direct call. At the block totalSupply is 0 and vault() is zero; mint (line 1319) is onlyVault, and setVault (lines 1220-1224) is onlyOwner. The owner is an account with no code and nonce 41, so it can still set a vault and start minting: the token is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 1124-1145 recover with ecrecover only).
- Ruled out: a fixed gas amount: permit calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: closed for good: totalSupply is 0 and no vault is set, but the owner has no code and has sent 41 transactions, so it can set a vault that mints.
- Ruled out: a rated issue: no party holds a signature that the contract checks later; a failed permit only removes a shortcut that approve keeps.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
