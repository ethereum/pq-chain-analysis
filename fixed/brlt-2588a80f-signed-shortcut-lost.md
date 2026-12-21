---
id: brlt-2588a80f-signed-shortcut-lost
format: 2
title: BRLT holders whose accounts take real code lose permit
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
  address: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  name: BRLT
  code: verified
  code_url: https://etherscan.io/address/0x77a37a5ee251b265e4b493f109492670692d747f#code
  proxy_of: '0x77a37a5ee251b265e4b493f109492670692d747f'
  copies: 4
  family: d7d2db9a8fb08c5ecd5ea416af20fca5
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000077a37a5ee251b265e4b493f109492670692d747f'
  says: the EIP-1967 implementation slot names BRLT at 0x77a37a5ee251b265e4b493f109492670692d747f
  for:
  - notes
- id: proxy-code
  code: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  is: contract
  bytes: 212
  says: this address is a 212-byte contract, the ERC1967 proxy
  for:
  - notes
- id: no-1271
  bytecode: '0x77a37a5ee251b265e4b493f109492670692d747f'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x77a37a5ee251b265e4b493f109492670692d747f'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x77a37a5ee251b265e4b493f109492670692d747f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x77a37a5ee251b265e4b493f109492670692d747f'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x77a37a5ee251b265e4b493f109492670692d747f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined in the verified source
  for:
  - evidence-1
  - what
- id: recover
  source: '0x77a37a5ee251b265e4b493f109492670692d747f'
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
  source: '0x77a37a5ee251b265e4b493f109492670692d747f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x77a37a5ee251b265e4b493f109492670692d747f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: ecrecover
  source: '0x77a37a5ee251b265e4b493f109492670692d747f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x77a37a5ee251b265e4b493f109492670692d747f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: a direct approve call from 0x000000000000000000000000000000000000beef returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply is zero at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  fn: paused()(bool)
  is: false
  says: paused() returns false at the block
  for:
  - evidence-3
  - what
- id: init-slot
  storage: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: 'the OpenZeppelin initializable slot is 1: the proxy is initialized'
  for:
  - evidence-3
  - what
- id: admin-role
  call: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
  is: true
  says: the admin account 0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38 holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-3
  - what
- id: minter-role
  call: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
  is: true
  says: the admin account holds the minter role at the block
  for:
  - evidence-3
  - what
- id: admin-code
  code: '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
  is: empty
  says: the admin account has no code at the block
  for:
  - notes
- id: admin-nonce
  nonce: '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
  is: 0
  says: the admin account has sent no transactions
  for:
  - notes
- id: mint-call
  call: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  data: '0x40c10f190000000000000000000000001804c8ab1f12e6bbf3894d4083f33e07309d1f380000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
  is: 0x
  says: a mint call from the admin account succeeds at the block
  for:
  - evidence-3
  - what
- id: minter-const
  source: '0x77a37a5ee251b265e4b493f109492670692d747f'
  file: src/BRLT.sol
  line: 23
  has: bytes32 public constant MINTER_ROLE = keccak256("MINTER_ROLE");
  says: MINTER_ROLE is defined as keccak256("MINTER_ROLE")
  for:
  - what
- id: mint-body
  source: '0x77a37a5ee251b265e4b493f109492670692d747f'
  file: src/BRLT.sol
  lines:
  - 58
  - 60
  has: function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) {
  says: mint requires the minter role
  for:
  - what
- id: init-grants
  source: '0x77a37a5ee251b265e4b493f109492670692d747f'
  file: src/BRLT.sol
  lines:
  - 42
  - 51
  has: _grantRole(MINTER_ROLE, defaultAdmin);
  says: initialize grants the minter role to the default admin
  for:
  - what
- id: symbol
  call: '0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9'
  fn: symbol()(string)
  is: BRLT
  says: the token's symbol is BRLT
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
- who: r-2588a80f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BRLT proxy at 0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9: EIP-1967 proxy to implementation 0x77a37a5ee251b265e4b493f109492670692d747f.
    Its permit recovers the signer with ECDSA/ecrecover and requires it to equal the owner (permit line 47, ECDSA.recover
    line 64, ECDSA.sol line 190); approve sets the caller''s own allowance directly (lines 143-146). No ERC-1271
    selector exists. A holder whose account takes real code loses permit, while an EIP-7702 delegation keeps working
    and direct approve still works. LOW -> INFORMATIONAL PQ-19, liveness. The proxy is initialized (Initializable
    slot 1, initialize reverts InvalidInitialization), not paused, and has zero supply at the block. Its admin 0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38
    holds DEFAULT_ADMIN_ROLE and MINTER_ROLE and a mint call from it succeeds, and it can upgrade; the proxy holds
    no ETH or BRLT. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the owner, approve sets the caller's allowance directly, no ERC-1271 selector exists, and proxy state/roles match the node."
  claims: "e74d5a5563ce6ac2219666447de3694e3917a0beb5d1361b62499cd37672fcb0"
related: []
---

## What happens

BRLT lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The token is initialized and not paused, with zero supply at the block; its admin account can mint.

## Evidence

- [permit](https://etherscan.io/address/0x77a37a5ee251b265e4b493f109492670692d747f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x77a37a5ee251b265e4b493f109492670692d747f#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9#code) is initialized and not paused, with zero supply at the block; its admin holds the minter role and can mint.

## Reviewer notes

### Mechanism

The address 0x2588a80f342ea4f24c91c0148a3d6e832ce9dca9 is an ERC1967 proxy whose EIP-1967 implementation slot names BRLT at 0x77a37a5ee251b265e4b493f109492670692d747f. ERC20PermitUpgradeable.permit (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 47-70) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers signer = ECDSA.recover(hash, v, r, s) on line 64, requires signer == owner on line 65 and calls _approve(owner, spender, value) on line 69. ECDSA.tryRecover calls ecrecover (lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol line 190); no isValidSignature call exists. ERC20Upgradeable.approve (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol lines 143-146) sets the caller's own allowance directly. Under EIP-8151 ecrecover returns no address for an account with real code, so permit reverts for such a holder; an EIP-7702 delegation still recovers. At block 26,438,999 the proxy's Initializable slot is 1, paused() is false, totalSupply() is 0, and 0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38 holds DEFAULT_ADMIN_ROLE and MINTER_ROLE; a mint call from it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's bytecode, and permit has no such branch.
- Ruled out: another signed function left out of this card: the verified source recovers a signature only in permit through the ECDSA library; no other contract calls ecrecover or ECDSA.recover.
- Ruled out: a fixed-gas recovery: ECDSA.tryRecover calls ecrecover directly with all remaining gas (ECDSA.sol line 190); no literal gas cap is on the path.
- Ruled out: an unused implementation: this address is a 212-byte ERC1967 proxy whose EIP-1967 slot names BRLT at 0x77a37a5ee251b265e4b493f109492670692d747f; the proxy is initialized (Initializable slot is 1).
- Ruled out: a retired or closed token: totalSupply() is 0 at the block, but the proxy is initialized and unpaused, the admin account 0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38 holds DEFAULT_ADMIN_ROLE and MINTER_ROLE, and a mint call from it succeeds; the permit path is live and not closed.
- Ruled out: the admin account is not a dead or contract account: it has no code and has sent no transactions (nonce 0), so it is presumed live.
- Ruled out: Copies: the row records three other addresses running this code; this card is about this address alone, and every state read here is the proxy's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
