---
id: usdu-903e6592-signed-shortcut-lost
format: 2
title: USDU holders whose accounts take real code lose permit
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
  address: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  name: USDU
  code: bytecode
  code_url: https://etherscan.io/address/0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5#code
  proxy_of: '0x1a3e76059f5580acc97317ab5d5c63a59961c9e0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ee42de8f79c38016e2f8dfd0499b808cac538da'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: proxy-slot
  storage: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001a3e76059f5580acc97317ab5d5c63a59961c9e0'
  says: the proxy's EIP-1967 implementation slot holds 0x1a3e76059f5580acc97317ab5d5c63a59961c9e0
  for:
  - evidence-1
- id: proxy-delegate
  source: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  file: ERC1967Proxy.sol
  line: 548
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to its implementation
  for:
  - evidence-1
- id: name-fn
  call: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  fn: name()(string)
  is: USDU
  says: the token's name on chain is USDU
  for:
  - name
  - what
- id: supply
  call: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the token has a non-zero supply at this address
  for:
  - what
- id: paused
  call: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: permit-sel
  selector: '0x1a3e76059f5580acc97317ab5d5c63a59961c9e0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation bytecode has the permit function selector 0xd505accf
  for:
  - what
- id: approve-sel
  selector: '0x1a3e76059f5580acc97317ab5d5c63a59961c9e0'
  fn: approve(address,uint256)
  says: the implementation bytecode has the approve function selector 0x095ea7b3
  for:
  - evidence-3
  - what
- id: recover-bytes
  bytecode: '0x1a3e76059f5580acc97317ab5d5c63a59961c9e0'
  has: '0x5f6001888888886040515f8152602001604052604051611ef4949392919061344e565b6020604051602081039080840390855afa'
  says: the recovery call site pushes the ecrecover precompile address 0x01 and makes its STATICCALL with all remaining
    gas
  for:
  - evidence-1
  - what
- id: compare-bytes
  bytecode: '0x1a3e76059f5580acc97317ab5d5c63a59961c9e0'
  has: '0x8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610d7057'
  says: after the recovery the code masks the recovered address and the owner argument and requires them equal
  for:
  - evidence-1
  - what
- id: permit-own
  call: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x79257b9884683ff6cdacad2e7635e4d5a3429a35'
  - '0x1111111111111111111111111111111111111111'
  - 1000
  - 4000000000
  - 27
  - '0x1dee419bded4b2a83c4106978dc7e1fba13803ca6d8f3e42fa14b46036690aaa'
  - '0x04a045fba0e00224d97da44d4a6f1654eaa7e42899381e55ef3de267d74acf02'
  is: []
  says: a permit signed by the throwaway owner's own key succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-foreign
  call: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1000
  - 4000000000
  - 27
  - '0x2e1f3e7407f2d7fd0ddcc019d66272751d63421e35caae118168d6589e7616da'
  - '0x258b07ede969b6ca333b809d9b83527cba8bb560fbf89d8c1ead007ddcc5e49b'
  reverts_with: '0x4b800e4600000000000000000000000079257b9884683ff6cdacad2e7635e4d5a3429a350000000000000000000000001111111111111111111111111111111111111111'
  says: a permit naming another owner reverts with ERC2612InvalidSigner naming the recovered address and the named
    owner
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: permit-stub
  call: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1000
  - 4000000000
  - 27
  - '0x2e1f3e7407f2d7fd0ddcc019d66272751d63421e35caae118168d6589e7616da'
  - '0x258b07ede969b6ca333b809d9b83527cba8bb560fbf89d8c1ead007ddcc5e49b'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e4600000000000000000000000079257b9884683ff6cdacad2e7635e4d5a3429a350000000000000000000000001111111111111111111111111111111111111111'
  says: the same permit reverts identically when the named owner has code that answers ERC-1271, so the code never
    asks the owner's account
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x1a3e76059f5580acc97317ab5d5c63a59961c9e0'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x1a3e76059f5580acc97317ab5d5c63a59961c9e0'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: approve-own
  call: '0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000
  from: '0x79257b9884683ff6cdacad2e7635e4d5a3429a35'
  is: true
  says: a direct approve from the holder's address returns true without a signature
  for:
  - action
  - evidence-3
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
- who: r-903e6592, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDU proxy at 0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5 (EIP-1967 implementation 0x1a3e76059f5580acc97317ab5d5c63a59961c9e0,
    unverified bytecode) has an ECDSA-only EIP-2612 permit with no ERC-1271 path, beside a direct approve call.
    A holder whose account takes real code loses only the signed path, so this is INFORMATIONAL PQ-19 (liveness),
    candidate with bytecode evidence. The token has non-zero supply and is not paused at the block; the proxy is
    upgradeable. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ecrecover and requires the holder, approve is the direct path, no ERC-1271 selector exists, and the token has supply and is unpaused; the candidate PQ-19 notice from bytecode follows."
  claims: "be296ab04ae2b3c40a84509de10545bb85afe093b925b952a51d6ab6e6b326dc"
related: []
---

## What happens

The USDU token has tokens outstanding and is not paused; it lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The holder's own approve call still works.

## Evidence

- The [implementation behind this proxy](https://etherscan.io/address/0x1a3e76059f5580acc97317ab5d5c63a59961c9e0#code) recovers the permit signer with the ecrecover precompile and requires it to equal the named holder.
- A permit naming an owner with [ERC-1271-answering code](https://etherscan.io/address/0x1a3e76059f5580acc97317ab5d5c63a59961c9e0#code) reverts with the same error as one signed by another key; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x903e659254b56443f3b2a4dc854f4f1d9ff9b6e5#code) sets the caller's own allowance without a signature; a simulated approve returns true.

## Reviewer notes

### Mechanism

The proxy's fallback delegatecalls the implementation 0x1a3e76059f5580acc97317ab5d5c63a59961c9e0 (the EIP-1967 slot at the block), whose runtime code is unverified. The dispatcher sends selector 0xd505accf to permit: the handler checks block.timestamp against the deadline, takes and increments nonces[owner], builds the EIP-712 Permit digest from DOMAIN_SEPARATOR and typehash 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9, and recovers the signer with one STATICCALL to the ecrecover precompile (address 0x01) that forwards all remaining gas (GAS sits immediately before the call). The recovered address is masked and required to equal the owner argument; a mismatch reverts with ERC2612InvalidSigner (0x4b800e46). On a match the allowance is set. approve (selector 0x095ea7b3) sets the caller's own allowance without a signature. Neither ERC-1271 selector appears in the code and the permit path does not read the owner's code. Simulated at the block: a permit signed by a throwaway key succeeds, the same permit naming another owner reverts with the error data naming both addresses, the identical call with ERC-1271-answering code placed at the named owner reverts identically, and a direct approve returns true. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts for it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders whose accounts have code: neither the final nor the legacy isValidSignature selector is in the implementation bytecode, and the wrong-signature permit reverts identically with ERC-1271-answering code placed at the named owner.
- Ruled out: the fixed-gas-recovery pattern: the recovery STATICCALL is immediately preceded by GAS, so it forwards all remaining gas and pushes no fixed gas amount.
- Ruled out: another signed path: the dispatcher has only permit as a signature check, and the implementation bytecode has one call to the ecrecover precompile.
- Ruled out: an unused or dormant token: totalSupply() is non-zero and paused() is false at the block, and simulated permit and approve calls succeed.
- Ruled out: a different implementation: the EIP-1967 implementation slot at the block holds 0x1a3e76059f5580acc97317ab5d5c63a59961c9e0, and the verified proxy source delegates every call to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
