---
id: gatewayminter-4beae537-rotate-signer-before-migrating
format: 2
title: Minter signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting works until a minter key's account takes real code; the token contract's admin can swap the
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4beae537a1d34d330d53dc31181263068e255548'
  name: GatewayMinter
  project: sorare
  code: verified
  code_url: https://etherscan.io/address/0xe2ca05ccbfa31553d08bea11f92f23439a5fe3df#code
  proxy_of: '0xe2ca05ccbfa31553d08bea11f92f23439a5fe3df'
  copies: 2
  family: 3257767441ac52f70a9da3b28233b22c
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the token contract's admin grant the minter role to a new key and revoke the old one before a minter's
  account takes real code.
evidence_level: onchain
checks:
- id: decode
  source: '0xe2ca05ccbfa31553d08bea11f92f23439a5fe3df'
  file: src/deploymentBaseball/GatewayMinter.sol
  line: 29
  has: _decode(blob)
  says: the token contract is decoded from the caller's blob
  for:
  - what
- id: recover
  source: '0xe2ca05ccbfa31553d08bea11f92f23439a5fe3df'
  file: src/deploymentBaseball/GatewayMinter.sol
  lines:
  - 31
  - 39
  has: .recover(signature)
  says: the signature is recovered with ECDSA and nothing asks the signer account
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xe2ca05ccbfa31553d08bea11f92f23439a5fe3df'
  file: src/deploymentBaseball/GatewayMinter.sol
  lines:
  - 31
  - 39
  has: tokensContract.hasRole(
  says: the recovered address must hold the minter role in the named token contract
  for:
  - evidence-1
  - justification
  - what
- id: mint-fn
  source: '0xe2ca05ccbfa31553d08bea11f92f23439a5fe3df'
  file: src/deploymentBaseball/GatewayMinter.sol
  line: 41
  has: tokensContract.mint(tokenBlob, metadata, address(this));
  says: after the check, the contract mints a card to itself
  for:
  - what
- id: grant-fn
  selector: '0x06bc6bf1432c4f28da6ad2bee7d6e62f91b1b669'
  fn: grantRole(bytes32,address)
  says: the token contract has grantRole
  for:
  - action
  - what
- id: revoke-fn
  selector: '0x06bc6bf1432c4f28da6ad2bee7d6e62f91b1b669'
  fn: revokeRole(bytes32,address)
  says: the token contract has revokeRole
  for:
  - action
  - what
- id: admin-role
  call: '0x06bc6bf1432c4f28da6ad2bee7d6e62f91b1b669'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7f243bc585dc218d6b33949c02d01ac3b007aaa5'
  is: true
  says: 0x7f243bc5...aaa5 holds the token contract's default admin role
  for:
  - action
  - justification
  - what
- id: admin-grant
  call: '0x06bc6bf1432c4f28da6ad2bee7d6e62f91b1b669'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7f243bc585dc218d6b33949c02d01ac3b007aaa5'
  is: 0x
  says: grantRole of the minter role, called from that admin, succeeds
  for:
  - action
  - justification
  - what
- id: stranger-revert
  call: '0x06bc6bf1432c4f28da6ad2bee7d6e62f91b1b669'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'AccessControl: account 0x000000000000000000000000000000000000dead is missing role'
  says: the same call from an account without the admin role reverts
  for:
  - justification
  - what
- id: admin-eoa
  nonce: '0x7f243bc585dc218d6b33949c02d01ac3b007aaa5'
  is: 298
  says: the admin account has sent 298 transactions
  for:
  - action
- id: mint-tx
  tx: '0x1a7f48cb79692c9a351f5db2ba44d09a9a7e179b8321b5a4c3c3bbba333b7bbc'
  to: '0x4beae537a1d34d330d53dc31181263068e255548'
  ok: true
  says: a mintForSelf call to this contract succeeded
  for:
  - evidence-2
- id: signer-role
  call: '0x06bc6bf1432c4f28da6ad2bee7d6e62f91b1b669'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x4b8886852ee4d2bc58628d13f6dce07646426aa7'
  is: true
  says: the account that signed that call holds the minter role
  for:
  - evidence-2
- id: signer-eoa
  code: '0x4b8886852ee4d2bc58628d13f6dce07646426aa7'
  is: empty
  says: that signer's account has no code
  for:
  - evidence-2
- id: team
  source: '0x4beae537a1d34d330d53dc31181263068e255548'
  file: src/deploymentBaseball/SorareProxy.sol
  line: 8
  has: contract SorareProxy is Proxy
  says: the proxy's verified source is Sorare's proxy contract
  for:
  - notes
  - project
- id: team-deployer
  source: '0x629a673a8242c2ac4b7b8c5d8735fbeac21a6205'
  file: SorareTokens.sol
  line: 1832
  has: ERC721("Sorare", "SOR")
  says: the contract created by the same account is the Sorare ERC-721
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4beae537, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Minter signers must rotate keys before moving to real code. GatewayMinter mints a card to itself
    when a signature recovers to an address holding the minter role in the token contract the caller names. A minter
    whose account takes real code stops counting; an EIP-7702 delegation keeps working. That token contract''s admin
    can grant and revoke the role. Have the token contract''s admin grant the minter role to a new key and revoke
    the old one before a minter''s INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: the proxy's verified source is SorareProxy (src/deploymentBaseball/SorareProxy.sol line 8); its creator 0x7f24"
  claims: "4073e56046be6a2663d493a93ec0dbeda97a1a9bd59087d711be987a538768b9"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sorare: SorareProxy.sol:8 reads \"contract SorareProxy is Proxy\"; all 15 checks and the header facts hold on the node"
  claims: "4a8cced1bcb3227fbf7858cad0ca6c59a78156bcfb9d10dcd9a6461d178d9802"
related: []
---

## What happens

GatewayMinter mints a card to itself when a signature recovers to an address holding the minter role in the token contract the caller names. A minter whose account takes real code stops counting; an EIP-7702 delegation keeps working. That token contract's admin can grant and revoke the role.

## Evidence

- [mintForSelf](https://etherscan.io/address/0xe2ca05ccbfa31553d08bea11f92f23439a5fe3df#code) recovers the signer with ECDSA and asks the token contract if it holds the minter role.
- [A mint call](https://etherscan.io/tx/0x1a7f48cb79692c9a351f5db2ba44d09a9a7e179b8321b5a4c3c3bbba333b7bbc) succeeded in October 2022; its signer holds the role and has no real code.

## Reviewer notes

### Mechanism

mintForSelf (GatewayMinter.sol, lines 24-42) decodes a token contract address from the caller's blob, hashes blob and metadata, recovers the signer with ECDSA and requires tokensContract.hasRole(MINTER_ROLE, signer); then it calls mint to itself. There is no ERC-1271 path. The role table lives in the named token contract, not in GatewayMinter; at the block the token contract 0x06bc6bf1...b669 (the one in the example call) gives the role to the example signer 0x4b888685...6aa7 (an account with no code, nonce 778) and to GatewayMinter itself, and its role admin is the default admin role, held by 0x7f243bc5...aaa5, which is also the proxy owner. grantRole from that account succeeds in a read-only call and from a stranger reverts. The study's table counts 648 recoveries up to block 23,731,368; later use of mintForSelf is not covered by what was read.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: mintForSelf has none (lines 31-39).
- Ruled out: a second signed path: mintFor (lines 44-58) needs msg.sender to be the stark exchange address and only moves cards; it does not mint and recovers nothing.
- Ruled out: a stored key in GatewayMinter that a function replaces: it stores only starkExchangeAddress; the keys are role holders in the token contract.
- Ruled out: the dossier shows no recovery by this address in its latest transactions and 2 calls in 90 days, both safeTransferFrom (0x42842e0e) deposits; recent mintForSelf use is not established.
- Ruled out: the proxy owner can also upgrade the implementation (addImplementation, upgradeImplementation); not a notice issue and not cited.
- Team: the proxy's verified source is SorareProxy (src/deploymentBaseball/SorareProxy.sol line 8); its creator 0x7f243bc5...aaa5 (creation 0xd692dfaa..., on Blockscout) also created SorareTokens 0x629a673a...6205, the ERC-721 named Sorare (SorareTokens.sol line 1832).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
