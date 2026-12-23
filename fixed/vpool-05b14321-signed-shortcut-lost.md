---
id: vpool-05b14321-signed-shortcut-lost
format: 2
title: vUSDT pool share holders whose accounts take real code lose permit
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
  address: '0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0xad680b77a8d0bb66e6a0000028168ab147f440b5#code
  proxy_of: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  copies: 3
  family: afa99aa42f49b35f491296955d994abb
  upgradeable: 'yes'
  admin: '0x19a02f3512bdf78114b3c50f7d22a34b1b2798ca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working,
  and an EIP-7702 delegation keeps it.
evidence_level: source
checks:
- id: implslot
  storage: '0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  says: the proxy's EIP-1967 implementation slot holds the VPool code at 0xad680b77a8d0bb66e6a0000028168ab147f440b5
  for:
  - notes
- id: adminslot
  storage: '0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x19a02f3512bdf78114b3c50f7d22a34b1b2798ca'
  says: the proxy's EIP-1967 admin slot holds the ProxyAdmin at 0x19a02f3512bdf78114b3c50f7d22a34b1b2798ca
  for:
  - notes
- id: permit-fn
  selector: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  file: contracts/pool/PoolERC20Permit.sol
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  file: contracts/pool/PoolERC20Permit.sol
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  file: contracts/pool/PoolERC20Permit.sol
  line: 58
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - notes
- id: approve-body
  source: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  file: contracts/pool/PoolERC20.sol
  lines:
  - 92
  - 93
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: depositpermit
  source: '0xad680b77a8d0bb66e6a0000028168ab147f440b5'
  file: contracts/pool/PoolShareToken.sol
  line: 72
  has: IERC20Permit(address(token)).permit(_msgSender(), address(this), _amount, _deadline, _v, _r, _s);
  says: depositWithPermit passes the holder's signature to the collateral token's permit
  for:
  - notes
- id: usdt-nopermit
  bytecode: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  has: d505accf
  absent: true
  says: the collateral token USDT has no permit selector
  for:
  - notes
- id: supply
  call: '0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6'
  fn: totalSupply()(uint256)
  is: 4484466348504528
  says: shares are outstanding at this address
  for:
  - evidence-3
  - what
- id: name
  call: '0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6'
  fn: name()(string)
  is: vUSDT Pool
  says: the pool's name at the block is vUSDT Pool
  for:
  - what
- id: symbol
  call: '0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6'
  fn: symbol()(string)
  is: vUSDT
  says: the pool's symbol is vUSDT
  for:
  - what
- id: token
  call: '0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6'
  fn: token()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's collateral token is USDT
  for:
  - evidence-3
  - what
- id: totalvalue
  call: '0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6'
  fn: totalValue()(uint256)
  is: 4656
  says: the pool's accounting values its collateral at 0.004656 USDT
  for:
  - evidence-3
  - what
- id: tokenshere
  call: '0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6'
  fn: tokensHere()(uint256)
  is: 0
  says: the pool holds no collateral token directly
  for:
  - evidence-3
  - what
- id: totaldebt
  call: '0x0879f1821e0b41913ba6fdbd691a11675ce89542'
  fn: totalDebt()(uint256)
  is: 4656
  says: the pool's accountant reports the pool's value as debt to strategies
  for:
  - evidence-3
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
- who: r-05b14321, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: vUSDT VPool proxy permit recovers with ECDSA and compares to owner,
    direct approve stays open; initialized with shares outstanding and strategy debt'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; VPool proxy permit uses ECDSA.recover against owner with no ERC-1271 path and approve is direct; initialized proxy with shares outstanding."
  claims: "ca1bdbcef3ef613a295074ad4d5f948dd588dc2c45d80aa7ee8a5baf98905ff9"
related: []
---

## What happens

This vUSDT pool token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Its shares are outstanding, backed by 0.004656 USDT of collateral lent to strategies.

## Evidence

- [permit](https://etherscan.io/address/0xad680b77a8d0bb66e6a0000028168ab147f440b5#code) recovers the signer with ECDSA and requires it to equal the holder; no ERC-1271 path asks the holder's account.
- [approve](https://etherscan.io/address/0xad680b77a8d0bb66e6a0000028168ab147f440b5#code) sets the caller's own allowance without a signature.
- [the pool](https://etherscan.io/address/0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6) has shares outstanding; its accounting values their collateral at 0.004656 USDT, lent to strategies.

## Reviewer notes

### Mechanism

An EIP-1967 TransparentUpgradeableProxy at 0x05b143213bc0bb7e6bb5a9afd9ca10df3cc8b4b6 delegates to the verified VPool code (3.0.3) at 0xad680b77a8d0bb66e6a0000028168ab147f440b5. PoolERC20Permit.permit (contracts/pool/PoolERC20Permit.sol, lines 40-59) builds the EIP-712 digest from owner, spender, value, nonce and deadline, recovers the signer with ECDSA.recover (line 55) and requires signer == owner (line 56) before bumping nonces[owner] and calling _approve(owner, spender, value) (line 58). ECDSA.recover calls the ecrecover builtin and requires a non-zero address (ECDSA.sol). Under EIP-8151 ecrecover returns no address when the recovered account has real code, so ECDSA.recover reverts and permit fails for that owner; an EIP-7702 delegation still recovers. approve (contracts/pool/PoolERC20.sol, lines 92-95) calls _approve(_msgSender(), spender, amount), so the same allowance stays open by a direct call. The implementation code holds neither ERC-1271 selector. depositWithPermit (contracts/pool/PoolShareToken.sol, line 72) forwards the holder's signature to the collateral token's permit, so any recovery runs in that token, not in this code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation bytecode.
- Ruled out: Another signed function in this contract: the only ECDSA recovery in the verified source is permit; depositWithPermit (PoolShareToken.sol line 72) passes the holder's signature to the collateral token USDT's permit, whose code has no permit selector.
- Ruled out: An unused address: the proxy is initialized with name vUSDT Pool and symbol vUSDT, has 4,484,466,348,504,528 share units outstanding, and its accounting values 4,656 USDT base units (0.004656 USDT) of collateral, all debt reported by its accountant with no tokens held directly.
- Ruled out: Locked funds: approve calls _approve(_msgSender(), spender, amount) with no signature, so the holder keeps the direct way.
- Ruled out: Breaking on activation day: permit reaches the ecrecover builtin through OpenZeppelin ECDSA with all remaining gas and no fixed gas amount; the dossier lists no replay of this address.
- Ruled out: A stored key or operator: permit compares the recovered address with the owner argument of the call (line 56), not a stored key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
