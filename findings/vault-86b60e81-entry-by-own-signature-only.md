---
id: vault-86b60e81-entry-by-own-signature-only
format: 2
title: Cross-chain vault refuses intents from users whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: The lockout needs a user to move its account to real code; until then deposits and fills work as
  today.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x568cebd3e7ff50be202366e6789845b906cfdd07#code
  proxy_of: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users to finish open intents before moving their accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  lines:
  - 198
  - 199
  has: address signer = signedMessageHash.recover(signature);
  says: the request signature is recovered with ECDSA and must equal the request's own party
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-sig
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  lines:
  - 216
  - 219
  has: _verifyRequest(signature, from, request_hash);
  says: deposit requires the party's signature before anything else
  for:
  - evidence-2
  - justification
  - what
- id: mayan-sig
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  lines:
  - 279
  - 282
  has: _verifyRequest(signature, from, request_hash);
  says: depositMayan requires the party's signature
  for:
  - what
- id: router-sig
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  lines:
  - 344
  - 352
  has: _verifyRequest(signature, party, requestHash);
  says: depositRouter requires the party's signature even when the party is the caller
  for:
  - what
- id: fulfil-sig
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  lines:
  - 424
  - 427
  has: _verifyRequest(signature, from, request_hash);
  says: fulfil requires the party's signature
  for:
  - evidence-2
  - justification
  - what
- id: pull-from
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  line: 243
  has: token.safeTransferFrom(from, address(this), request.sources[chainIndex].value);
  says: deposits are the users' own tokens, pulled from the signing party
  for:
  - whose
- id: no-1271
  bytecode: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - action
  - justification
  - what
- id: no-pause
  selector: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  fn: paused()
  absent: true
  says: the implementation has no pause flag
  for:
  - notes
