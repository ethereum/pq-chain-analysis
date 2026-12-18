---
id: chfd-c7c88ea0-signed-shortcut-lost
format: 2
title: CHFD holders whose accounts take real code lose permit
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
  address: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  name: CHFD
  code: verified
  code_url: https://etherscan.io/address/0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7#code
  proxy_of: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  copies: 4
  family: 767b0b0396e5adac4e0c5a42d0a2e433
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  says: the proxy's EIP-1967 slot names 0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7 as the code it runs
  for:
  - notes
- id: name
  call: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  fn: name()(string)
  is: Swiss Stablecoin
  says: the token's name is Swiss Stablecoin
  for:
  - what
- id: symbol
  call: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  fn: symbol()(string)
  is: CHFD
  says: the token's symbol is CHFD
  for:
  - what
- id: init-name
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: src/CHFD.sol
  lines:
  - 59
  - 60
  has: __ERC20_init("Swiss Stablecoin", "CHFD");
  says: the token is initialized with this name and symbol
  for:
  - what
- id: permit-public
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 55
  has: ) public virtual {
  says: permit is public and carries no role or pause modifier
  for:
  - what
- id: permit-recover
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit refuses a signer other than the owner named in the signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-write
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: permit's last step writes the allowance, not a transfer
  for:
  - notes
- id: nonce
  call: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  fn: nonces(address)(uint256)
  args:
  - '0x4E261B58562c236B69813b8353BE3B8Ae6138D5D'
  is: 0
  says: the signer's permit nonce is zero at the block
  for:
  - notes
- id: domain
  call: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x4807123d57c47a48787df8c075eb9db40e4c050d4e3f9b6a6a5ac817c21a5366'
  says: the EIP-712 domain separator is set at the proxy
  for:
  - notes
- id: ecrecover
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero-signer
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns nothing is refused as address zero
  for:
  - what
- id: no-1271
  selector: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: approve-caller
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-call
  call: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 12345
  from: '0x4E261B58562c236B69813b8353BE3B8Ae6138D5D'
  is: true
  says: an approve call from the holder returns true at the block
  for:
  - action
  - evidence-2
  - justification
- id: allowance-write
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 297
  - 305
  has: $._allowances[owner][spender] = value;
  says: the allowance write is the last state change, after zero-address checks
  for:
  - whose
- id: permit-call
  call: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  data: '0xd505accf0000000000000000000000004e261b58562c236b69813b8353be3b8ae6138d5d000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c963e8a16e37d296bedc5be34affd86bc0226a67bd5c3fc1a1312d0f5ad3a6f664fceb464df08c50dd869009e7d88f5d5dc7fd5c37b2ec69f93d8226b5decd4bb'
  from: '0x4E261B58562c236B69813b8353BE3B8Ae6138D5D'
  is: 0x
  says: a permit signed by an account with no role in the token succeeds at the block
  for:
  - action
  - what
- id: paused
  call: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: pause-in-update
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: src/CHFD.sol
  lines:
  - 183
  - 185
  has: _requireNotPaused();
  says: the pause check sits in _update, which permit does not call
  for:
  - what
- id: vasp-in-update
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: src/CHFD.sol
  line: 190
  has: vaspContract.validateTransfer(from, to, targetAmount);
  says: the transfer validation is in _update, which permit does not call
  for:
  - notes
- id: supply
  call: '0xc7c88ea0bad6654d922cac16fc7193b295913530'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block
  for:
  - evidence-3
- id: upgrade-auth
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: src/CHFD.sol
  lines:
  - 79
  - 83
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: an upgrade of the code behind the proxy needs the default admin role
  for:
  - notes
- id: family-supply
  call: '0x2cfa04e41d911628649be2517fe63126e0b4ed3e'
  fn: totalSupply()(uint256)
  is: 7005000000
  says: another CHFD proxy of the family has a total supply of 7,005,000,000 base units
  for:
  - notes
- id: family-decimals
  call: '0x2cfa04e41d911628649be2517fe63126e0b4ed3e'
  fn: decimals()(uint8)
  is: 6
  says: that token has 6 decimals, so its supply is 7,005 CHFD
  for:
  - notes
- id: permit-deadline
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 58
  has: if (block.timestamp > deadline) {
  says: the only window is the deadline the signer puts in the signature
  for:
  - what
- id: permit-nonce
  source: '0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/NoncesUpgradeable.sol
  lines:
  - 47
  - 53
  has: return $._nonces[owner]++;
  says: the nonce is read and incremented per owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7c88ea0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CHFD''s permit is live at the block with no role, pause or transfer-validation gate, and approve
    stays open beside it, so a holder loses only the signed way, and only by moving its own account to real code.
    Re-rated LOW to INFORMATIONAL (migration notice, PQ-19). This address''s supply is zero; the family copy 0x2cfa04e4
    holds 7,005 CHFD and its replay is not cited here. Who holds the admin role is left unclaimed. Refuter agreed;
    no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is live at the block and approve is open beside it, no ERC-1271 or role gate; the other copy's replay is not cited; supply here is 0"
  claims: "0f58bee030a17d59f4b6db2671bc68833cc9962f11da9a673077eb22a3bfe07a"
related: []
---

## What happens

CHFD is an ERC-20 token named Swiss Stablecoin. A holder approves a spender by signed permit or by a direct approve call. Permit carries no role or pause check, so the signed path is live at the block. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7#code) recovers the signer with ECDSA and reverts unless it is the owner named in the signature; it never asks the owner's account.
- [approve](https://etherscan.io/address/0x7c954957e0bbcf50baecf0688f6e2315a2ea04c7#code) sets the caller's own allowance with no signature; a direct approve call returns true at the block.
- [The token](https://etherscan.io/address/0xc7c88ea0bad6654d922cac16fc7193b295913530#readContract) is not paused and its total supply is zero at the block, so no holder has a balance to approve today.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 47-70) is public with no modifier. It refuses an expired deadline (line 56), builds the EIP-712 digest with the owner's nonce, which it increments (line 60; NoncesUpgradeable.sol line 53), recovers the signer with ECDSA.recover (line 64; ECDSA.sol line 190 calls the ecrecover precompile) and reverts unless the recovered address is the owner named in the signature (lines 65-67). Its last step is _approve (line 69), which writes _allowances[owner][spender] (ERC20Upgradeable.sol lines 297-305) after zero-address checks. It never calls _update, so the pause check (CHFD.sol lines 183-185) and the VASP transfer validation (CHFD.sol line 190) are not on this path. approve (ERC20Upgradeable.sol line 143) writes the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover gets address(0) and permit reverts; an EIP-7702 delegation still recovers. At the block permit is open: a permit from an account with no role succeeds and the token is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with real code: neither isValidSignature selector is in the implementation's code, and permit's body has no such branch.
- Ruled out: the pause shutting the signed path: the pause check sits in _update, which permit never calls, and a permit call succeeds at the block.
- Ruled out: a role gating permit: the function has no modifier, and a caller holding no role in the token gets its permit accepted at the block.
- Ruled out: an uninitialized proxy: name() is Swiss Stablecoin and the EIP-712 domain separator is set at the block, so permit's digest is defined here.
- Ruled out: the family's replay 0x746985255810f42314bb405a70eda6c34073a4bb0cd8feb5b91dd47f33e8c213: a burnFromWithPermit call (selector 0x1a331dad) on 0x2cFA04E41d911628649be2517Fe63126e0B4Ed3E, another CHFD token, not this address; not cited.
- Ruled out: another address of the family, 0x2cFA04E41d911628649be2517Fe63126e0B4Ed3E, holds 7,005 CHFD at the block while this address's supply is zero; this card is this address alone.
- Ruled out: an upgrade replacing the code behind the proxy: the EIP-1967 slot names the implementation, whose upgrade needs the default admin role; who holds it needs the role-grant logs, and nothing is claimed about it.
- Ruled out: a supply that makes a permit useful today: total supply is zero, so no holder has a balance to approve; the path is open for whoever holds the token once minted.
- Ruled out: a second signed path: burnFromWithPermit takes a holder's permit signature too, but it calls this same permit in the same call, so it is the same shortcut, not another.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
