---
id: vault-a009a9fd-entry-by-own-signature-only
format: 2
title: Cross-chain vault refuses intents from users whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: The signature lockout needs a user to move to real code; tight relayer gas limits are a separate
  card.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xded92703c7883ebdc983d1aab1ddefec5eea13d5#code
  proxy_of: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  copies: 4
  family: 0f93914f4d57f6e6b229a16e165c23ce
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 394
impact: liveness
action: Tell users to finish open intents before moving their accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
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
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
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
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: src/Vault.sol
  lines:
  - 279
  - 282
  has: _verifyRequest(signature, from, request_hash);
  says: depositMayan requires the party's signature
  for:
  - what
- id: router-sig
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: src/Vault.sol
  lines:
  - 344
  - 352
  has: _verifyRequest(signature, party, requestHash);
  says: depositRouter requires the party's signature even when the party is the caller
  for:
  - what
- id: fulfil-sig
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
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
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: src/Vault.sol
  line: 243
  has: token.safeTransferFrom(from, address(this), request.sources[chainIndex].value);
  says: deposits are the users' own tokens, pulled from the signing party
  for:
  - whose
- id: no-1271
  bytecode: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - action
  - justification
  - what
- id: upgrade
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: src/Vault.sol
  line: 129
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: the vault is a UUPS proxy that an UPGRADER_ROLE holder can upgrade
  for:
  - notes
- id: impl
  storage: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ded92703c7883ebdc983d1aab1ddefec5eea13d5'
  says: this address runs implementation 0xded9 at the block
  for:
  - notes
- id: verifier
  call: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb2aae56e04a0ecce2db783ad104ba6982fa4790cb3ca68c3b2b07ae138c35270'
  - '0x5d7bb9e670991989a136f485740d0a261b54a5aa'
  is: true
  says: 0x5d7b holds SETTLEMENT_VERIFIER_ROLE at the block
  for:
  - notes
- id: relayer
  call: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x98cc91a5442060c87a4011de96e2926e239b5530239140eb873f560f7086b24f'
  - '0x6002440ba96e0ad91b62cc088370c8b1dfd7d5ef'
  is: true
  says: the relayer of the replayed deposit holds MIDDLEWARE_ROLE
  for:
  - notes
- id: copy-impl
  storage: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000568cebd3e7ff50be202366e6789845b906cfdd07'
  says: the other proxy runs implementation 0x568c
  for:
  - notes
- id: expiry-guard
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: src/Vault.sol
  line: 227
  has: require(request.expiry > block.timestamp
  says: deposit's last guard is the request's own expiry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a009a9fd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: a real relayed deposit reverts under EIP-8151 alone and succeeds with more
    gas; a PQ-18 (relayer gas limit, LOW) finding is missing for this address; justification: ''Breaks only if a
    user moves its account to real code'' is contradicted by that replay; it should say the signature lockout needs
    a migration while tight relayer gas limits fail at activation; action: the ERC-1271 option needs an UPGRADER_ROLE
    holder whose identity and liveness are not established (the card was edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: deposits and fills need an ECDSA signature from the named user, no ERC-1271
    path. LOW to INFORMATIONAL. Refuter''s objections resolved: the relayed-deposit gas failure (0xb18ea9d6) is
    the separate existing card vault-a009a9fd-sender-gas-limits, now named in related, and the justification says
    so; the upgrade option was dropped from the action because the UPGRADER_ROLE holder is not established.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: request check recovers by ECDSA against the named user, no 1271; step 6: live, deposit guards end at expiry (expiry-guard, line 227), no pause"
  claims: "c1aa2974f46f5f7f23bb49fda048c7117af2ec9e8f069b84d7c908b4c015906a"
related: [vault-a009a9fd-sender-gas-limits, vault-86b60e81-entry-by-own-signature-only]
---

## What happens

This vault takes deposits for cross-chain transfers and pays out fills. Each deposit and each fill needs the user's own ECDSA signature, even when the user sends the call. A user whose account moves to real code can no longer enter; an EIP-7702 delegation keeps working.

## Evidence

- [The request check](https://etherscan.io/address/0xded92703c7883ebdc983d1aab1ddefec5eea13d5#code) recovers the signer with ECDSA and accepts it only if it is the user named in the request.
- [deposit and fulfil](https://etherscan.io/address/0xded92703c7883ebdc983d1aab1ddefec5eea13d5#code) both revert unless that check passes, whoever sends the call.

## Reviewer notes

### Mechanism

The proxy runs Vault 1.0.0 (implementation 0xded9...). _verifyRequest (lines 188-200) builds an EIP-191 message from the request hash, recovers the signer with OpenZeppelin ECDSA and returns signer == from, where from is the Ethereum party of the request. deposit (216-219), depositMayan (279-282), depositRouter (344-352) and fulfil (424-427) all require it, whether or not msg.sender is the user; deposit pulls the tokens from that user (243). No function registers an intent for the caller without a signature, and the code has no ERC-1271 call. Under EIP-8151 a party whose account has real code recovers nothing, so it can neither deposit nor have a fill delivered on Ethereum. A deposit already made elsewhere whose fill here fails is, per the code's own comment (430-432), refunded through settle, which the settlement verifier signs, not the user. The contract is a UUPS proxy: _authorizeUpgrade requires UPGRADER_ROLE (line 129).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation's code holds no 0x1626ba7e selector, and _verifyRequest only compares the recovered address (lines 198-199).
- Ruled out: a direct path: deposit, depositMayan and depositRouter require the signature even when the user sends the call; there is no other deposit function.
- Ruled out: settle is a separate issue: it trusts SETTLEMENT_VERIFIER_ROLE, held at the block by 0x5d7bb9e670991989a136f485740d0a261b54a5aa (an account with no code); the admin can grant that role to another key. That is a rotate-signer notice for its own row, not this card.
- Ruled out: replay 0xb18ea9d61f5cc4da7288207aa2e955604333aa29dc420cd7041cb946da8313d3 (a deposit relayed by 0x6002440ba96e0ad91b62cc088370c8b1dfd7d5ef, which holds MIDDLEWARE_ROLE, gas limit 177,027, used 169,600 today) reverts under EIP-8151 alone with 174,602 gas used; no more-gas run is on record, so it is not cited here. It is a lead for a sender-gas-limits row on the relayer's gas limit.
- Ruled out: copies: proxy 0x86b60e813f9b739516ddbdc443526be5ef8336aa runs the same family through implementation 0x568cebd3e7ff50be202366e6789845b906cfdd07 (its EIP-1967 slot at the block) and holds no ETH; 0x568c... and 0xded9... are implementations. This address is itself in use (394 calls in 90 days), so the card is its own.
- Ruled out: who holds DEFAULT_ADMIN_ROLE and UPGRADER_ROLE was not read: it needs RoleGranted logs.
- Ruled out: a dormant or closed path: deposit (lines 221-227) and fulfil (428-434) check only the request's chain, universe, nonce and expiry, with no pause; the vault had 394 calls in the 90 days to the block, so the path is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
