---
id: tornomytokengateway-14f8b348-rotate-signer-before-migrating
format: 2
title: tDOGE gateway stops minting if its mint key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the mint key's account moves to real code; the owner or the key can set a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  name: TornomyTokenGateway
  code: verified
  code_url: https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code
  copies: 3
  family: 00cbd3b11ef5aec2304e79abf418a3ce
  upgradeable: 'no'
  admin: '0x77c102a83f13d0f9824a1e3831c01756862940f8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint authority with updateMintAuthority before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  file: TornomyTokenGateway.sol
  line: 1662
  has: address signer = ECDSA.recover(ethSignedMessageHash, _sig);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  file: TornomyTokenGateway.sol
  line: 1663
  has: return mintAuthority == signer;
  says: the recovered address must equal the stored mint authority
  for:
  - evidence-1
  - justification
  - what
- id: mintcall
  source: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  file: TornomyTokenGateway.sol
  line: 1569
  has: if (!verifySignature(signedMessageHash, _sig)) {
  says: mint reverts when the signature check fails
  for:
  - evidence-1
  - what
- id: mints
  source: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  file: TornomyTokenGateway.sol
  line: 1598
  has: token.mint(_recipient, receivedAmount);
  says: a valid request mints tokens to the recipient
  for:
  - what
- id: setter
  source: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  file: TornomyTokenGateway.sol
  lines:
  - 1498
  - 1508
  has: mintAuthority = _nextMintAuthority;
  says: updateMintAuthority stores a new mint authority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  file: TornomyTokenGateway.sol
  line: 1445
  has: msg.sender == mintAuthority || msg.sender == owner(),
  says: the owner or the current mint authority may call updateMintAuthority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authority
  call: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  fn: mintAuthority()(address)
  is: '0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8'
  says: the mint authority at the block
  for:
  - evidence-2
- id: authcode
  code: '0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8'
  is: empty
  says: the mint authority has no code at the block
  for:
  - evidence-2
- id: owner
  call: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  fn: owner()(address)
  is: '0x77c102a83f13d0f9824a1e3831c01756862940f8'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x77c102a83f13d0f9824a1e3831c01756862940f8'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x77c102a83f13d0f9824a1e3831c01756862940f8'
  is: 36
  says: the owner has sent 36 transactions
  for:
  - notes
- id: tokenowner
  call: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  fn: owner()(address)
  is: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  says: the gateway owns the token, so it is the one that mints it
  for:
  - what
- id: symbol
  call: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  fn: symbol()(string)
  is: tDOGE
  says: the token is tDOGE
  for:
  - what
- id: supply
  call: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  fn: totalSupply()(uint256)
  is: '24977738750000000000'
  says: about 24.98 tDOGE exist
  for:
  - notes
- id: nextn
  call: '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  fn: nextN()(uint256)
  is: '4'
  says: four mints and burns have been recorded
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  is: '0'
  says: the gateway holds no ETH
  for:
  - notes
- id: tdogebal
  call: '0x7e17c0247dfece6fa0f36396df4b46680c175156'
  fn: balanceOf(address)(uint256)
  args:
  - '0x14f8b3488d07118ca6885568a61797a9c93593c0'
  is: '0'
  says: the gateway holds no tDOGE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-14f8b348, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TornomyTokenGateway owns tDOGE and mints it only on a request whose plain ecrecover matches the
    stored mint authority (no ERC-1271 path). The authority has no code; minting stops only if it moves to real
    code: a migration notice, INFORMATIONAL, PQ-17 (was LOW). The owner (no code, 36 transactions) or the authority
    itself replaces the key with updateMintAuthority first; the authority can already void unredeemed signatures
    by setting a new key, so not a rechecked signature. Holds no ETH or tDOGE; whose stays empty. One exact code
    copy by the same deployer, 0x5352c7d32c79435bdfc0c58523353957466552ad, is listed on the task. Refuter agreed;
    no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (TornomyTokenGateway.sol:1660-1664) requires ecrecover to equal mintAuthority with no ERC-1271 path; updateMintAuthority (1498, guard 1445) lets owner or key rotate it."
  claims: "db154e1729ebcb7b5e2af8891a1564272ceabc8955c43f81f5072c5d3503ee49"
related: [tornomytokengateway-5352c7d3-rotate-signer-before-migrating]
---

## What happens

This gateway mints tDOGE when a request carries an ECDSA signature from one stored mint authority key. If that key's account moves to real code, mint requests fail; an EIP-7702 delegation keeps working, and the owner or the key itself can set a new key.

## Evidence

- [verifySignature](https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code) recovers the signer with ecrecover and compares it with the stored mintAuthority; mint reverts otherwise.
- [updateMintAuthority](https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code) lets the owner or the mint authority replace the key; both are accounts without code.

## Reviewer notes

### Mechanism

mint hashes symbol, recipient, amount, caller and nHash, rejects a spent hash, and calls verifySignature (line 1569). verifySignature (lines 1655-1664) wraps the hash as an eth_sign message, recovers it with the ECDSA library (65-byte signature, low s, v 27/28, then ecrecover, line 134) and returns mintAuthority == signer. On success it marks the hash spent and mints the amount minus the fee to the recipient and the fee to feeRecipient through the tDOGE token, whose owner is this gateway (token mint is onlyOwner, line 1330). updateMintAuthority (lines 1498-1510) is guarded by onlyOwnerOrMintAuthority (line 1445): the owner (an account with 36 transactions and no code) or the current authority (no code, nonce 0) can set any non-zero new key. At the block the gateway's counter nextN is 4 (four mints and burns ever), it holds no ETH and no tDOGE, and tDOGE's supply is about 24.98 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an authority with code: verifySignature has none (lines 1655-1664).
- Ruled out: a rated rechecked-signature issue: the mint authority can already void unredeemed mint signatures without migrating, by setting a new key through updateMintAuthority, so migrating adds nothing.
- Ruled out: a fixed gas amount: the ECDSA library calls ecrecover through Solidity, which forwards all gas (line 134).
- Ruled out: a direct mint without a signature: token.mint is onlyOwner and the owner is the gateway; the gateway mints only in mint (signed) and burn (the fee). The gateway owner can move token ownership with transferTokenOwnership, which is an owner path to new minting code.
- Ruled out: the two other addresses said to run this code: not reviewed here; the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
