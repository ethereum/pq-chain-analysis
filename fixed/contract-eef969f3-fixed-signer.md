---
id: contract-eef969f3-fixed-signer
format: 2
title: Smart account accepts only signer keys fixed in its code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the signer can bundle its own userOp, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  code: bytecode
  code_url: https://etherscan.io/address/0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
action: Keep the signer's account on an EIP-7702 delegation, or empty this account and its deposit by userOp, before
  it takes real code.
evidence_level: bytecode
checks:
- id: sigconst
  bytecode: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  has: 7f00000000000000000000000003bd378e11b29e73ee971455b686bd7023ccb5a1
  says: the signer address is embedded as a constant in the runtime code
  for:
  - evidence-1
  - what
- id: getter
  call: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  fn: socialSigner()(address)
  is: '0x03bd378e11b29e73ee971455b686bd7023ccb5a1'
  says: the account's own socialSigner() getter returns the embedded constant
  for:
  - evidence-1
  - what
- id: ecreccall
  bytecode: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  has: 60405194855216868401526040830152606082015282805260015afa156101a9575f51
  says: the code calls the recovery precompile (0x01) with all remaining gas at its one recovery site
  for:
  - evidence-1
  - justification
  - what
- id: p256keyx
  bytecode: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  has: 7f04a87fcdee39f4699c239467963b13a656174572dcd7af019b8d27fdee632b25
  says: a passkey key coordinate is embedded as a constant in the runtime code
  for:
  - what
- id: p256keyy
  bytecode: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  has: 7f4b3326f346b6e6f1e618eb69814a99fff4ebe7322df64e75f8a0ba41ad945bdd
  says: the other passkey key coordinate is embedded as a constant in the runtime code
  for:
  - what
- id: p256call
  bytecode: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  has: 6101005afa
  says: the code calls the P-256 verification precompile (0x0100) with all remaining gas
  for:
  - what
- id: sha2call
  bytecode: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  has: 60025afa
  says: the code calls the SHA-256 precompile with all remaining gas, as passkey verification needs
  for:
  - what
- id: epconst
  bytecode: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  has: 7f0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff108
  says: the entry point address is embedded as a constant in the runtime code
  for:
  - what
- id: epguard
  bytecode: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  has: 1858d8dbdd5b9d0e881b9bdd08199c9bdb48115b9d1c9e541bda5b9d
  says: 'the code reverts with "account: not from EntryPoint" for other callers of the validation and execution
    entries'
  for:
  - what
- id: stor0
  storage: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  slot: '0x00'
  is: 0
  says: the account's first storage slot is empty at the block
  for:
  - justification
  - what
- id: stor3
  storage: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  slot: '0x03'
  is: 0
  says: the account's storage slot 3 is empty at the block
  for:
  - what
- id: no1271
  selector: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry that would ask a signer's contract
  for:
  - notes
- id: execdisabled
  bytecode: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  has: 637d75c07360e01b5f5260045ffd
  says: both direct execute functions revert with the same error constant
  for:
  - notes
- id: execprobe
  call: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  fn: execute(address,uint256,bytes)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0'
  - 0x
  from: '0x0000000000000000000000000000000000000099'
  reverts_with: '0x7d75c073'
  says: a direct execute call from a different address reverts with ExecutionDisabled at the block
  for:
  - notes
- id: execsel
  selector: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  fn: executeUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: the account exposes the v0.8 executeUserOp entry that runs a validated call
  for:
  - action
- id: getnonce
  call: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  fn: getNonce()(uint256)
  is: '1'
  says: the entry point's nonce for this account is 1 at the block, so a userOp has gone through it
  for:
  - action
  - evidence-2
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  is: '307890182370480'
  says: the account keeps a 0.000308 ETH gas deposit at the entry point
  for:
  - evidence-2
- id: signercode
  code: '0x03bd378e11b29e73ee971455b686bd7023ccb5a1'
  is: empty
  says: the fixed signer's account holds no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x03bd378e11b29e73ee971455b686bd7023ccb5a1'
  is: 0
  says: the fixed signer's account has sent no transactions
  for:
  - what
- id: entrypoint-used
  call: '0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: "the account trusts EntryPoint v0.8"
  for: [what]
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eef969f3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: 'agree: unfixed: the covered way stays open — who holds the code-constant key is the card''s own question,
    and the entry point''s handleOps runs for a plain caller''s batch, so a holder-bundled operation with a vouching
    wallet can neither be shown nor excluded with a re-runnable check; no-vouch stays as filed and the card stays
    a candidate.; impact: the passkey path verifies against the embedded P-256 key without touching ecrecover, so
    the account keeps a working userOp path after the signer''s account take'
