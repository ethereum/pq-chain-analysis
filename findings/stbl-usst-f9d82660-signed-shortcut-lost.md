---
id: stbl-usst-f9d82660-signed-shortcut-lost
format: 2
title: USST holders whose accounts take real code lose permit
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
  address: '0xf9d82660828d8f5d121b14a9dc9c677d91f60065'
  name: STBL_USST
  project: stbl
  code: verified
  code_url: https://etherscan.io/address/0x1497a376d4c0d9bea9682070b131e921d3e5375d#code
  proxy_of: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-sel
  selector: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - what
- id: permit-recover
  source: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: permit requires the recovered address to be the owner named in the call
  for:
  - evidence-1
- id: permit-approve
  source: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: permit sets the named owner's allowance to the spender
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 contract-signature check
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the code has no legacy contract-signature check
  for:
  - notes
- id: approve-caller
  source: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  line: 144
  has: address owner = _msgSender();
  says: approve takes the caller as the allowance's owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sets
  source: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  line: 145
  has: _approve(owner, spender, value);
  says: approve writes the same allowance permit writes
  for:
  - evidence-2
- id: supply
  call: '0xf9d82660828d8f5d121b14a9dc9c677d91f60065'
  fn: totalSupply()(uint256)
  is: 1262829082192945024782342
  says: the token's total supply at this address is 1,262,829.08 USST
  for:
  - evidence-3
- id: symbol
  call: '0xf9d82660828d8f5d121b14a9dc9c677d91f60065'
  fn: symbol()(string)
  is: USST
  says: the token's symbol is USST
  for:
  - evidence-3
- id: paused
  call: '0xf9d82660828d8f5d121b14a9dc9c677d91f60065'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - evidence-3
- id: forwarder
  call: '0xf9d82660828d8f5d121b14a9dc9c677d91f60065'
  fn: trustedForwarder()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no trusted forwarder is set
  for:
  - notes
- id: team
  source: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  file: contracts/token/STBL_USST.sol
  line: 19
  has: '@author STBL Team'
  says: the verified source names STBL Team as the author
  for:
  - project
- id: impl-slot
  storage: '0xf9d82660828d8f5d121b14a9dc9c677d91f60065'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1497a376d4c0d9bea9682070b131e921d3e5375d'
  says: this address is a proxy whose code runs from 0x1497a376d4c0d9bea9682070b131e921d3e5375d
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
- who: r-f9d82660, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USST, a 170-byte proxy at 0xf9d82660 of 0x1497a376 with verified source: permit recovers with ECDSA
    only, with no ERC-1271 selector or source path, and a valid permit succeeds at block 26,438,999 while the same
    signature under another owner reverts ERC2612InvalidSigner, so a holder whose account takes real code loses
    the signed approval while approve stays open. The trusted forwarder is zero at the block, but updateTrustedForwarder
    (DEFAULT_ADMIN_ROLE only) could enable a relayed approve; it cannot close the direct call, so the card stands.
    project stbl rests only on contracts/token/STBL_USST.sol line 19 (@author STBL Team) and line 28 (security@stbl.io);
    the deployer was not confirmed from the chain or the web. USST is live by supply 1,262,829.08 at 18 decimals
    and not paused; activity is not established and the proxy holds /bin/bash. The refuter agreed. INFORMATIONAL,
    liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless it equals the named owner, no ERC-1271 path exists, a valid permit succeeds at the block, and a direct approve writes the same allowance."
  claims: "a35049341fa8f118d18360acb71083c2b7aae7fa698cf021a4646912cc3311d8"
related: []
---

## What happens

USST lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Approve stays open, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x1497a376d4c0d9bea9682070b131e921d3e5375d#code) recovers the signature with ECDSA and reverts unless the recovered address is the owner named in the call.
- [approve](https://etherscan.io/address/0x1497a376d4c0d9bea9682070b131e921d3e5375d#code) writes the caller's own allowance with no signature, the same allowance permit writes.
- [USST](https://etherscan.io/token/0xf9d82660828d8f5d121b14a9dc9c677d91f60065) is live: 1,262,829.08 USST in supply at this address, not paused.

## Reviewer notes

### Mechanism

The token's code runs at this proxy address from 0x1497a376d4c0d9bea9682070b131e921d3e5375d. permit (ERC20PermitUpgradeable.sol, lines 47-70) hashes the EIP-2612 struct, recovers the signer with ECDSA.recover (line 64), reverts unless the recovered address is the owner named in the call (line 65), then writes that owner's allowance to the spender (line 69). ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 148) and reverts when it returns the zero address. approve (ERC20Upgradeable.sol, line 143) writes the same allowance for the caller, _msgSender(), with no signature (lines 144-145). Neither isValidSignature selector is in the implementation's runtime code, so permit has no contract-signature fallback. Under EIP-8151 the recovery returns nothing for an owner whose account holds real code, so permit reverts for that owner while approve stays open. The trusted forwarder is unset, so no ERC-2771 relayed path is open; the admin can set one with updateTrustedForwarder, and that path's signature is checked by the forwarder, not by this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-check fallback for an owner with real code: neither isValidSignature selector is in the implementation's runtime code, and permit's body (lines 55-70) has no such branch.
- Ruled out: a relayed meta-transaction path through ERC-2771: trustedForwarder() at the proxy is the zero address, so no caller is the trusted forwarder; the admin could set one, which would not change permit's recovery.
- Ruled out: another signed function: the only recovery in the verified source is permit's ECDSA.recover; roles, minting, pausing and upgrades are granted by calls, not signatures.
- Ruled out: an unused address: totalSupply() at the proxy is 1,262,829.08 USST and the token is not paused at the block.
- Ruled out: a fixed gas amount given to the recovery: ECDSA.recover calls ecrecover with all remaining gas, so the fixed-gas issue does not apply.
- Ruled out: a real transaction that fails on its sender's gas limit: the dossier lists no replay of this code and cites no transaction.
- Ruled out: a copy in use: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
