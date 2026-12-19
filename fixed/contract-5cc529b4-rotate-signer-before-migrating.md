---
id: contract-5cc529b4-rotate-signer-before-migrating
format: 2
title: Deposits stop if the passport signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Deposits keep working unless the signer's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  code: bytecode
  code_url: https://etherscan.io/address/0x5cc529b415c11ded3647c53e9240f9b4733bc51e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1df665c97655b3d35a903788661b9144930258af'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call updateAttestationConfig to install a new passport signer before the current signer's
  account takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  fn: passportSigner()(address)
  is: '0x4b0aa2d64801e9f4170c0e6556f253cdb9fa361f'
  says: the stored passport signer, an address the deposit signature must come from
  for:
  - justification
  - what
- id: signer-slot
  storage: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  slot: 14
  is: '0x4b0aa2d64801e9f4170c0e6556f253cdb9fa361f'
  says: the passport signer sits in storage slot 14
  for:
  - evidence-1
  - what
- id: dep-public
  call: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  fn: depositToAztecPublic(bytes32,uint256,bytes32,(uint256,bytes),(uint256,uint256,uint256,bytes))()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 1000000
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - 1
    - '0xdb0d50070c94a18614dff732c864eb9187f082132e6607631c9abe0e3960405b702810a8f606bbd41b3a63cfd86b5075982113a7ac3a1e25315fa0f8066422691c'
  - - 0
    - 99999999999
    - 1
    - '0xdb0d50070c94a18614dff732c864eb9187f082132e6607631c9abe0e3960405b702810a8f606bbd41b3a63cfd86b5075982113a7ac3a1e25315fa0f8066422691c'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x10504849'
  says: depositToAztecPublic refuses a signature from another key with InvalidPassportSignature
  for:
  - evidence-1
  - what
- id: dep-private
  call: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  fn: depositToAztecPrivate(uint256,bytes32,(uint256,bytes),(uint256,uint256,uint256,bytes))()
  args:
  - 1000000
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - 1
    - '0xdb0d50070c94a18614dff732c864eb9187f082132e6607631c9abe0e3960405b702810a8f606bbd41b3a63cfd86b5075982113a7ac3a1e25315fa0f8066422691c'
  - - 0
    - 99999999999
    - 1
    - '0xdb0d50070c94a18614dff732c864eb9187f082132e6607631c9abe0e3960405b702810a8f606bbd41b3a63cfd86b5075982113a7ac3a1e25315fa0f8066422691c'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x10504849'
  says: depositToAztecPrivate refuses a signature from another key with InvalidPassportSignature
  for:
  - evidence-1
  - what
- id: usdc
  call: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  fn: underlying()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the token it bridges is USDC
  for:
  - what
- id: cmp
  bytecode: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  has: 600e612277565b610386565b91610386565b14
  says: the code loads storage slot 14 and compares it by EQ with a value computed earlier (the recovered address)
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  has: 9060015afa
  says: the one call to precompile 1 (ecrecover) forwards all gas, no fixed amount
  for:
  - what
- id: setter
  selector: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  fn: updateAttestationConfig(address,uint256,uint256,address)
  says: the function that replaces the attestation keys exists
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonowner
  call: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  fn: updateAttestationConfig(address,uint256,uint256,address)()
  args:
  - '0x848cA7Bd8b9B25FC0156DEF9380FFB9a7916686d'
  - 1
  - 2
  - '0x4b0aA2D64801e9f4170c0e6556f253cdB9FA361F'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: another caller is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x5cc529b415c11ded3647c53e9240f9b4733bc51e'
  fn: owner()(address)
  is: '0x1df665c97655b3d35a903788661b9144930258af'
  says: the owner who may call the setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x1df665c97655b3d35a903788661b9144930258af'
  min: 1
  says: the owner has sent transactions, so it is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5cc529b415C11DeD3647c53e9240f9b4733bC51e'
  is: 525000
  says: the contract holds 0.525 USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified USDC bridge to Aztec (direct deposit functions depositToAztecPublic and depositToAztecPrivate
    revert InvalidPassportSignature for a signature from another key; the passport check recovers with ecrecover,
    all gas forwarded, and compares by EQ with passportSigner in slot 14, a plain account with nonce 0; the owner,
    a plain account with 36 transactions, replaces it with updateAttestationConfig (onlyOwner); holds about 0.5
    USDC): INFORMATIONAL PQ-17 notice, candidate (unverified, bytecode; the slot-14 write and compare are read from
    offsets, not executed with a valid signature). Refuter unsure, no sentence false: the card says deposits need
    a passport signature from the stored key (not ''only''); a second stored key, humanIdAttester in slot 11 (clean-hands),
    may also gate deposits and the forwarder variants were not traced: both are open questions on the card; dormancy
    is in the header (0 transactions in 90 days). whose null.'
related: []
---

## What happens

The direct deposit functions of this USDC bridge need a passport signature from one stored key. If that key's account takes real code, its signatures stop counting and deposits fail until the owner replaces it. An EIP-7702 delegation keeps working. It holds about 0.5 USDC.

## Evidence

- [The contract](https://etherscan.io/address/0x5cc529b415c11ded3647c53e9240f9b4733bc51e#code) refuses a deposit signed by another key (InvalidPassportSignature) and compares the recovered signer with a stored key.
- [Its owner](https://etherscan.io/address/0x1df665c97655b3d35a903788661b9144930258af) is an account that has sent 36 transactions and can call updateAttestationConfig; others are refused.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode (disassembly, not the decompiler). The only call to the ecrecover precompile (offset 19468, all gas forwarded, no fixed amount) sits in an ECDSA recover helper. The passport check hashes the arguments with the contract address, recovers, and compares by EQ with storage slot 14 (offsets 17439-17466), the value passportSigner() returns. The direct deposit functions revert InvalidPassportSignature (0x10504849) on a signature from another key. updateAttestationConfig (selector 0xac1d201b, onlyOwner: OwnableUnauthorizedAccount 0x118cdaa7 for others) writes slots 11-14 (offsets 11747-11757 store slot 14). The same function family also compares a second recovered signature with slot 11 (humanIdAttester, verifyCleanHandsSignature). Owner is a plain account (nonce 36), no pending owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: the only recovery helper has no code-size branch or call to the signer; one precompile call in the whole code.
- Ruled out: fixed gas: the ecrecover call is GAS-forwarded (60 01 5a fa), so no PQ-14 finding.
- Ruled out: signer already contract: passportSigner is an account with no code and nonce 0 at the block.
- Ruled out: owner dead or unset: owner is a live account with 36 transactions; pendingOwner is zero.
- Ruled out: withdraw path: the withdraw(address,uint256,bool,uint256,uint256,bytes32[]) selector exists; not read whether it checks a signature, and the contract holds only ~0.5 USDC.
- Ruled out: the trusted-forwarder deposit variants (depositToAztec*For) revert NotTrustedForwarder (0xaa41dc9f) for an unlisted caller; whether any forwarder is listed needs logs.
- Ruled out: no call to this address in the 90 days to the block (study data), not backed by a check.

### Questions

- Source is unverified: the write to slot 14 by updateAttestationConfig and the EQ with slot 14 are read from bytecode offsets, not executed with a valid signature. A verified source or a fork replay with the signer key would settle it.
- Does a deposit also require the clean-hands signature (slot 11, humanIdAttester)? The passport check fails first, so not tested; if yes, the action should name that key too.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
