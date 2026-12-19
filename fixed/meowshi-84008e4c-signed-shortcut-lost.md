---
id: meowshi-84008e4c-signed-shortcut-lost
format: 2
title: Meowshi holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only permit and delegateBySig; approve and delegate
  still work directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  name: Meowshi
  code: verified
  code_url: https://etherscan.io/address/0x84008e4ca753ad89a773ca19a171caccdb0ffae3#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate directly, not permit or delegateBySig, before moving their account
  to real code.
evidence_level: source
checks:
- id: name
  call: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: name()(string)
  is: Meowshi
  says: the token's name is Meowshi
  for:
  - what
- id: symbol
  call: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: symbol()(string)
  is: MEOW
  says: the token's symbol is MEOW
  for:
  - notes
- id: supply
  call: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply is zero at the block
  for:
  - evidence-3
  - what
- id: approve-body
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  lines:
  - 156
  - 157
  has: function approve(address spender, uint256 amount) external returns (bool) { allowance[msg.sender][spender]
    = amount;
  says: approve writes the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-recover
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  lines:
  - 174
  - 176
  has: 'address signatory = ecrecover(digest, v, r, s); require(signatory != address(0), ''Meowshi::permit: invalid
    signature''); require(signatory == owner, ''Meowshi::permit: unauthorized'');}'
  says: permit recovers the signer with ecrecover and reverts unless it equals the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-write
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  lines:
  - 170
  - 178
  has: allowance[owner][spender] = amount;
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
  - what
- id: delegate-sig
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  lines:
  - 224
  - 232
  has: 'address signatory = ecrecover(digest, v, r, s); require(signatory != address(0), ''Meowshi::delegateBySig:
    invalid signature''); unchecked {require(nonce == nonces[signatory]++, ''Meowshi::delegateBySig: invalid nonce'');}
    require(block.timestamp <= expiry, ''Meowshi::delegateBySig: signature expired''); return _delegate(signatory,
    delegatee);'
  says: delegateBySig recovers the signer with ecrecover and delegates that signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  lines:
  - 213
  - 214
  has: function delegate(address delegatee) external { return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-write
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  lines:
  - 235
  - 237
  has: delegates[delegator] = delegatee;
  says: _delegate writes the delegator's delegate
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 selector
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x1861809d22dbFA088cd2e8f7f2170Bbd39651c7D'
  is: true
  says: a direct approve call from a plain account succeeds at the block
  for:
  - notes
- id: delegate-call
  call: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x1861809d22dbFA088cd2e8f7f2170Bbd39651c7D'
  is: 0x
  says: a direct delegate call from a plain account succeeds at the block
  for:
  - evidence-2
- id: permit-valid
  call: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1861809d22dbFA088cd2e8f7f2170Bbd39651c7D'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 9999999999
  - 27
  - '0x9b694a328e9c16858a1cb442b2f33761ac808f29ad00c9d400c460df56541577'
  - '0x48e71162a76d569b81ab028bc64c9126acb38b3e096b2c0ad00fa7601d1189d0'
  from: '0x1861809d22dbFA088cd2e8f7f2170Bbd39651c7D'
  is: 0x
  says: a valid permit from a plain account succeeds at the block
  for:
  - evidence-1
- id: permit-wrong
  call: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1861809d22dbFA088cd2e8f7f2170Bbd39651c7D'
  - '0x000000000000000000000000000000000000bEEF'
  - 2
  - 9999999999
  - 27
  - '0x9b694a328e9c16858a1cb442b2f33761ac808f29ad00c9d400c460df56541577'
  - '0x48e71162a76d569b81ab028bc64c9126acb38b3e096b2c0ad00fa7601d1189d0'
  from: '0x1861809d22dbFA088cd2e8f7f2170Bbd39651c7D'
  reverts_with: 'Meowshi::permit: unauthorized'
  says: a permit with a changed value reverts, so the signature is checked
  for:
  - evidence-1
- id: delegate-sig-call
  call: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 0
  - 9999999999
  - 28
  - '0xf1f1e2b6efab72b4448e148392fa18a252caceb9166bcdd62250bc34d3617412'
  - '0x32c4e146541349ce21b76399df35061f2b8204283cc453319a92e6aef689805b'
  from: '0x1861809d22dbFA088cd2e8f7f2170Bbd39651c7D'
  is: 0x
  says: a valid delegateBySig from a plain account succeeds at the block
  for:
  - evidence-2
- id: meow-body
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  lines:
  - 103
  - 107
  has: function meow(address to, uint256 amount) external returns (uint256 shares) { ISushiBar(sushiBar).transferFrom(msg.sender,
    address(bento), amount); // forward to BENTO for skim (, shares) = bento.deposit(IERC20(sushiBar), address(bento),
    address(this), amount, 0); meowMint(to, shares * multiplier); }
  says: meow is public and mints MEOW for an xSUSHI deposit
  for:
  - evidence-3
  - what
