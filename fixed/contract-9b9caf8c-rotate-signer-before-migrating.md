---
id: contract-9b9caf8c-rotate-signer-before-migrating
format: 2
title: Strategy signer approvals stop once the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The approval stops once the key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  project: cian
  code: bytecode
  code_url: https://etherscan.io/address/0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0#code
  proxy_of: '0xc6cd2a94dc631b57690af948e2bfae5ad115507e'
  copies: 2
  family: b86a231976deafb9efb3f3341f676792
  upgradeable: 'yes'
  admin: '0xb9c31f4ca27da5a24fc52ddba79fffd278a371f3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Set a new signer with updateOrderSigner before the current signer's account is moved to real code.
evidence_level: bytecode
checks:
- id: signer-get
  call: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  fn: orderSigner()(address)
  is: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  says: the stored signing key is 0x994Cc8Ef6aC289d0016dC28E691CF75eaE4e776b
  for:
  - what
- id: signer-slot
  storage: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  slot: '8'
  is: '0x000000000000000000000000994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  says: storage slot 8 holds the stored signer, the same value orderSigner() returns
  for:
  - notes
- id: signer-code
  code: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  is: empty
  says: the stored signer is a plain account with no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  is: 7238
  says: the signer's account is active (7,238 transactions sent)
  for:
  - notes
- id: owner-get
  call: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  fn: owner()(address)
  is: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  says: the owner who can replace the signer is 0x8FA9aa69a6e94c1cd49FbF214C833B2911D02553
  for:
  - notes
- id: owner-code
  code: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: empty
  says: the owner is a plain account with no code at the block
  for:
  - notes
- id: owner-gate-revert
  call: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  fn: updateOrderSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa7'
  says: a non-owner calling the signer setter reverts with OwnableUnauthorizedAccount
  for:
  - what
- id: owner-gate-ok
  call: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  data: '0xc5e0e0cf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: ''
  says: the owner calling the signer setter succeeds (eth_call, nothing stored)
  for:
  - action
  - justification
  - what
- id: setter-slot
  bytecode: '0xc6cd2a94dc631b57690af948e2bfae5ad115507e'
  has: '0x6001600160a01b03191617600855'
  says: the setter clears the old value's bits and stores storage slot 8
  for:
  - action
  - what
- id: setter-event
  bytecode: '0xc6cd2a94dc631b57690af948e2bfae5ad115507e'
  has: '0x7fd0eaca066dcad6475231b378a5902742964eff4c8a1f2d85a094fb173cf3edc291a1'
  says: the setter emits the event the registries list as UpdateOrderSigner(address,address)
  for:
  - notes
- id: ecrecover-site
  bytecode: '0xc6cd2a94dc631b57690af948e2bfae5ad115507e'
  has: '0x60015afa15'
  says: the single recovery call pushes the precompile address 0x01, all remaining gas, and branches on failure
  for:
  - evidence-1
  - what
- id: sig-compare
  bytecode: '0xc6cd2a94dc631b57690af948e2bfae5ad115507e'
  has: '0x6008546001600160a01b0391821691160361312257'
  says: the ERC-1271 check loads storage slot 8 and jumps to the invalid branch when the recovered address differs
  for:
  - evidence-1
  - what
- id: sig-magic
  bytecode: '0xc6cd2a94dc631b57690af948e2bfae5ad115507e'
  has: '0x6020630b135d3f60e11b'
  says: the matching branch builds the ERC-1271 approval value 0x1626ba7e
  for:
  - what
- id: sig-wrong-key
  call: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  data: '0x1626ba7ef7e6bac255df8ea84ac42d64e834487f43a0e2bbf1b68ec5769d893556b29c82000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411094e90c52b0e53044a3da4f6bcec27ee52e6a4807e86688e6644357e540ca9768b8e16490545b079d26cd0e50fb97c9c3f12889f8489b5b9c7380141d1232781c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a well-formed signature by another key recovers and returns the invalid value, so the comparison runs
  for:
  - what
