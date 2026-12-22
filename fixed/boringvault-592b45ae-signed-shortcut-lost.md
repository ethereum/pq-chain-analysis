---
id: boringvault-592b45ae-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still works then.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x592b45aeaeaaa75d58fd097a7254ba3f56125904#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b514df3413da9931eb31f2ab72e32c0a507cad5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts take real code to approve spenders directly; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: vault-erc20
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/src/base/BoringVault.sol
  line: 13
  has: contract BoringVault is ERC20, Auth, ERC721Holder, ERC1155Holder {
  says: the vault is itself an ERC20 share token
  for:
  - what
- id: pragma
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/src/base/BoringVault.sol
  line: 2
  has: pragma solidity 0.8.21;
  says: the vault is compiled with Solidity 0.8.21
  for:
  - notes
- id: constructor
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/src/base/BoringVault.sol
  lines:
  - 32
  - 35
  has: Auth(_owner, Authority(address(0)))
  says: owner and token are set in the constructor; there is no initializer
  for:
  - notes
- id: enter-mint
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/src/base/BoringVault.sol
  lines:
  - 79
  - 82
  has: _mint(to, shareAmount);
  says: enter takes the depositor's assets in and mints shares to the depositor's chosen address
  for:
  - notes
- id: exit-burn
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/src/base/BoringVault.sol
  lines:
  - 99
  - 102
  has: if (assetAmount > 0) asset.safeTransfer(to, assetAmount);
  says: exit burns a holder's shares and pays assets out, so the assets back the holders' shares
  for:
  - notes
- id: hook-only-transfers
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/src/base/BoringVault.sol
  lines:
  - 129
  - 131
  has: _callBeforeTransfer(from, to);
  says: the before-transfer hook runs in transferFrom, not in permit or approve
  for:
  - notes
- id: approve
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - what
- id: permit-deadline
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/lib/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's first guard is the signer's own deadline
  for:
  - what
- id: permit-recover
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-nonce
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/lib/solmate/src/tokens/ERC20.sol
  line: 143
  has: nonces[owner]++,
  says: each permit consumes the owner's nonce
  for:
  - what
- id: permit-match
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the owner named in the call; an empty recovery fails
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  file: lib/boring-vault/lib/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the same allowance approve sets
  for:
  - evidence-2
  - what
- id: code
  code: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  is: contract
  says: the vault's code is deployed at the block
  for:
  - what
- id: sel-permit
  selector: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - what
- id: sel-approve
  selector: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  fn: approve(address,uint256)
  says: the deployed code exposes approve
  for:
  - what
- id: no-1271
  bytecode: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x592b45aeaeaaa75d58fd097a7254ba3f56125904'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - evidence-1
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
- who: r-592b45ae, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this BoringVault''s share token keeps solmate''s
    permit, which checks only deadline, nonce and an ECDSA signer; approve sets the same allowance. Live. The refuter
    agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solmate permit (ERC20.sol:116-160) is not overridden, needs ecrecover==owner and has no 1271 path; approve (68-74) sets the same allowance directly; no guard on either; no other card"
  claims: "feda7c4ad789c874e761ed26daaf49d13145266cd6fd33266d867d98bd1ee9f3"
related: []
---

## What happens

This vault's share token lets a holder approve a spender directly or by an ECDSA-signed permit. Permit is open at the block: it checks only the deadline, the nonce and the signer. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x592b45aeaeaaa75d58fd097a7254ba3f56125904#code) recovers the signer with ecrecover and requires it to equal the owner; nothing asks a signer with code.
- [approve](https://etherscan.io/address/0x592b45aeaeaaa75d58fd097a7254ba3f56125904#code) sets the same allowance for the calling holder, with no signature.

## Reviewer notes

### Mechanism

BoringVault (pragma 0.8.21) is a solmate ERC20 whose shares a role-gated enter mints against deposited assets and exit burns. permit (solmate ERC20.sol, lines 116-160) is not overridden: it requires deadline >= block.timestamp, recovers the signer with ecrecover over an EIP-712 Permit hash that consumes nonces[owner], requires the result to be non-zero and equal to owner, and sets allowance[owner][spender]. approve (lines 68-74) sets the same allowance for msg.sender. No pause, flag or role guards permit or approve; the before-transfer hook runs only in transfer and transferFrom (BoringVault.sol, lines 120-132).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the verified source has no isValidSignature, and the runtime code has neither 0x1626ba7e nor its shifted form 0x0b135d3f.
- Ruled out: a proxy or an implementation used elsewhere: the contract sets its owner and token in its constructor (BoringVault.sol, lines 32-35) and has no initializer; its shares are issued at its own address.
- Ruled out: a rated issue: ecrecover is called with all gas (solidity builtin), so no fixed gas amount; no replay of this address is in the study's record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
