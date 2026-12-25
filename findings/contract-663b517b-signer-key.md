---
id: contract-663b517b-signer-key
format: 2
title: "Wrapped TAO bridge mints on one ECDSA signer key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any mint message; its admin, the same account, can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8#code
  proxy_of: "0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each message."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas"
  for:
  - evidence-1
  - what
- id: "rolecheck"
  bytecode: "0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d"
  has: "612cb784826117a8565b611f6d576040516320578759"
  says: "after recovery the code calls the hasRole routine on the recovered address and reverts if it is false"
  for:
  - evidence-1
  - what
- id: "signerrole"
  call: "0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5"]
  is: true
  says: "0xa94d...8bb5 holds SIGNER_ROLE"
  for:
  - evidence-2
  - what
- id: "roleadmin"
  call: "0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "DEFAULT_ADMIN_ROLE administers SIGNER_ROLE"
  for:
  - evidence-2
- id: "adminholds"
  call: "0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5"]
  is: true
  says: "0xa94d...8bb5 holds DEFAULT_ADMIN_ROLE"
  for:
  - evidence-2
  - justification
  - action
- id: "token"
  call: "0x74ea431a04460e0a9efc0723c0ede12a9a52f3c3"
  fn: "name()(string)"
  is: "Wrapped TAO"
  says: "the token the bridge registered is Wrapped TAO"
  for:
  - what
- id: "grant"
  selector: "0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d"
  fn: "grantRole(bytes32,address)"
  says: "the role admin can grant a role, such as the signer role, to a new key"
  for:
  - justification
  - action
- id: "upgrade-ok"
  call: "0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8"
  data: "0x4f1ef2860000000000000000000000002e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5"
  is: "0x"
  says: "the admin can upgrade the bridge by a direct call"
  for:
  - upgradeable
  - justification
  - action
- id: "upgrade-no"
  call: "0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8"
  data: "0x4f1ef2860000000000000000000000002e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000deada49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775"
  says: "another address is refused for lacking the admin role"
  for:
  - upgradeable
- id: "admin-live"
  nonce: "0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5"
  min: 42
  says: "the admin key has sent 42 transactions"
  for:
  - justification
  - action
- id: "not-paused"
  call: "0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for:
  - what
- id: "wtao-supply"
  call: "0x74ea431a04460e0a9efc0723c0ede12a9a52f3c3"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "no Wrapped TAO of this token is outstanding at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Messages pass on one SIGNER_ROLE ECDSA signature and can mint Wrapped TAO; the live admin can upgrade by a direct call (checked), so MEDIUM fits."
  claims: "0a5cb2c0bfc82af965b122d0f8e0f18f4bf9e68fa45e9507837f44c5a6697137"
related:
- contract-663b517b-rotate-signer-before-migrating
---

## What happens

This bridge for Wrapped TAO acts on a message when an account with the signer role has signed it with ECDSA. A quantum attacker who derives that key can have its own messages accepted and mint tokens with nothing behind them.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d#code) recovers the signer with ECDSA and reverts unless it holds the signer role.
- At the block, [0xa94d…8bb5](https://etherscan.io/address/0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5) holds the signer role and the admin role that grants it.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an ERC-1967 proxy. The routine at 0x2bb4 (reached from two places, each loading SIGNER_ROLE from the code at 0x3ca5) checks chain id, a deadline and a used-nonce map, hashes the message with the Ethereum Signed Message prefix, recovers the signer through the ecrecover precompile with all remaining gas (0x2f03), reverts on a zero result, then calls hasRole(role, signer) at 0x17a8 (reads OpenZeppelin AccessControl storage 0x02dd7bc7...) and reverts with 0x815e1d64 if false. The callers then mark the nonce used; one goes on to call the token's mint(address,uint256). By the disassembly (not simulated), one call site lies in the body of burn(bytes,bytes) and the other in a routine (0x27a9) that mint(bytes,bytes) and refund(bytes,bytes) both enter. The role admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE; grantRole and revokeRole are the standard AccessControl functions. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 225 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x663b517b5ddbcf15663a4b39d3f6e4b3ec10a7d8: not verified; Etherscan shows only a Similar Match of 0x61e24ce4efe61eb2efd6ac804445df65f8032955, a lead
- Sourcify and Etherscan for 0x2e112e451f9d1d8a787b6a9b9e08f9415e9bdd6d: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: upgradeToAndCall succeeds from 0xa94d...8bb5, a key with 42 transactions, and reverts from another address for lacking ADMIN_ROLE, so the implementation carries the upgrade path. The bridge is not paused; the Wrapped TAO it mints has a supply of 0.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; the upgrade calls answer the open question; added the pause and supply checks.