- id: sig-zero-recovered
  call: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  data: '0x1626ba7ef7e6bac255df8ea84ac42d64e834487f43a0e2bbf1b68ec5769d893556b29c82000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411094e90c52b0e53044a3da4f6bcec27ee52e6a4807e86688e6644357e540ca9768b8e16490545b079d26cd0e50fb97c9c3f12889f8489b5b9c7380141d1232782300000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: when the recovery yields no address (the path the change takes for a signer with real code) the call reverts
    ECDSAInvalidSignature
  for:
  - justification
  - what
- id: vault-ptr
  call: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  fn: vault()(address)
  is: '0x60f898c1f546610b65e805902a51cbadd586a36e'
  says: the strategy's state names 0x60F898c1F546610b65e805902A51cbAdd586a36E as its vault
  for:
  - project
  - what
- id: cian-name
  call: '0x60f898c1f546610b65e805902a51cbadd586a36e'
  fn: name()(string)
  is: CIAN Yield Layer USDC
  says: the vault token's own name is CIAN Yield Layer USDC
  for:
  - project
  - what
- id: vault-empty
  call: '0x60f898c1f546610b65e805902a51cbadd586a36e'
  fn: totalAssets()(uint256)
  is: 0
  says: the vault reported no assets at the block
  for:
  - what
- id: strategy-empty
  call: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  fn: getNetAssets()(uint256)
  is: 0
  says: the strategy reported no net assets at the block
  for:
  - notes
- id: rebalancer-ptr
  call: '0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0'
  fn: rebalancer()(address)
  is: '0xb6e482c3f39d26bad13fb36347a823c45333f24c'
  says: the strategy's state names 0xb6e482c3f39d26bad13Fb36347a823c45333f24C as its rebalancer
  for:
  - evidence-2
- id: signer-operator
  call: '0xb6e482c3f39d26bad13fb36347a823c45333f24c'
  fn: operators(address)(bool)
  args:
  - '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  is: true
  says: the stored signer's address is on the manager's operator whitelist
  for:
  - evidence-2
- id: tx-manager
  tx: '0x95d28253639d93c348c0c068c68ad57c60963d0bcf648b4821285de8711e9895'
  to: '0xb6e482c3f39d26bad13fb36347a823c45333f24c'
  ok: true
  says: the manager recorded a successful multicall in block 26,425,020
  for:
  - evidence-3
- id: team-author
  source: '0xb6e482c3f39d26bad13fb36347a823c45333f24c'
  file: src/main/Manager.sol
  line: 10
  has: '@author Naturelab'
  says: the manager's verified source is authored by Naturelab
  for:
  - notes
- id: market-name
  call: '0xafb7d6d1e9bca5b675adc9b4f52f0cdfddec9654'
  fn: name()(string)
  is: PLP Strata Senior USDe 2APR2026
  says: the strategy's market is the PLP Strata Senior USDe 2APR2026 pool
  for:
  - notes
- id: admin-owner
  call: '0xb9c31f4ca27da5a24fc52ddba79fffd278a371f3'
  fn: owner()(address)
  is: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  says: the proxy admin is owned by the same EOA as the strategy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9b9caf8c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CIAN Yield Layer approval proxy (bytecode evidence, card stays a candidate; implementation 0xc6cd2a94
    behind the EIP-1967 slot): the only signature surface is isValidSignature, which recovers with the code''s single
    all-gas ecrecover and approves only the stored orderSigner in slot 8 — an ERC-1271-shaped check that recovers
    inside the contract, so an account with real code gets no ask-back and the approval reverts ECDSAInvalidSignature
    once the key''s account takes real code. The key (0x994Cc8, a plain account with 7,238 transactions) is replaceable
    only by the owner-gated updateOrderSigner, and the owner is a demonstrably live EOA (1,815 transactions). Re-rated
    LOW to INFORMATIONAL: PQ-17 migration notice — the key holder must rotate before that account takes real code;
    an EIP-7702 delegation keeps working. State: 0 ETH; the vault it serves reported zero totalAssets and totalSupply
    at the block, so nothing user-held sits behind the notice today (stated). Open questions kept: the consumer
    of the approval (nothing traced at this address; no related contract holds the selector) and the study''s second
    same-code address, unnamed without log scans. Author and refuter agree (the refuter independently disassembled
    the implementation and re-ran the decisive calls); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at 0x1936D57: isValidSignature recovers and compares slot 8, a wrong key returns invalid, an unrecoverable sig reverts 0xf645eedf, owner-only updateOrderSigner stores slot 8; no duplicate card."
  claims: "d3a6bab11d57e949cef98f02ff3a61783e6595c9b9bacba86939b6687fd9fef4"
