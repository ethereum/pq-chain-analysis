---
id: contract-331312da-signer-upgrade-only
format: 2
title: Proxy refuses its operator's signed calls once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator moves its account to real code; it can still call the proxy directly
  and upgrade it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x331312dabaf3d69138c047aac278c9f9e0e8fff8'
  code: bytecode
  code_url: https://etherscan.io/address/0x331312dabaf3d69138c047aac278c9f9e0e8fff8#code
  proxy_of: '0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59'
  copies: 44
  family: 5f091e6ec2071b94b4caeaf32c03a570
  upgradeable: 'yes'
value:
  usd: 3753
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Upgrade to code naming a new operator key before moving operator account 0xa72df45a… to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59'
  has: 60015afa
  says: the ecrecover precompile is called with all remaining gas
  for:
  - notes
- id: cmp
  bytecode: '0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59'
  has: 5b73a72df45a431b12ef4e37493d2bcf3d19af3d24fa91501438
  says: the recovered address, if not the stored owner, is compared with the constant operator address
  for:
  - action
  - evidence-1
  - what
- id: caller
  bytecode: '0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59'
  has: 73a72df45a431b12ef4e37493d2bcf3d19af3d24fa3314
  says: the caller check accepts msg.sender equal to the constant operator address
  for:
  - justification
- id: sigsel
  bytecode: '0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59'
  has: 634348352c
  says: the dispatcher routes selector 0x4348352c, the signed call (address, bytes, uint8, bytes32, bytes32)
  for:
  - what
- id: no1271
  bytecode: '0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59'
  says: the code never asks a signer through ERC-1271
  has: 1626ba7e
  absent: true
  for:
  - evidence-1
- id: no1271old
  bytecode: '0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59'
  says: nor through the legacy ERC-1271 selector
  has: 20c13b0b
  absent: true
  for:
  - evidence-1
- id: owner
  storage: '0x331312dabaf3d69138c047aac278c9f9e0e8fff8'
  slot: '0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a00'
  is: '0x0000000000000000000000004c06a181edafe572c44ab2a818b625a927484519'
  says: the stored owner the signature is compared with
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x4c06a181edafe572c44ab2a818b625a927484519'
  is: contract
  says: the owner is a contract, so it cannot produce an ECDSA signature
  for:
  - evidence-2
  - what
- id: opcode
  code: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
  is: empty
  says: the operator account has no code at the block
  for:
  - evidence-2
  - what
- id: opnonce
  nonce: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
  is: 3
  says: the operator account has sent transactions
  for:
  - evidence-2
- id: upgrade
  call: '0x331312dabaf3d69138c047aac278c9f9e0e8fff8'
  data: '0xa0782a26000000000000000000000000331312dabaf3d69138c047aac278c9f9e0e8fff8000000000000000000000000568aa6c21ccf558c47f2a01b60cc6d549ced2f5900000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
  is: 0x
  says: the operator can call the upgrade function (here with the current implementation)
  for:
  - action
  - justification
  - what
- id: upgradebad
  call: '0x331312dabaf3d69138c047aac278c9f9e0e8fff8'
  data: '0xa0782a26000000000000000000000000331312dabaf3d69138c047aac278c9f9e0e8fff8000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
  reverts_with: '0x4c9c8ce3000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the same function rejects code that is not a valid implementation (ERC1967InvalidImplementation), so it
    replaces the implementation
  for:
  - notes
- id: upgradeother
  call: '0x331312dabaf3d69138c047aac278c9f9e0e8fff8'
  data: '0xa0782a26000000000000000000000000331312dabaf3d69138c047aac278c9f9e0e8fff8000000000000000000000000568aa6c21ccf558c47f2a01b60cc6d549ced2f5900000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another address cannot upgrade
  for:
  - notes
- id: ownerxfer
  call: '0x331312dabaf3d69138c047aac278c9f9e0e8fff8'
  data: '0x9eb6ef66000000000000000000000000331312dabaf3d69138c047aac278c9f9e0e8fff80000000000000000000000001111111111111111111111111111111111111111'
  from: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
  is: 0x
  says: the operator can name a pending owner (0x9eb6ef66), which that address then accepts with 0xf3314a61
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-331312da, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified proxy that makes signed calls on an ECDSA signature from its stored owner or an
    operator address in its code; the owner is another proxy of the same code, so only the operator key signs. The
    operator, a live EOA, can upgrade the proxy and name a new owner, and two of the three signed functions have
    direct versions. Re-rated LOW to INFORMATIONAL (a migration notice: it breaks only if the operator migrates).
    A candidate on bytecode; 43 other addresses run this code. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show recovery compared with the contract owner 0x4c06a181 or the code-less constant operator 0xa72df45a, with no ERC-1271 path; the operator key is replaceable only by an upgrade"
  claims: "11fa5bd57da88f9ab07352900aac1eb99d6e973d942a1e0efa5fcced4edb40ee"
related: []
---

## What happens

This proxy makes signed calls to other addresses, taking an ECDSA signature from its stored owner or an operator address in its code. The owner is a contract, so only the operator signs; once it takes real code (an EIP-7702 delegation keeps working), signed calls stop until an upgrade or new owner.

## Evidence

- [Bytecode](https://etherscan.io/address/0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59#code) compares the recovered address with the stored owner and the constant 0xa72df45a…, and has no ERC-1271 selector.
- [The proxy](https://etherscan.io/address/0x331312dabaf3d69138c047aac278c9f9e0e8fff8#code)'s owner 0x4c06a181… is a contract; the operator is an account without code that has sent 3 transactions.

## Reviewer notes

### Mechanism

The proxy (ERC-1967) runs unverified code at 0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59. Selector 0x4348352c (address, bytes, v, r, s) builds a digest over a stored nonce, the target and the data, recovers it with the ecrecover precompile (forwarding all gas) and requires the result to equal the owner in its namespaced storage slot, or the constant 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa; it then calls the target with the data and msg.value. Selectors 0x04964aeb and 0x2862b518 run the same comparison. A caller check (msg.sender equal to the owner or the same constant) gates the direct functions. a0782a26 with the proxy's own address checks the new code's UUID and replaces the implementation; the operator passes it (eth_call), a random address does not. The owner slot holds 0x4c06a181edafe572c44ab2a818b625a927484519, a contract that runs the same implementation behind another proxy, so it cannot produce an ECDSA signature today; the constant can be changed only by upgrading the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 44 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (PUSH1 0x01 GAS STATICCALL), so the price change alone breaks nothing here.
- Ruled out: a direct call for the same act: 0x3267593f and 0x29becc51 are direct twins of the signed 0x04964aeb and 0x2862b518 for the owner and the operator, but the signed call to any target with ETH (0x4348352c) has no direct twin.
- Ruled out: a function that replaces the operator: none; the owner can be replaced (0x9eb6ef66 sets a pending owner, 0xf3314a61 accepts), but the owner at the block is a contract.
- Ruled out: an unused copy: this proxy is initialized (owner set) and holds about 2.08 ETH; the dossier counts 43 other addresses with this code, each with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
