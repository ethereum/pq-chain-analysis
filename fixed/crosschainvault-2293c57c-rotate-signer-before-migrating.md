---
id: crosschainvault-2293c57c-rotate-signer-before-migrating
format: 2
title: Vault's signed orders fail if an operator moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an operator moves to real code; the admin can grant a new operator key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  name: CrossChainVault
  code: verified
  code_url: https://etherscan.io/address/0x6e64de814f472e195ab1fe399167db148f3a0cad#code
  proxy_of: '0x6e64de814f472e195ab1fe399167db148f3a0cad'
  copies: 3
  family: afb3d2f7c2c846981180fa39955e7c76
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant a new operator key with grantRole and revoke the old one before that operator's account moves to real
  code.
evidence_level: source
checks:
- id: validsig
  source: '0x6e64de814f472e195ab1fe399167db148f3a0cad'
  file: src/CrossChainVault.sol
  lines:
  - 720
  - 726
  has: hasRole(OPERATOR_ROLE, signer)
  says: isValidSignature recovers the signer with ECDSA.tryRecover and accepts it only if it holds OPERATOR_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: fusion
  source: '0x6e64de814f472e195ab1fe399167db148f3a0cad'
  file: src/CrossChainVault.sol
  line: 718
  has: 1inch Fusion
  says: the comment says the ERC-1271 check serves 1inch Fusion contract orders
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x6e64de814f472e195ab1fe399167db148f3a0cad'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile with all gas
  for:
  - what
- id: grant
  source: '0x6e64de814f472e195ab1fe399167db148f3a0cad'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x6e64de814f472e195ab1fe399167db148f3a0cad'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a role
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: OPERATOR_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3838ca0c238c9f6d5ce8f5c7c246cbec2b47d846'
  is: true
  says: 0x3838...d846 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  nonce: '0x3838ca0c238c9f6d5ce8f5c7c246cbec2b47d846'
  min: 897
  says: the admin account has sent 897 transactions, so its key is live
  for:
  - action
  - evidence-2
- id: op1
  call: '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x35d409551c3082d1843565e5715c93aa902ef043'
  is: true
  says: 0x35d4...f043 holds OPERATOR_ROLE at the block
  for:
  - what
- id: op2
  call: '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xc02dad70afdf043ac4e1f6d9a5d632bb3a7d3ce0'
  is: true
  says: 0xc02d...3ce0 holds OPERATOR_ROLE at the block
  for:
  - what
- id: op3
  call: '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x358e71125d5858dfe7466a36efc9ba79edc0421f'
  is: true
  says: 0x358e...421f holds OPERATOR_ROLE at the block
  for:
  - what
- id: paused
  call: '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - what
- id: approve-needs-whitelist
  source: '0x6e64de814f472e195ab1fe399167db148f3a0cad'
  file: src/CrossChainVault.sol
  line: 701
  has: if (!whitelistedTargets[spender]) revert TargetNotWhitelisted();
  says: approveToken approves only whitelisted spenders
  for:
  - what
- id: settarget-manager
  source: '0x6e64de814f472e195ab1fe399167db148f3a0cad'
  file: src/CrossChainVault.sol
  line: 659
  has: function setTarget(address target, bool whitelisted) external onlyRole(MANAGER_ROLE)
  says: a manager whitelists targets
  for:
  - what
- id: admin-manager
  call: '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x3838ca0c238c9f6d5ce8f5c7c246cbec2b47d846'
  is: true
  says: the admin holds MANAGER_ROLE and can whitelist 1inch
  for:
  - what
- id: lop-not-whitelisted
  call: '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  fn: whitelistedTargets(address)(bool)
  args:
  - '0x111111125421ca6dc452d289314280a0f8842a65'
  is: false
  says: 1inch's order contract is not a whitelisted target
  for:
  - what
- id: usdc-allow0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  - '0x111111125421ca6dc452d289314280a0f8842a65'
  is: 0
  says: no USDC allowance to 1inch
  for:
  - what
- id: weth-allow0
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2293c57c0f1e598449451880f58db6655a6b76e3'
  - '0x111111125421ca6dc452d289314280a0f8842a65'
  is: 0
  says: no WETH allowance to 1inch
  for:
  - what
- id: op1-eoa
  code: '0x35d409551c3082d1843565e5715c93aa902ef043'
  is: empty
  says: operator 1 has no code
  for:
  - notes
