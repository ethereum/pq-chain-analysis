---
id: shredvault-55e721fd-signed-shortcut-lost
format: 2
title: shUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55e721fdf54326190153a790ba80a4ebf2f6b21d'
  name: ShredVault
  code: verified
  code_url: https://etherscan.io/address/0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5#code
  proxy_of: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  copies: 2
  family: b4f9888f04d35d25f8c2f728feb3fd6f
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell shUSD holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-owner
  source: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 144
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself
  for:
  - action
  - evidence-2
- id: symbol-src
  source: '0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5'
  file: src/core/ShredVault.sol
  line: 229
  has: __ERC20_init("Shred USD", "shUSD");
  says: the vault's share token is named Shred USD, symbol shUSD
  for:
  - what
- id: symbol
  call: '0x55e721fdf54326190153a790ba80a4ebf2f6b21d'
  fn: symbol()(string)
  is: shUSD
  says: the token's symbol at this address is shUSD
  for:
  - what
- id: supply
  call: '0x55e721fdf54326190153a790ba80a4ebf2f6b21d'
  fn: totalSupply()(uint256)
  is: 249994000000000000
  says: the shUSD supply at this address is about 0.25 shUSD
  for:
  - what
- id: code-here-notes
  code: '0x55e721fdf54326190153a790ba80a4ebf2f6b21d'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55e721fd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. ShredVault shUSD (verified OpenZeppelin permit); small supply, $0 value, whose empty. Refuter agreed.
    Reader added a code check so the reviewer notes are backed; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA only (ERC20PermitUpgradeable.sol:64-65, no 1271 selector) beside approve setting the caller's allowance (ERC20Upgradeable.sol:143-146); both pass the same _approve"
  claims: "1cec745872d5909730fe02b03dfa2472b94fe3c8f12e9eb6ef75a882b48bc1b8"
related: []
---

## What happens

The shUSD token of this vault lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe122cbfc4535c4a84d486b8e2f5ee735270bcfb5#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running ShredVault, a USDC vault whose share token is shUSD (initialize, ShredVault.sol line 229). The only signature this code recovers is the shUSD permit: ERC20PermitUpgradeable.permit (lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 64 (ecrecover, ECDSA.sol line 190) and reverts on line 65 unless it equals the owner, then sets the allowance. approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance. Both go through the override _approve (ShredVault.sol lines 751-754), which refuses a blocked owner either way, so the blocklist does not separate the two paths. permit carries no pause guard. Neither ERC-1271 selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Upgrades need DEFAULT_ADMIN_ROLE (line 737).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (ERC20PermitUpgradeable.sol lines 47-70).
- Ruled out: another signed function of this contract: no function in the verified source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: depositWithPermit (ShredVault.sol lines 320-358): the signature goes to the asset token's own permit, which this contract does not check; the call ignores a failed permit (try/catch, line 329) and proceeds on an existing allowance (line 330), so a depositor approves the asset directly and deposits. Whether that token's permit accepts accounts with real code belongs to that token's own row.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (the library calls ecrecover with all gas), and no other party holds a signature that this contract checks later.
- Ruled out: copies: the study's run table lists one other direct copy of this code by the same deployer; it is not named here, and its state was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
