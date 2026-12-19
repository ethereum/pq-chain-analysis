---
id: maizeusdt-0885b67f-signed-shortcut-lost
format: 2
title: maizeUSDT holders whose accounts take real code lose permit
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
  address: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  name: maizeUSDT
  code: verified
  code_url: https://etherscan.io/address/0x0885b67f75c209673000d9b332a0424d65451bd9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92948968b2ccec148c684021e4a41efbc2339e98'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  file: ERC20PermitUpgradeable.sol
  line: 56
  has: function permit(
  says: permit is defined in the verified source
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  file: ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  file: ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  file: ERC20Upgradeable.sol
  lines:
  - 141
  - 144
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  file: ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  file: ECDSAUpgradeable.sol
  lines:
  - 140
  - 142
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a zero recovery result is rejected as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  data: '0xd505accf00000000000000000000000072c23e59ea27ef7d0776b9cbedb47d1757186eeb0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c5f0b826ccecf1ed4bba2b409f5b67e84bddb568572c92432d66a3007b7e42eaf1013c96a014bacad7c7e2cc42eb57a5ff727cf8f7c43dcce6ab98ec5fd9e3295'
  is: 0x
  says: permit succeeds at the block for a fresh EOA signature
  for:
  - evidence-1
  - what
- id: approve-live
  call: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x92948968b2ccec148c684021e4a41efbc2339e98'
  is: true
  says: a direct approve call by the token owner succeeds at the block
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token has a supply at this address
  for:
  - evidence-3
  - what
- id: init
  storage: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  slot: 0
  is: 1
  says: the initializer flag is set, so the token is initialized
  for:
  - evidence-3
  - what
- id: init-reverts
  call: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  fn: initialize(uint256)
  args:
  - 1
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize reverts as already initialized at the block
  for:
  - notes
- id: code
  code: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  is: contract
  bytes: 12900
  says: the code runs at this address, 12,900 bytes
  for:
  - notes
- id: trading
  call: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  fn: tradingEnabled()(bool)
  is: false
  says: trading is not enabled at the block
  for:
  - notes
- id: pair
  call: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  fn: uniswapV2Pair()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pair address is set at the block
  for:
  - notes
- id: symbol
  call: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol is USDT
  for:
  - notes
- id: name
  call: '0x0885b67f75c209673000d9b332a0424d65451bd9'
  fn: name()(string)
  is: Maize USDT
  says: the token's ERC20 name is Maize USDT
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
- who: r-0885b67f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: maizeUSDT permit uses ecrecover against holder with no ERC-1271,
    direct approve stays open; initialized with supply 1e24, trading flag/pair do not gate permit or approve; ecrecover
    forwards all gas'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; maizeUSDT permit uses ECDSAUpgradeable.recover against holder with no ERC-1271 selector, approve is direct; initialized token with supply 1e24."
  claims: "977f6287527363fec7be37ae607ef8c6eb5c8292ac5162a3c04727b91cdda085"
related: []
---

## What happens

The maizeUSDT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is initialized and has a supply.

## Evidence

- [permit](https://etherscan.io/address/0x0885b67f75c209673000d9b332a0424d65451bd9#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x0885b67f75c209673000d9b332a0424d65451bd9#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x0885b67f75c209673000d9b332a0424d65451bd9) is initialized and has a supply.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSAUpgradeable.recover (line 71), requires signer == owner (line 72) and calls _approve(owner, spender, value) (line 74). ECDSAUpgradeable.tryRecover calls the ecrecover precompile (ECDSAUpgradeable.sol, line 139) and returns InvalidSignature when the recovered address is zero (lines 140-142). approve (ERC20Upgradeable.sol, lines 141-145) calls _approve(_msgSender(), spender, amount), the same allowance setter, with no signature. _approve (lines 313-319) does not call _beforeTokenTransfer, and no other function in the verified source recovers a signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so tryRecover sees zero and permit reverts with ECDSA: invalid signature for such a holder; an account holding an EIP-7702 delegation still recovers. A direct approve call by the holder still sets the allowance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the bytecode, and permit has no such branch (lines 56-75).
- Ruled out: another signed function left out of this card: no function in the verified source recovers a signature except permit through the ECDSA library.
- Ruled out: an unused implementation or an uninitialized contract: the code runs at this address (12,900 bytes, not a proxy, not upgradeable), slot 0 is 1 and initialize reverts 'Initializable: contract is already initialized'; totalSupply is 1e24 base units, so the token is initialized and in use.
- Ruled out: a closed path in the token's own flags: tradingEnabled() is false and uniswapV2Pair() is zero; _beforeTokenTransfer (mzUSDT.sol, lines 38-47) guards only transfers, and _approve does not call it, so permit and approve are open.
- Ruled out: a different contract behind the code or another token's name: verified source is contract maizeUSDT at this address, ERC20 name 'Maize USDT' and symbol 'USDT', with no proxy and not upgradeable.
- Ruled out: a replay or a real transaction failing at its sender's gas limit: the dossier's scan has no leads for this row and no transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