- who: reader-176, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An in-use ERC-4337 smart account (DSF Wallet v0 userop marker in its code), unverified code established
    by executed probes at the block: validation accepts only signer keys embedded as code constants - a socialSigner
    ECDSA key recovered with all remaining gas, and a passkey key verified through the SHA-256 and P-256 precompiles
    - and has no storage, so nothing can rotate. PQ-17, INFORMATIONAL migration notice, unfixed: no-vouch kept as
    a candidate: the covered way under the 2026-12-20 ruling turns on who holds the code-constant key (the card''s
    own question), and the entry point''s handleOps runs for a plain caller''s batch, so no re-runnable check shows
    or excludes it. The refuter agreed after 18 checks and found the passkey path verifies without touching the
    recovery, so the account keeps a working operation path after the social signer''s account takes code - nothing
    locks, which the card leaves as its impact question. Open: whether the passkey path alone can drive the account,
    who holds the fixed social key, and the team (unidentified; project left out).'
- who: "reader-176"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code-constant signer and passkey keys, the storage-free code, the disabled direct execute and the entry-point state settle the card; the covered way stays its open question."
  claims: "02d6b86d6eabe4a63f22e6a69ea8596f8d8132e51b267b9c13202882942be566"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.8 itself; its own wallet runs first in that transaction and vouches for its signature."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "f0ca04bf272c4d8706cf54888f9a1584c501b0b6d3bf0ed584823ea8d1abb3dd"
related: []
---

## What happens

An ERC-4337 smart account that accepts a userOp only from keys fixed in its code: an ECDSA signer it recovers and a passkey it verifies. If the signer's account takes real code, it can send the userOp to EntryPoint v0.8 itself, so its wallet vouches first; no key can be replaced.

## Evidence

- The [code](https://etherscan.io/address/0xeef969f357ecfcc6a6d12fdfc0faf5c795dccdcd#code) embeds the signer its socialSigner() getter returns, and recovers signatures with all remaining gas.
- The [entry point](https://etherscan.io/address/0x4337084d9e255ff0702461cf8895ce9e3b5ff108) holds a 0.000308 ETH deposit for the account; its nonce there is 1, so a userOp has gone through it.

## Reviewer notes

### Mechanism

validateUserOp (0x19822f7c, the v0.8 form) and executeUserOp (0x8dd7712f) require the caller to equal the entry point embedded as a constant, else revert with "account: not from EntryPoint". The ECDSA path carries the personal-signature prefix and a constant domain string (a 21-byte constant decoding to "DSF_WALLET_V0_USEROP:"), recovers the signer with the recovery precompile given all remaining gas, and requires the recovered address to equal the constant the socialSigner() getter returns. A second path verifies a passkey assertion: it builds the challenge text, hashes with the SHA-256 precompile, and checks the signature against key coordinates embedded as constants with the P-256 precompile 0x0100; every precompile call gets all remaining gas. Nothing in the code reads or writes storage, so neither key can change without new code, and the account is not a proxy. The direct execute() and executeBatch() functions revert with one and the same error (ExecutionDisabled); getNonce() forwards to the entry point. So the account's 0.0000183 ETH and its 0.000308 ETH deposit at the entry point move only with a userOp one of the fixed keys signs. Under the amended EIP-8151 an account with real code recovers only when its own code vouches earlier in the same transaction; the signer can send handleOps itself, so its wallet runs first and vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored or replaceable key: nothing in the code reads or writes storage and storage slots are empty at the block, so the keys exist only as code constants.
- Ruled out: An ERC-1271 path that would ask the signer's contract: the final isValidSignature selector appears nowhere in the code.
- Ruled out: A direct exit that bypasses validation: a direct execute call from a different address reverts with ExecutionDisabled at the block.
- Ruled out: The key already having code, which would break validation today: the signer address has no code and nonce 0 at the block.
- Ruled out: A sender-gas-limit failure to rate: no real transaction of this address is in the study's replay record, and every precompile call gets all remaining gas.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Whether a userOp that passes only the passkey path can drive the account alone, or the social signature must verify too: the two verifications' combination could not be traced through the bytecode.
- Who holds the fixed signer key: the address has no code and has sent no transactions, and the wallet's team is not identifiable from the code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
