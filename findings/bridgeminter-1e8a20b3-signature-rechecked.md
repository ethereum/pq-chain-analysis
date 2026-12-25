---
id: bridgeminter-1e8a20b3-signature-rechecked
format: 2
title: Bridge recipients lose their mint if the approver or notary takes real code
status: confirmed
severity: HIGH
justification: A party that bridged loses its mint if a signer takes real code; the token owner Safe can set a new issuer.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  name: "BridgeMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e8a20b32c5353315813fe077a05d6b917568b52#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 75
  last: 2026-11-20
impact: funds-loss
action: Have the WIN token owner set a new issuer that pays pending recipients, or check signers through ERC-1271, before a signer migrates.
evidence_level: source
primitive: ecrecover
checks:
- id: approver-slot
  storage: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  slot: "0"
  is: "0x00000000000000000000000008d9cba3d99296a6eaeeb17a511ea6ffb6e04444"
  says: slot 0 holds the approver 0x08d9cba3d99296a6eaeeb17a511ea6ffb6e04444
  for: [what, evidence-1, justification, action, notes]
- id: notary-slot
  storage: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  slot: "1"
  is: "0x000000000000000000000000048d4c7422fa8c3081b83cb6ef5c2d98d36da700"
  says: slot 1 holds the notary 0x048d4c7422fa8c3081b83cb6ef5c2d98d36da700
  for: [what, evidence-1, justification, action, notes]
- id: token-slot
  storage: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  slot: "2"
  is: "0x000000000000000000000000b10cb07ca2cdac77fbb5707f6690301f9d036f45"
  says: slot 2 holds the token 0xb10cb07ca2cdac77fbb5707f6690301f9d036f45
  for: [what, evidence-3, action, notes]
- id: domain-slot
  storage: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  slot: "4"
  is: "0xbcf2ac5b333493768df49e8754549f4c8243434988b098fc7898060a3c389b75"
  says: slot 4 holds the EIP-712 domain separator
  for: [what, notes]
- id: approver-code
  code: "0x08d9cba3d99296a6eaeeb17a511ea6ffb6e04444"
  is: empty
  says: the approver's account has no code at the block
  for: [what, evidence-1, justification, action, notes]
- id: notary-code
  code: "0x048d4c7422fa8c3081b83cb6ef5c2d98d36da700"
  is: empty
  says: the notary's account has no code at the block
  for: [what, evidence-1, justification, action, notes]
- id: approver-nonce
  nonce: "0x08d9cba3d99296a6eaeeb17a511ea6ffb6e04444"
  is: 0
  says: the approver has sent no transaction, so it is presumed live
  for: [notes, justification]
- id: notary-nonce
  nonce: "0x048d4c7422fa8c3081b83cb6ef5c2d98d36da700"
  is: 0
  says: the notary has sent no transaction, so it is presumed live
  for: [notes, justification]
- id: bridge-mint
  source: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  file: bridge_minter.sol
  lines: [43, 59]
  has: IMinter(tokenAddress).mint(sender, bridgedAmount);
  says: bridge mints the bridged amount to the sender after both signature checks
  for: [what, evidence-1, justification, action]
- id: check-approver
  source: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  file: bridge_minter.sol
  lines: [51, 52]
  has: require(checkEncoding(approvedMessage,messageHash,hashToVerify,approver));
  says: bridge requires the approver's signature over the message
  for: [what, evidence-1, justification]
- id: check-notary
  source: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  file: bridge_minter.sol
  lines: [51, 52]
  has: require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));
  says: bridge requires the notary's signature over the same message
  for: [what, evidence-1, justification]
- id: check-encoding
  source: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  file: bridge_minter.sol
  lines: [61, 68]
  has: return signer == recoverSigner(messageHash, signedMessage);
  says: checkEncoding compares the recovered signer with the stored signer
  for: [what, evidence-1, justification]
- id: ecrecover
  source: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  file: bridge_minter.sol
  line: 108
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover recovers the signer with ecrecover
  for: [what, evidence-1, justification]
- id: zero
  source: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  file: bridge_minter.sol
  lines: [109, 111]
  has: return address(0);
  says: a recovery that returns no address is rejected
  for: [what, justification]
- id: ctor
  source: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  file: bridge_minter.sol
  lines: [23, 24]
  has: approver = _approver;
  says: the constructor sets the approver and notary once
  for: [what, justification, notes]
- id: no-setapprover
  selector: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  fn: setApprover(address)
  absent: true
  says: the code has no setApprover function
  for: [notes, justification]
- id: no-upgrade
  selector: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [notes, justification, upgradeable]
- id: bridge-tx
  tx: "0xe3d44f1136f8630d447e90718913dc766b2f4bb2a795bec39b27127531ed9d34"
  to: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  ok: true
  says: this bridge transaction to the minter succeeded at block 26,453,338
  for: [what, evidence-2, notes]
