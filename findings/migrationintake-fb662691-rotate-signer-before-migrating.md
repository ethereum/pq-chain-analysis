---
id: migrationintake-fb662691-rotate-signer-before-migrating
format: 2
title: Migration claims stop if the oracle key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The oracle's signature path stops only if that key's account takes real code, and the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  name: MigrationIntake
  code: verified
  code_url: https://etherscan.io/address/0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78#code
  copies: 1
  upgradeable: 'no'
  admin: '0x40862e7ea62edee0e7f9de5daf6b0caa86b69cb8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Rotate the portal's oracle key with setOracle before that key's account moves to real code.
evidence_level: source
checks:
- id: base
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  line: 4
  has: burn exactly your snapshot balance of WMTX on Ethereum to claim on Base
  says: 'the contract''s own description: burn WMTX on Ethereum to claim on Base'
  for:
  - what
- id: burn
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  line: 112
  has: TOKEN.burnFrom(msg.sender, amount);
  says: the claim burns the claimant's own tokens
  for:
  - what
  - whose
- id: oracle-var
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  line: 30
  has: address public oracle;
  says: the trusted signer is one stored address
  for:
  - what
- id: claim-path
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  line: 94
  has: _claim(amount, proof, expiry, authorization);
  says: the claim function reaches the oracle check through _claim
  for:
  - what
- id: approved-path
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  line: 99
  has: _claim(amount, proof, expiry, authorization);
  says: the claimApproved fallback also reaches the oracle check
  for:
  - what
