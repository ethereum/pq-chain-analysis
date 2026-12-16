---
id: nftify721lock-286e16da-signed-shortcut-lost
format: 2
title: NFTify721 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only if its account takes real code; a direct setApprovalForAll call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  name: NFTify721Lock
  code: verified
  code_url: https://etherscan.io/address/0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434#code
  copies: 2
  family: 3239960875aeb9a684f8f561db0235b1
  upgradeable: 'no'
  admin: '0xdc3bcff35c6b5471b92ec61c164338a5d77593e3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct setApprovalForAll call keeps
  working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  fn: permit(address,address,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  fn: setApprovalForAll(address,bool)
  says: the code has a direct setApprovalForAll function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  file: contracts/collections/ERC721Permit.sol
  line: 85
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  file: contracts/collections/ERC721Permit.sol
  line: 100
  has: (address recoveredAddress, ) = ECDSA.tryRecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  file: contracts/collections/ERC721Permit.sol
  lines:
  - 102
  - 105
  has: recoveredAddress == owner
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: tryRecover calls ecrecover and maps an empty recovery to address(0)
  for:
  - justification
  - what
- id: approve-body
  source: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 136
  - 138
  has: function setApprovalForAll(address operator, bool approved) public virtual override { _setApprovalForAll(_msgSender(),
    operator, approved); }
  says: setApprovalForAll sets the caller's own approvals without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: good
  call: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  data: '0x48613c2800000000000000000000000047fa4351b3957e07e1adec586f7128e9fcd3136b00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bd1d45a0ffce6204b3054a8b286e78a20fcabe835d6aecedcf2f474eae5bcdbd90dd1c7f9f82ea42507686ce453889e66957f43ad8b9aa83ec91152704eaaccc9'
  is: 0x
  says: permit accepts a valid signature by the owner key at the block
  for:
  - notes
- id: bad
  call: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  data: '0x48613c28000000000000000000000000222222222222222222222222222222222222222200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bd1d45a0ffce6204b3054a8b286e78a20fcabe835d6aecedcf2f474eae5bcdbd90dd1c7f9f82ea42507686ce453889e66957f43ad8b9aa83ec91152704eaaccc9'
  reverts_with: 'ERC721WithPermit: invalid permit signature'
  says: permit refuses a signature for another owner
  for:
  - notes
- id: badstub
  call: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  data: '0x48613c28000000000000000000000000222222222222222222222222222222222222222200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bd1d45a0ffce6204b3054a8b286e78a20fcabe835d6aecedcf2f474eae5bcdbd90dd1c7f9f82ea42507686ce453889e66957f43ad8b9aa83ec91152704eaaccc9'
  reverts_with: 'ERC721WithPermit: invalid permit signature'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same refusal with ERC-1271-answering code at the owner
  for:
  - notes
- id: direct
  call: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0x47fa4351b3957e07e1adec586f7128e9fcd3136b'
  override:
    '0x47fa4351b3957e07e1adec586f7128e9fcd3136b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: setApprovalForAll from an account that holds code succeeds
  for:
  - action
  - evidence-2
- id: supply
  call: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  fn: totalSupply()(uint256)
  is: 0
  says: the collection has no tokens at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  fn: name()(string)
  is: NFTify721
  says: the collection's name is NFTify721
  for:
  - what
- id: owner
  call: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  fn: owner()(address)
  is: '0xdc3bcff35c6b5471b92ec61c164338a5d77593e3'
  says: the owner is set
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xdc3bcff35c6b5471b92ec61c164338a5d77593e3'
  is: empty
  bytes: 0
  says: the owner address has no code
  for:
  - what
- id: owner-nonce
  nonce: '0xdc3bcff35c6b5471b92ec61c164338a5d77593e3'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: paused
  call: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  fn: paused()(bool)
  is: false
  says: the collection is not paused
  for:
  - evidence-3
  - what
- id: mint
  source: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  file: contracts/collections/NFTify721Lock.sol
  lines:
  - 102
  - 111
  has: 'NFTify721: only owner or controller'
  says: mint is callable by the owner or controller
  for:
  - evidence-3
  - what
- id: mint-unlocked
  source: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  file: contracts/collections/NFTify721Lock.sol
  lines:
  - 68
  - 70
  has: if (from != address(0))
  says: the per-token lock applies only to transfers, not mints
  for:
  - evidence-3
  - what
- id: no-proxy
  storage: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: all-gas
  bytecode: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  has: 855afa
  says: the precompile call forwards all remaining gas
  for:
  - notes
- id: code
  code: '0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434'
  is: contract
  bytes: 19688
  says: the address holds its own 19,688-byte contract code, not a clone
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-286e16da, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTify721Lock at 0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434: standalone ERC-721 collection (19,688
    bytes, non-proxy, no upgradeTo) whose permit recovers the signer with ECDSA.tryRecover/ecrecover and requires
    recoveredAddress == owner (ERC721Permit.sol lines 85-110); setApprovalForAll sets the caller''s own approvals
    directly. No ERC-1271 selector exists; the ecrecover staticcall forwards all gas. A holder whose account takes
    real code loses permit, while an EIP-7702 delegation keeps working and setApprovalForAll still works. LOW ->
    INFORMATIONAL PQ-19, liveness. totalSupply is 0; owner 0xdc3bcff35c6b5471b92ec61c164338a5d77593e3 has no code
    and nonce 2, paused is false, and the owner can mint; the contract holds no ETH. The refuter agreed with no
    objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the owner, setApprovalForAll sets the caller's approvals directly, no ERC-1271 selector exists, and supply/owner/pause facts match the node."
  claims: "4a9acc190afe3e566f65374b155c2e686679d550df75c995ad3fc29762e6fde0"
related: []
---

## What happens

The NFTify721 collection lets a holder approve a spender with an ECDSA-signed permit or a direct setApprovalForAll call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Total supply is 0 at the block, but the owner can still mint.

## Evidence

- [permit](https://etherscan.io/address/0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [setApprovalForAll](https://etherscan.io/address/0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434#code) sets the caller's own approvals without a signature.
- The [collection](https://etherscan.io/address/0x286e16dad531c9ee6bcba10d4e0d3a8c4e19d434#code) has total supply 0 at the block; its owner is set and mint is not paused.

## Reviewer notes

### Mechanism

permit (contracts/collections/ERC721Permit.sol, line 85) builds the EIP-712 digest from the owner's nonce and recovers the signer on line 100 with ECDSA.tryRecover. That calls ecrecover on ECDSA.sol line 139 and returns address(0) when the precompile returns no address (lines 140-141). The recovered address must equal the owner argument (lines 102-105) before the nonce is incremented and _setApprovalForAll(owner, spender, true) runs on line 109. Under EIP-8151 the precompile returns no address for an account with real code, so permit reverts for any owner other than the zero address; an EIP-7702 delegation still recovers. setApprovalForAll (ERC721.sol, lines 136-138) sets the caller's own approvals directly. Nothing in the code calls the holder's account: neither ERC-1271 selector is in the bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and the permit source has no such branch; a wrong signature reverts the same with ERC-1271-answering code at the owner.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: a fixed gas amount on the recovery: the compiled call to the precompile forwards all remaining gas (GAS before STATICCALL), so nothing fails on activation day.
- Ruled out: a signature checked again later: permit sets the approval in the same call, so no other party acts on the signature before it is checked.
- Ruled out: an unused implementation or retired copy: the address is not a proxy or clone (empty EIP-1967 slot, no upgrade function, its own 19,688-byte code), and it has its own owner and controller set, is not paused, and its owner can mint.
- Ruled out: a closed path: total supply is 0 at the block, but mint is open to the live owner, so a mint can bring holders back.
- Ruled out: other addresses running this code: the row counts one more address; this card is about this address alone, with its state read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
