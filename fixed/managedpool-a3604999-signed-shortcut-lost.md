---
id: managedpool-a3604999-signed-shortcut-lost
format: 2
title: ManagedPool pool-token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  name: ManagedPool
  code: verified
  code_url: https://etherscan.io/address/0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5#code
  copies: 2
  family: ee42506748f0c197232a4a339f16b148
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Sign permits or approve spenders before moving the signing account to real code; after that, approve directly.
evidence_level: source
checks:
- id: code-here
  code: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  is: contract
  bytes: 24561
  says: 'the address runs its own 24,484 bytes of code: not a proxy and not a delegation, so the code read here
    is the code that acts'
  for:
  - notes
- id: permit-selector
  selector: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-checks-owner
  source: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit checks the signature against the owner named in the call
  for:
  - action
  - justification
  - what
- id: permit-writes
  source: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 53
  has: _approve(owner, spender, value);
  says: permit writes the allowance it was signed for
  for:
  - what
- id: ecrecover
  source: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with the ecrecover precompile from Solidity
  for:
  - evidence-1
  - what
- id: compares-account
  source: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the recovered address must equal the account argument, which is the owner named in the permit call
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 149
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the same allowance from msg.sender with no signature
  for:
  - evidence-2
  - what
- id: name
  call: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  fn: name()(string)
  is: Singularity Ecosystem Index Liquidity Pool
  says: the pool token's name, which the permit domain binds
  for:
  - notes
- id: supply
  call: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  fn: totalSupply()(uint256)
  is: '2596148429259181030513512000866173'
  says: the pool token's total supply at the block is 2,596,148,429,259,181,030,513,512,000,866,173 base units (18
    decimals)
  for:
  - notes
- id: approve-call
  call: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000d1'
  - 1
  from: '0xd141bB81f8BC60fFE41D96998246151b8f8dEe24'
  is: true
  says: 'approve called directly by a holder returns true: the same act is open without a signature'
  for:
  - action
  - evidence-2
  - justification
- id: no-erc1271
  selector: '0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'the final ERC-1271 selector is absent from the runtime code: no contract-signature path'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3604999, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Singularity Ecosystem Index pool token (ManagedPool) carries an EIP-2612 permit: permit (ERC20Permit.sol
    lines 42-65) hashes the Permit struct, recovers with ECDSA (line 59) and requires it to equal the owner argument
    (line 60) before writing the allowance (line 64); approve sets the same allowance from msg.sender (ERC20.sol
    line 136). PQ-19, INFORMATIONAL (the row was LOW): a holder whose account takes real code loses permit, and
    approve keeps working, so nothing is locked. The refuter agreed: a signed permit ran at the block, approve sets
    the same allowance, the address holds no ETH, and the code has no ERC-1271 selector.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner argument (ERC20Permit.sol:59-60), approve is direct, and a signed permit ran at the block."
  claims: "083a455c0a88305d80c48bd35e676fbcf175d7a63c167fb0bfa19f4bf9f00f9d"
related: []
---

## What happens

The pool's token carries an EIP-2612 permit: a holder sets a spender allowance by signing it. The permit recovers the signature and requires it to equal the owner in the call, then writes the allowance. A holder whose account takes real code loses permit; approve and a delegation keep working.

## Evidence

- [permit](https://etherscan.io/address/0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5#code) recovers the signature with ecrecover and requires the recovered address to equal the owner named in the call.
- The pool token's [approve](https://etherscan.io/address/0xa3604999b3102ee4bfbeb0ae4b51f60d61cbe0a5#code) sets the same allowance from msg.sender without a signature; a direct call returns true at the block.

## Reviewer notes

### Mechanism

The pool token is BalancerPoolToken (BalancerPoolToken.sol line 35), which is ERC20Permit: permit (ERC20Permit.sol lines 38-54) hashes the EIP-2612 Permit struct with the owner's next nonce and the deadline, calls _ensureValidSignature(owner, structHash, signature, deadline, INVALID_SIGNATURE) (line 51) and then writes _approve(owner, spender, value) (line 53). _ensureValidSignature (EOASignaturesValidator.sol lines 46-61) hashes the struct with the cached domain separator, calls _isValidSignature(account, digest, signature), checks the deadline and advances the account's nonce. _isValidSignature (lines 69-92) splits the 65-byte signature, calls ecrecover(digest, v, r, s) in Solidity (line 88) and returns true only when the recovered address is not zero and equals the account argument (line 91). The comparison target is the owner argument of the same call, not a stored key. approve (ERC20.sol lines 148-151) writes the same allowance with msg.sender as the owner and no signature. The token has one permit body and one approve body, and no isValidSignature path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity in EOASignaturesValidator.sol line 88, which forwards all gas, so the recovery does not fail on activation.
- Ruled out: An ERC-1271 path: the source has no isValidSignature function and no 0x1626ba7e selector in the runtime code.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers the signature and spends it in the same call, writing the allowance and emitting Approval.
- Ruled out: The direct path missing: approve called from an address with no code at the block returns true and sets the same allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
