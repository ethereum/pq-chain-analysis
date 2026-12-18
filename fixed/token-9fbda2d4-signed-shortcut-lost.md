---
id: token-9fbda2d4-signed-shortcut-lost
format: 2
title: 'Dormant R-therium token: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e#code
  copies: 2
  family: 3e5ae1be8c5ded2c69ed153deec5e07f
  upgradeable: 'no'
  admin: '0x612efe8b205ff57dc7da022a272c58f2e513f6c0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to set any allowance they need with approve before moving their account to real code.
evidence_level: source
checks:
- id: inherits
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  line: 1995
  has: contract Token is ERC20, ERC20Permit, ERC20Burnable, Ownable {
  says: this contract is an ERC-20 token that includes the permit extension
  for:
  - what
- id: name
  call: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: name()(string)
  is: R-therium
  says: the token's name is R-therium
  for:
  - what
- id: symbol
  call: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: symbol()(string)
  is: R-THERIUM
  says: the token's symbol is R-THERIUM
  for:
  - notes
- id: supply
  call: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token's total supply at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: owner()(address)
  is: '0x612efe8b205ff57dc7da022a272c58f2e513f6c0'
  says: the token's owner account at the block
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x612Efe8B205Ff57dc7Da022a272C58f2E513f6C0'
  is: '1000000000000000000000000000'
  says: the owner account holds the whole supply
  for:
  - evidence-3
  - what
- id: self-balance
  call: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  is: '0'
  says: the contract holds none of its own token
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x612efe8b205ff57dc7da022a272c58f2e513f6c0'
  is: 0
  says: the owner account has never sent a transaction
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x612efe8b205ff57dc7da022a272c58f2e513f6c0'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: nonces-owner
  call: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: nonces(address)(uint256)
  args:
  - '0x612Efe8B205Ff57dc7Da022a272C58f2E513f6C0'
  is: 0
  says: the owner account's permit nonce is zero
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: impl-slot
  storage: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: code
  code: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  is: contract
  bytes: 6877
  says: this address runs 6,877 bytes of contract code, not a delegation
  for:
  - notes
- id: no-upgrade
  selector: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: permit-fn
  selector: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  lines:
  - 1936
  - 1955
  has: function permit(
  says: permit builds the EIP-712 digest, recovers the signer with ECDSA and sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  line: 1951
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  line: 1952
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-permit
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  line: 1954
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  line: 1365
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  lines:
  - 1366
  - 1368
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: ECDSA.recover treats a zero result from ecrecover as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  lines:
  - 365
  - 369
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount); return true; }
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve call from an arbitrary address returns true at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-valid
  call: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xb36BfCD774575ABfe11e4cAfa888e9CB5ED1b4Fb'
  - '0x000000000000000000000000000000000000beef'
  - 12345
  - 2000000000
  - 28
  - '0xd80ac33c3a4c96d5d7bb2710a5fd296e85e979ebefe94e4330a338e4bb87205d'
  - '0x1ec754326e074c3cb92c60a738e67a3fd3af9a113a52ea6723b29a74f30e4d54'
  from: '0x000000000000000000000000000000000000dEaD'
  is: []
  says: a valid ECDSA permit signed by a fresh key succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  lines:
  - 2008
  - 2010
  has: function mint(address account, uint256 amount) external onlyOwner { _mint(account, amount); }
  says: the owner can mint more tokens through the onlyOwner mint function
  for:
  - notes
- id: burn-from
  source: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  file: Token.sol
  lines:
  - 2015
  - 2021
  has: if (msg.sender == owner()) { _burn(account, amount); } else { ERC20Burnable.burnFrom(account, amount); }
  says: burnFrom burns without a signature only for the owner; others need allowance
  for:
  - notes
- id: typehash-domain
  bytecode: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  has: 8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f
  says: the runtime code carries the EIP-712 domain type hash from the source
  for:
  - notes
- id: typehash-permit
  bytecode: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the runtime code carries the permit type hash from the source
  for:
  - notes
- id: revert-permit
  bytecode: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the runtime code carries the permit revert string from the source
  for:
  - notes
