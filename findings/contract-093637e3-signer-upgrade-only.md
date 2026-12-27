---
id: contract-093637e3-signer-upgrade-only
format: 2
title: One-owner wallet refuses its owner once the owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; no function replaces the owner, only code run by
  a signed call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x093637e3ee69f22a231a1e57649fc62d7d71b617'
  code: bytecode
  code_url: https://etherscan.io/address/0x093637e3ee69f22a231a1e57649fc62d7d71b617#code
  copies: 1
  admin: '0xd33aaec801ec5550f6a6227881ed27b36bba87b4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Keep the owner''s account free of real code, or start a new wallet: this one holds no ETH and has never
  been used.'
evidence_level: bytecode
checks:
- id: proxycode
  bytecode: '0x093637e3ee69f22a231a1e57649fc62d7d71b617'
  has: 5f80546001600160a01b031690369080375f80365f845af4
  says: the wallet's fallback delegatecalls the address stored in slot 0 with the whole calldata
  for:
  - evidence-1
- id: impl
  storage: '0x093637e3ee69f22a231a1e57649fc62d7d71b617'
  slot: '0x0'
  is: '0x000000000000000000000000dd250bc02d055539620986e72568bf43e789d3cf'
  says: slot 0 holds the code the wallet runs, 0xdd250bc0
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0xdd250bc02d055539620986e72568bf43e789d3cf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers the signer with a staticcall to the ecrecover precompile
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xdd250bc02d055539620986e72568bf43e789d3cf'
  has: 6001549092506001600160a01b03808416911614
  says: the recovered address is compared with the owner stored in slot 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x093637e3ee69f22a231a1e57649fc62d7d71b617'
  fn: owner()(address)
  is: '0xd33aaec801ec5550f6a6227881ed27b36bba87b4'
  says: the wallet's owner is 0xd33aaec8
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0xd33aaec801ec5550f6a6227881ed27b36bba87b4'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - what
- id: execsel
  selector: '0xdd250bc02d055539620986e72568bf43e789d3cf'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)
  says: the code has execTransaction
  for:
  - notes
- id: call
  bytecode: '0xdd250bc02d055539620986e72568bf43e789d3cf'
  has: 8c6001600160a01b03168c8c8c604051610402929190610e57565b5f6040518083038185875af1
  says: execTransaction sends a call with value to the address the owner signed
  for:
  - notes
- id: op
  bytecode: '0xdd250bc02d055539620986e72568bf43e789d3cf'
  has: 60ff8a1690036103e757
  says: execTransaction branches on the operation byte
  for:
  - justification
- id: dc
  bytecode: '0xdd250bc02d055539620986e72568bf43e789d3cf'
  has: 5f60405180830381855af4
  says: with operation 1 it delegatecalls the signed target, which runs over the wallet's own storage
  for:
  - justification
- id: no1271
  selector: '0xdd250bc02d055539620986e72568bf43e789d3cf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: noapprove
  selector: '0xdd250bc02d055539620986e72568bf43e789d3cf'
  fn: approveHash(bytes32)
  absent: true
  says: the owner has no on-chain approval path
  for:
  - what
- id: nosetter
  selector: '0xdd250bc02d055539620986e72568bf43e789d3cf'
  fn: swapOwner(address,address,address)
  absent: true
  says: the code has no function that replaces the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x093637e3ee69f22a231a1e57649fc62d7d71b617'
  is: '0'
  says: the wallet holds no ETH
  for:
  - action
  - what
- id: nonce
  call: '0x093637e3ee69f22a231a1e57649fc62d7d71b617'
  fn: nonce()(uint256)
  is: '0'
  says: the wallet has executed no transaction
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-140"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One recovery compared with the owner in slot 1; no ERC-1271, approveHash or owner setter in the code; the owner has no code; no ETH and nonce 0 at the block: a PQ-17 notice."
  claims: "15b1d5310fafb60b7da3475e12d9a9f1026bf140d2f6c800d726ab9db61ca3b3"
related: []
---

## What happens

This wallet runs a transaction only on an ECDSA signature of its stored owner, an account without real code. If the owner's account takes real code, the wallet refuses its signatures; an EIP-7702 delegation keeps working. It holds no ETH and has run no transactions.

## Evidence

- The [wallet](https://etherscan.io/address/0x093637e3ee69f22a231a1e57649fc62d7d71b617#code) forwards every call to [unverified code](https://etherscan.io/address/0xdd250bc02d055539620986e72568bf43e789d3cf#code) that compares one recovered signer with the owner.
- Its [owner](https://etherscan.io/address/0xd33aaec801ec5550f6a6227881ed27b36bba87b4) is an account without real code, and the wallet has no function that replaces it.

## Reviewer notes

### Mechanism

The wallet is a 107-byte proxy whose fallback delegatecalls the address in slot 0 (0xdd250bc0, unverified, VERSION 1.3.0-lab, threshold 1). execTransaction (0x6a761202) builds the transaction hash, checks the signature, increments the nonce in slot 2, then makes a CALL, or a DELEGATECALL when operation is 1. The signature check takes 65 bytes, adds 27 to v below 27, and recovers with the precompile up to three times (the raw hash, the eth_sign hash, a third encoding); each recovered address is compared with the owner in slot 1 and must be non-zero, else it reverts. There is no msg.sender path, no approveHash and no ERC-1271 call. setup(address) writes the owner once, behind the flag in slot 3, which is set. No selector replaces the owner or the code: only a DELEGATECALL the owner signs can rewrite slot 1 or slot 0. Under the amended EIP-8151 the owner's own account can vouch for its signature in the transaction it sends, so the owner keeps the wallet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or legacy isValidSignature call for an owner with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a direct path for the owner: there is no approveHash and no caller check; CALLER appears only in setup's event.
- Ruled out: an owner or code setter: swapOwner, addOwnerWithThreshold, changeMasterCopy and upgradeTo selectors are absent from the implementation, and the proxy has only its fallback.
- Ruled out: an unset key: setup's flag (slot 3) is 1 and the owner in slot 1 is 0xd33aaec8.
- Ruled out: the other proxy on this code, 0x84f1f02b, is its own address with its own owner and is not covered here.
- Ruled out: tokens at stake: from its deployment at block 25,689,538 to the block, XATU records no ERC-20 or ERC-721 Transfer to or from the wallet and one call into it, its setup.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
