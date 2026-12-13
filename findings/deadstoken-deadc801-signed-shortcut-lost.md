---
id: deadstoken-deadc801-signed-shortcut-lost
format: 2
title: DEADS token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  name: DeadsToken
  code: verified
  code_url: https://etherscan.io/address/0xdeadc801c402ee27d48f4de70da72a6455645666#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell DEADS holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as InvalidSignature, which recover turns into ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: approve
  source: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  file: contracts/DeadsToken.sol
  lines:
  - 24
  - 26
  has: function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) {
  says: only holders of MINTER_ROLE can mint DEADS
  for:
  - what
- id: spoke
  source: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  file: contracts/DeadsToken.sol
  lines:
  - 9
  - 11
  has: the NTT manager (burning mode) via MINTER_ROLE
  says: the source describes the token as the bridged DEADS whose minting is gated to its NTT bridge manager
  for:
  - what
- id: name
  call: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  fn: name()(string)
  is: Solana Deads
  says: the token's name is Solana Deads
  for:
  - what
- id: symbol
  call: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  fn: symbol()(string)
  is: DEADS
  says: the token's symbol is DEADS
  for:
  - what
- id: supply
  call: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  fn: totalSupply()(uint256)
  is: '0'
  says: no DEADS exists at the block
  for:
  - what
- id: minter-role
  call: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  fn: MINTER_ROLE()(bytes32)
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: MINTER_ROLE is keccak256("MINTER_ROLE")
  for:
  - what
- id: minter-mgr
  call: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x752674b5cd02fba1bb2ecd051b71c83a5aa348e5'
  is: 'true'
  says: 0x752674b5cd02fba1bb2ecd051b71c83a5aa348e5 holds MINTER_ROLE
  for:
  - what
- id: mgr-token
  call: '0x752674b5cd02fba1bb2ecd051b71c83a5aa348e5'
  fn: token()(address)
  is: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  says: the minter is a bridge manager whose token is this address
  for:
  - what
- id: mgr-version
  call: '0x752674b5cd02fba1bb2ecd051b71c83a5aa348e5'
  fn: NTT_MANAGER_VERSION()(string)
  is: 2.0.0
  says: the minter reports itself as an NTT manager, version 2.0.0
  for:
  - notes
- id: mgr-paused
  call: '0x752674b5cd02fba1bb2ecd051b71c83a5aa348e5'
  fn: isPaused()(bool)
  is: 'false'
  says: the bridge manager is not paused
  for:
  - notes
- id: mgr-seq
  call: '0x752674b5cd02fba1bb2ecd051b71c83a5aa348e5'
  fn: nextMessageSequence()(uint64)
  is: '0'
  says: the bridge manager has sent no outbound message
  for:
  - notes
- id: mgr-owner
  call: '0x752674b5cd02fba1bb2ecd051b71c83a5aa348e5'
  fn: owner()(address)
  is: '0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd'
  says: the bridge manager's owner is the token's deployer
  for:
  - notes
- id: admin-role
  call: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd'
  is: 'true'
  says: the deployer holds DEFAULT_ADMIN_ROLE, the admin of MINTER_ROLE
  for:
  - notes
- id: role-admin
  call: '0xdeadc801c402ee27d48f4de70da72a6455645666'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers MINTER_ROLE
  for:
  - notes
- id: admin-eoa
  code: '0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd'
  is: empty
  says: the deployer is an account without code
  for:
  - notes
- id: admin-nonce
  nonce: '0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd'
  is: 504
  says: the deployer has sent 504 transactions by the block
  for:
  - notes
- id: create-tx
  tx: '0x927acf1926898be5e479cdf3f40760f165d8162110c9f672971c8c9bc19dfff8'
  ok: true
  says: the deployer created this token through the CREATE2 deployer in block 25,298,233
  for:
  - notes
- id: grant-tx
  tx: '0x2d3b708beeb979b9f0c2c6e448d5e34f0888f25ccb542f7f1c47652f1dbbbab1'
  ok: true
  says: the deployer granted MINTER_ROLE to the bridge manager in block 25,302,599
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
- who: r-deadc801, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DEADS (''Solana Deads'') OZ 5 token: permit is ECDSA only (ECDSAInvalidSignature on a zero recovery);
    approve stays open. Dormant: total supply 0; the minter is a Wormhole NTT manager in burning mode, not paused,
    with a Solana peer and inbound capacity, so DEADS is minted on the first inbound transfer. The deployer (EOA,
    504 txs) holds admin and owns the manager. whose empty. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed.
    No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20Permit's ECDSA-only check and direct approve establish PQ-19; source and pinned reads confirm zero supply, mint authority and no persistent permit closure; no duplicate exists."
  claims: "bdb15a46f7eb80ae0186026c54529c73c67e90dd8a23de868374d779e4798228"
related: []
---

## What happens

DEADS is a bridged token: holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No DEADS exists at the block; its bridge manager holds the minter role.

## Evidence

- [permit](https://etherscan.io/address/0xdeadc801c402ee27d48f4de70da72a6455645666#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 51-64) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with ECDSA.recover and requires the recovered address to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; ECDSA.recover then reverts with ECDSAInvalidSignature() (ECDSA.sol lines 190-192 and 276-277), so that owner's permits fail. approve (ERC20.sol lines 120-124) sets the same allowance for the caller with no signature, so the act stays open by a direct call. There is no ERC-1271 branch. At the block totalSupply is 0, so no holder has anything to approve yet. mint (DeadsToken lines 24-26) is open to MINTER_ROLE (keccak256 of MINTER_ROLE), held by 0x752674b5cd02fba1bb2ecd051b71c83a5aa348e5, a proxy whose token() is this address, that reports NTT_MANAGER_VERSION 2.0.0, is not paused and has nextMessageSequence 0. The deployer 0xdead4b0408b59a270a4f8bd20c291fd1f3cd56fd, an account without code with nonce 504, holds DEFAULT_ADMIN_ROLE here, which can grant MINTER_ROLE, and is the manager's owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit lines 59-62); no file of the verified source mentions isValidSignature.
- Ruled out: a rated issue: the recovery uses all gas and no party holds a signature the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit needs no guard but its deadline and nonce, and the minter and the admin can still create supply.
- Ruled out: a later deployment that replaced this token: the bridge manager's token() is this address at the block.
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
