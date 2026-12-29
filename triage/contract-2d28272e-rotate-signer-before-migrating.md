---
id: contract-2d28272e-rotate-signer-before-migrating
format: 2
title: Contract stops taking a signer's approval once its account has real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the signers can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  label: 'deployed by Soulink: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d28272ebfb04f21a675e9955df09507c6b28b25#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer with addSigner and removeSigner, signed by three signers, before moving that signer's account
  to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas, at its only recovery site
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a signer with real code is not asked another way
  for:
  - evidence-1
  - what
- id: signers
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  fn: getSigners()(address[])
  is:
  - '0x8b2a97bf13d44fb1a2b3eb5a14a69f75aff1eeb1'
  - '0x8033ceb86c71ebbf575ff7015fcb8f1689d90ac1'
  - '0xdb1671fb7bd1de1ba358b7130bf8e663d8c4ae11'
  - '0x97e699de72211383faedde1e00ce5555a1eb0564'
  - '0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578'
  says: the stored signer set has five addresses
  for:
  - evidence-2
  - what
- id: quorum
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  fn: quorum()(uint256)
  is: 3
  says: three signer signatures are needed
  for:
  - action
  - evidence-2
  - what
- id: paused
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: addnosig
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xaf94411c000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INSUFFICIENT_SIGNERS
  says: addSigner refuses a call without signer signatures
  for:
  - evidence-2
  - what
- id: addecdsa
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xaf94411c000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222211111111111111111111111111111111111111111111111111111111111111132222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: addSigner recovers each of three signatures with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rmnosig
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xa9ac06d900000000000000000000000004977f55aadf5b24a1d7c5a2bb5bc8988572d57800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INSUFFICIENT_SIGNERS
  says: removeSigner refuses a call without signer signatures
  for:
  - what
- id: rmecdsa
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xa9ac06d900000000000000000000000004977f55aadf5b24a1d7c5a2bb5bc8988572d57800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222211111111111111111111111111111111111111111111111111111111111111132222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: removeSigner recovers each of three signatures with ECDSA
  for:
  - action
  - evidence-2
  - justification
- id: qnosig
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0x3f63bafd000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INSUFFICIENT_SIGNERS
  says: updateQuorum refuses a call without signer signatures
  for:
  - what
- id: feeecdsa
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xfd06fdc1000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222211111111111111111111111111111111111111111111111111111111111111132222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: updateFeeDB recovers each of three signatures with ECDSA
  for:
  - what
- id: s1
  code: '0x8b2a97bf13d44fb1a2b3eb5a14a69f75aff1eeb1'
  is: empty
  says: signer 0x8b2a97bf13d44fb1a2b3eb5a14a69f75aff1eeb1 has no code at the block
  for:
  - notes
- id: s2
  code: '0x8033ceb86c71ebbf575ff7015fcb8f1689d90ac1'
  is: empty
  says: signer 0x8033ceb86c71ebbf575ff7015fcb8f1689d90ac1 has no code at the block
  for:
  - notes
- id: s3
  code: '0xdb1671fb7bd1de1ba358b7130bf8e663d8c4ae11'
  is: empty
  says: signer 0xdb1671fb7bd1de1ba358b7130bf8e663d8c4ae11 has no code at the block
  for:
  - notes
- id: s4
  code: '0x97e699de72211383faedde1e00ce5555a1eb0564'
  is: empty
  says: signer 0x97e699de72211383faedde1e00ce5555a1eb0564 has no code at the block
  for:
  - notes
- id: s5
  code: '0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578'
  is: empty
  says: signer 0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578 has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: reader-11, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract (bytecode, decompiled reading) with five stored ECDSA signers and a quorum of
    3, deployed by an address the explorer tags Soulink; its functions (send, tokenInfo, sentAt, isTokensReceived)
    read like a cross-chain token bridge. Moved from wallets-fixed-signers to rotate-signer-before-migrating (PQ-17,
    INFORMATIONAL, from the study''s HIGH): addSigner and removeSigner replace any signer with 3 signer signatures,
    recovery forwards all gas, no ERC-1271. Refuter was unsure: (1) the card left out that the same quorum gates
    pause and the signed release 0x1d2e11b9; I added that to the mechanism; (2) whether 0x1d2e11b9 releases bridged
    tokens against signatures a user already holds, which could make it PQ-15. I read the decompiled function: it
    takes a fresh 3-of-5 attestation that the signers can issue again after rotating, so I keep the notice, and
    I left the question open on the card, which stays a candidate.'
- who: "reader-11"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: calls show signer functions revert without 3-of-5 signatures and addSigner/removeSigner replace signers; all-gas recovery, no 1271: rotate-first notice"
  claims: "3a7c36ca05392d4530a5d0acc5290efccc06509e1d4589362b622f161df2df6a"
related: []
---

## What happens

Changing this contract's signers, quorum or fee setting needs ECDSA signatures from 3 of its 5 stored signers. A signer whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The contract holds no ETH.

## Evidence

- The [contract's code](https://etherscan.io/address/0x2d28272ebfb04f21a675e9955df09507c6b28b25#code) calls the ECDSA recovery with all its gas and has no ERC-1271 check for signers with code.
- Its [signer functions](https://etherscan.io/address/0x2d28272ebfb04f21a675e9955df09507c6b28b25#code) reject calls without signer signatures and recover each signature with ECDSA; 3 of the 5 signers are needed.

## Reviewer notes

### Mechanism

Unverified code; judged from the bytecode, a decompiled reading and calls at the block. addSigner (0xaf94411c), removeSigner (0xa9ac06d9), updateQuorum (0x3f63bafd), updateFeeDB (0xfd06fdc1) and a pause function (0xd53e6ecb) take an array of (r, vs) compact signatures, check that the array is at least the quorum (else INSUFFICIENT_SIGNERS), recover each one with the precompile at address 1 forwarding all gas, and require each recovered address to be a stored signer (INVALID_SIGNERS). The quorum (3) and a signing nonce share one storage slot; the signers are a stored list of 5. A signer whose account takes real code recovers nothing under EIP-8151, so its signature no longer counts. With 3 of 5, the other signers can still remove it while at most two have migrated. The unresolved function 0x1d2e11b9 also requires three signer signatures. The same 3-of-5 signer quorum also gates the pause function (0xd53e6ecb) and the signed function 0x1d2e11b9, which reverts with INSUFFICIENT_SIGNERS when called without signatures.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the only recovery site forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a signer already with real code: all five signers have no code at the block.
- Ruled out: the old root issue (fixed signers): the signer set is stored and addSigner and removeSigner change it with three signatures.
- Ruled out: a pause closing the path: paused() is false at the block, and pausing does not gate the signer functions in the decompiled reading.

### Questions

- What does the signed function 0x1d2e11b9 do? Anyone can submit it and it reverts with INSUFFICIENT_SIGNERS without signatures. If it releases bridged tokens against the signers' signatures that a user already holds after locking assets elsewhere, a signer who migrates voids that signature, and the row would be PQ-15 (signature-rechecked), not a notice.
- Who runs this contract and holds the five signer keys? The only lead is the explorer's deployer tag (Soulink).
- Does a bridge deposit made elsewhere depend on this contract's signed release? The decompile shows no sender check on it, and only three of the five signers' signatures change the set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: only signatures of the signers themselves change the set, and the signed bridge function takes a call from any sender. Moved from `fixed/` to `triage/`.
