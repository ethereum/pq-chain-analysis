---
id: highriselandwithdrawal-9d24480b-fixed-signer
format: 2
title: Highrise land withdrawals stop if the fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The signer is fixed in the code; if its account takes real code, users' withdrawals revert until
  a new deployment.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  name: HighriseLandWithdrawal
  code: verified
  code_url: https://etherscan.io/address/0x9d24480b601124a23c472d0bac69486a74cb616c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new withdrawal contract with a fresh signer and grant it the land minter role before the signer's
  account takes real code.
evidence_level: source
checks:
- id: verify-src
  source: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  file: HighriseLandWithdrawal.sol
  lines:
  - 49
  - 52
  has: _verify(keccak256(data), signature, owner)
  says: withdraw verifies the signature over the data against the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  file: HighriseLandWithdrawal.sol
  lines:
  - 81
  - 87
  has: return data.recover(signature) == account;
  says: _verify compares the recovered address with the account, the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovered address comes from the ecrecover precompile
  for:
  - evidence-3
  - justification
  - what
- id: ecdsa-zero
  source: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  file: ECDSA.sol
  lines:
  - 170
  - 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty ecrecover answer is treated as an invalid signature
  for:
  - evidence-3
  - what
- id: ecdsa-revert
  source: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the call
  for:
  - evidence-3
  - what
- id: owner-immutable
  source: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  file: HighriseLandWithdrawal.sol
  line: 21
  has: address public immutable owner;
  says: the signer is an immutable address fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-ctor
  source: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  file: HighriseLandWithdrawal.sol
  line: 32
  has: owner = msg.sender;
  says: the owner is assigned once in the constructor
  for:
  - action
  - what
- id: sender-src
  source: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  file: HighriseLandWithdrawal.sol
  lines:
  - 53
  - 61
  has: msg.sender == approvedOwner
  says: the user named in the voucher must send the call and receives the mint
  for:
  - evidence-1
  - what
- id: enabled-src
  source: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  file: HighriseLandWithdrawal.sol
  lines:
  - 37
  - 43
  has: withdrawalState == WithdrawalState.ENABLED
  says: withdraw requires the withdrawal state to be enabled
  for:
  - notes
- id: enabled-state
  call: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  fn: withdrawalState()(uint8)
  is: 0
  says: withdrawals are enabled at the block
  for:
  - notes
- id: owner-call
  call: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  fn: owner()(address)
  is: '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
  says: the signer the code compares against is the owner address
  for:
  - notes
- id: owner-code
  code: '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
  is: empty
  says: the signer is an externally owned account with no code at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-proxy
  storage: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the contract is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - action
- id: no-transfer
  selector: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  fn: transferOwnership(address)
  absent: true
  says: the runtime code has no transferOwnership function
  for:
  - notes
- id: no-set-owner
  selector: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  fn: setOwner(address)
  absent: true
  says: the runtime code has no setOwner function
  for:
  - notes
- id: no-1271
  bytecode: '0x9d24480b601124a23c472d0bac69486a74cb616c'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: land-impl
  storage: '0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xddefc6c454cbeac6bbe3dfaa5700d4f506ebf14e'
  says: the land contract is a proxy running the implementation that defines mint
  for:
  - action
  - evidence-2
- id: land-mint
  source: '0xddefc6c454cbeac6bbe3dfaa5700d4f506ebf14e'
  file: HighriseLandV2.sol
  lines:
  - 101
  - 106
  has: onlyRole(MINTER_ROLE)
  says: the land contract mints only for accounts holding its minter role
  for:
  - action
  - evidence-2
- id: minter
  call: '0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x9d24480b601124a23c472d0bac69486a74cb616c'
  is: true
  says: this withdrawal contract holds the land minter role at the block
  for:
  - action
  - evidence-2
