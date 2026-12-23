---
id: white-07627534-signed-shortcut-lost
format: 2
title: WhiteRock holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07627534cfc019bea6569697c95fdb9136231350'
  name: White
  code: verified
  code_url: https://etherscan.io/address/0x07627534cfc019bea6569697c95fdb9136231350#code
  copies: 2
  family: 9a09d897bc9e18075934f7abccd74808
  upgradeable: 'no'
  admin: '0x7712c0567382ce91d872cd6db03cf195d353c4d4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell WhiteRock holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x07627534cfc019bea6569697c95fdb9136231350'
  file: White.sol
  line: 493
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x07627534cfc019bea6569697c95fdb9136231350'
  file: White.sol
  lines:
  - 478
  - 500
  has: bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: permit hashes the holder, spender, value, nonce and deadline
  for:
  - evidence-1
  - what
- id: permit-check
  source: '0x07627534cfc019bea6569697c95fdb9136231350'
  file: White.sol
  lines:
  - 495
  - 497
  has: if (signer != owner) { revert ERC2612InvalidSignature(owner, spender); }
  says: permit reverts unless the recovered signer equals the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x07627534cfc019bea6569697c95fdb9136231350'
  file: White.sol
  line: 499
  has: _approve(owner, spender, value);
  says: permit sets the allowance of the holder named in the call
  for:
  - evidence-1
- id: ecrecover
  source: '0x07627534cfc019bea6569697c95fdb9136231350'
  file: ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x07627534cfc019bea6569697c95fdb9136231350'
  file: White.sol
  lines:
  - 235
  - 238
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-selector
  selector: '0x07627534cfc019bea6569697c95fdb9136231350'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-2
- id: permit-selector
  selector: '0x07627534cfc019bea6569697c95fdb9136231350'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x07627534cfc019bea6569697c95fdb9136231350'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x07627534cfc019bea6569697c95fdb9136231350'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0x07627534cfc019bea6569697c95fdb9136231350'
  fn: owner()(address)
  is: '0x7712c0567382ce91d872cd6db03cf195d353c4d4'
  says: the contract is initialized and its owner is set
  for:
  - evidence-3
  - what
- id: name
  call: '0x07627534cfc019bea6569697c95fdb9136231350'
  fn: name()(string)
  is: WhiteRock
  says: the token's name is WhiteRock
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x07627534cfc019bea6569697c95fdb9136231350'
  fn: symbol()(string)
  is: WHITE
  says: the token's symbol is WHITE
  for:
  - evidence-3
  - what
- id: total-supply
  call: '0x07627534cfc019bea6569697c95fdb9136231350'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000000'
  says: the total supply is one trillion tokens
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0x07627534cfc019bea6569697c95fdb9136231350'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7712c0567382ce91d872cd6db03cf195d353c4d4'
  is: '1000000000000000000000000000000'
  says: the owner address holds the whole supply
  for:
  - evidence-3
  - what
- id: not-proxy
  storage: '0x07627534cfc019bea6569697c95fdb9136231350'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  call: '0x07627534cfc019bea6569697c95fdb9136231350'
  fn: upgradeTo(address)
  args:
  - '0x7712c0567382ce91d872cd6db03cf195d353c4d4'
  from: '0x7712c0567382ce91d872cd6db03cf195d353c4d4'
  reverts_with: Function must be called through delegatecall
  says: the upgrade function reverts on this address, so the code cannot be upgraded in place
  for:
  - upgradeable
- id: holder-code
  code: '0x7712c0567382ce91d872cd6db03cf195d353c4d4'
  is: contract
  bytes: 171
  says: the sole holder 0x7712c0567382ce91d872cd6db03cf195d353c4d4 is a contract with code at the block
  for:
  - evidence-3
  - what
