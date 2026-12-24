---
id: k1meevalidator-0000000002d3-rotate-signer-before-migrating
format: 2
title: Smart account owners must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; each smart account can set a new owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000002d3cc5642a748b6783f32c032616e03'
  name: K1MeeValidator
  code: verified
  code_url: https://etherscan.io/address/0x0000000002d3cc5642a748b6783f32c032616e03#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 250
impact: liveness
action: Set a new owner key with transferOwnership before the current owner's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/lib/util/EcdsaHelperLib.sol
  lines:
  - 34
  - 35
  has: tryRecover(signature) == expectedSigner
  says: the recovered address must equal the expected owner, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 278
  - 281
  has: 'return owner == address(0) ? smartAccount : owner;'
  says: the expected owner is the stored owner, or the account itself when none is stored
  for:
  - justification
  - what
- id: uop
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 176
  has: address owner = getOwner(userOp.sender);
  says: user operations are checked against the account's owner
  for:
  - what
- id: rotate
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 112
  - 118
  has: smartAccountOwners[msg.sender] = newOwner;
  says: each smart account can replace its own owner
  for:
  - action
  - evidence-2
  - justification
- id: eoa
  source: '0x0000000002d3cc5642a748b6783f32c032616e03'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 359
  - 366
  has: return (size > 0) && (size != 23);
  says: a new owner with real code is refused, an EIP-7702 delegation is allowed
  for:
  - evidence-2
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  tx: '0x873fc28ae0b2d6c72d4a418e6cd763b169cc014647b4eb312568bd0df00d15c9'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: "an operation of account 0xf6476d23..., validated by this module, went through EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32616e03-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: validateUserOp (lines 168-195) reads getOwner(userOp.sender), which returns the stored owner
    or the account itself (lines 278-281), and every mode ends in EcdsaHelperLib.isValidSignature, which compares
    tryRecover of the hash and of its eth-signed form with that owner (EcdsaHelperLib lines 34-35). isValidSignatureWithSender
    does the same through getOwner(msg.sender). transferOwnership (lines 112-118) lets the calling smart account
    set a new owner, refusing an address with real code but allowing a 23-byte EIP-7702 delegation (lines 359-366).
    The recovery forwards all gas. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checked source lines (ECDSA-only comparison with the stored or default owner, owner rotation by each account, code-size guard allowing 7702 delegations); it breaks only if an owner migrates, so PQ-17 migration-notice INFORMATIONAL with a rotate action is right."
  claims: "4de9f03118e55d20aa69dfa5b3f228ba49344fab9e98357248009d84763768e7"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accounts that stored an owner key stop: the module's recovery runs before any code of the owner, so no vouch; accounts that are their own owners keep working, their code runs first and can vouch"
  claims: "6c0961d1972443403c134f459adea9886a06742d59c772cbd3e5fab86507bc12"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "57469e901fd692cd6988f71e639d5244d1b3890efc37454055f26cc2a52be919"
related: []
---

## What happens

This validator approves a smart account's operations and signed messages when the account's owner key signs them with ECDSA. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches. The account can also set a new owner.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0000000002d3cc5642a748b6783f32c032616e03#code) compares the ECDSA-recovered address with the expected owner and asks no ERC-1271.
- [transferOwnership](https://etherscan.io/address/0x0000000002d3cc5642a748b6783f32c032616e03#code) lets each smart account store a new owner that has no real code.

## Reviewer notes

### Mechanism

validateUserOp (lines 168-195) reads getOwner(userOp.sender), which returns the stored owner or the account itself (lines 278-281), and every mode ends in EcdsaHelperLib.isValidSignature, which compares tryRecover of the hash and of its eth-signed form with that owner (EcdsaHelperLib lines 34-35). isValidSignatureWithSender does the same through getOwner(msg.sender). transferOwnership (lines 112-118) lets the calling smart account set a new owner, refusing an address with real code but allowing a 23-byte EIP-7702 delegation (lines 359-366). The recovery forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: none, the check is ECDSA only (EcdsaHelperLib lines 34-35).
- Ruled out: a fixed gas amount: solady tryRecover forwards gas() to the precompile.
- Ruled out: a replay of tx 0xf39209fd... reverts both with real code and with a delegation at the signer, inside a Nexus account; not cited because the delegated run fails too and the cause is not isolated here.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