- id: owner-minter
  call: '0x8bf3a40ea2337e6e4f6e540680ea6390cb3b4e11'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x7dff0afffcd164f9e2f95973301002d76279d3f7'
  is: false
  says: the signer does not hold the land minter role at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d24480b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: HighriseLandWithdrawal withdraw
    verifies a land voucher against the immutable owner 0x7dff0aff with ECDSA and reverts when recovery returns
    nothing; users send the call and lose the mint if the owner''s account takes real code. No upgrade, owner setter
    or ERC-1271 path; the contract holds the land minter role, so a new deployment with a fresh signer is the fix.
    Withdrawals enabled at the block. Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: withdraw verifies the voucher against the immutable owner and reverts on an empty recovery; the user sends the call and loses the mint; the contract holds the land minter role and has no upgrade or setter; unfixed third-party fits; no other card covers this contract."
  claims: "57d47ce53d2fba5e902684dd92b5c951a7fe2b40fe24f1707eabde820987991d"
related: []
---

## What happens

Users mint land with a voucher signed by the fixed signer. If the signer's account takes real code, recovery returns nothing and withdraw reverts; an EIP-7702 delegation works. The user sends the call, so the signer cannot vouch and warming does not help; users lose the mint until a new contract.

## Evidence

- [The verified source](https://etherscan.io/address/0x9d24480b601124a23c472d0bac69486a74cb616c#code) checks each voucher against the immutable owner and mints the land NFT to the user named in it; the owner has no code.
- [The land contract](https://etherscan.io/address/0x8Bf3A40EA2337e6E4F6E540680eA6390cB3B4E11#code) mints only for its minter role, which this withdrawal contract holds.
- [ECDSA recovery](https://etherscan.io/address/0x9d24480b601124a23c472d0bac69486a74cb616c#code) reverts when ecrecover returns nothing, as it does for an account with real code.

## Reviewer notes

### Mechanism

HighriseLandWithdrawal.sol declares `address public immutable owner` (line 21) and sets `owner = msg.sender` once in the constructor (line 32); only withdraw (45-63), enable (70-73) and disable (75-78) exist, and none writes owner. withdraw is gated by `enabled` (withdrawalState == ENABLED; withdrawalState() returns 0 at the block) and calls `_verify(keccak256(data), signature, owner)` (lines 49-52). `_verify` (81-87) returns `data.recover(signature) == account`: ECDSA.recover (ECDSA.sol 102-106) calls tryRecover, which reads `ecrecover(hash, v, r, s)` (line 169); when ecrecover yields address(0), tryRecover returns InvalidSignature (170-172) and `_throwError` reverts `ECDSA: invalid signature` (line 27). Under EIP-8151 ecrecover returns empty output for an account with real code, so the owner's signature fails and withdraw reverts; an EIP-7702 delegation still recovers. On success, data decodes to (tokenId, approvedOwner), `require(msg.sender == approvedOwner)` (lines 57-60) makes the named user send the call, and `IHighriseLand(landContract).mint(msg.sender, tokenId)` (line 61) mints. The land contract (proxy 0x8bf3..., implementation HighriseLandV2 at 0xddef...) mints only for MINTER_ROLE (HighriseLandV2.sol 101-106), which this withdrawal contract holds at the block. The signer (owner 0x7dff..., no code at the block) never sends this call and cannot vouch in the user's transaction; the key is immutable with no upgrade path, so the amended text does not cover it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: `_verify` calls ECDSA.recover only; the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a setter or upgrade: owner is immutable, set once in the constructor; the EIP-1967 implementation slot is empty; no upgradeTo, transferOwnership or setOwner selector is in the code.
- Ruled out: a closed path: withdrawalState() is 0 (ENABLED) at the block, so withdraw is open.
- Ruled out: key state: owner() is 0x7dff0afffcd164f9e2f95973301002d76279d3f7, an account with no code at the block, which the recovered address is compared with.
- Ruled out: a direct mint path for the signer: the owner does not hold the land contract's MINTER_ROLE at the block.
- Ruled out: an unused implementation: this is the deployed contract, holds the land MINTER_ROLE at the block, and withdrawals are enabled.
- Ruled out: a later check of a relied-on signature: the voucher is checked in the same call that mints the land, so this is a migration notice.
- Ruled out: the amended vouch: the user submits the voucher and sends the call, so the signer's account does not run to vouch; warming changes only the gas cost, not the empty ecrecover answer. The signer is fixed in code with no upgrade path, so unfixed is third-party.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
