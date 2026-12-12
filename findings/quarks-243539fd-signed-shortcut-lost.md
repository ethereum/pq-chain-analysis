---
id: quarks-243539fd-signed-shortcut-lost
format: 2
title: QuarksCoin permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop, for holders who move to real code; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  name: Quarks
  code: verified
  code_url: https://etherscan.io/address/0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve, not permit, from any holder account that moves to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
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
  source: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery becomes InvalidSignature, which recover turns into the ECDSAInvalidSignature revert
  for:
  - justification
  - what
- id: approve
  source: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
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
- id: mint-fn
  source: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  file: contracts/Quarks.sol
  lines:
  - 41
  - 43
  has: function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) {
  says: a MINTER_ROLE holder can mint new tokens to any address
  for:
  - what
- id: token-name
  call: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  fn: name()(string)
  is: QuarksCoin
  says: the token's name is QuarksCoin
  for:
  - what
- id: supply
  call: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 1,000,000 tokens exist
  for:
  - evidence-2
  - what
- id: dead-balance
  call: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '1000000000000000000000000'
  says: the dead address holds the whole supply
  for:
  - evidence-2
  - what
- id: deployer-balance
  call: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3c15002a2edea27e0022701ed71f7974925dba8e'
  is: '0'
  says: the deployer holds none
  for:
  - notes
- id: minter-role
  call: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x3c15002a2edea27e0022701ed71f7974925dba8e'
  is: 'true'
  says: the deployer 0x3c15...ba8e holds MINTER_ROLE
  for:
  - what
- id: admin-role
  call: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3c15002a2edea27e0022701ed71f7974925dba8e'
  is: 'true'
  says: the deployer also holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: deployer-eoa
  code: '0x3c15002a2edea27e0022701ed71f7974925dba8e'
  is: empty
  says: the deployer is an account with no code
  for:
  - what
- id: burn-tx
  tx: '0x112f13d8f71a7728757fae1616414c87fc1c04ae862da2d46ed145868fa868d4'
  to: '0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3'
  ok: true
  says: the deployer's transfer of the supply to the dead address succeeded
  for:
  - evidence-2
- id: deployer-nonce-before
  nonce: '0x3c15002a2edea27e0022701ed71f7974925dba8e'
  at: 23450485
  is: 2
  says: the deployer had sent 2 transactions before block 23,450,486
  for:
  - evidence-2
- id: deployer-nonce-at
  nonce: '0x3c15002a2edea27e0022701ed71f7974925dba8e'
  at: 23450486
  is: 3
  says: its third transaction is in block 23,450,486
  for:
  - evidence-2
- id: deployer-nonce
  nonce: '0x3c15002a2edea27e0022701ed71f7974925dba8e'
  is: 3
  says: the deployer has sent nothing since block 23,450,486
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-243539fd, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QuarksCoin (QKS): permit is ECDSA only (built-in ecrecover, no ERC-1271); approve stays open.
    Dormant: the whole 1,000,000 QKS supply sits at 0x...dEaD, but the deployer (EOA) still holds MINTER_ROLE and
    admin and a simulated mint from it succeeds, so a mint reopens permit. whose left empty: no key-held account
    holds tokens. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20Permit's ECDSA check and direct approve establish PQ-19; pinned supply, dead-address balance and live minter checks establish the disclosed dormant use, with no duplicate."
  claims: "fd1b27163a4bf62c9803f484ebd13b5674c17dca39bb959c54c6b855953a8614"
related: []
---

## What happens

QuarksCoin lets holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Today the whole supply sits at the dead address, and the deployer can still mint more.

## Evidence

- [permit](https://etherscan.io/address/0x243539fd25229c79a89ead5c19a8ad94e5ba2eb3#code) accepts a signature only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.
- The deployer [sent](https://etherscan.io/tx/0x112f13d8f71a7728757fae1616414c87fc1c04ae862da2d46ed145868fa868d4) the supply to the dead address, which holds all of it; it has sent nothing since block 23,450,486.

## Reviewer notes

### Mechanism

Quarks is a plain OpenZeppelin 5 ERC20 with ERC20Permit and AccessControl, set up in its constructor: it grants DEFAULT_ADMIN_ROLE and MINTER_ROLE to owner_ and mints the initial supply to it. permit (ERC20Permit lines 42-65) builds the EIP-712 digest, calls ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered address is the owner named in the call. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover maps a zero recovery to InvalidSignature and recover reverts with ECDSAInvalidSignature() (ECDSA lines 148-150, 172-173). There is no ERC-1271 branch. approve (ERC20 lines 120-124) sets the same allowance for msg.sender with no signature. At the block totalSupply is 1,000,000 QKS and 0x...dEaD holds all of it, so no account with a key holds tokens and permit has nothing to approve: the signed path is dormant. mint (Quarks lines 41-43) lets any MINTER_ROLE holder create new tokens, which reopens it; the deployer 0x3c15...ba8e, a plain account, holds MINTER_ROLE and DEFAULT_ADMIN_ROLE and has sent nothing since block 23,450,486.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit lines 59-62).
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all remaining gas, and a permit is spent when submitted, so nothing breaks with nobody migrating.
- Ruled out: a closed path: the deployer still holds MINTER_ROLE, so a mint gives an account tokens that permit can approve again.
- Ruled out: an unused implementation: the contract is not a proxy and its constructor sets it up at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