- id: compare
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  line: 110
  has: if (signer != oracle) revert BadAuthorization(signer, oracle);
  says: a claim reverts unless the recovered signer equals the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  line: 183
  has: return ecrecover(digest, v, r, s);
  says: the authorisation signer is recovered with the ECDSA precompile
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  lines:
  - 139
  - 143
  has: function setOracle(address newOracle) external onlyOwner {
  says: only the owner can replace the oracle key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-writes
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  line: 142
  has: oracle = newOracle;
  says: setOracle writes the new key into the oracle variable
  for:
  - action
- id: portal
  source: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  file: MigrationIntake.sol
  line: 8
  has: an oracle authorisation (EIP-712, short-lived) proves the portal checked the live
  says: the oracle key signs the portal's eligibility authorisation
  for:
  - action
- id: no-1271
  selector: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 path for a signer with code
  for:
  - notes
- id: owner
  call: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  fn: owner()(address)
  is: '0x40862e7ea62edee0e7f9de5daf6b0caa86b69cb8'
  says: the owner that can replace the oracle key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oracle
  call: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  fn: oracle()(address)
  is: '0x29c329b58b0b936436a6f9ed07b3b14e80a40e96'
  says: the oracle key claims are checked against at the block
  for:
  - evidence-2
- id: oracle-code
  code: '0x29c329b58b0b936436a6f9ed07b3b14e80a40e96'
  is: empty
  says: the oracle account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: closed
  call: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  fn: closed()(bool)
  is: false
  says: the contract is not closed at the block
  for:
  - notes
- id: burner
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  is: true
  says: the token lets this contract burn, so claims can complete today
  for:
  - notes
- id: claim-tx
  tx: '0xe6cf8cf5dc0879d16fd13d5c49f75d7ac04aa1fed377749029b1697b3d56eaac'
  to: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  ok: true
  says: a real transaction called this contract and succeeded
  for:
  - evidence-3
- id: claimed-log
  logs: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  topic: '0x987d620f307ff6b94d58743cb7a7509f24071586a77759b77c2d4e29f75a2f9a'
  topics:
  - '0x0000000000000000000000005a5d6c3af12cccddbb537e7f6213840e5cf4dd85'
  from: 26365494
  to: 26365494
  count: 1
  says: the contract logged one Claimed event for that claimant in that block
  for:
  - evidence-3
- id: token
  call: '0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78'
  fn: TOKEN()(address)
  is: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  says: the token this contract burns
  for:
  - what
- id: symbol
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  fn: symbol()(string)
  is: WMTX
  says: the token's symbol is WMTX
  for:
  - what
- id: oracle-nonce
  nonce: '0x29c329b58b0b936436a6f9ed07b3b14e80a40e96'
  is: 0
  says: the oracle account has sent no transaction of its own
  for:
  - notes
- id: owner-code
  code: '0x40862e7ea62edee0e7f9de5daf6b0caa86b69cb8'
  is: empty
  says: the owner is an account, not a contract
  for:
  - notes
- id: owner-nonce
  nonce: '0x40862e7ea62edee0e7f9de5daf6b0caa86b69cb8'
  is: 2
  says: the owner account has sent two transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb662691-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-70, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MigrationIntake: a PQ-17 migration notice, kept. Both claim and claimApproved compare the recovered
    signer with the stored oracle 0x29c329b5…, an EOA with no code and nonce 0, and setOracle is onlyOwner with
    the owner 0x40862e7e… a live account. The refuter agreed with no objection; it noted the standard "nothing breaks"
    wording beside this address''s separate sender-gas-limits break, so I corrected the justification to speak only
    of this issue''s path. That gas break is the address''s own question row, already settled. INFORMATIONAL, PQ-17,
    liveness.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: both claim and claimApproved recover the signer and require the stored oracle 0x29c329b5 (compare), the oracle has no code and nonce 0, setOracle is onlyOwner with the owner a live account, a real claim succeeded and logged Claimed, and no ERC-1271 path exists. The loss is only for the oracle's account moving to real code, and the owner can rotate the key first, which is the PQ-17 notice; the address's separate sender-gas-limits break is its own row."
  claims: "0533c8f99b0012eb6f5f2681d55c1e8778b103d0292ec1d140d0dda54eaf0e2c"
related: []
---

## What happens

Claimants burn their own WMTX here to claim on Base. Every claim needs an authorisation signed by one stored oracle key; the contract checks the recovered signer against it. If that key's account takes real code, the recovery returns nothing and every claim reverts until the owner sets a new key.

## Evidence

- [The verified source](https://etherscan.io/address/0xfb6626917a2ea7cc68ee6ed567cb5232ecb71a78#code) recovers each claim's authorisation and reverts unless the recovered address is the stored oracle.
- The oracle is [0x29c3…40e96](https://etherscan.io/address/0x29c329b58b0b936436a6f9ed07b3b14e80a40e96), an account with no code today, and [the owner](https://etherscan.io/address/0x40862e7ea62edee0e7f9de5daf6b0caa86b69cb8) can replace it.
- [This transaction](https://etherscan.io/tx/0xe6cf8cf5dc0879d16fd13d5c49f75d7ac04aa1fed377749029b1697b3d56eaac) called the contract and succeeded, and the contract logged a Claimed event in that block.

## Reviewer notes

### Mechanism

`_claim` (MigrationIntake.sol, lines 102-114) is the only function that burns: it checks the Merkle proof, then recovers the EIP-712 authorisation with `_recover` (lines 171-184; `ecrecover` at line 183) and reverts with `BadAuthorization` unless the recovered address equals the stored `oracle` (line 30, compared at line 110). Both external entry points, `claim` (line 94) and `claimApproved` (line 99), call `_claim`. `setOracle` (lines 139-143, `onlyOwner`) writes the key; the owner at the block is 0x40862e7ea62edee0e7f9de5daf6b0caa86b69cb8, an account with no code that has sent two transactions. EIP-8151 makes `ecrecover` return nothing when the recovered account has real code, so with real code at the oracle the recovery gives address(0), which never equals the non-zero oracle: every claim reverts until the owner rotates the key. The oracle at the block is 0x29c329b58b0b936436a6f9ed07b3b14e80a40e96, an account with no code and a transaction count of 0, so it has only ever signed off chain. The token is WorldMobileToken (symbol WMTX).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for a signer with code: the isValidSignature(bytes32,bytes) selector is absent from the runtime code, and `_recover` calls only `ecrecover` (line 183).
- Ruled out: No second function that burns or releases value: `TOKEN.burnFrom` appears once, at line 112 inside `_claim`, and only `claim` and `claimApproved` call `_claim` (lines 94, 99).
- Ruled out: Dormancy: `paused` and `closed` are both false at the block and the oracle is set, so the claim path is live; a real claim at block 26,365,494 succeeded.
- Ruled out: The claimant's own permit: `claim` applies the EIP-2612 permit best-effort in a try/catch (line 93), and `claimApproved` (lines 97-100) lets a wallet that cannot sign EIP-2612 claim by approving directly, so a claimant whose account takes real code keeps a path. This card is about the oracle key only.
- Ruled out: The token the contract burns is WorldMobileToken (symbol WMTX) at 0xdbb5cf12408a3ac17d668037ce289f9ea75439d7, and it grants this contract BURNER_ROLE at the block, so claims can complete today.
- Ruled out: A claim transaction that fails at its sender's gas limit under the change is a separate row on this address (sender gas limits); it is not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
