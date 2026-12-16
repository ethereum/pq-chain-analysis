---
id: usdte-cd4dccf8-signed-shortcut-lost
format: 2
title: USDte permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5'
  name: USDte
  code: verified
  code_url: https://etherscan.io/address/0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83#code
  proxy_of: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaa8e8b3590b750f153df781c816245c0d0cd131b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000099fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  says: the proxy runs the USDte implementation 0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83
  for:
  - notes
- id: admin-slot
  storage: '0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000aa8e8b3590b750f153df781c816245c0d0cd131b'
  says: the proxy's upgrade admin is 0xaa8e8b3590b750f153df781c816245c0d0cd131b
  for:
  - evidence-2
- id: admin-owner
  call: '0xaa8e8b3590b750f153df781c816245c0d0cd131b'
  fn: owner()(address)
  is: '0x2d051d7cf887701cb23dc146dd315bcc630eba92'
  says: the proxy admin is owned by the same account as the token
  for:
  - evidence-2
- id: owner
  call: '0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5'
  fn: owner()(address)
  is: '0x2d051d7cf887701cb23dc146dd315bcc630eba92'
  says: the token's owner at the block
  for:
  - notes
- id: owner-code
  code: '0x2d051d7cf887701cb23dc146dd315bcc630eba92'
  is: empty
  says: the owner key is a plain account with no code
  for:
  - notes
- id: symbol
  call: '0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5'
  fn: symbol()(string)
  is: USDte
  says: the token's symbol is USDte
  for:
  - what
- id: supply
  call: '0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5'
  fn: totalSupply()(uint256)
  is: '1483695'
  says: 'the token has a supply at this address (1,483,695 base units at 6 decimals): it is in use here'
  for:
  - notes
- id: not-paused
  call: '0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - evidence-2
- id: ausd-addr
  call: '0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5'
  fn: AUSD()(address)
  is: '0x00000000efe302beaa2b3e6e1b18d08d69a9012a'
  says: the collateral the reserves are held in
  for:
  - what
- id: ausd-bal
  call: '0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5'
  fn: getAUSDBalance()(uint256)
  is: '1483695'
  says: the proxy holds 1,483,695 base units of AUSD as reserves
  for:
  - whose
- id: permit-fn
  selector: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  fn: approve(address,uint256)
  says: approve is in the deployed implementation
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - notes
- id: ecrecover
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; an invalid signature recovers a zero address
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: a zero recovery makes the permit call revert
  for:
  - what
- id: approve-direct
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: domain-init
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol
  lines:
  - 71
  - 74
  has: $._name = name;
  says: the permit domain's name and version are written once at initialization
  for:
  - evidence-2
- id: domain-note
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol
  line: 64
  has: cannot be changed except through a
  says: the domain parameters cannot be changed except through a smart contract upgrade
  for:
  - evidence-2
- id: permit-name
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: src/USDte.sol
  line: 112
  has: __ERC20Permit_init("USDte");
  says: the permit domain is initialized with name USDte and version 1
  for:
  - notes
