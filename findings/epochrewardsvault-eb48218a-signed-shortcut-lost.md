---
id: epochrewardsvault-eb48218a-signed-shortcut-lost
format: 2
title: Staked ftUSD holders whose accounts take real code lose the v, r, s permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the ECDSA permit; approve and the ERC-1271
  permit remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb48218a4c35c814c7678cbcae88c6ee037f7625'
  name: EpochRewardsVault
  project: flying-tulip
  code: verified
  code_url: https://etherscan.io/address/0xea95e4636badc00881f8f73a0623b0fe8627b6da#code
  proxy_of: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1118e1c057211306a40a4d7006c040dbfe1370cb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders moving to real code to use approve or the bytes permit, which asks ERC-1271, not the v, r,
  s permit.
evidence_level: source
checks:
- id: permit-vrs
  source: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the v, r, s permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-bytes
  source: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  file: contracts/EpochRewardsVault.sol
  lines:
  - 906
  - 911
  has: SignatureChecker.isValidSignatureNow(owner, digest, signature)
  says: the bytes permit checks the owner's signature with SignatureChecker before approving
  for:
  - action
  - evidence-2
  - justification
  - what
- id: checker
  source: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 33
  - 38
  has: return isValidERC1271SignatureNow(signer, hash, signature);
  says: SignatureChecker uses ecrecover only for a signer without code and asks a signer with code through ERC-1271
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: mint-shares
  source: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  file: contracts/EpochRewardsVault.sol
  lines:
  - 250
  - 256
  has: _mint(to, shares);
  says: a deposit pulls the depositor's ftUSD and mints shares to the receiver
  for:
  - what
  - whose
- id: supply
  call: '0xeb48218a4c35c814c7678cbcae88c6ee037f7625'
  fn: totalSupply()(uint256)
  is: '2007430097598'
  says: holders have about 2.0 million staked ftUSD shares outstanding at the block
  for:
  - whose
- id: sel-vrs
  selector: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has the v, r, s permit
  for:
  - evidence-1
  - what
- id: sel-bytes
  selector: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the code that runs has the bytes permit
  for:
  - evidence-2
  - what
- id: sel-approve
  selector: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  fn: approve(address,uint256)
  says: the code that runs has approve
  for:
  - what
- id: not-paused
  call: '0xeb48218a4c35c814c7678cbcae88c6ee037f7625'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused at the block
  for:
  - what
- id: team
  source: '0xea95e4636badc00881f8f73a0623b0fe8627b6da'
  file: contracts/EpochRewardsVault.sol
  line: 2
  has: Copyright (c) 2025 Flying Tulip Inc.
  says: the verified source names Flying Tulip as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-eb48218a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the vault''s v,r,s permit goes through ecrecover (ERC20PermitUpgradeable 64-67);
    approve and the bytes permit, which asks an owner with code through ERC-1271, stay open. Session flows are checked
    in the SessionManager, not here. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: v,r,s permit by ecrecover; approve and the 1271 bytes permit stay open; live: paused() false, supply at the block"
  claims: "a362fb3d9902faf48430b1cc393e4d3dc474c1483b8f645d889d414ee7ad6f7f"
related: []
---

## What happens

This vault issues staked ftUSD shares that holders can approve by an ECDSA permit (v, r, s). A holder whose account takes real code no longer passes that check; an EIP-7702 delegation keeps working. The holder can still call approve, or sign the bytes permit, which asks its code through ERC-1271.

## Evidence

- [permit (v, r, s)](https://etherscan.io/address/0xea95e4636badc00881f8f73a0623b0fe8627b6da#code) recovers the signer with ECDSA and requires it to equal the owner.
- [permit (bytes)](https://etherscan.io/address/0xea95e4636badc00881f8f73a0623b0fe8627b6da#code) checks the signature with SignatureChecker, which asks an owner with code through ERC-1271.

## Reviewer notes

### Mechanism

The proxy runs EpochRewardsVault, an ERC-4626 vault (Staked Flying Tulip USD, sftUSD) that mints shares 1:1 to depositors. It inherits the OpenZeppelin ERC20PermitUpgradeable permit(owner,spender,value,deadline,v,r,s) (selector 0xd505accf, lines 47-70), which calls ECDSA.recover and reverts unless the recovered address equals owner; the vault does not override it. Under EIP-8151 a holder whose account has real code recovers nothing there. The vault adds permit(owner,spender,value,deadline,bytes) (selector 0x9fd5a6cf, EpochRewardsVault.sol lines 887-912), which uses SignatureChecker.isValidSignatureNow: for an owner with code it calls ERC-1271 isValidSignature instead of ecrecover (SignatureChecker.sol lines 32-39). Both end in _approve, the same as the inherited approve(spender,value) (ERC20Upgradeable lines 143-147), which the vault does not override. At the block the vault is not paused and has 2,007,430.097598 shares outstanding (6 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a path closed at the block: paused() is false and totalSupply is 2,007,430,097,598 base units at block 26,438,999.
- Ruled out: an override of approve or permit(v, r, s) in the vault: EpochRewardsVault.sol defines only the bytes permit (lines 887-912); approve and the v, r, s permit are the inherited OpenZeppelin versions.
- Ruled out: the session flows (depositWithSessionAndPermit, withdrawWithSession, claimWithSession, lines 551-665): their signature is checked by the session manager at 0x880a371ce2c5dbb2eb47ec0023b358e8ae80071b (sessionManager() at the block), not by this vault, and the ftUSD permit they try is the asset's own, inside try/catch; those belong to those contracts' rows.
- Ruled out: a fixed gas amount: the recoveries go through OpenZeppelin ECDSA and SignatureChecker, which forward all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