- id: bridge-call
  call: "0x1e8a20b32c5353315813fe077a05d6b917568b52"
  data: "0x9e07f0db000000000000000000000000fa86c8fe5c9814b68077f7f6bcea8bee71e1389d000000000000000000000000000000000000000000000000000003592f0b4997e3edb453b95ff6e03d4041a26da6ec43e0eb793aa5977f4d3bc3a7450de9486f32f8727d6f27a92f4169e67355493ddf07b8d006dabd21aa73d1a9be8283f48b00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004155497ce9c5c8954aeb904f7ac561b7f8efb0e37dff5b66835447823444ef03782c12802a3722d1366fb55e8d3786fcd9f7549ed7e8f21ac0abacaefcc9ac5ee51c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a0db91f98d58118031567364339abdf5a31aa5148ac8fd09f5323ee69c4958160a973720f3f5c73daf2dc3b9854c963ac61afdd60c7de69053b93deef2ad92b51c00000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: the same bridge calldata at the block reverts because its nonce is already used
  for: [what, notes]
- id: token-name
  call: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  fn: name()(string)
  is: Win
  says: the token's name is Win
  for: [what, evidence-3, notes]
- id: token-symbol
  call: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  fn: symbol()(string)
  is: WIN
  says: the token's symbol is WIN
  for: [what, evidence-3, notes]
- id: token-issuer
  storage: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  slot: "2"
  is: "0x0000000000000000000000081e8a20b32c5353315813fe077a05d6b917568b52"
  says: slot 2 holds the minter as issuer packed with decimals 8
  for: [what, evidence-3, action, justification, notes]
- id: token-owner
  storage: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  slot: "0"
  is: "0x00000000000000000000000069a28508a0ef383655030f63e250f0b70d6d8e14"
  says: slot 0 holds the token owner 0x69a28508a0ef383655030f63e250f0b70d6d8e14
  for: [action, justification, notes]
- id: owner-safe
  call: "0x69a28508a0ef383655030f63e250f0b70d6d8e14"
  fn: getOwners()(address[])
  is:
  - "0xAB0C93059B8B0b8f56FEEE1EF673F13A0FE98b35"
  - "0x777822Bc54A1d02b3aE69c283E56550E0Cd3df83"
  says: the token owner is a Safe with two owner accounts
  for: [action, justification, notes]
- id: owner-threshold
  call: "0x69a28508a0ef383655030f63e250f0b70d6d8e14"
  fn: getThreshold()(uint256)
  is: 2
  says: both Safe owners must confirm a call
  for: [action, justification, notes]
- id: owner-safe-nonce
  call: "0x69a28508a0ef383655030f63e250f0b70d6d8e14"
  fn: nonce()(uint256)
  is: 1
  says: the Safe has executed one transaction
  for: [notes]
- id: owner-one-code
  code: "0xab0c93059b8b0b8f56feee1ef673f13a0fe98b35"
  is: empty
  says: the first Safe owner's account has no code at the block
  for: [action, notes]
- id: owner-two-code
  code: "0x777822bc54a1d02b3ae69c283e56550e0cd3df83"
  is: empty
  says: the second Safe owner's account has no code at the block
  for: [action, notes]
- id: owner-one-nonce
  nonce: "0xab0c93059b8b0b8f56feee1ef673f13a0fe98b35"
  is: 2
  says: the first Safe owner has sent two transactions
  for: [notes, action]
- id: owner-two-nonce
  nonce: "0x777822bc54a1d02b3ae69c283e56550e0cd3df83"
  is: 0
  says: the second Safe owner has sent no transaction, so it is presumed live
  for: [action, notes]
- id: set-issuer
  selector: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  fn: setIssuer(address)
  says: the WIN token has setIssuer(address)
  for: [action, justification, notes]
- id: set-issuer-owner
  call: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  fn: setIssuer(address)()
  args: ["0x2222222222222222222222222222222222222222"]
  from: "0x69a28508a0ef383655030f63e250f0b70d6d8e14"
  is: []
  says: the token owner's call to setIssuer succeeds
  for: [action, justification, notes]