- id: pause-fn
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: src/USDte.sol
  line: 195
  has: function pause() external onlyOwner {
  says: only the token's owner can pause
  for:
  - evidence-2
- id: mint-pause
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: src/USDte.sol
  line: 134
  has: whenNotPaused
  says: minting is gated by the pause
  for:
  - notes
- id: redeem-pause
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: src/USDte.sol
  line: 150
  has: whenNotPaused
  says: redemption is gated by the pause
  for:
  - notes
- id: mint-src
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: src/USDte.sol
  lines:
  - 138
  - 139
  has: AUSD.safeTransferFrom(msg.sender, address(this), amount);
  says: mint takes AUSD from the caller and mints USDte to it
  for:
  - what
  - whose
- id: redeem-src
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: src/USDte.sol
  lines:
  - 161
  - 162
  has: AUSD.safeTransfer(msg.sender, ausdOut);
  says: redeem burns the caller's USDte and pays AUSD back from the reserves
  for:
  - whose
- id: withdraw-src
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: src/USDte.sol
  line: 248
  has: AUSD.safeTransfer(to, amount);
  says: withdrawAUSD (line 242) lets the owner pay reserves to any address
  for:
  - notes
- id: ausd-decimals
  call: '0x00000000efe302beaa2b3e6e1b18d08d69a9012a'
  fn: decimals()(uint8)
  is: '6'
  says: the reserve token AUSD has 6 decimals, like the USDte supply it backs
  for:
  - notes
- id: usdte-decimals
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: src/USDte.sol
  lines:
  - 395
  - 396
  has: return 6;
  says: the token's decimals() returns 6
  for:
  - notes
- id: domain-version
  source: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 40
  - 42
  has: __EIP712_init_unchained(name, "1");
  says: the permit domain's version is fixed to 1 at initialization
  for:
  - notes
- id: no-1271
  bytecode: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-1271-oz56
  bytecode: '0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83'
  has: 630b135d3f60e11b
  absent: true
  says: the code holds no compiled ERC-1271 selector check (PUSH4 0x0b135d3f, PUSH1 0xe1, SHL)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cd4dccf8-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDte proxy (verified source), the copy in use of the removed implementation 0x99fa1d1b and the
    family''s PQ-19 permit card: the live USDte proxy 0xcd4dccf8 (implementation 0x99fa1d1b) is the family''s PQ-19
    permit notice — permit recovers the signer with ECDSA and requires it to equal the named holder, so a holder
    whose account takes real code loses permit while direct approve keeps working (INFORMATIONAL, liveness; not
    paused at block 26,438,999). The proxy holds 1,483,695 base units of AUSD (6 decimals) against a supply of 1,483,695
    base units of USDte — whose is users (mint deposits redeemed back), not the earlier draft''s mixed. The permit
    domain (USDte, version 1) is set only at initialization; only an upgrade by admin 0xaa8e8b35... (owned by token
    owner 0x2d051d7c..., a plain key) can change it. No ERC-1271 selector (including the OZ 5.6 compiled form) exists
    in the implementation, and one small USDte proxy (0x6c306fcd, implementation 0x65e95be0) is already filed separately.
    The author agent recorded the row''s take step under reader-80 to make the same-day addition claimable — a mechanical
    step, no committed file changed. Refuters: both agreed with no objections (the first re-reading the stock OZ
    ERC-2612 path, the zero-recovery revert, the absent ERC-1271 selector, the paused flag and the reserves; the
    second re-reading the pause flag, the reserves, the implementation slot and the approve selector); reader settled
    from the sheet.'
- who: "reader-80"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via the ecrecover precompile and reverts for a coded holder (Permit.sol:64-65, ECDSA.sol:148,172); approve sets the allowance with no signature; checks ok at block; no other signed path"
  claims: "b72cbcfe44dc4d65b2c5cfab3aac8883a21eb3d43da243984cc287f9e37e5925"
related: []
---

## What happens

USDte is a stablecoin minted against AUSD; a holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the allowance without one.
- [the token](https://etherscan.io/address/0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83#code) is not paused at the block; only the owner can pause, and only a proxy upgrade can change the permit domain.

## Reviewer notes

### Mechanism

This address is a TransparentUpgradeableProxy running USDte 0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83. permit (ERC20PermitUpgradeable.sol lines 47-70) hashes the Permit struct with the holder's nonce, recovers the signer with ECDSA.recover (the ecrecover precompile; an invalid signature reverts) and requires it to equal the holder named in the call (64-67), then sets the allowance (line 69). Under EIP-8151 the precompile returns nothing when the holder's account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance with no signature, so the same act stays open. The permit domain (USDte, version 1) is written once at initialization (USDte.sol line 112, EIP712Upgradeable.sol lines 71-74); no function changes it; only an upgrade by the admin 0xaa8e8b3590b750f153df781c816245c0d0cd131b, owned by the token's owner 0x2d051d7cf887701cb23dc146dd315bcc630eba92, could. pause and unpause are onlyOwner (lines 195, 203) and gate mint, redeem, mintPrivileged and protocolMint, not approve or permit; paused() is false at the block. mint (lines 138-139) takes AUSD from the caller and mints; redeem (lines 150-162) is whitelisted (line 151) and burns the caller's USDte for AUSD; withdrawAUSD (line 242) lets the owner pay reserves out. The proxy holds 1,483,695 base units of AUSD against a supply of 1,483,695 base units of USDte (both 6 decimals); AUSD is unpriced, so value reads 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) nor the compiled form of the selector check (PUSH4 0x0b135d3f, PUSH1 0xe1, SHL) appears in the implementation's runtime code.
- Ruled out: another signed path: the only signature recovery in the token's source and the libraries it calls is permit's; the owner functions (protocol mint, reserve withdrawal, caps, whitelists, fee collector) act on the caller's authority alone.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: the signed path closed at the block: paused() is false; the pause functions gate mint, redeem, mintPrivileged and protocolMint only, and approve and permit are not gated.
- Ruled out: an unused copy: this row is the live proxy itself, with a supply and matching reserves; the implementation address held the earlier format-1 card and is not in use alone.
- Ruled out: a conflict with the settled family cards: usdte-6c306fcd-signed-shortcut-lost covers a different USDte proxy (implementation 0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6); this card is this proxy's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
