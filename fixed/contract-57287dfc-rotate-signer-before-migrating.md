---
id: contract-57287dfc-rotate-signer-before-migrating
format: 2
title: Signed buybacks fail if the buyback operator's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signed calls stop, and only if the operator moves its account to real code; the owner can set
  a new operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  code: bytecode
  code_url: https://etherscan.io/address/0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x633bbbcc724f21f21ec4b0baeeb980793aecc617'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new buyback operator with setBuybackOperator before moving account 0x633bbbcc724f21f21ec4b0baeeb980793aecc617
  to real code.
evidence_level: bytecode
checks:
- id: exec-sel
  selector: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  fn: executeBuyback(uint256,bytes)
  says: the contract exposes executeBuyback(uint256,bytes)
  for:
  - what
- id: ecdsa
  bytecode: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code staticcalls precompile address 1 (ecrecover) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: eip191
  bytecode: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed digest carries the EIP-191 personal-message prefix
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so a signer with real code is not asked another way
  for:
  - what
- id: badsig
  call: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  fn: executeBuyback(uint256,bytes)
  args:
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xaca9361e'
  says: a non-empty signature that does not recover to the operator reverts with BadOperatorSignature
  for:
  - evidence-1
  - what
- id: emptysig
  call: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  fn: executeBuyback(uint256,bytes)
  args:
  - 1
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x295dec06'
  says: 'an empty signature is not rejected as a bad signature: the call fails later with NothingToBuyBack'
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
- id: operator
  call: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  fn: buybackOperator()(address)
  is: '0x633bbbcc724f21f21ec4b0baeeb980793aecc617'
  says: the stored buyback operator is 0x633bbbcc…c617
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: owner
  call: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  fn: owner()(address)
  is: '0x633bbbcc724f21f21ec4b0baeeb980793aecc617'
  says: the owner is the same account as the operator
  for:
  - action
  - evidence-2
- id: operator-code
  code: '0x633bbbcc724f21f21ec4b0baeeb980793aecc617'
  is: empty
  says: the operator account has no code at the block
  for:
  - evidence-2
  - what
- id: setter-sel
  selector: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  fn: setBuybackOperator(address)
  says: the contract exposes setBuybackOperator(address)
  for:
  - action
  - justification
- id: setter-owner-only
  call: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  fn: setBuybackOperator(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: a caller that is not the owner is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - justification
- id: setter-owner-ok
  call: '0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc'
  fn: setBuybackOperator(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x633bbbcc724f21f21ec4b0baeeb980793aecc617'
  is: ''
  says: the same call from the owner does not revert
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-57287dfc, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signed buybacks fail if the buyback operator''s account takes real code. A non-empty signature in
    executeBuyback must recover to the stored buyback operator, by ECDSA. If that account takes real code, signed
    calls revert; an EIP-7702 delegation keeps working. An empty signature skips the check; at the block the contract
    holds no ETH to spend. Set a new buyback operator with setBuybackOperator before moving account 0x633bbbcc724f21f21ec4b0baeeb980793aecc617
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

A non-empty signature in executeBuyback must recover to the stored buyback operator, by ECDSA. If that account takes real code, signed calls revert; an EIP-7702 delegation keeps working. An empty signature skips the check; at the block the contract holds no ETH to spend.

## Evidence

- [The contract's bytecode](https://etherscan.io/address/0x57287dfc80f9acbd17c529bfe8835bbaa92f00cc#code) calls the ecrecover precompile and compares the result with the stored operator; a bad signature reverts.
- The operator is also the owner, [0x633bbbcc…c617](https://etherscan.io/address/0x633bbbcc724f21f21ec4b0baeeb980793aecc617): an account with no code that alone can call setBuybackOperator.

## Reviewer notes

### Mechanism

The code is unverified; this is read from the runtime bytecode (disassembled) and eth_calls at the block. executeBuyback(uint256,bytes) first requires buybackEnabled (storage slot 5, low byte). With an empty signature it goes on with the contract itself as the beneficiary. With a non-empty one it builds the digest keccak256(abi.encode(this contract, chainid, msg.sender)) behind the EIP-191 prefix, recovers it with the ecrecover precompile (a staticcall to address 1 forwarding all gas, no fixed amount) and requires the result to equal the operator in slot 5 (bits 16-175); otherwise it reverts BadOperatorSignature. setBuybackOperator(address) is owner-only and writes those bits. Owner and operator are the same EOA. Beyond the checks: a simulation with state overrides at the block (a test key as operator, 1 ETH in the contract) showed that a valid signed call sends the bought project tokens to the caller, while an unsigned call leaves them in the contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the signer is never asked as a contract. The code has no isValidSignature selector, and its only staticcalls are the ecrecover precompile, ownerOf on the position manager and a balance read.
- Ruled out: Direct path: an unsigned call exists, but it is not the same act. In a simulation (not a re-runnable check) it leaves the bought tokens in the contract, where a signed call sends them to the caller.
- Ruled out: Key state: the operator is set and has no code at the block; the owner can replace it (setBuybackOperator, owner-only, owner is live: nonce 8, no code).
- Ruled out: Path closed: buybackEnabled is true and autoBuyback is true; the contract is only idle because it holds no ETH and total tax collected is 0.
- Ruled out: Gas: the recovery forwards all gas, so nothing fails under EIP-8151 with nobody migrating. The only transaction in the last 90 days (0xd75b77bc…, registering the liquidity position) does not recover a signature.
- Ruled out: Copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
