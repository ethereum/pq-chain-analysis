---
id: k1meevalidator-00000002-rotate-signer-before-migrating
format: 2
title: Smart account owners must rotate their key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000002987de8e966e1202534f018b028384eac'
  name: K1MeeValidator
  project: biconomy
  code: verified
  code_url: https://etherscan.io/address/0x00000002987de8e966e1202534f018b028384eac#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new owner key with transferOwnership from the smart account before moving the old owner's account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: contracts/lib/util/EcdsaLib.sol
  lines:
  - 14
  - 18
  has: hash.tryRecover(signature) == expectedSigner
  says: a signature counts only when ECDSA recovery gives the expected owner, else the check returns false
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gas-fwd
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 188
  - 191
  has: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
  says: the recovery forwards all gas to the precompile and reads an empty answer as no address
  for:
  - notes
- id: owner-stored
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: contracts/validators/K1MeeValidator.sol
  line: 53
  has: mapping(address => address) public smartAccountOwners;
  says: one owner address is stored for each smart account
  for:
  - evidence-1
  - what
- id: uop-owner
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: contracts/validators/K1MeeValidator.sol
  line: 176
  has: address owner = getOwner(userOp.sender);
  says: a user operation is checked against the owner recorded for its account
  for:
  - what
- id: owner-default
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 273
  - 275
  has: 'return owner == address(0) ? smartAccount : owner;'
  says: the expected owner is the stored owner, or the account itself when none is stored
  for:
  - notes
- id: rotate
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 112
  - 118
  has: smartAccountOwners[msg.sender] = newOwner;
  says: the calling smart account replaces its own owner key, with the only guards on the new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: install
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 88
  - 96
  has: smartAccountOwners[msg.sender] = newOwner;
  says: the owner is written when the account installs the module
  for:
  - what
- id: owner-no-code
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 354
  - 360
  has: return (size > 0) && (size != 23);
  says: a key is accepted only without code or with a 23-byte EIP-7702 delegation; real code is refused
  for:
  - action
  - evidence-3
- id: eip1271
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: contracts/validators/K1MeeValidator.sol
  line: 377
  has: isValidSig = EcdsaLib.isValidSignature(getOwner(msg.sender), hash, signature);
  says: the module's own signed-message answer uses the same ECDSA comparison with the owner
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; a 7702
    delegation is permitted
  for:
  - action
  - evidence-3
  - justification
  - what
- id: project
  source: '0x00000002987de8e966e1202534f018b028384eac'
  file: contracts/lib/fusion/TxValidatorLib.sol
  line: 21
  has: https://docs.biconomy.io/explained/eoa#fusion-module
  says: the verified source points at Biconomy's own documentation for this module's fusion design
  for:
  - project
- id: name
  call: '0x00000002987de8e966e1202534f018b028384eac'
  fn: name()(string)
  is: K1MeeValidator
  says: the deployed contract names itself K1MeeValidator at the block
  for:
  - notes
- id: version
  call: '0x00000002987de8e966e1202534f018b028384eac'
  fn: version()(string)
  is: 1.0.5
  says: the deployed code reports version 1.0.5 at the block
  for:
  - notes
- id: "entrypoint"
  logs: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  topic: "0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f"
  topics: [null, "0x0000000000000000000000008bbf6eb03d89527bbe2539f25a88f22284e48df1"]
  from: 24031045
  to: 24031045
  min: 1
  says: "EntryPoint v0.7 ran an operation of an account that uses it"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000002, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-180, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to rotate-signer-before-migrating (PQ-17 migration notice, INFORMATIONAL, unfixed no-vouch):
    Biconomy''s K1MeeValidator v1.0.5 accepts an account''s operations only when the signature recovers the owner
    key stored for that account, and the account itself can replace that key with its own transferOwnership call,
    so the census''s fixed-signer framing was wrong and the code''s own root issue is the rotate one - the owner
    rotates before its account takes real code (an EIP-7702 delegation keeps working). unfixed no-vouch stands,
    as on the confirmed v1.2.0 sibling card 0x1cdae7dc: in a bundled userOp the signer is not the sender and its
    code never runs before the recovery. The refuter agreed on all 13 parts after re-running the source lines and
    the name/version reads; use is not shown and whose stays empty, so the card stays a candidate.'
- who: "reader-180"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: the verified source compares the recovery with the owner stored per account in every mode, the calling account alone replaces that key with guards only on the new key, the recovery forwards all gas and reads an empty answer as no address, and no path asks an owner that has real code through ERC-1271, so the rotation notice and the no-vouch reason hold."
  claims: "255074002c3c4379d50d12297a2def739891ee34700813ab0dcee8c1c529ddde"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "561f0946232e07d713e975c887a11216673ba3d78c342a6d4d961cf717843039"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rotate and entrypoint show the owner can bundle its own operation on EntryPoint v0.7, so its wallet runs first and vouches: covered"
  claims: "561f0946232e07d713e975c887a11216673ba3d78c342a6d4d961cf717843039"
related: []
---

## What happens

This validator accepts an operation only when its signature recovers the account's stored owner. transferOwnership replaces that key. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- A signature counts only when ECDSA recovery returns the account's stored owner ([EcdsaLib.sol](https://etherscan.io/address/0x00000002987de8e966e1202534f018b028384eac#code)).
- The smart account itself replaces its owner key with transferOwnership ([K1MeeValidator.sol](https://etherscan.io/address/0x00000002987de8e966e1202534f018b028384eac#code)).
- Keys are accepted only without code or with an EIP-7702 delegation, which keeps recovering ([K1MeeValidator.sol](https://etherscan.io/address/0x00000002987de8e966e1202534f018b028384eac#code)).

## Reviewer notes

### Mechanism

validateUserOp (K1MeeValidator.sol 168-195) reads owner = getOwner(userOp.sender) (line 176); getOwner returns smartAccountOwners[sender], or the sender itself when that entry is zero (273-276). Every mode ends in EcdsaLib.isValidSignature (14-18): Solady's tryRecover of the hash, then of its eth_sign form, must equal that owner, else false. No path asks an owner that has code for an ERC-1271 signature; the module's own signed-message answer (line 377) uses the same comparison. The owner is written by onInstall (88-96) and replaced by transferOwnership (112-118), which sets smartAccountOwners[msg.sender] for the calling account; the only guards are on the new owner, which must be nonzero and hold no code beyond a 23-byte EIP-7702 delegation at set time (354-361). Solady's tryRecover forwards all gas to the precompile and reads an empty return as no address, so no fixed gas amount fails here. Under EIP-8151 a recovery for an owner whose account has real code returns nothing, so every mode fails for that owner until the key is replaced, and the replacement itself needs a signature from the current owner. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the call is Solady's staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20) with no literal gas, so no fixed-gas break exists on this code.
- Ruled out: An ERC-1271 answer for an owner that has code: no mode calls the owner; each compares an ECDSA recovery with it (EcdsaLib 14-18, K1MeeValidator 377).
- Ruled out: The getOwner fallback (the account itself) adds no loss: an account with real code cannot sign for itself, and an EIP-7702 delegation still recovers.
- Ruled out: validateSignatureWithData (255-266) checks an owner passed in calldata, not the stored one, and decides no account operation.
- Ruled out: Whether any account has installed this module at the block is not shown here: the contract emits no events, the owner mapping is the only record, and this dossier holds no traced transactions, call counts or copies for the address; the notice describes the code, as stored-signer notices are filed.
- Ruled out: The same validator's other mainnet deployments have their own cards; the explorer's creation records name the same creator for this address and the confirmed v1.2.0 deployment, and this code reports version 1.0.5, so this card is this address's alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
