---
id: stbl2-24e1ad5b-signed-shortcut-lost
format: 2
title: STBL2 permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  name: STBL2
  code: verified
  code_url: https://etherscan.io/address/0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6#code
  proxy_of: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  copies: 6
  family: 1ead234a057fd16c0850d7446ffc0bb3
  upgradeable: 'yes'
  admin: '0x3c69042cd3bdec3ccf926c4d5583f38b0f3c1b62'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that a direct approve call keeps
  working.
evidence_level: source
checks:
- id: proxy-code
  code: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  is: contract
  bytes: 134
  says: the address holds 134 bytes of code
  for:
  - evidence-3
- id: impl-slot
  storage: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  says: the proxy's EIP-1967 implementation slot holds 0xd7e290c2
  for:
  - evidence-3
- id: symbol
  call: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  fn: symbol()(string)
  is: STBL
  says: the token's symbol at the block is STBL
  for:
  - what
- id: supply
  call: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens have been issued at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - evidence-3
  - what
- id: document
  call: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  fn: documentUrl()(string)
  is: ''
  says: no legal document is set at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  fn: owner()(address)
  is: '0x3c69042cd3bdec3ccf926c4d5583f38b0f3c1b62'
  says: owner() returns 0x3c69042c at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x3c69042cd3bdec3ccf926c4d5583f38b0f3c1b62'
  is: contract
  bytes: 171
  says: the owner address holds 171 bytes of code
  for:
  - evidence-3
  - what
- id: issuer-role
  call: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x114e74f6ea3bd819998f78687bfcb11b140da08e9b7d222fa9c1f1ba1f2aa122'
  - '0x3c69042cd3bdec3ccf926c4d5583f38b0f3c1b62'
  is: true
  says: the owner holds ISSUER_ROLE at the block
  for:
  - evidence-3
  - what
- id: owner-passes
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: contracts/base/token-compliance/TokenComplianceUpgradeable.sol
  lines:
  - 321
  - 323
  has: return hasRole(role, account) || account == owner();
  says: the owner passes every onlyRoleOrOwner check
  for:
  - evidence-3
  - what
