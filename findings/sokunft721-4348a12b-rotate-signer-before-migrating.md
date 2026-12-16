---
id: sokunft721-4348a12b-rotate-signer-before-migrating
format: 2
title: NFT mint signer must change keys before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting by signature stops only if the owner's account moves to real code; the owner can hand the
  role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  name: SokuNFT721
  code: verified
  code_url: https://etherscan.io/address/0x4348a12b5e4051573b1c4807c62089ee33c6560a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe25b1e128c143fecf49352b6df0e2b71ed08f122'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership to a new key with transferOwnership before the owner's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  file: contracts/SokuNFT721.sol
  lines:
  - 185
  - 199
  has: owner ==
  says: verifySign requires the address recovered by ecrecover to equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  file: contracts/SokuNFT721.sol
  line: 183
  has: abi.encodePacked(this, caller, _tokenURI, sign.nonce)
  says: the signed hash covers this contract, the caller, the token URI and the nonce
  for:
  - what
- id: callerfn
  source: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  file: contracts/SokuNFT721.sol
  line: 107
  has: verifySign(_tokenURI, msg.sender, sign);
  says: mint checks the owner's signature for the caller before minting
  for:
  - justification
  - what
- id: xfer
  source: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  file: contracts/SokuNFT721.sol
  lines:
  - 74
  - 88
  has: owner = newOwner;
  says: transferOwnership, gated by ADMIN_ROLE, sets a new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  fn: owner()(address)
  args: []
  is: '0xe25b1e128c143fecf49352b6df0e2b71ed08f122'
  says: the owner whose signature mint accepts
  for:
  - action
  - evidence-2
- id: role
  call: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e5f524f4c4500000000000000000000000000000000000000000000'
  - '0xe25b1e128c143fecf49352b6df0e2b71ed08f122'
  is: 'true'
  says: the owner holds ADMIN_ROLE
  for:
  - evidence-2
- id: ownercode
  code: '0xe25b1e128c143fecf49352b6df0e2b71ed08f122'
  is: empty
  says: the owner's account has no code today
  for:
  - notes
- id: xferok
  call: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  fn: transferOwnership(address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xe25b1e128c143fecf49352b6df0e2b71ed08f122'
  is: 'true'
  says: transferOwnership succeeds from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: xferother
  call: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  fn: transferOwnership(address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: transferOwnership reverts from anyone without ADMIN_ROLE
  for:
  - notes
- id: paused
  call: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: oppaused
  call: '0x9cf4f4fc1294f6eccb19a81d77530b7f7e4c86f0'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the operator contract, which token transfers consult, is not paused
  for:
  - notes
- id: supply
  call: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  fn: totalSupply()(uint256)
  args: []
  is: '5'
  says: five tokens exist
  for:
  - notes
- id: opfn
  source: '0x4348a12b5e4051573b1c4807c62089ee33c6560a'
  file: contracts/SokuNFT721.sol
  line: 121
  has: onlyRole("OPERATOR_ROLE")
  says: mintAndTransfer, which needs no signature, is limited to OPERATOR_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4348a12b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SokuNFT721: public mint accepts a signature only from the stored owner, checked with ecrecover
    alone (verifySign, lines 185-199), with no ERC-1271 path. The owner has no code and can name a new owner with
    transferOwnership. Not paused. A migration notice: LOW re-rated INFORMATIONAL. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: verifySign (SokuNFT721.sol:185-199) requires ecrecover == stored owner; transferOwnership (74-88) is ADMIN_ROLE-gated and the owner holds it; mintAndTransfer (121) is operator-only; no ERC-1271 or timer."
  claims: "e855456faa5b120c248c43fa6a5d749a2cc0329ee94f25703abdaedcb93216e0"
related: []
---

## What happens

Anyone can mint an NFT here with the owner's signature over the caller, token URI and nonce, checked with ECDSA against the stored owner. If the owner's account moves to real code, those signatures stop counting until ownership moves to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [verifySign](https://etherscan.io/address/0x4348a12b5e4051573b1c4807c62089ee33c6560a#code) requires ecrecover of the signed hash to equal the stored owner.
- [transferOwnership](https://etherscan.io/address/0x4348a12b5e4051573b1c4807c62089ee33c6560a#code) lets the admin, today the owner, set a new owner.

## Reviewer notes

### Mechanism

mint (lines 98-114) marks the nonce used and calls verifySign(_tokenURI, msg.sender, sign). verifySign (lines 177-200) hashes this contract, the caller, the URI and the nonce, prefixes the eth_sign header, and requires ecrecover(...) == owner, a storage variable. transferOwnership (lines 74-88), gated by ADMIN_ROLE, revokes the old owner's ADMIN_ROLE, sets owner = newOwner and grants it ADMIN_ROLE. At the block the owner 0xe25b...f122 holds ADMIN_ROLE, has no code and nonce 0 (presumed live); a simulated transferOwnership from it returns true, and from another address reverts. The role check uses msg.sender, so the owner can also call it after its account takes real code. A second mint path, mintAndTransfer (lines 116-132), needs no signature but only OPERATOR_ROLE may call it; the operator 0x9cf4...86f0 is a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for an owner with code: verifySign compares the ecrecover result with owner only (lines 185-199).
- Ruled out: A fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: Closed path: the contract is not paused, the operator contract is not paused, and 5 tokens exist; mint has no window or cap, so the signed path is open.
- Ruled out: Direct path for the same act: mintAndTransfer mints without a signature, but only for OPERATOR_ROLE (a separate contract), not for the caller who holds the owner's signature; so this is not a signed shortcut beside a direct call.
- Ruled out: Rechecked later: each signature is used in the same call that mints, with a one-time nonce; nobody holds it and acts on it before the check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
