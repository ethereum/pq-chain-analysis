---
id: golcoin-b4f5d30d-signed-shortcut-lost
format: 2
title: GOLCOIN holders whose accounts take real code lose permit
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
  address: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  name: GOLCOIN
  code: verified
  code_url: https://etherscan.io/address/0x117eadcd5842cb175ee4ccbdd98256e2dda45162#code
  proxy_of: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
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
- id: impl
  storage: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000117eadcd5842cb175ee4ccbdd98256e2dda45162'
  says: the EIP-1967 implementation slot names the GOLCOIN code this proxy runs
  for:
  - evidence-3
  - what
- id: name
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: name()(string)
  is: GOLCOIN
  says: the token answers the name GOLCOIN at this address
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: symbol()(string)
  is: GOL
  says: the token answers the symbol GOL at this address
  for:
  - evidence-3
  - what
- id: supply
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: totalSupply()(uint256)
  is: 240000000000000000000000000
  says: 'the token has a supply at this address: 240,000,000 GOL'
  for:
  - evidence-3
- id: decimals
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - notes
- id: paused
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: impl-initialized
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: initialize()
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize() reverts on the proxy, so the token is already initialized there
  for:
  - evidence-3
- id: permit-fn
  selector: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-src
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 2610
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 2625
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 2626
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the permit call
  for:
  - evidence-1
  - justification
  - what
- id: permit-nonce
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 2621
  has: _useNonce(owner)
  says: permit consumes the holder's nonce in the same call that sets the allowance
  for:
  - notes
- id: ecrecover
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 520
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with the digest and signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  lines:
  - 521
  - 523
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a zero result from ecrecover is treated as an invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-revert
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 539
  has: _throwError(error);
  says: a failed recovery reverts the call
  for:
  - action
  - justification
  - what
- id: approve-src
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  lines:
  - 2298
  - 2302
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-permit
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  lines:
  - 2815
  - 2829
  has: token.permit(owner, spender, value, deadline, v, r, s);
  says: safePermit forwards a permit to a token passed in and recovers no signature itself
  for:
  - notes
- id: no-1271
  bytecode: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000000
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: a plain account approves a spender by a direct call at this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x89208aB73dbAAb7dDEDc434096098B2150Bc959d'
  - '0x1111111111111111111111111111111111111111'
  - 1000000
  - 1794970479
  - 28
  - '0xd562dbadcb409a3f982a92fb2bbf448e4e81d96114f960bff20f377da5c395e7'
  - '0x5faf9070bcedc759dfce2fedb63a847792bec5dc23d9dce6573c72f817d05caf'
  is: 0x
  says: permit accepts a fresh ECDSA signature at the block, so the signed path is open
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code; a 7702 delegation still recovers
  for:
  - action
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
- who: r-b4f5d30d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL notice: live initialized EIP-1967 proxy (GOLCOIN, GOL, 240,000,000
    supply, unpaused) running implementation 0x117eadcd; permit recovers ECDSA and compares to holder with no ERC-1271
    path; direct approve sets the same allowance; holder whose account takes real code loses permit; EIP-7702 delegation
    still works; fresh code-less permit executes at the block. No correction to the draft.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks reproduce at block 26438999: the GOLCOIN proxy is initialized and live with 240,000,000 GOL, its implementation's permit recovers ECDSA against holder with no ERC-1271 path, direct approve works, and a fresh code-less permit executes; PQ-19 INFORMATIONAL notice is right."
  claims: "e5a9a9f5e1ff4938a191a78761aeadbd6c16b46820b3bf42a432c3c56a4ec47c"
related: []
---

## What happens

The GOLCOIN token at this address lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x117eadcd5842cb175ee4ccbdd98256e2dda45162#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x117eadcd5842cb175ee4ccbdd98256e2dda45162#code) sets the caller's own allowance without a signature.
- [This proxy](https://etherscan.io/address/0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da) runs that code and holds the token's state; a permit signed by a code-less account executes here.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot names 0x117eadcd5842cb175ee4ccbdd98256e2dda45162 (GOLCOIN). permit (GOLCOIN.sol, lines 2610-2629) checks the deadline, builds the EIP-712 Permit digest with the holder's nonce (line 2621), recovers the signer with ECDSAUpgradeable.recover (line 2625), which calls the ecrecover precompile (line 520), treats a zero result as an invalid signature (lines 521-523) and reverts (line 539); it requires signer == owner (line 2626) before setting the allowance (line 2628). approve (GOLCOIN.sol, lines 2298-2302) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the implementation code, so a holder with real code is never asked. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. At block 26,438,999 the proxy is initialized (initialize reverts as already initialized), answers name GOLCOIN and symbol GOL, is not paused, and a permit signed by a fresh code-less account executes here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation code, and permit only calls ECDSAUpgradeable.recover.
- Ruled out: another signed function left out of this card: the source recovers a signature only in permit and the ECDSAUpgradeable library; safePermit (GOLCOIN.sol lines 2815-2829) forwards a permit to a token passed in and recovers nothing itself.
- Ruled out: a fixed gas amount on the recovery: permit calls Solidity's ecrecover builtin (GOLCOIN.sol line 520), which forwards all remaining gas.
- Ruled out: a closed signed path: permit accepts a fresh ECDSA signature at the block (check permit-live); its guards are the deadline, the holder's nonce and the ECDSA signature check, and paused() is false at the block.
- Ruled out: an uninitialized or unused address: initialize() on the proxy reverts as already initialized, name() is GOLCOIN, symbol() is GOL, totalSupply() is 240,000,000 GOL, and a permit signed by a fresh code-less account executes here.
- Ruled out: a stored or fixed signer: permit compares the recovered address with the owner named in the call, not a stored key, and no function in the source stores or rotates a signer.
- Ruled out: a signature another party relies on: permit consumes the holder's nonce in the same call that sets the allowance (GOLCOIN.sol line 2621), and nothing rechecks it later.
- Ruled out: copies: the row records this address alone; the card's header facts were read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