- id: set-issuer-denied
  call: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  fn: setIssuer(address)()
  args: ["0x2222222222222222222222222222222222222222"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: an account other than the token owner cannot set the issuer
  for: [action, notes]
- id: token-mint
  source: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  file: token.sol
  lines: [101, 104]
  has: function mint(address to, uint256 value) external only(issuer) {
  says: the token mints only from its issuer
  for: [what, action, justification, notes]
- id: token-setissuer
  source: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  file: token.sol
  lines: [87, 92]
  has: function setIssuer(address newIssuer) external only(owner) {
  says: setIssuer is only for the token owner and writes issuer
  for: [action, justification, notes]
- id: token-issuer-assign
  source: "0xb10cb07ca2cdac77fbb5707f6690301f9d036f45"
  file: token.sol
  line: 90
  has: issuer = newIssuer;
  says: setIssuer writes the issuer
  for: [action, justification, notes]
sources:
- who: "skylenet:T-01a28df1-c9b1-768e-8d3b-fe84d5e8081a, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mints need EIP-712 signatures of the stored approver and notary recovered by ecrecover only (check-approver, check-notary, ecrecover); a migrated signer stops pending mints. The WIN token's live 2-of-2 Safe owner can set a new issuer (token-owner, owner-safe, set-issuer-owner, set-issuer-denied): a simple update, LOW. Every check re-ran ok."
  claims: "de8df396865784f1f2ebe9acbc78392001cb1fa2bce28899bccfdc62a0dbfa3f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R4: the bridged tokens left before the mint, and a migrated approver or notary voids it for good unless the WIN token's live 2-of-2 Safe sets another issuer (set-issuer-owner). Every check re-ran at the block."
  claims: "6b274e9d2149299ce5227b5c213530550aa0843e86cefe8c2fe52a837dcee83f"
related: []
---

## What happens

The bridge minter mints WIN to a recipient when a transaction carries EIP-712 signatures from its stored approver and notary. Both are recovered with ecrecover only. If either account takes real code, its signature stops recovering, the mint reverts, and the recipient loses the tokens it bridged.

## Evidence

- [bridge_minter.sol](https://etherscan.io/address/0x1e8a20b32c5353315813fe077a05d6b917568b52#code) recovers the approver's and notary's ECDSA signatures with ecrecover and mints WIN to the sender.
- A [bridge transaction](https://etherscan.io/tx/0xe3d44f1136f8630d447e90718913dc766b2f4bb2a795bec39b27127531ed9d34) succeeded: two signatures recover the approver and notary and WIN goes to the sender.
- The [WIN token](https://etherscan.io/address/0xb10cb07ca2cdac77fbb5707f6690301f9d036f45#code) names this minter as its issuer; its owner is a 2-of-2 Safe that can set a new issuer.

## Reviewer notes

### Mechanism

bridge (bridge_minter.sol 43-59) checks the nonce unused, hashes keccak256("SignedMessage(bytes32 key,address sender,uint256 amount)") over nonce, sender and bridgedAmount, and requires the approver's and notary's checkEncoding (51-52). checkEncoding (61-68) requires messageHash == keccak256(abi.encodePacked("\x19\x01", domainSeparator, hashToVerify)) and recovers the signer; tryRecover (97-114) calls ecrecover and returns address(0) on failure. On both matches it marks the nonce used and mints WIN to sender (55). The constructor writes approver and notary (23-24); there is no owner, setter or upgrade. A relayer submits the off-chain-signed message later. With real code at either signer, ecrecover returns no address and the mint reverts for good: the recipient loses its bridged tokens. The WIN token's owner (a 2-of-2 Safe) can setIssuer (token.sol 87-92) to replace this minter with one that mints pending amounts or checks signers through ERC-1271: a setting in the token that trusts this minter, so HIGH under R4. Only the signers' own code could vouch, which they will not when they gain.

Rated HIGH (R4, the owner, 2026-12-25): the recipient loses the mint without the update.

### Checks

- Header: verified BridgeMinter (1,409 bytes, no proxy or upgrade selector), value $0, 75 calls in the 90 days to 2026-11-20.
- Storage: slots 0/1 hold the approver 0x08d9cba3... and notary 0x048d4c74..., slot 2 the token, slot 4 the domain separator; both signers are code-free with nonce 0 (presumed live).
- Source: the constructor writes the signers (23-24); bridge requires both signatures (51-52); checkEncoding compares the recovered signer (67); tryRecover calls ecrecover (108) and returns address(0) when it fails (109-111).
- Ran the real bridge calldata (tx 0xe3d44f11...) against the block's state: two ECRECOVER calls recover the signers, the nonce is marked used, WIN mints to 0xfa86c8fe...; it succeeded at block 26,453,338 and the same calldata at the block reverts.
- Ruled out PQ-17: the signers cannot cancel a message (no setter) and the recipient's tokens already left on the source chain, so PQ-15 applies.
- Ruled out fixed gas: the code forwards Solidity's gas to ecrecover, not a constant.
- The update path is live: setIssuer succeeds from the owner and reverts for an outsider, so setIssuer is the simple update and the minter's missing path is not CRITICAL.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000; filed from #4008.
- 2026-12-20: confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM), a reader of another model family: every check re-read at block 26660000; the update-path question settled from the live owner Safe and its setIssuer call (LOW stands).
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the recipient loses the bridged tokens without the update.

