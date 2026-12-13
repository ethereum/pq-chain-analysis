---
id: quantammweightedpool-6de20092-signed-shortcut-lost
format: 2
title: QuantAMM pool holders lose signed permit once accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  name: QuantAMMWeightedPool
  code: verified
  code_url: https://etherscan.io/address/0x6de200928ce7b39c8f0b8b72b8566934fb6711dd#code
  copies: 6
  family: 7a17ff3bf2dcfefa7e8fbb4ddf19842e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a signed permit, once their accounts take
  real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  call: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit type hash is the standard ERC-2612 one
  for:
  - what
- id: bad-signer
  bytecode: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error, raised when the recovered address is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: approve-sel
  selector: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: vault-approve
  bytecode: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  has: e1f21c67
  says: the code calls the vault's approve(address,address,uint256), which approve uses with the caller as owner
  for:
  - action
  - justification
  - what
- id: vault
  call: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  fn: getVault()(address)
  is: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  says: the pool's vault is Balancer V3's vault
  for:
  - what
- id: version
  call: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  fn: version()(string)
  is: '{"name":"QuantAMMWeightedPool","version":1,"deployment":"20250419-v3-quantamm"}'
  says: the contract names itself QuantAMMWeightedPool
  for:
  - name
- id: registered
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolRegistered(address)(bool)
  args:
  - '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  is: true
  says: the vault has the pool registered
  for:
  - evidence-2
  - what
- id: not-init
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolInitialized(address)(bool)
  args:
  - '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  is: false
  says: the pool is not initialized at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x6de200928ce7b39c8f0b8b72b8566934fb6711dd'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool shares exist at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6de20092, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x6de20092 is a QuantAMMWeightedPool share token on Balancer V3 (judged from bytecode): permit
    accepts only ECDSA, with no ERC-1271 path, so a holder whose account takes real code loses permit; approve goes
    directly through the vault. Registered but not initialized, supply 0, no calls in 90 days: dormant. PQ-19, INFORMATIONAL
    (re-rated from LOW), candidate. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers ECDSA to the owner with no ERC-1271 path while approve calls the vault with msg.sender as owner; node confirms registered, uninitialized, zero supply"
  claims: "3f7ce026baa32b6562bae5a2916f799e7630fca744ba728da83a970cae56a0da"
related: []
---

## What happens

This Balancer pool share token lets a holder approve a spender by a permit signed with ECDSA. A holder whose account takes real code cannot sign one; an EIP-7702 delegation keeps working, and direct approve stays. The pool is registered but not initialized; no shares exist.

## Evidence

- The [code](https://etherscan.io/address/0x6de200928ce7b39c8f0b8b72b8566934fb6711dd#code) has permit, rejects a signer that is not the owner, and holds no ERC-1271 check.
- The [Balancer vault](https://etherscan.io/address/0xba1333333333a1ba1108e8412f11850a5c319ba9) reports the pool registered but not initialized, and the share supply is zero.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode and a decompile. permit (0xd505accf) checks the deadline (ERC2612ExpiredSignature 0x62791302), bumps the owner's nonce, builds the EIP-712 hash with PERMIT_TYPEHASH, recovers with OpenZeppelin ECDSA (ECDSAInvalidSignature 0xf645eedf, ECDSAInvalidSignatureS 0xd78bce0c) and reverts ERC2612InvalidSigner (0x4b800e46) when the recovered address is not the owner; it then sets the allowance in the Balancer V3 vault. approve (0x095ea7b3) calls the vault's approve(address,address,uint256) (0xe1f21c67) with msg.sender as owner, so a holder can approve without a signature. getVault() returns 0xbA1333333333a1BA1108E8412f11850A5C319bA9. version() names QuantAMMWeightedPool, deployment 20250419-v3-quantamm.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271 for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A rated effect without migration: permit forwards no fixed gas to the precompile in the decompile, and the dossier lists no replays or recoveries for this address.
- Ruled out: Not in use: the pool is registered in the vault (isPoolRegistered true) though not initialized; the dossier shows 0 calls in 90 days. Kept as a dormant notice; the five other addresses with this code are not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