- id: setdoc
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: contracts/base/token-compliance/TokenComplianceUpgradeable.sol
  line: 223
  has: function setDocument(string calldata newDoc) external onlyRoleOrOwner(CONTROLLER_ROLE) {
  says: setDocument is open to a controller or the owner
  for:
  - evidence-3
  - what
- id: setdoc-unpauses
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: contracts/base/token-compliance/TokenComplianceUpgradeable.sol
  line: 230
  has: _unpause();
  says: setDocument unpauses the token in the same call
  for:
  - evidence-3
  - what
- id: mint
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: contracts/base/token-core/TokenCoreUpgradeable.sol
  line: 140
  has: function mint(address to, uint256 amount) external onlyIssuer {
  says: mint is open to an issuer and mints new tokens
  for:
  - evidence-3
  - what
- id: pause-transfers
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: contracts/base/token-compliance/TokenComplianceUpgradeable.sol
  line: 265
  has: function validateTransfer(address, address to, uint256) public view whenNotPaused {
  says: the paused check stands on validateTransfer
  for:
  - notes
- id: update-validates
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: contracts/tokens/stbl2/STBL2.sol
  line: 90
  has: validateTransfer(from, to, amount);
  says: every token update passes the paused check
  for:
  - notes
- id: permit-fn
  selector: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 47
  - 70
  has: function permit(
  says: permit is defined here, and this is its whole body
  for:
  - evidence-1
- id: deadline
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 56
  has: if (block.timestamp > deadline) {
  says: 'guard: the deadline is the caller''s own argument, set ahead by the holder'
  for:
  - notes
- id: nonce
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 60
  has: _useNonce(owner)
  says: 'guard: a per-holder counter that a fresh signature meets'
  for:
  - notes
- id: permit-recover
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-fn
  selector: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve entry point
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 156
  - 163
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature entry point
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature entry point
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c35405cc22bb52377781c31b1c0d13e8696aefe27398bacbfcee9ef42d0cf9b8a2b0cece580b517c3693c7a8b5bda8d362ea47492161732a13ea096f8865ea364'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: a valid permit from a fresh holder succeeds at the block
  for:
  - notes
- id: approve-live
  call: '0x24e1ad5bce9bb73de14e8683253cae09f2bad263'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x3333333333333333333333333333333333333333'
  is: true
  says: approve from an arbitrary account returns true while paused
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24e1ad5b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: STBL2''s permit recovers with ECDSA and requires the holder named, with no ERC-1271 selector,
    and approve stays open beside it; the pause gates only transfers (whenNotPaused is on validateTransfer, not
    on permit or _approve), and a fresh permit succeeds at the block. The token is paused and has no supply; its
    owner (a 171-byte contract with ISSUER_ROLE) can setDocument, which unpauses it, and mint. Re-rated LOW to INFORMATIONAL
    (migration notice, PQ-19), confirmed from source. Refuter agreed; it checked the implementation behind the proxy
    and the pause''s reach. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the holder, with no ERC-1271 selector; approve stays open and the pause gates only transfers; a fresh permit succeeds at the block; the owner can unpause and mint"
  claims: "b9b8f3ae80e0802a71c0aac1f5c1b5e776507c295bbc8ce41b530583c91818ae"
related: []
---

## What happens

STBL2 is an ERC-20 token: a holder approves a spender by ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At the block it is paused and has issued nothing; its owner can set the document, which unpauses it, and mint.

## Evidence

- [permit](https://etherscan.io/address/0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6#code) recovers the signer with ECDSA and requires it to equal the holder; the token never asks the holder's account.
- [approve](https://etherscan.io/address/0xd7e290c29b4c538275c4cfc5e1fe2b6e4195d7f6#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x24e1ad5bce9bb73de14e8683253cae09f2bad263#code) is paused and has issued nothing at the block; its owner can set the document, which unpauses it, and mint.

## Reviewer notes

### Mechanism

STBL2 is a 134-byte ERC-1967 proxy at 0x24e1ad5b whose implementation 0xd7e290c2 composes OpenZeppelin's ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, builds the EIP-712 hash with the holder's nonce (_useNonce, line 60), recovers the signer with ECDSA.recover (line 64; ECDSA.tryRecover calls ecrecover at ECDSA.sol line 148, forwarding all gas) and requires signer == owner (line 65), then sets the allowance (line 69). It has no ERC-1271 branch, and neither isValidSignature selector is in the implementation's runtime code. approve (ERC20Upgradeable.sol, lines 156-163) sets msg.sender's own allowance with no signature. The pause stands on neither: whenNotPaused is only on validateTransfer (TokenComplianceUpgradeable.sol, line 265), which STBL2's _update calls (line 90); _approve does not call it. At block 26,438,999 the proxy answers symbol STBL, totalSupply 0, paused true, documentUrl empty, owner 0x3c69042c, a 171-byte contract. The owner passes every onlyRoleOrOwner check (_hasRoleOrOwner, lines 321-323) and holds ISSUER_ROLE, so it can setDocument (line 223; that call unpauses at line 230) and mint (TokenCoreUpgradeable.sol, line 140).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code test for holders with real code: neither isValidSignature selector is in the implementation's runtime code, and permit never calls the holder's account.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards all gas (ECDSA.sol line 148); the study's scan found no gas constant and the dossier lists no replay.
- Ruled out: the signed path being the only way: approve sets the caller's own allowance, and a call from an arbitrary account returns true at the block.
- Ruled out: a shut signed path: permit carries only the deadline (the caller's own argument) and the per-holder nonce; the pause is on validateTransfer, not on permit, and a valid permit call succeeds at the block.
- Ruled out: a rated issue beside this notice: the dossier lists no replay and no traced recovery for the family, so nothing here fails on activation day; permit's signature is used in the same call that sets the allowance, not re-checked later.
- Ruled out: this address being an implementation or a retired copy: it is the token's own 134-byte proxy, initialized (symbol, owner, supply and document read through it), not the implementation 0xd7e290c2.
- Ruled out: an unused copy: totalSupply here is 0 and the dossier's 90-day read shows no call; the five other addresses that run this code are their own rows, and the study's family table gives the family no value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
