---
id: k1meevalidator-0000b1c0-rotate-signer-before-migrating
format: 2
title: Biconomy account owners must rotate their key before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an owner's account takes real code; the smart account can set a new owner key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  name: K1MeeValidator
  label: 'Biconomy: MEE K1 Validator v1.1.0 (MEE v2.2.3/v2.2.2)'
  code: verified
  code_url: https://etherscan.io/address/0x0000b1c0790e5a28293276c320d2b95d651dbad6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
unfixed: no-vouch
action: Tell account owners to set a new owner key with transferOwnership before their own account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 44
  has: contract K1MeeValidator is IValidator, IStatelessValidator, ERC7739Validator {
  says: the verified source names the contract at this address K1MeeValidator
  for:
  - name
- id: recover
  source: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  file: contracts/lib/util/EcdsaHelperLib.sol
  lines:
  - 34
  - 35
  has: if (hash.tryRecover(signature) == expectedSigner) return true;
  says: a signature is accepted only when the ECDSA-recovered address equals the expected owner
  for:
  - evidence-1
  - justification
  - what
- id: getowner
  source: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 278
  - 281
  has: 'return owner == address(0) ? smartAccount : owner;'
  says: the owner is the stored key, or the account itself when none is stored
  for:
  - evidence-1
  - justification
  - what
- id: useropowner
  source: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 176
  has: address owner = getOwner(userOp.sender);
  says: user operations are checked against the account's owner
  for:
  - what
- id: noflow
  source: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  file: contracts/lib/stx-validator/validation-modes/NoMeeFlowLib.sol
  line: 24
  has: EcdsaHelperLib.isValidSignature(expectedSigner, userOpHash, parsedSignature)
  says: the plain user operation mode uses the ECDSA check
  for:
  - what
- id: mapping
  source: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 53
  has: mapping(address => address) public smartAccountOwners;
  says: each smart account has its own owner key
  for:
  - whose
- id: transfer
  source: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 112
  - 118
  has: smartAccountOwners[msg.sender] = newOwner;
  says: the calling account replaces its own owner key
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: noteoa
  source: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 365
  has: return (size > 0) && (size != 23);
  says: a new owner with real code is refused; a 23-byte EIP-7702 delegation is allowed
  for:
  - action
  - evidence-2
  - what
- id: owner-a
  call: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  fn: getOwner(address)(address)
  args:
  - '0x6c01af43005434a4ecd9de5433657ee63aafd378'
  is: '0x6c01af43005434a4ecd9de5433657ee63aafd378'
  says: an account seen recovering here is its own owner at the block
  for:
  - what
- id: owner-b
  call: '0x0000b1c0790e5a28293276c320d2b95d651dbad6'
  fn: getOwner(address)(address)
  args:
  - '0xfc17c0e78c3a9dda7de3898fe2826c94c1a60fef'
  is: '0xfc17c0e78c3a9dda7de3898fe2826c94c1a60fef'
  says: a second account seen recovering here is its own owner at the block
  for:
  - what
- id: deleg-a
  code: '0x6c01af43005434a4ecd9de5433657ee63aafd378'
  is: delegation
  target: '0x0000b1c01cb3b5770d8806f0d214d50131a08a5b'
  says: that account is an EIP-7702 delegated EOA
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-0000b1c0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; K1MeeValidator accepts an account''s ops only when ECDSA recovers
    its owner; the account can replace the owner (transferOwnership) first. Live: two 7702-delegated accounts use
    it. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recovered address compared with getOwner (falls back to the account); transferOwnership by the account; two live 7702 accounts use it"
  claims: "8883da8f626ab499c6fbbd0e6944957e0f69393057cdf9970bda75812acb24b0"
- who: "parithosh:01a257b2-5f1e, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recovered address compared with getOwner (falls back to the account); transferOwnership by the account; live 7702 accounts use it; name backed by K1MeeValidator.sol line 44"
  claims: "bea93024b2412440aa22172c56c071d1a36fe0dba30fc4b6e4fc62ab26b58e22"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accounts that stored a key stop: the module's recovery runs before any code of the owner, so no vouch; the two self-owned accounts keep working, their own code runs first and can vouch"
  claims: "febc06aaefa08d5b5a765872a74c92e00c5a320b24908477b68fd314bd644c9a"
related: []
---

## What happens

This validator accepts a smart account's operations when an ECDSA signature recovers to its owner: a stored key, or the account itself. An account that stored a key stops when that key's account takes real code: the recovery runs before any code of the owner.

## Evidence

- The [verified code](https://etherscan.io/address/0x0000b1c0790e5a28293276c320d2b95d651dbad6#code) compares the ECDSA-recovered address with getOwner, which falls back to the account itself when no owner is stored.
- [transferOwnership](https://etherscan.io/address/0x0000b1c0790e5a28293276c320d2b95d651dbad6#code), called by the account, replaces its owner but refuses an address with real code; an EIP-7702 delegation is allowed.

## Reviewer notes

### Mechanism

validateUserOp (lines 168-195) reads owner = getOwner(userOp.sender) and passes it to one of four modes (no-MEE, simple, on-chain tx, permit); each calls EcdsaHelperLib.isValidSignature, which accepts only if Solady tryRecover of the hash, or of its EIP-191 form, equals the owner (line 34-35). isValidSignatureWithSender and validateSignatureWithData use the same check. getOwner (lines 278-281) returns smartAccountOwners[account], or the account address itself when that is zero. transferOwnership (lines 112-118) lets msg.sender, the account, store a new owner, refusing zero and any address whose code size is non-zero and not 23 bytes (_isNotEoa, lines 359-366), so an EIP-7702 delegated EOA is allowed and real code is not. Two accounts recovered in recent transactions (0x6c01af43..., 0xfc17c0e7...) have no stored owner at the block, so getOwner returns the account itself; both are EIP-7702 delegations. Under EIP-8151 a delegated owner keeps recovering; an owner that moves to real code recovers nothing and the account's operations through this validator fail until the account sets a new owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: Solady ECDSA calls the precompile with all remaining gas (ECDSA.sol staticcall(gas(), 1, ...)), so nothing breaks with nobody migrating.
- Ruled out: An ERC-1271 path for an owner with code: isValidSignature in EcdsaHelperLib only compares recovered addresses (lines 25-37); the 0x1626ba7e use in ERC7739Validator is the return value and a gas-burn detection call, not a query of the owner.
- Ruled out: An unused address: the dossier counts 21 transactions calling it in the 90 days to the block and 8 recoveries in the trace window, and it is not behind a proxy (no implementation, no copies).
- Ruled out: A rechecked signature (PQ-15): signatures are checked in the same call that uses them (user operations, ERC-1271 answers).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