- id: op2-eoa
  code: '0xc02dad70afdf043ac4e1f6d9a5d632bb3a7d3ce0'
  is: empty
  says: operator 2 has no code
  for:
  - notes
- id: op3-eoa
  code: '0x358e71125d5858dfe7466a36efc9ba79edc0421f'
  is: empty
  says: operator 3 has no code
  for:
  - notes
- id: usdc-impl
  storage: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x00000000000000000000000043506849d7c04f9138d1a2050bbf3a0c054402dd'
  says: USDC runs the FiatToken implementation 0x43506849
  for:
  - what
- id: usdc-permit-1271
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: /Users/aloysius.chan/Repositories/circlefin/stablecoin-evm-private-eurc-mainnet-eth/contracts/v2/EIP2612.sol
  line: 103
  has: SignatureChecker.isValidSignatureNow(
  says: USDC's permit checks a signature with SignatureChecker, which asks a contract owner through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2293c57c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 / path-closed: the Fusion path is dormant (1inch order contract not whitelisted, no approval
    possible, $0 held, no operation since deployment); the card should state the dormancy and that the manager can
    reopen it with setTarget, instead of only ''not paused, three operators'' (the card was edited after this answer)'
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CrossChainVault proxy: isValidSignature accepts an ECDSA signer that holds OPERATOR_ROLE (three accounts,
    no code); the live admin can grant and revoke. Migration notice, PQ-17, INFORMATIONAL; PQ-17 over PQ-19 because
    operators'' direct approveAndExecute is not the same act as a third party relying on the vault''s signature.
    Live or dormant took three rounds: the refuter called it dormant (1inch not whitelisted, no allowance); one
    verify_card read showed an operator signature can grant 1inch a USDC allowance through permit, which asks the
    vault through ERC-1271; the reader added checks of USDC''s implementation and its SignatureChecker line, and
    What happens now says the path is live for that reason.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (CrossChainVault.sol:720-726) accepts an ECDSA OPERATOR_ROLE signer; USDC permit (EIP2612.sol:103) asks it via ERC-1271, so the path is live; admin can rotate"
  claims: "29bf7b5321c5e2693b83a08506291bc273ba1d5d92b1af78d3a2c2050814a85c"
related: []
---

## What happens

For 1inch Fusion orders the vault accepts an ECDSA signature from an operator-role holder. An operator whose account takes real code stops counting. Three operators; not paused. 1inch has no allowance, but an operator signature can grant one via USDC's permit, so the path is live.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x6e64de814f472e195ab1fe399167db148f3a0cad#code) recovers the signer with ECDSA and returns the magic value only if it holds the operator role.
- The [admin](https://etherscan.io/address/0x3838ca0c238c9f6d5ce8f5c7c246cbec2b47d846) holds the role that grants and revokes operators.

## Reviewer notes

### Mechanism

The proxy runs CrossChainVault (UUPS). isValidSignature (lines 720-726) calls ECDSA.tryRecover, which calls ecrecover (ECDSA.sol line 139), and returns 0x1626ba7e only when the recovered address holds OPERATOR_ROLE. The comment at line 718 says it serves 1inch Fusion's fillContractOrder, so the vault can be the maker of an order that a third party fills. OPERATOR_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero), held at the block by 0x3838...d846, an account with no code and nonce 897; grantRole and revokeRole (AccessControlUpgradeable lines 151 and 166) take that role. Operators granted at deployment (blocks 25,142,775 to 25,142,777): 0x35d4...f043, 0xc02d...3ce0, 0x358e...421f, each still holding the role at the block, none with code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount: tryRecover uses Solidity's ecrecover, which forwards all gas (ECDSA.sol line 139).
- Ruled out: an ERC-1271 path for an operator with code: isValidSignature asks only ECDSA (lines 720-726).
- Ruled out: a direct path for the same act: operators also call approveAndExecute (lines 350-367, msg.sender must hold the role at line 620), which survives migration, but it is not the same act as an order a third party fills against the vault's signature, so this is a rotation notice, not a lost shortcut.
- Ruled out: an unused implementation: this address is an initialized ERC-1967 proxy with roles granted and refundTimeout set; the implementation 0x6e64...0cad is not the row.
- Ruled out: operators other than the three granted at deployment: not enumerated (no enumerable roles and no full log scan), so the card says three hold the role, not that only three do.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
