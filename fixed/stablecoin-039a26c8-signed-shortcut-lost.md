---
id: stablecoin-039a26c8-signed-shortcut-lost
format: 2
title: EURI token code at this address loses permit for real-code accounts
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  name: Stablecoin
  label: 'Eurite: EURI Token'
  code: verified
  code_url: https://etherscan.io/address/0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d#code
  copies: 2
  family: f60a3cd5680c337bc07b1f6f63993bcd
  upgradeable: 'no'
  admin: '0xfca77c0891578e371ee9ff34d6f653d8ec3d9e9d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  file: src/Stablecoin.sol
  line: 54
  has: function mint(address account, uint256 amount) external onlyOwner returns (bool) {
  says: the owner can mint tokens at this address
  for:
  - what
- id: permit-fn
  selector: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  fn: symbol()(string)
  is: EURI
  says: the token at this address was initialized with the symbol EURI
  for:
  - what
- id: supply
  call: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at this address
  for:
  - what
- id: owner
  call: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  fn: owner()(address)
  is: '0xfCa77c0891578E371EE9ff34d6F653d8EC3d9e9d'
  says: an owner is set at this address
  for:
  - what
- id: owner-live
  nonce: '0xfca77c0891578e371ee9ff34d6f653d8ec3d9e9d'
  min: 73
  says: the owner account has sent transactions
  for:
  - what
- id: proxy-slot
  storage: '0x9d1a7a3191102e9f900faa10540837ba84dcbae7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  says: the EURI proxy runs this address's code
  for:
  - notes
- id: forwarder
  call: '0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d'
  fn: trustedForwarder()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no trusted forwarder is set at this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-039a26c8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The EURI StableCoin implementation (verified), initialized on its own with a live owner who can
    mint, zero supply and not paused, so its permit path is dormant rather than closed: permit accepts only an ecrecover
    result equal to the holder, with no ERC-1271 fallback; approve stays open. A PQ-19 migration notice, INFORMATIONAL
    (was LOW). Its proxy 0x9d1a7a31 is added as a row. The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (draft-ERC20PermitUpgradeable.sol:71-72), approve uses _msgSender (ERC20Upgradeable.sol:141-143), no 1271 selector"
  claims: "595bfc09d2a9ecfc144fe229cde4a065207afa8b05aad2d1aa52887dc2903e44"
related: []
---

## What happens

This address runs the EURI token code and was set up on its own with an owner who can mint, but its supply is zero. A holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x039a26c8239d6d0c8d8fbdc6e60a6cc465d6712d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest, recovers the signer with ECDSA on line 71 and requires it to equal the holder on line 72 before _approve. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance. No other function recovers a signature, and neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers. This address is the implementation behind the EURI proxy 0x9d1a7a3191102e9f900faa10540837ba84dcbae7 (its EIP-1967 slot points here), but it was also initialized at its own address: owner() is 0xfca77c0891578e371ee9ff34d6f653d8ec3d9e9d, an EOA with an EIP-7702 delegation and nonce 73, who can call mint (Stablecoin.sol line 54). totalSupply() here is 0, so no holder has a balance at this address today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an unused, uninitialized implementation: owner(), name() and symbol() are set at this address and the owner is a live account that can mint, so the path is dormant, not closed.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the bytecode, and permit has no such branch (lines 69-74).
- Ruled out: a relayed path through a trusted forwarder: trustedForwarder() is the zero address here; the owner could set one with setTrustForwarder (Stablecoin.sol line 110).
- Ruled out: the EURI proxy 0x9d1a7a3191102e9f900faa10540837ba84dcbae7 runs this code with its own state and a supply of 25,539,092.81 EURI; it needs its own card, not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
