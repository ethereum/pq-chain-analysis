---
id: klasterecdsamodule-e14f96a1-rotate-signer-before-migrating
format: 2
title: Smart account owners must rotate their key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner moves to real code, and the smart account can name a new owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe14f96a121e7694a1e74700265ae373750179b11'
  name: KlasterEcdsaModule
  code: verified
  code_url: https://etherscan.io/address/0xe14f96a121e7694a1e74700265ae373750179b11#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership from the smart account to a new key with no code before moving the owner's account
  to real code.
evidence_level: source
checks:
- id: code
  code: '0xe14f96a121e7694a1e74700265ae373750179b11'
  is: contract
  says: the module's code is deployed at the address
  for:
  - notes
- id: name
  call: '0xe14f96a121e7694a1e74700265ae373750179b11'
  fn: NAME()(string)
  is: Klaster ECDSA Module
  says: the module names itself Klaster ECDSA Module on chain
  for:
  - notes
- id: owner
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  line: 1491
  has: address expectedSigner = _smartAccountOwners[smartAccount];
  says: the expected signer is the owner stored for the smart account
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  line: 1496
  has: address recovered = (dataHash.toEthSignedMessageHash()).recover(
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  line: 1499
  has: if (expectedSigner == recovered) {
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: userop
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  line: 1408
  has: if (!_verifySignature(iTxHash, userEcdsaSignature, userOp.sender)) {
  says: user operations of the smart account are validated by the owner's signature
  for:
  - what
- id: erc1271
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  line: 1448
  has: if (_verifySignature(dataHash, moduleSignature, smartAccount)) {
  says: the smart account's signed messages are validated by the same owner check
  for:
  - what
- id: ecrecover
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  line: 867
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all gas
  for:
  - what
- id: zero-revert
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  lines:
  - 868
  - 870
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature
  for:
  - what
- id: rotate
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  lines:
  - 1321
  - 1325
  has: _transferOwnership(msg.sender, owner);
  says: the smart account, as caller, replaces its own owner
  for:
  - action
  - evidence-2
  - justification
- id: eoa-only
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  line: 1322
  has: if (_isSmartContract(owner)) revert NotEOA(owner);
  says: a new owner with code is refused
  for:
  - action
  - evidence-2
- id: extcodesize
  source: '0xe14f96a121e7694a1e74700265ae373750179b11'
  file: KlasterEcdsaModule.sol
  line: 1516
  has: size := extcodesize(account)
  says: any code at the address counts as a contract
  for:
  - action
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  selector: '0xe14f96a121e7694a1e74700265ae373750179b11'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32)
  says: "validateUserOp takes the operation format of EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e14f96a1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KlasterEcdsaModule, a smart-account validation module that checks each account''s signatures
    with ECDSA against one stored owner key per account; if that owner''s account takes real code its signatures
    stop counting. The smart account can replace the owner with transferOwnership first (both setters refuse an
    address with code). PQ-17 migration notice, re-rated from LOW to INFORMATIONAL; impact liveness, since which
    accounts use the module cannot be read without registration events. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (1491-1507) compares the ECDSA-recovered address with _smartAccountOwners; transferOwnership (1321-1325) lets the account set a new code-free owner first"
  claims: "b2ffc2a32ea1db275cdd9fa415e6446e571ee396864965661fb91efd3c07d119"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "aab46722721fb9942683a6b6bb101df9c60c584c90f5ab31aa5b4310eb142090"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "5d930109aefac48e15a69557dd78577ff3549ff51d9401a015abcfc3868cb79b"
related: []
---

## What happens

This module lets each smart account that enables it act on signatures from one owner key it stores for that account, checked with ECDSA. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [verified source](https://etherscan.io/address/0xe14f96a121e7694a1e74700265ae373750179b11#code) recovers each signature with ECDSA and compares it with the owner stored for the smart account.
- [transferOwnership](https://etherscan.io/address/0xe14f96a121e7694a1e74700265ae373750179b11#code) lets the smart account set a new owner, which must be an address with no code.

## Reviewer notes

### Mechanism

validateUserOp (lines 1382-1418) checks a Merkle proof of the user operation against an iTxHash, then _verifySignature(iTxHash, sig, userOp.sender). isValidSignature (1427-1433) and isValidSignatureForAddress (1443-1452) call the same function. _verifySignature (1486-1507) reads the owner stored for the smart account in _smartAccountOwners, recovers the signature with OpenZeppelin ECDSA over the personal_sign hash, then over the raw hash, and accepts when either equals the owner. OpenZeppelin tryRecover (844-873) reverts on a zero result, so under EIP-8151 an owner with real code is refused (the call reverts). initForSmartAccount (1306-1314) sets the first owner; transferOwnership (1321-1325) and renounceOwnership (1331-1333) let msg.sender, the smart account, replace or clear its own owner. Both setters refuse an address with any code (extcodesize, 1513-1519), which also refuses an account that already has an EIP-7702 delegation as a new owner; an owner that gets a delegation after being set keeps signing. Each account rotates its own key; nobody else can do it for it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _verifySignature (1486-1507) has none, and the setters refuse owners with code (1311, 1322).
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover (867), which forwards all available gas.
- Ruled out: an admin or upgrade path: the module has no owner or admin of its own and is not a proxy; each smart account manages only its own entry.
- Ruled out: funds-locked impact: whether a smart account whose owner migrates unprepared has another validation module could not be read, since the module emits no event when an account registers (initForSmartAccount has no emit) and the accounts using it are not listed on chain; impact is left at liveness.
- Ruled out: a gas-limit failure under EIP-8151 alone (two recoveries per validation inside a signed ERC-4337 verification limit): the dossier lists no replay and no transaction called the address in the 90 days to the block, so none was established.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
