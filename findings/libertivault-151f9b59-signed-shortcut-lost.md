---
id: libertivault-151f9b59-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit; approve stays
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x151f9b5903f49996208eee6134c94ab76cbf79d7'
  name: LibertiVault
  code: verified
  code_url: https://etherscan.io/address/0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2#code
  proxy_of: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  copies: 5
  family: 262823ab153f0ed28f013d43d477608a
  upgradeable: 'no'
  admin: '0x484f6cec15080ba2efb2c9ccbe84372aed577138'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x151f9b5903f49996208eee6134c94ab76cbf79d7'
  has: 363d3d373d3d3d363d73e2a8f0edd90994f0db9c9c24d87df5bc7c214ed25af4
  says: the address is an EIP-1167 clone that delegates every call to LibertiVault 0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2
  for:
  - evidence-2
- id: permit-fn
  selector: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve function
  for:
  - what
- id: no-1271
  bytecode: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-src
  source: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid
    signature");'
  says: permit recovers the signer with ECDSA and requires it to be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount); return true;
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-src
  source: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  file: contracts/LibertiVault.sol
  line: 239
  has: _deposit(_msgSender(), receiver, assets, shares);
  says: deposit credits the receiver with vault shares
  for:
  - what
- id: mint-src
  source: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC4626Upgradeable.sol'
  line: 244
  has: _mint(receiver, shares);
  says: a deposit mints the shares to the receiver, so share holders are the vault's users
  for:
  - what
  - whose
- id: redeem-src
  source: '0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2'
  file: contracts/LibertiVault.sol
  lines:
  - 321
  - 323
  has: if (_msgSender() != owner_) { _spendAllowance(owner_, _msgSender(), shares); }
  says: the allowance lets a spender redeem the holder's shares
  for:
  - notes
- id: asset
  call: '0x151f9b5903f49996208eee6134c94ab76cbf79d7'
  fn: asset()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the vault's asset is WETH
  for:
  - what
- id: other
  call: '0x151f9b5903f49996208eee6134c94ab76cbf79d7'
  fn: other()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the vault's other asset is USDT
  for:
  - what
- id: supply
  call: '0x151f9b5903f49996208eee6134c94ab76cbf79d7'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block
  for:
  - evidence-2
  - what
- id: maxdep
  call: '0x151f9b5903f49996208eee6134c94ab76cbf79d7'
  fn: maxDepositAmount()(uint256)
  is: 1000000000000000000000
  says: the deposit cap is above zero
  for:
  - evidence-2
  - what
- id: permit-live
  call: '0x151f9b5903f49996208eee6134c94ab76cbf79d7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x307f24d887c215190f54013b38523b205f901819'
  - '0x000000000000000000000000000000000000beef'
  - 1000
  - 4102444800
  - 28
  - '0x3282c32545373376adf4b5c95da1d79ca3028a24fe7158200f090734c8d07124'
  - '0x1370019d4c8c50616b7ca07dac675994895a113a54597f1b94778c3af3699513'
  is: []
  says: the clone accepts a permit signed with ECDSA by a codeless account at the block
  for:
  - what
- id: probe-nocode
  code: '0x307f24d887c215190f54013b38523b205f901819'
  is: empty
  says: that signer's account has no code
  for:
  - what
- id: permit-delegated
  call: '0x151f9b5903f49996208eee6134c94ab76cbf79d7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x000000000000000000000000000000000000beef'
  - 1000
  - 4102444800
  - 27
  - '0x4c67ea8984eaf3e055f624b338408cca66baaa3b3f4c6f07f2fb00bd6009edb4'
  - '0x657ac6091f615049d2fb21d457a96d4a70c2a6d027d28158c05c19cf6a0bbb0d'
  is: []
  says: the clone accepts a permit signed by an account that holds an EIP-7702 delegation
  for:
  - what
- id: deleg-code
  code: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: delegation
  says: that signer's account holds an EIP-7702 delegation, not real code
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
- who: r-151f9b59, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: LibertiVault EIP-1167 clone (WETH/USDT) permit recovers with ECDSA
    and compares to holder with no ERC-1271 path; approve is direct; zero share supply at block, initialized, deposit
    cap above zero, deposits open; whose users backed by deposit mint to receiver. First refuter objected that what-1
    said the vault takes USDT deposits; corrected to WETH deposits, holds and swaps WETH and USDT'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the LibertiVault clone permit recovers with ECDSA and compares to the holder with no ERC-1271 path, approve is direct, and the vault is initialized with zero shares and a positive deposit cap. All 19 checks pass."
  claims: "4cd768b40dcf6fce1d5f21c5f12d96513db236eb62294c9112362dd7a263962e"
related: []
---

## What happens

The vault takes WETH deposits, holds and swaps WETH and USDT, and issues shares; a holder approves by ECDSA-signed permit or approve. A holder whose account takes real code loses permit, not approve; a 7702 delegation keeps working. No shares exist at the block and the deposit cap is above zero.

## Evidence

- [permit](https://etherscan.io/address/0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the same allowance directly.
- [The vault](https://etherscan.io/address/0x151f9b5903f49996208eee6134c94ab76cbf79d7) is an EIP-1167 clone of that code; no shares exist at the block and the deposit cap is above zero.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the verified LibertiVault implementation 0xe2a8f0edd90994f0db9c9c24d87df5bc7c214ed2, initialized with its own state (name lify-wethusdt-beaver-0, symbol L-WETHUSDT-B0, asset WETH, other USDT, owner 0x484f6cec15080ba2efb2c9ccbe84372aed577138, maxDepositAmount 1e21). Its shares are an ERC-20 with permit. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSAUpgradeable.recover (ECDSAUpgradeable.sol, line 152, the ecrecover precompile) and requires signer == owner before _approve(owner, spender, value). There is no ERC-1271 branch: the runtime code holds neither isValidSignature selector. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance with no signature. The allowance lets a spender redeem the holder's shares (LibertiVault.sol, lines 321-323). Under EIP-8151 the recovery returns no address for an account with real code, so its permit fails; an EIP-7702 delegation still recovers. At the block totalSupply is 0 and maxDepositAmount is 1e21, so no shares exist and deposits are open. An eth_call of permit at the block succeeds for a fresh codeless key and for a delegated key.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit compares the recovered address only with the owner argument (draft-ERC20PermitUpgradeable.sol lines 71-74), and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: the recovery uses Solidity's ecrecover with no fixed gas amount; the dossier has no replay of this address.
- Ruled out: a signature rechecked later: permit is checked in the same call that sets the allowance, so no other party holds a signature this contract checks later.
- Ruled out: an unused implementation: this address is an initialized clone with its own state (name lify-wethusdt-beaver-0, asset WETH, other USDT, owner set), not the implementation; its deposit cap is above zero, so deposits are open.
- Ruled out: another signed function in the vault's own code: LibertiVault.sol and LibertiSwap.sol call neither ecrecover nor recover; permit is the only recovery in the verified source.
- Ruled out: a second approve or permit override: LibertiVault does not override them; the inherited ERC20Upgradeable approve and ERC20PermitUpgradeable permit are the only bodies.
- Ruled out: copies: other addresses running this code are separate rows; their state is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