- id: holder-safe
  call: '0x7712c0567382ce91d872cd6db03cf195d353c4d4'
  fn: VERSION()(string)
  is: 1.4.1
  says: the sole holder is a Gnosis Safe (version 1.4.1)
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
- who: r-07627534, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the owner address holding the whole supply (0x7712c0567382ce91d872cd6db03cf195d353c4d4)
    is a Gnosis Safe contract with code at the block, so the sole holder already has code and cannot sign an ECDSA
    permit; no current holder can use permit. The card should say the sole holder is a contract and the notice applies
    only to a future holder (the Safe can transfer tokens out), instead of saying the token is in use. (the card
    was edited after this answer)'
- who: reader-133, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter objected that the sole holder (owner 0x7712...c4d4) is a Gnosis Safe contract with code,
    so no current holder can use permit; corrected what-3, evidence-3, mechanism and ruled_out to state the sole
    holder is a Gnosis Safe contract (checked code, VERSION 1.4.1) holding the whole 1e30 supply and the notice
    applies only to future holders without code; permit/approve mechanics and PQ-19 INFORMATIONAL unchanged; resubmitted
    ACCEPTED'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; permit uses ECDSAUpgradeable.recover against holder with no ERC-1271 selector, approve is direct; sole holder is a Gnosis Safe contract (VERSION 1.4.1) holding the whole supply, as the corrected card states."
  claims: "64c229177c8701c768048f8845f5f9422f100316dd0f98991b51b312b5d2b694"
related: []
---

## What happens

The WhiteRock token lets a holder set an allowance by ECDSA-signed permit or by direct approve. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps it. Its whole supply is held by a Gnosis Safe contract, so no current holder can use permit.

## Evidence

- [permit](https://etherscan.io/address/0x07627534cfc019bea6569697c95fdb9136231350#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x07627534cfc019bea6569697c95fdb9136231350#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0x07627534cfc019bea6569697c95fdb9136231350#readContract) is initialized, with its whole supply held by a Gnosis Safe contract.

## Reviewer notes

### Mechanism

White.sol's permit (lines 478-500) checks the deadline, builds the EIP-712 permit hash from the holder, spender, value, next nonce and deadline with the token's name, version "1", chain id and address, and recovers the signer with ECDSAUpgradeable.recover (ECDSAUpgradeable.sol lines 151-155, calling tryRecover and ecrecover at line 139). It reverts with ERC2612InvalidSignature unless the recovered address equals the holder named in the call (lines 495-497), then sets that holder's allowance (line 499). It has no ERC-1271 branch, and neither isValidSignature selector is in the runtime code. approve (lines 235-238) calls _approve(_msgSender(), spender, amount), setting the caller's own allowance with no signature. Under EIP-8151 ecrecover returns empty when the recovered account has real code, so the recovery reverts and permit fails for that holder; an EIP-7702 delegation still recovers. At block 26,438,999 the contract is not a proxy (EIP-1967 implementation slot zero) and upgradeTo reverts with "Function must be called through delegatecall", so its code cannot be upgraded; it is initialized: owner() is 0x7712c0567382ce91d872cd6db03cf195d353c4d4, a Gnosis Safe contract (version 1.4.1, threshold 1), which holds the whole supply (balanceOf(owner) equals totalSupply, 1e30 base units). Because the sole holder has code, no current holder can sign an ECDSA permit; the notice applies to future holders whose accounts have no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the bytecode, and permit has no branch calling the holder's account.
- Ruled out: a failure with nobody migrating: ecrecover is called directly in ECDSAUpgradeable.tryRecover with no gas limit in the source, so all remaining gas is forwarded.
- Ruled out: a second signed path: permit is the only function in the source that recovers a signature.
- Ruled out: an unused implementation: the address is not a proxy, owner() is set, and its owner (a Gnosis Safe contract) holds the whole supply; the sole holder already has code, so no current holder can use permit, and the notice applies only to future holders whose accounts have no code.
- Ruled out: a loss of the direct path: approve sets the caller's own allowance without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