- id: solc-meta
  bytecode: '0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e'
  has: 0008150033
  says: the runtime metadata names solc 0.8.21, matching the source pragma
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
- who: r-9fbda2d4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs the R-therium ERC-20 token: permit recovers the signer with ECDSA and requires
    it to equal the holder (Token.sol lines 1936-1955), with no ERC-1271 selector in the runtime code; approve sets
    the caller''s own allowance by a direct call (lines 365-369). A holder whose account takes real code loses permit;
    an EIP-7702 delegation keeps working. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced).
    The token is dormant at the block: all supply sits at the owner account, which has never sent a transaction,
    and the contract holds none of it. The fix is a notice: use approve directly once the account takes real code.
    The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: permit recovers with ECDSA and requires the holder with no ERC-1271 path, approve acts directly, and the whole 1e27 supply sits at the zero-nonce owner; the token is dormant."
  claims: "7e131be6b80a1d8bd93dbbe9690cd614226fcd7ef0a3f268ea15a80d06e5705d"
related: []
---

## What happens

R-therium lets a holder set an allowance by ECDSA-signed permit or by direct approve call. All supply sits at the owner account, which has never sent a transaction; the token is dormant. A holder whose account takes real code loses permit; an EIP-7702 delegation still works and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e#code) recovers the signer with ECDSA and requires it to equal the holder; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e#code) sets the caller's own allowance directly, with no signature.
- [the token](https://etherscan.io/address/0x9fbda2d403c2cd9a5cae1a5e2efd63550fd4120e#code) holds none of its supply; all of it sits at the owner account, which has never sent a transaction.

## Reviewer notes

### Mechanism

Token (Token.sol line 1995) is an ERC-20 with ERC20Permit, ERC20Burnable and Ownable. permit (lines 1936-1955) checks the deadline, builds the EIP-712 digest over owner, spender, value, the holder's nonce and deadline, recovers the signer with ECDSA.recover (line 1951) and requires signer == owner (line 1952) before _approve (line 1954). ECDSA.tryRecover calls the ecrecover builtin (line 1365) and returns InvalidSignature on the zero address (lines 1366-1368), so under EIP-8151 a permit for a holder with real code reverts; an EIP-7702 delegation still recovers. There is no ERC-1271 branch. approve (lines 365-369) sets the allowance of _msgSender() with no signature. At the block: name R-therium, symbol R-THERIUM, totalSupply 1e27, balanceOf(owner) 1e27, balanceOf(this) 0, owner 0x612Efe8B205Ff57dc7Da022a272C58f2E513f6C0 (no code, nonce 0, permit nonce 0). Owner presumed live and can mint (onlyOwner, lines 2008-2010); the token is dormant but not closed. No other function recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code, and permit has no code check (lines 1936-1955).
- Ruled out: another signed function: permit's ECDSA.recover is the only recovery in the source; mint is onlyOwner (lines 2008-2010) and burnFrom compares msg.sender with owner() (lines 2015-2021), neither takes a signature.
- Ruled out: a fixed gas amount: ECDSA.recover calls the ecrecover builtin (line 1365), which forwards all gas; the dossier holds no replay here.
- Ruled out: a later re-check: permit uses the nonce and sets the allowance in the same call (lines 1947, 1954); nothing stores a signature.
- Ruled out: a closed path: owner() is a non-zero EOA with no code, never sent a transaction (a key that never sent one is presumed live), holds the whole supply, and mint is onlyOwner (lines 2008-2010), so the token is dormant but not closed.
- Ruled out: an unused implementation: the EIP-1967 implementation slot is empty, the address runs 6,877 bytes of contract code (not a delegation), no upgradeTo selector, and its own name, symbol, supply and owner are set here. The row's other copy is its own row.
- Ruled out: a source/runtime mismatch: the runtime code has both EIP-712 type hashes, the permit revert string, the permit and approve selectors, and solc 0.8.21 metadata matching the source pragma.
- Ruled out: holdings: value.usd is 0 (0 ETH, 0 priced tokens), balanceOf(this) is 0; no unpriced-token list was available, so the card claims no holdings beyond that zero balance.
- Ruled out: a signature claim without building one: permit-valid builds a valid permit for a fresh holder and succeeds; approve-call returns true from an arbitrary address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
