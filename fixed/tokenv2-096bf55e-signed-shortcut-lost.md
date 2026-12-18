---
id: tokenv2-096bf55e-signed-shortcut-lost
format: 2
title: Utooto holders whose accounts take real code lose permit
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
  address: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  name: TokenV2
  code: verified
  code_url: https://etherscan.io/address/0x096bf55e52bcf1ba555be7b2486da9e4fa321f63#code
  copies: 29
  family: 3b4c2e9e6f0f64c07ad1bac8b092512c
  upgradeable: 'no'
  admin: '0xefe3bd9a9d815677f856a1d18637d02ce707d3f9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 75
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit builds the EIP-712 digest, recovers the signer with ECDSA and sets the allowance when the signer
    is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls Solidity's ecrecover built-in, which forwards the gas it needs
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; a 7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: name
  call: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  fn: name()(string)
  is: Utooto
  says: the token's name is Utooto
  for:
  - what
- id: symbol
  call: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  fn: symbol()(string)
  is: USDK
  says: the token's symbol is USDK
  for:
  - what
- id: supply
  call: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: owner
  call: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  fn: owner()(address)
  is: '0xefe3bd9a9d815677f856a1d18637d02ce707d3f9'
  says: the owner is 0xefe3bd9a9d815677f856a1d18637d02ce707d3f9
  for:
  - what
- id: owner-balance
  call: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  fn: balanceOf(address)(uint256)
  args:
  - '0xefe3bd9a9d815677f856a1d18637d02ce707d3f9'
  is: '1000000000000000000000000000'
  says: the owner's balance equals the whole supply at the block
  for:
  - what
- id: owner-code
  code: '0xefe3bd9a9d815677f856a1d18637d02ce707d3f9'
  is: delegation
  says: the owner's account carries an EIP-7702 delegation at the block
  for:
  - what
- id: constraints
  source: '0x096bf55e52bcf1ba555be7b2486da9e4fa321f63'
  file: src/TokenV2.sol
  lines:
  - 61
  - 71
  has: if (from == uniswapV2Pool || to == uniswapV2Pool)
  says: transferConstraints only blocks transfers to or from the two Uniswap pool addresses, not approve or permit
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
- who: r-096bf55e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: Utooto TokenV2 permit recovers with ECDSA and compares to holder
    with no ERC-1271, direct approve stays open; supply 1e27 held by owner whose account is an EIP-7702 delegation;
    transferConstraints does not gate approve or permit'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; permit uses ECDSAUpgradeable.recover against holder with no ERC-1271 selectors, approve is direct; supply 1e27 held by an EIP-7702 delegated owner; transferConstraints does not gate approve or permit."
  claims: "3d619119146ffc35ec481f937134a376e7111c8c10315d34f743566809fae9c2"
related: []
---

## What happens

The Utooto token lets a holder approve a spender by ECDSA-signed permit or by direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block the owner holds the whole supply, and its account has an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x096bf55e52bcf1ba555be7b2486da9e4fa321f63#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x096bf55e52bcf1ba555be7b2486da9e4fa321f63#code) sets the caller's own allowance without a signature.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) makes ecrecover return nothing for an account with real code; a delegation still recovers.

## Reviewer notes

### Mechanism

TokenV2 inherits OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, builds the EIP-712 digest with the holder's nonce, and recovers the signer with ECDSAUpgradeable.recover (line 71). That calls Solidity's ecrecover built-in (ECDSAUpgradeable.sol, line 139), which forwards the gas it needs; a zero result makes recover revert. Line 72 requires signer == owner, then line 74 sets the allowance with _approve. Nothing in the code calls the holder's account: neither ERC-1271 isValidSignature selector is present. approve (ERC20Upgradeable.sol, line 141) sets msg.sender's allowance with no signature, so the same act stays open by a direct call. TokenV2's transferConstraints only guards transfers to or from the two Uniswap pool addresses in _beforeTokenTransfer (TokenV2.sol, lines 61-71) and does not touch approve or permit. At the block totalSupply is 1e27, all held by the owner 0xefe3bd9a9d815677f856a1d18637d02ce707d3f9, whose account is an EIP-7702 delegation (code 0xef0100...), which still recovers under EIP-8151. No other function in the source recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 29 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: the code has no isValidSignature selector (checks no-1271, no-1271-legacy), and permit's source has no such branch.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover built-in (ECDSAUpgradeable.sol, line 139), which forwards the gas it needs; no other path calls the precompile.
- Ruled out: a signature another party relies on: permit is checked in the same call that sets the allowance and increments the holder's nonce, and nothing rechecks it later.
- Ruled out: another signed function left out: no function in the source recovers a signature except permit; the bytecode selectors list permit as the only signature-based entry point.
- Ruled out: a path closed for good: the token is initialized with a supply of 1e27; transferConstraints only blocks transfers to or from the two Uniswap pool addresses (TokenV2.sol, lines 61-71), so tokens can move to any other account and permit is live.
- Ruled out: an unused copy: totalSupply() at this address is 1e27, held by the owner 0xefe3bd9a9d815677f856a1d18637d02ce707d3f9, whose account is an EIP-7702 delegation (still recovers under EIP-8151).
- Ruled out: copies: the row records 29 addresses running this code; this card is this address alone.
- Ruled out: a fault usable today: none found; permit requires the holder's own signature and consumes the holder's nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
