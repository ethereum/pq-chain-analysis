---
id: contract-c2868432-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve stays
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  code: bytecode
  code_url: https://etherscan.io/address/0xc28684321fffd49dffa624f3798dff1eb2c9dadd#code
  copies: 19
  family: 6a1150e200cd1b51831e15a78cbe18eb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  has: 60a0016020604051602081039080840390855afa
  says: the code calls the precompile at address 1 (ecrecover) with all remaining gas
  for:
  - what
- id: invalid-signer
  bytecode: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  has: 24a72b20a624a22fa9a4a3a722a9
  says: the code holds the revert reason INVALID_SIGNER (stored shifted by one bit) that permit's owner check uses
  for:
  - what
- id: permit-wrong-signer
  call: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x10a14afbbed292b3c2f0493dc984a85662e36a7e'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: permit with a signature that does not recover to the named owner reverts INVALID_SIGNER
  for:
  - what
- id: no-1271
  bytecode: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: approve-call
  call: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x10a14afbbed292b3c2f0493dc984a85662e36a7e'
  is: 'true'
  says: the holder can approve a spender directly, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  fn: totalSupply()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: total supply is 2^256-1 at the block
  for:
  - evidence-2
  - what
- id: holder-bal
  call: '0xc28684321fffd49dffa624f3798dff1eb2c9dadd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10a14afbbed292b3c2f0493dc984a85662e36a7e'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: this address holds the whole supply
  for:
  - evidence-2
  - what
- id: holder-code
  code: '0x10a14afbbed292b3c2f0493dc984a85662e36a7e'
  is: empty
  says: the holder is a plain address
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2868432, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token naming itself Morpho Token: permit recovers with ecrecover (all gas) and requires
    the owner, no ERC-1271 path; approve does the same act by a direct call, so PQ-19, re-rated from the old LOW
    to INFORMATIONAL. One plain address holds the whole supply; whose and project stay empty (nothing backs either).
    The refuter agreed. A candidate: unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: permit recovers via ecrecover and reverts INVALID_SIGNER for a non-owner, no 1271 selector, and approve works directly from the plain holder of the whole supply."
  claims: "3f63f59d231d230a85a268cdcd588958112c212711254a0aa89f270690822022"
related: []
---

## What happens

This ERC-20 token has a permit that recovers the signer with ecrecover and accepts only the owner it names. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. One plain address holds the whole supply.

## Evidence

- [The deployed code](https://etherscan.io/address/0xc28684321fffd49dffa624f3798dff1eb2c9dadd#code) (unverified) has permit and approve, and no ERC-1271 selector.
- [The only holder](https://etherscan.io/address/0x10a14afbbed292b3c2f0493dc984a85662e36a7e) is a plain address that holds the whole supply at block 26,438,999.

## Reviewer notes

### Mechanism

Unverified 2,647-byte Solmate-style ERC20 with permit; its name() returns "Morpho Token" (symbol MORPHO), which does not show whose it is, so no project is set. Read from the bytecode: permit reverts PERMIT_DEADLINE_EXPIRED past the deadline, builds the EIP-712 digest with nonces[owner]++ and the typehash 0x6e71edae..., calls the precompile at address 1 with all remaining gas (GAS before STATICCALL), then requires recovered != 0 and recovered == owner, else reverts INVALID_SIGNER; on a match it writes allowance[recovered][spender]. There is no EXTCODESIZE and no second STATICCALL, and neither isValidSignature selector, so a holder with real code is never asked. approve(address,uint256) is a direct call open to every holder. The code has no CALL opcode, so it sends no ETH. At the block totalSupply is 2^256-1 and one EOA (nonce 155) holds all of it; its permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: fixed gas: the precompile call passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path: the code holds neither 1626ba7e nor 20c13b0b and has a single STATICCALL.
- Ruled out: a closed path: permit is reachable at the block; a wrong signature reverts INVALID_SIGNER (permit-wrong-signer) rather than a pause or other guard.
- Ruled out: other copies: the study groups 19 addresses in this code family with different code; the one holding value, 0x1a963df363d01eebb2816b366d61c917f20e1ebe (name Mememe), runs other code (hash 0x928cdf69...) and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