- id: expiry-guard
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  line: 227
  has: require(request.expiry > block.timestamp
  says: deposit's last guard is the request's own expiry
  for:
  - notes
- id: fill-guard
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  lines:
  - 433
  - 434
  has: 'require(request.expiry > block.timestamp, "Vault: Request expired");'
  says: fulfil's last guards are the fill nonce and the request's expiry
  for:
  - notes
- id: router-guard
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  line: 276
  has: 'require(address(mayanRouter) != address(0), "Vault: Router not set");'
  says: depositMayan needs the router set
  for:
  - notes
- id: set-router
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  lines:
  - 112
  - 113
  has: 'require(_mayanRouter != address(0), "Vault: Zero address");'
  says: the admin cannot unset the router
  for:
  - notes
- id: router-set
  call: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  fn: mayanRouter()(address)
  is: '0x1F035f26710d5a3C4F7052f184564C8e4707c8f1'
  says: the router is set at the block
  for:
  - notes
- id: executor-set
  call: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  fn: executor()(address)
  is: '0x5dde9801Fc9d5a00870c6dc646A449c46D82be62'
  says: the executor is set at the block
  for:
  - notes
- id: upgrade
  source: '0x568cebd3e7ff50be202366e6789845b906cfdd07'
  file: src/Vault.sol
  line: 129
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: the vault is a UUPS proxy that an UPGRADER_ROLE holder can upgrade
  for:
  - notes
- id: impl
  storage: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000568cebd3e7ff50be202366e6789845b906cfdd07'
  says: this address runs implementation 0x568ceb at the block
  for:
  - evidence-3
- id: upgraded
  logs: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  from: 25788814
  to: 25788814
  count: 1
  has: 568cebd3e7ff50be202366e6789845b906cfdd07
  says: the proxy was upgraded to 0x568ceb at block 25,788,814
  for:
  - evidence-3
- id: deposit-tx
  tx: '0x89ff4cf997bc46e2344e448694a3dea35bed9b1371575136fe71cb9de74f8382'
  to: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  ok: true
  says: a deposit to this vault succeeded at block 25,789,046
  for:
  - evidence-3
  - what
- id: deposit-log
  logs: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  topic: '0x486242080fa32fab3d0c1b35cf4b72db37f659787c4ee1a3cebcea1f7274c843'
  from: 25789046
  to: 25789046
  count: 1
  says: that transaction emitted this vault's Deposit event
  for:
  - evidence-3
- id: fulfil-tx
  tx: '0xb1699170c8d2532919fcf1a53728cfa2f81d1a1b62cefa3aaa24715bb2727cdd'
  to: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  ok: true
  says: a fill through this vault succeeded at block 25,789,176
  for:
  - evidence-3
  - what
- id: safe-admin
  call: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xee2167a697ded59e5bf9e65d8d807a193bdae13d'
  is: true
  says: the Safe holds the default admin role here
  for:
  - notes
- id: safe-upgrader
  call: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xee2167a697ded59e5bf9e65d8d807a193bdae13d'
  is: true
  says: the Safe holds the upgrader role here
  for:
  - notes
- id: deployer-upgrader
  call: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x3273656fe82e6eb179b0b24da4a8f7684c0b8165'
  is: true
  says: the deployer also holds the upgrader role here
  for:
  - notes
- id: second-admin
  call: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x70a4f624a4e62c539abf0002634377b646612b1c'
  is: true
  says: 0x70a4 also holds the default admin role here
  for:
  - notes
- id: middleware
  call: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x98cc91a5442060c87a4011de96e2926e239b5530239140eb873f560f7086b24f'
  - '0xcace861c6a83562fe9ff63d7b62ebb23b412375e'
  is: true
  says: 0xcace holds the middleware role
  for:
  - notes
- id: copy-impl
  storage: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ded92703c7883ebdc983d1aab1ddefec5eea13d5'
  says: the other copy runs implementation 0xded927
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
- who: r-86b60e81, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the copy Vault (implementation 0x568cebd3) accepts deposits and fills only
    with the named user''s ECDSA signature, no ERC-1271 path. Live by its guards: no pause, router and executor
    set; recent use not established. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: request check recovers by ECDSA against the named user, no 1271; step 6: live by guards, no pause, router and executor set"
  claims: "24ce0e082bbc93abcca429ad7d2b5bdd5fc5f436c44b0d8292f147ad47f3ff29"
related: [vault-a009a9fd-entry-by-own-signature-only]
---

## What happens

This vault takes deposits for cross-chain transfers and pays out fills. Each deposit and each fill needs the user's own ECDSA signature, even when the user sends the call. A user whose account moves to real code can no longer enter; an EIP-7702 delegation keeps working.

## Evidence

- [The request check](https://etherscan.io/address/0x568cebd3e7ff50be202366e6789845b906cfdd07#code) recovers the signer with ECDSA and accepts it only if it is the user named in the request.
- [deposit and fulfil](https://etherscan.io/address/0x568cebd3e7ff50be202366e6789845b906cfdd07#code) both revert unless that check passes, whoever sends the call.
- [A deposit](https://etherscan.io/tx/0x89ff4cf997bc46e2344e448694a3dea35bed9b1371575136fe71cb9de74f8382) and [a fill](https://etherscan.io/tx/0xb1699170c8d2532919fcf1a53728cfa2f81d1a1b62cefa3aaa24715bb2727cdd) went through this vault on its current code.

## Reviewer notes

### Mechanism

The proxy runs Vault 1.0.0 through implementation 0x568ceb... (EIP-1967 slot; upgraded to it at block 25,788,814). _verifyRequest (188-200) recovers the signer of an EIP-191 message with OpenZeppelin ECDSA and returns signer == from, the request's Ethereum party. deposit (216-219), depositMayan (279-282), depositRouter (344-352) and fulfil (424-427) all require it, whoever sends the call; deposit pulls the user's tokens (243). No ERC-1271 selector. Under EIP-8151 a party with real code recovers nothing, so it can neither deposit nor be filled here. Guards at the block: deposit checks chain, universe, nonce, expiry (221-227) and, with a fee, a sender that is the party or a MIDDLEWARE_ROLE holder (230); depositMayan needs mayanRouter set (276), and it is 0x1F03...c8f1; depositRouter calls the executor, 0x5dde...be62; fulfil checks chain, universe, fill nonce, expiry (428-434). No pause; setRouter and setExecutor refuse zero. The path is live. Upgrades need UPGRADER_ROLE (129).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no 0x1626ba7e selector in the implementation; _verifyRequest only compares the recovered address (198-199).
- Ruled out: a direct path: every deposit function requires the signature even when the user sends the call.
- Ruled out: a dormant or closed path: no paused() selector, router and executor set, a deposit (tx 0x89ff4c..., block 25,789,046) and a fill (tx 0xb16991...) succeeded on the current code. Recent use was not counted: no use data, and no logs in blocks 26,437,000-26,438,999.
- Ruled out: the copy's code assumed: this proxy's own implementation 0x568ceb... was read for every cited line; copy 0xa009a9fd... runs 0xded927... and has its own cards.
- Ruled out: roles: the 3-of-6 Safe 0xee21...e13d holds admin and upgrader roles; the deployer 0x3273...8165 also holds UPGRADER_ROLE and 0x70a4...2b1c also DEFAULT_ADMIN_ROLE; 0xcace...375e holds MIDDLEWARE_ROLE.
- Ruled out: settle trusts the settlement verifier role (484-485), a separate issue; its holder here was not read.
- Ruled out: breaks-by-itself: no replay of this address is on record, so a relayer gas-limit failure is neither shown nor ruled out.
- Ruled out: a project slug: the @author line names people, not a team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
