---
id: contract-141690fc-signed-shortcut-lost
format: 2
title: fwWBTC permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; holders whose accounts take real code can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  code: bytecode
  code_url: https://etherscan.io/address/0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a#code
  copies: 6
  family: 6cd9f6da583900d7d441674b01035993
  upgradeable: 'no'
  admin: '0x9aff0b0d211e4415bf134ca6ebbe630e42e7c4c5'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to approve spenders with a direct approve call instead of permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  fn: name()(string)
  is: Few Wrapped Wrapped BTC
  says: the token's on-chain name
  for:
  - what
- id: permit
  selector: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: sig-compare
  bytecode: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  has: 6001600160a01b03811615801590611c205750886001600160a01b0316816001600160a01b031614
  says: after the ecrecover call, permit requires the recovered address to be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  has: 4665773a20494e56414c49445f5349474e4154555245
  says: 'the revert reason Few: INVALID_SIGNATURE is in the code'
  for:
  - evidence-1
- id: no-1271
  selector: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 either
  for:
  - evidence-2
  - justification
  - what
- id: approve
  selector: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  fn: approve(address,uint256)
  says: a holder can approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wrap
  selector: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  fn: wrap(uint256)
  says: users wrap their own WBTC into this token
  for:
  - whose
- id: supply
  call: '0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-141690fc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified fwWBTC token: permit compares the ecrecover result with the owner argument, no ERC-1271;
    a holder that takes real code loses permit but keeps approve. PQ-19, INFORMATIONAL (re-rated from LOW), candidate
    on bytecode evidence. Zero supply at the block. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the ecrecover result with the owner (bytecode check, Few: INVALID_SIGNATURE), no 1626ba7e/20c13b0b; approve(address,uint256) from any caller returns true at the block"
  claims: "01b2413c8576ba7effc693eb1edaaa868aa04ba86804114fd3218a8f3083e48c"
related: []
---

## What happens

This Few Wrapped Wrapped BTC token lets a holder approve a spender with an ECDSA-signed permit, and has no other check for signers with code. A holder whose account takes real code loses permit and keeps the direct approve call; an EIP-7702 delegation keeps working. Its supply is zero at this block.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a#code) has permit and rejects a recovered address that is zero or not the owner ("Few: INVALID_SIGNATURE").
- The [contract's bytecode](https://etherscan.io/address/0x141690fc3cf1bcc3df0af7ea5b8125d6f01fd44a#code) has approve(address,uint256), and no ERC-1271 isValidSignature function.

## Reviewer notes

### Mechanism

Unverified code; read from the runtime bytecode. The dispatcher sends permit (0xd505accf) to a body that increments nonces[owner] (mapping at slot 8), builds the EIP-712 digest with prefix 0x1901, and STATICCALLs the ecrecover precompile with all available gas. It then requires the recovered address to be non-zero and equal to the owner argument, else reverts with "Few: INVALID_SIGNATURE". There is no ERC-1271 branch. approve(address,uint256) sets an allowance for msg.sender without a signature, so a holder whose account takes real code keeps the same act by a direct call. The token wraps WBTC (token() returns WBTC) via wrap/unwrap; mint and burn are gated by a CoreRef minter/burner role. At block 26,438,999 totalSupply is 0 and the contract holds no WBTC.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature(bytes32,bytes) (0x1626ba7e) nor the legacy isValidSignature(bytes,bytes) (0x20c13b0b) selector is in the code.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to the precompile forwards GAS, so nothing breaks by itself under EIP-8151.
- Ruled out: a proxy or unused implementation: no EIP-1967 slots, no DELEGATECALL; the address has its own state (owner set, token() returns WBTC, its own name and DOMAIN_SEPARATOR).
- Ruled out: a signature another party holds and acts on later: permit takes effect in the same call, so this is a notice, not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