- id: meow-sushi-body
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  lines:
  - 117
  - 121
  has: function meowSushi(address to, uint256 amount) external returns (uint256 shares) { sushiToken.transferFrom(msg.sender,
    address(this), amount); ISushiBar(sushiBar).enter(amount); (, shares) = bento.deposit(IERC20(sushiBar), address(this),
    address(this), balanceOfOptimized(sushiBar), 0); meowMint(to, shares * multiplier);
  says: meowSushi is public and mints MEOW for a SUSHI deposit
  for:
  - evidence-3
  - what
- id: mint-body
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  lines:
  - 134
  - 136
  has: function meowMint(address to, uint256 amount) private { balanceOf[to] += amount; totalSupply += amount;
  says: minting adds to the recipient's balance and to totalSupply
  for:
  - evidence-3
  - what
- id: no-proxy
  storage: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade-2
  selector: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: self-delegate
  source: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  file: test.sol
  line: 89
  has: address(this).delegatecall(data[i]);
  says: the only delegatecall is multicall delegating to this same contract
  for:
  - upgradeable
- id: no-owner
  selector: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - admin
- id: no-admin
  selector: '0x84008e4ca753ad89a773ca19a171caccdb0ffae3'
  fn: admin()
  absent: true
  says: the code has no admin function
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-84008e4c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Meowshi: permit (test.sol 170-178) and delegateBySig (224-232) recover the signer with ecrecover
    and compare against the holder; approve (156-160) and delegate (213-214) set the same state directly. No ERC-1271
    selector; supply is 0 at the block while meow/meowSushi can mint. Re-rated LOW to INFORMATIONAL (PQ-19): only
    the signed calls stop when a holder''s account takes real code; direct approve and delegate remain. Refuter
    agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: permit and delegateBySig recover the signer with ECDSA, while approve and delegate stay direct calls; no ERC-1271 path is present and supply is zero at the block."
  claims: "bb7d49d593311b9c221faffbdbacb1bd301e8daea1d4aaeac465ada63da1cb9b"
related: []
---

## What happens

Meowshi lets a holder set an allowance by ECDSA permit or delegate votes by delegateBySig; approve and delegate do the same directly. A holder whose account takes real code loses both signed calls; an EIP-7702 delegation keeps them. Supply is zero at the block; minting from xSUSHI or SUSHI is open.

## Evidence

- [permit](https://etherscan.io/address/0x84008e4ca753ad89a773ca19a171caccdb0ffae3#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the caller's own allowance.
- [delegateBySig](https://etherscan.io/address/0x84008e4ca753ad89a773ca19a171caccdb0ffae3#code) delegates the recovered signer; delegate delegates the caller directly.
- [totalSupply](https://etherscan.io/address/0x84008e4ca753ad89a773ca19a171caccdb0ffae3) is zero at the block; meow and meowSushi mint from a deposit of xSUSHI or SUSHI.

## Reviewer notes

### Mechanism

Meowshi is an ERC-20 token. permit (test.sol, lines 170-178) hashes the EIP-712 permit with the holder's next nonce, calls ecrecover (line 174), reverts when it returns no address (line 175) and unless it equals the owner argument (line 176), then sets allowance[owner][spender] = amount (line 178). delegateBySig (lines 224-232) hashes the delegation with nonce and expiry, calls ecrecover (line 228), reverts on no address (line 229), checks the nonce (line 230) and expiry (line 231), then calls _delegate(signatory, delegatee) (line 232), which writes delegates[delegator] = delegatee (line 237). Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so both signed functions revert for such a holder; neither calls the holder's account and the runtime code holds neither ERC-1271 selector. approve (lines 156-160) writes allowance[msg.sender][spender] (line 157) and delegate (lines 213-214) calls _delegate(msg.sender, delegatee), so both acts remain open by direct call. At block 26,438,999 totalSupply is 0; meow (lines 103-107) and meowSushi (lines 117-122) are public and mint through meowMint (lines 134-139).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code, and permit and delegateBySig never call the holder's account.
- Ruled out: another signed function: the verified source's only ecrecover calls are in permit (line 174) and delegateBySig (line 228); approve, transfer and the mint and burn functions take no signature.
- Ruled out: a fixed gas amount on the recovery (a rated issue beside this notice): the source calls the ecrecover builtin, which forwards all gas, and the dossier holds no replay of a transaction at this address.
- Ruled out: a signature another party holds and the contract checks later: permit and delegateBySig are checked and used in the same call, so the signer is the only party involved.
- Ruled out: a closed path: totalSupply is 0 at the block, but meow and meowSushi are public and mint from xSUSHI or SUSHI deposits, so holders can still come to exist.
- Ruled out: a missing direct path: approve sets allowance[msg.sender][spender] and delegate calls _delegate(msg.sender, delegatee), so the same acts stay open by direct call.
- Ruled out: a proxy or upgrade: the EIP-1967 slots are empty, no upgrade selector is in the code, and the only DELEGATECALL is multicall delegating to this address itself (line 89).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
