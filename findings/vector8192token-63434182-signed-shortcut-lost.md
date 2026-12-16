---
id: vector8192token-63434182-signed-shortcut-lost
format: 2
title: Vector 8192 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  name: Vector8192Token
  code: verified
  code_url: https://etherscan.io/address/0x63434182c599ad9969f193b15f94271e7200d1e8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: inherits
  source: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  file: src/core/Vector8192Token.sol
  line: 21
  has: contract Vector8192Token is ERC20, ERC20Permit, ERC20Burnable {
  says: the token inherits ERC20, ERC20Permit and ERC20Burnable only
  for:
  - what
- id: permit-recover
  source: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve-direct
  source: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - what
- id: approve-sel
  selector: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  has: 0b135d3f
  absent: true
  says: nor through the shifted ERC-1271 selector constant
  for:
  - justification
  - what
- id: no-owner
  selector: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  fn: owner()
  absent: true
  says: the token has no owner function
  for:
  - what
- id: no-pause
  selector: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  fn: paused()
  absent: true
  says: the token has no pause flag
  for:
  - what
- id: no-proxy
  storage: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - what
- id: supply
  call: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  fn: totalSupply()(uint256)
  args: []
  is: '81920000000000000000000000'
  says: the token was minted at this address and is in use
  for:
  - what
- id: domain
  call: '0x63434182c599ad9969f193b15f94271e7200d1e8'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0x93442ee9dff08a7c0e625703f9833e732caca781956184e2b0a82d15e43a97ef'
  says: the permit domain (Vector 8192, version 1, chain 1, this address) answers at the block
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
- who: r-63434182, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Vector8192Token''s permit accepts only
    an ECDSA signature from the holder; approve stays open. Live: no owner, pause or proxy. The refuter agreed;
    the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20Permit.sol:59-60); approve is the direct twin (ERC20.sol:120-124); no 1271, owner, pause or proxy per node checks"
  claims: "75b62e61d2a72fcf9c7d578592ef6728a4f201d75e749c0cbccc2f952d1f70f5"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. Permit is live: no owner, pause or upgrade.

## Evidence

- [permit](https://etherscan.io/address/0x63434182c599ad9969f193b15f94271e7200d1e8#code) recovers the signer with ECDSA and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x63434182c599ad9969f193b15f94271e7200d1e8#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 42-65) rejects an expired deadline (line 51), hashes the EIP-712 Permit with the holder's nonce (line 55), recovers the signer with ECDSA.recover (line 59; ecrecover at ECDSA line 190), requires it to equal owner, an argument (line 60), and calls _approve (line 64). approve (ERC20 lines 120-124) does the same for msg.sender. The token (line 21) inherits only ERC20, ERC20Permit and ERC20Burnable; the constructor mints the fixed supply once.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code has neither 1626ba7e nor its shifted form 0b135d3f.
- Ruled out: a guard that could close permit: no owner() or paused() selector, no EIP-1967 implementation; deadline and nonce are per signature.
- Ruled out: a stored or fixed signer (PQ-17): the recovered address is compared with the holder named in the call, and approve is the direct twin.
- Ruled out: other contracts in the verified bundle (hook, lens, NFT, roots) are not the code at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
