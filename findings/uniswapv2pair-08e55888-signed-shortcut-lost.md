---
id: uniswapv2pair-08e55888-signed-shortcut-lost
format: 2
title: LP holders of this pair lose permit once their accounts take real code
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
  address: '0x08e55888dc245b368dd3906d5faf01ee93ce64e4'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x4a4efa663f98080227b0c8613976f985f2525d60#code
  proxy_of: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  copies: 11
  family: eb1e1f8cccdd39d0a7b5ed8a54b00bb9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: supply
  call: '0x08e55888dc245b368dd3906d5faf01ee93ce64e4'
  fn: totalSupply()(uint256)
  is: '6765364134139677417'
  says: 'the LP token has a supply at this address: it is in use here'
  for:
  - what
- id: token0
  call: '0x08e55888dc245b368dd3906d5faf01ee93ce64e4'
  fn: token0()(address)
  is: '0x881ba05de1e78f549cc63a8f6cabb1d4ad32250d'
  says: 'the pair''s first token is set: the clone was initialized'
  for:
  - what
- id: token1
  call: '0x08e55888dc245b368dd3906d5faf01ee93ce64e4'
  fn: token1()(address)
  is: '0xc211477cb4098ac22a98432781f5f26a1e07a4d4'
  says: the pair's second token is set
  for:
  - what
- id: no-1271
  bytecode: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  has: 2c4d74fc
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deadline
  source: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit checks the deadline the signer chose
  for:
  - what
- id: nonce
  source: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 67
  has: bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: permit consumes the holder's own nonce
  for:
  - what
- id: recover
  source: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4a4efa663f98080227b0c8613976f985f2525d60'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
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
- who: r-08e55888, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1167 clone of a Uniswap V2 fork pair (code verified at 0x4a4efa66), set up with both tokens
    and its own LP supply: permit checked by ECDSA only, approve the twin, live. PQ-19 migration notice, INFORMATIONAL
    (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ECDSA signer to equal the holder (71-72), approve direct; clone set up with token0, token1 and supply; no ERC-1271 selector"
  claims: "8c48ba482fe1b1c81a3fbe4d47b551dc078fe950ff98387917077f93adfdf27b"
related: []
---

## What happens

This pair's LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit is live: it checks only the signer's deadline and nonce, and has no pause. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://repo.sourcify.dev/1/0x4A4efa663f98080227B0c8613976F985f2525d60) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://repo.sourcify.dev/1/0x4A4efa663f98080227B0c8613976F985f2525d60) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x4a4efa663f98080227b0c8613976f985f2525d60, a Uniswap V2 pair fork with verified source. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) requires the deadline not passed (line 65), consumes the named holder's nonce (line 67), recovers the signer with the ECDSA library (line 71) and requires it to equal the holder (line 72) before setting the allowance. approve (ERC20Upgradeable.sol, lines 141-143) sets the caller's own allowance. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector, nor the shifted form, is in the implementation's code, and permit's lines have no such branch.
- Ruled out: another signed function: no other function in the source recovers a signature; transferAndCall, transferFromAndCall and approveAndCall take none.
- Ruled out: an unused address: the LP token has a supply at this address and both pair tokens are set.
- Ruled out: a pause or owner switch on permit: its only guards are the call's own deadline and the holder's nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
