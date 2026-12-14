---
id: ushtoken-880cedd9-signed-shortcut-lost
format: 2
title: MockDucky holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  name: USHToken
  code: verified
  code_url: https://etherscan.io/address/0xc9ee2d08d14edc4f3f8892b3611486dacb170474#code
  proxy_of: '0xc9ee2d08d14edc4f3f8892b3611486dacb170474'
  copies: 4
  family: 4701f33011a479867df6320f747d4692
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell MockDucky holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  fn: name()(string)
  is: MockDucky Token
  says: the token's name is MockDucky Token
  for:
  - what
- id: symbol
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  fn: symbol()(string)
  is: MOCKDUCKY
  says: the token's symbol is MOCKDUCKY
  for:
  - what
- id: decimals
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  fn: decimals()(uint8)
  is: '6'
  says: the token has 6 decimals
  for:
  - what
- id: supply
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  fn: totalSupply()(uint256)
  is: '10000000000'
  says: the supply is 10,000 MOCKDUCKY
  for:
  - evidence-3
  - what
- id: paused
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: vault-balance
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  fn: balanceOf(address)(uint256)
  args:
  - '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  is: '10000000000'
  says: 0x834c76cd holds the whole supply
  for:
  - evidence-3
  - what
- id: vault-code
  code: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  is: contract
  says: the holder 0x834c76cd is a contract
  for:
  - notes
- id: vault-asset
  call: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  fn: asset()(address)
  is: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  says: 0x834c76cd is a vault whose asset is this token
  for:
  - evidence-3
  - what
- id: vault-shares
  call: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  fn: balanceOf(address)(uint256)
  args:
  - '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
  is: '10000000000'
  says: 0x71f05405 holds 10,000 vault shares
  for:
  - evidence-3
- id: vault-share-supply
  call: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  fn: totalSupply()(uint256)
  is: '10000000000'
  says: the vault has 10,000 shares in all, so 0x71f05405 holds every share
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
- id: minter
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
  is: true
  says: 0x71f05405 holds MINTER_ROLE at the block
  for:
  - evidence-3
- id: mint-src
  source: '0xc9ee2d08d14edc4f3f8892b3611486dacb170474'
  file: contracts/ush/USHToken.sol
  lines:
  - 106
  - 116
  has: _mint(to, amount);
  says: a MINTER_ROLE holder mints MOCKDUCKY to any address while the token is not paused
  for:
  - evidence-3
- id: mint-ok
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  data: '0x6112e8ac000000000000000000000000b19dc579c8f1695034892ea6633c350c6ad0696900000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000'
  from: '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
  is: 0x
  says: 0x71f05405 mints to a fresh account at the block
  for:
  - evidence-3
- id: mint-other
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  data: '0x6112e8ac000000000000000000000000b19dc579c8f1695034892ea6633c350c6ad0696900000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb19dC579c8F1695034892Ea6633c350c6aD06969'
  reverts_with: '0xe2517d3f'
  says: an account without MINTER_ROLE cannot mint
  for:
  - evidence-3
- id: permit-recover
  source: '0xc9ee2d08d14edc4f3f8892b3611486dacb170474'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 206
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xc9ee2d08d14edc4f3f8892b3611486dacb170474'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 207
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) revert InvalidPermitSignature();
  says: permit reverts when the recovery is zero or is not the named owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xc9ee2d08d14edc4f3f8892b3611486dacb170474'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  lines:
  - 209
  - 210
  has: $.allowance[owner][spender] = value;
  says: on success permit sets the owner's allowance for the spender
  for:
  - what
- id: zero-permit
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xa4654144'
  says: a permit whose signature recovers to zero reverts with InvalidPermitSignature() at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cccc3f574e96f1f74ff0e961d6bcdff8a01c82e1db37719c53a3434dc189d58430474badc480c440a0c3a82081801ddfeda79a933edaee23d96f483495f52c3da'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
  - what
- id: no1271
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cccc3f574e96f1f74ff0e961d6bcdff8a01c82e1db37719c53a3434dc189d58430474badc480c440a0c3a82081801ddfeda79a933edaee23d96f483495f52c3da'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0xa4654144'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0xc9ee2d08d14edc4f3f8892b3611486dacb170474'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: no1271-byte
  bytecode: '0xc9ee2d08d14edc4f3f8892b3611486dacb170474'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - evidence-1
  - what
- id: approve
  source: '0xc9ee2d08d14edc4f3f8892b3611486dacb170474'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  lines:
  - 91
  - 97
  has: $.allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xb19dC579c8F1695034892Ea6633c350c6aD06969'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl
  storage: '0x880cedd9f61be1add8e1c145d9eb8b82b047a937'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c9ee2d08d14edc4f3f8892b3611486dacb170474'
  says: this proxy runs the USHToken code at 0xc9ee2d08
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
- who: r-880cedd9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USHToken (MockDucky Token, MOCKDUCKY), ERC-1967 proxy 0x880cedd9 running 0xc9ee2d08. permit uses
    plain ecrecover and reverts with InvalidPermitSignature() on a zero or mismatched recovery, with no ERC-1271
    path. approve does the same act by a direct call. At block 26438999 the token is not paused, and its whole supply
    of 10,000 MOCKDUCKY sits in vault 0x834c76cd, whose asset() is this token. 0x71f05405 holds every vault share,
    holds MINTER_ROLE and can mint. A fresh-key permit succeeds in an eth_call. UPGRADER_ROLE holders can upgrade
    the code. The path is live. Rated INFORMATIONAL migration notice, PQ-19 signed-shortcut-lost: holders whose
    accounts take real code lose permit and keep approve. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit rejects zero recovery while direct approve survives; pinned-block checks confirm the live path, vault balances and minter role, and no duplicate is filed."
  claims: "5646249f5213ca5da5b31f5d3cd6cfc8fd63292bf9226ddf64ba38aa5f811f59"
related: []
---

## What happens

All 10,000 MOCKDUCKY sit in one vault, 0x834c76cd; a holder approves a spender by signature (permit) or by a direct call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc9ee2d08d14edc4f3f8892b3611486dacb170474#code) accepts only an ECDSA signature of the named holder; a zero recovery reverts.
- [approve](https://etherscan.io/address/0xc9ee2d08d14edc4f3f8892b3611486dacb170474#code) sets the caller's own allowance with no signature.
- [The vault](https://etherscan.io/address/0x834c76cd94a6bba498373b5b2e282d9eca1a0370) holds the whole supply; 0x71f05405 holds all its shares and can mint more MOCKDUCKY.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running USHToken. permit (SolmateERC20Upgradeable, lines 175-211) builds the EIP-712 digest with the holder's nonce, calls ecrecover with all remaining gas (line 206) and reverts with InvalidPermitSignature() when the result is zero or differs from the named owner (line 207), then sets that owner's allowance (line 209). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (lines 91-97) sets msg.sender's allowance with no signature; neither approve nor permit checks the pause or the auth manager, so the same allowance stays open by a direct call. At the block the token is not paused, its supply of 10,000 MOCKDUCKY (6 decimals) sits in the vault 0x834c76cd (asset() is this token), whose 10,000 shares 0x71f05405 holds; 0x71f05405 holds MINTER_ROLE and a mint from it to a fresh account succeeds in an eth_call.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation holds no ERC-1271 selector, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit signed by a fresh key for its own address succeeds in an eth_call at the block, and paused() is false.
- Ruled out: an unused implementation: this address is the proxy itself, initialized with name MockDucky Token and a supply of 10,000.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and permit is the only signed function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