related: []
---

## What happens

The proxy serves a CIAN Yield Layer USDC vault and trusts one signing key stored in its state. Its ERC-1271 check approves only the stored key's address; at the block the vault held no assets. Once the key's account takes real code the approval call fails, until the owner sets another key.

## Evidence

- [Runtime code](https://etherscan.io/address/0x9b9caf8c4bb3f56753bd1a9fd786efc7aa7fbeb0#code): one recovery call, and the ERC-1271 comparison of the recovered address with the stored signer.
- The contract's rebalancer is [a manager contract](https://etherscan.io/address/0xb6e482c3f39d26bad13Fb36347a823c45333f24C#code) whose operator whitelist holds the stored key's address.
- That manager [recorded a successful multicall](https://etherscan.io/tx/0x95d28253639d93c348c0c068c68ad57c60963d0bcf648b4821285de8711e9895) in block 26,425,020.

## Reviewer notes

### Mechanism

The proxy (an OpenZeppelin transparent proxy) delegates to an unverified 22,215-byte implementation whose runtime code holds one ecrecover call (bytes 60015afa15: precompile 0x01 with all remaining gas). Only isValidSignature(bytes32,bytes) reaches it: an OpenZeppelin v5 65-byte-signature recover, then compare bytes 6008546001600160a01b0391821691160361312257 - load slot 8 and jump to the invalid branch when different - and the matching branch returns the ERC-1271 magic (bytes 6020630b135d3f60e11b). Slot 8 is the value orderSigner() returns and updateOrderSigner(address) stores (it clears the slot bits, stores slot 8, emits UpdateOrderSigner(address,address); names from the public signature registries). The setter is owner-only: from another address it reverts OwnableUnauthorizedAccount; from the owner it succeeds. At the block owner 0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553 and signer 0x994cc8ef6ac289d0016dc28e691cf75eae4e776b are plain accounts without code, and the signer is whitelisted on the family's manager (0xb6e482c3, verified source by Naturelab). Under the change, a signer account with real code makes the precompile return empty; the helper then yields the zero address with error 1 and the wrapper reverts ECDSAInvalidSignature - the same path an un-recoverable signature takes today (such a call reverts 0xf645eedf).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No fixed recovery gas: the code's single recovery call pushes its remaining gas, so the fixed-3,000-gas failure does not apply.
- Ruled out: No second recovery path: the precompile-call byte sequence appears once, and the signature-decode helper's only entry point is inside isValidSignature.
- Ruled out: The signer is not asked through its own ERC-1271: this contract recovers the signature itself, so a signer account with real code breaks it.
- Ruled out: Not a fixed signer: the key sits in storage slot 8, the owner-only setter stores it, and owner and signer are live accounts without code.
- Ruled out: No replay to cite: the study's tables list none for this family, and the traced transactions recovered nothing at this address.
- Ruled out: The study counts a second address with this code; it could not be identified without log scans, and this card covers only the proxy read here.
- Ruled out: An EIP-7702 delegation at the signer keeps signing under the change, and the signer holds none at the block.

### Questions

- Which contract or service consumes this contract's ERC-1271 approval: nothing recovered here in the traced transactions, no related contract's code held the ERC-1271 selector or this address, and the review could not read logs or traces.
- Has this address ever held unpriced tokens (no token list was read; the priced-token read found none).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
