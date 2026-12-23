---
id: tokenerc20-b677d6cd-signed-shortcut-lost
format: 2
title: GGHY holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0x21bdba30afc2b8205e8a173626346868077572fb#code
  proxy_of: '0x21bdba30afc2b8205e8a173626346868077572fb'
  copies: 1110
  family: d15b20cd574e159d0ebf5f0771653cc8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve and delegate, not permit or delegateBySig, for any holder account that takes real code.
evidence_level: source
checks:
- id: clone-code
  code: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, a minimal clone
  for:
  - upgradeable
- id: clone-bytes
  bytecode: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  has: 363d3d373d3d3d363d7321bdba30afc2b8205e8a173626346868077572fb5af43d82803e903d91602b57fd5bf3
  says: the clone delegate-calls the fixed implementation 0x21bd...72fb and has no way to change it
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x21bdba30afc2b8205e8a173626346868077572fb'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - upgradeable
- id: name
  call: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  fn: name()(string)
  is: GGHY
  says: the token's name at this address is GGHY
  for:
  - what
- id: supply
  call: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  fn: totalSupply()(uint256)
  is: '52000000000000000000'
  says: the supply is 52 tokens of 18 decimals
  for:
  - evidence-3
  - what
- id: holder-balance
  call: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a4a7fb09e406e3633919290e5b1222738dd87dc'
  is: '52000000000000000000'
  says: one account holds the whole supply
  for:
  - evidence-3
  - what
- id: holder-code
  code: '0x7a4a7fb09e406e3633919290e5b1222738dd87dc'
  is: empty
  says: the holder's account has no code at the block
  for:
  - what
- id: mint-tx
  tx: '0x5e8d74824f2324185af5cfe9ca23003462ef6a480a4345e93bdcaa448934a50c'
  to: '0xb677d6cd6186c98a80f117c5c8ede0994d945d67'
  ok: true
  says: the mint of 2024-06-24 (mintTo, 52 tokens to the holder) succeeded
  for:
  - evidence-3
- id: permit-recover
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 72
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder before the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 182
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-use
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 189
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x21bdba30afc2b8205e8a173626346868077572fb'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 166
  - 167
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x21bdba30afc2b8205e8a173626346868077572fb'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x21bdba30afc2b8205e8a173626346868077572fb'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b677d6cd-s, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The same TokenERC20 clone (GGHY, supply 52, one holder with no code): permit and delegateBySig
    accept only an ECDSA signature of the owner (no ERC-1271), and approve and delegate act for the caller with
    no signature; the clone''s trusted-forwarder list is empty. A holder whose account takes real code loses only
    the signed ways: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. Not upgradeable (a
    fixed EIP-1167 target with no upgrade function). The row''s explorer label and activity belong to another token
    and are not on the card. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:71-74) and delegateBySig (ERC20VotesUpgradeable.sol:182-189) recover via ECDSA only, while approve/delegate act for msg.sender with no signature"
  claims: "5c876fa6066374e71db1d49cbf1d1dec767cccb26aed9b57db0e787c168fdf93"
related: []
---

## What happens

The GGHY token lets a holder approve a spender or delegate its votes with an ECDSA signature (permit, delegateBySig) or by a direct call. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation keeps working. One account, with no code, holds all 52 tokens.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x21bdba30afc2b8205e8a173626346868077572fb#code) recover the signer with ECDSA only; the code never asks the holder's account.
- [approve and delegate](https://etherscan.io/address/0x21bdba30afc2b8205e8a173626346868077572fb#code) act for the caller with no signature.
- The [mint](https://etherscan.io/tx/0x5e8d74824f2324185af5cfe9ca23003462ef6a480a4345e93bdcaa448934a50c) of June 2024 gave the 52 tokens to that one account.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone that delegate-calls the thirdweb TokenERC20 implementation 0x21bd...72fb. permit (ERC20PermitUpgradeable, lines 56-75) recovers the signer of the EIP-712 permit with ECDSAUpgradeable.recover (line 71), which calls the ecrecover builtin with all gas, and requires it to equal the owner (line 72) before setting the allowance. delegateBySig (ERC20VotesUpgradeable, lines 173-190) recovers the signer (line 182) and delegates that signer's votes (line 189). approve (ERC20Upgradeable, lines 141-143) and delegate (ERC20VotesUpgradeable, lines 166-167) do the same acts for the caller without a signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits and signed delegations are refused; an EIP-7702 delegated account still recovers. Neither ERC-1271 selector is in the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,110 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit and delegateBySig have no such branch.
- Ruled out: an unused clone: the address is initialized (name GGHY, totalSupply 52e18 held by 0x7a4a...87dc, an account with no code and nonce 4); the holder's permit nonce is 0 and it delegates to nobody at the block. Blockscout lists one transaction to this address (the mint of 2024-06-24) and one holder; the study row's 789 transactions and 'Vitreus: wVTRS Token' label do not match this address (the dossier counts 0 calls in 90 days), so neither is on the card.
- Ruled out: a fixed gas amount: ECDSAUpgradeable.recover uses the ecrecover builtin (line 139), which forwards all gas; nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: mintWithSignature trusts a signer holding MINTER_ROLE, a role the admin can grant and revoke: that is the address's other row (rotate-signer-before-migrating), reviewed separately.
- Ruled out: relayed calls through ERC-2771 trusted forwarders: the signature is checked in the forwarder, not in this code; the forwarders set at initialization cannot be listed without logs.
- Ruled out: 1,109 other clones run this code; each has its own holders and state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
