---
id: forwarder-dc312949-own-signature-only-exit
format: 2
title: cNGN minters lose their mint right if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Mint runs only on a forwarded ECDSA signature, and an admin the owner can fix blocks it at the block.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc3129494eaf16f56021a2e7d6c6477f3d7eac29'
  name: Forwarder
  code: verified
  code_url: https://etherscan.io/address/0xdc3129494eaf16f56021a2e7d6c6477f3d7eac29#code
  copies: 1
  upgradeable: 'no'
  admin: '0x18645845e704088da4c1bc95968e16673c540c13'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add the token as a trusted contract on the admin, then tell minters to mint before moving to real code.
evidence_level: source
checks:
- id: trusted
  call: '0xe812925f127264449c773f30c974438753ef6772'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xdc3129494eaf16f56021a2e7d6c6477f3d7eac29'
  is: 'true'
  says: the cNGN token at 0xE812925f trusts this forwarder at the block
  for:
  - what
- id: mint-only
  source: '0x5e4418aaac5ae6943a45953574186c78641b56d1'
  file: contracts/Cngn.sol
  lines:
  - 208
  - 211
  has: onlyDeployerOrForwarder
  says: mint runs only for the token owner or a trusted forwarder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deployer
  source: '0x5e4418aaac5ae6943a45953574186c78641b56d1'
  file: contracts/Cngn.sol
  lines:
  - 35
  - 40
  has: msg.sender == owner() || isTrustedForwarder(msg.sender),
  says: a direct call from a minter is refused
  for:
  - evidence-1
  - justification
- id: msgsender
  source: '0x5e4418aaac5ae6943a45953574186c78641b56d1'
  file: contracts/Cngn.sol
  lines:
  - 78
  - 86
  has: signer := shr(96, calldataload(sub(calldatasize(), 20)))
  says: the minter is taken from the last 20 bytes of the forwarded call
  for:
  - evidence-1
  - what
- id: canmint
  source: '0x5e4418aaac5ae6943a45953574186c78641b56d1'
  file: contracts/Cngn.sol
  line: 223
  has: IAdmin(adminOperationsContract).canMint(signer),
  says: an admin contract must authorize the signer to mint
  for:
  - notes
- id: verify
  source: '0xdc3129494eaf16f56021a2e7d6c6477f3d7eac29'
  file: contracts/Forwarder.sol
  line: 113
  has: ).recover(signature);
  says: verify recovers the request's signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xdc3129494eaf16f56021a2e7d6c6477f3d7eac29'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the forwarder's code has no ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0xe812925f127264449c773f30c974438753ef6772'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no cNGN exists at this token at the block
  for:
  - what
- id: admin
  storage: '0xe812925f127264449c773f30c974438753ef6772'
  slot: '0x00000000000000000000000000000000000000000000000000000000000000cf'
  is: '0x0000000000000000000000009a09c6bf4d4a2ccf3d28c0249201af5f269ae116'
  says: the token's admin operations contract is 0x9a09c6bf
  for:
  - what
- id: trusted-contract
  call: '0x9a09c6bf4d4a2ccf3d28c0249201af5f269ae116'
  fn: trustedContract(address)(bool)
  args:
  - '0xe812925f127264449c773f30c974438753ef6772'
  is: 'false'
  says: the admin does not trust the token at the block
  for:
  - what
- id: admin-owner
  call: '0x9a09c6bf4d4a2ccf3d28c0249201af5f269ae116'
  fn: owner()(address)
  args: []
  is: '0x18645845E704088da4C1bC95968E16673C540C13'
  says: the admin's owner is the live account 0x18645845
  for:
  - what
- id: reopen
  call: '0x9a09c6bf4d4a2ccf3d28c0249201af5f269ae116'
  fn: addTrustedContract(address)(bool)
  args:
  - '0xe812925f127264449c773f30c974438753ef6772'
  from: '0x18645845E704088da4C1bC95968E16673C540C13'
  is: 'true'
  says: the admin's owner can add the token as a trusted contract and reopen mint
  for:
  - what
- id: mint-reverts
  call: '0xe812925f127264449c773f30c974438753ef6772'
  data: '0x94bf804d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111118645845e704088da4c1bc95968e16673c540c13'
  from: '0xdc3129494eaf16f56021a2e7d6c6477f3d7eac29'
  reverts_with: Not authorized
  says: mint with the owner appended, called by the forwarder, reverts at removeCanMint at the block
  for:
  - what
- id: remove
  source: '0x5e4418aaac5ae6943a45953574186c78641b56d1'
  file: contracts/Cngn.sol
  line: 232
  has: bool removed = IAdmin(adminOperationsContract).removeCanMint(signer);
  says: mint revokes the authorization through the admin contract
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc312949-3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The cNGN token 0xE812925f trusts the forwarder 0xdc312949 at the block; its mint is onlyDeployerOrForwarder
    and takes the minter from the forwarded call, requires the admin''s canMint and then revokes it with removeCanMint
    (Cngn.sol 78-86, 208-232). The admin 0x9a09c6bf does not trust the token at the block, so mint reverts Not authorized,
    and the admin''s owner 0x18645845 can add the token back with addTrustedContract. A minter whose account takes
    real code cannot sign a request and has no direct call. PQ-16 own-signature-only-exit, INFORMATIONAL, with the
    dormancy stated; third refuter agrees, card check accepted.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. The cNGN token 0xE812925f trusts the forwarder 0xdc312949; its mint is onlyDeployerOrForwarder and reads the minter from the last 20 bytes of the forwarded call (Cngn.sol lines 78-86, 208-232), requires the admin's canMint, then revokes it through removeCanMint; the admin 0x9a09c6bf does not trust the token at the block (trustedContract false), so mint reverts Not authorized, and its owner 0x18645845 can call addTrustedContract to reopen it. The forwarder recovers the request's sender with ECDSA and has no ERC-1271 path, and totalSupply is 0, so the dormancy and the right are stated correctly."
  claims: "14538694da50b48a0ead645b05fd659f2149c84a7c864e058dfa9cd1041b855a"
related: []
---

## What happens

The cNGN token 0xE812925f trusts this forwarder, and mint takes the minter from the forwarded call. Mint revokes the authorization through an admin that does not trust the token, so it reverts; the owner can reopen it. A minter whose account takes real code cannot sign either; no cNGN exists.

## Evidence

- [mint](https://etherscan.io/address/0x5e4418aaac5ae6943a45953574186c78641b56d1#code) runs only for the owner or a trusted forwarder, takes the minter from the appended sender and revokes the authorization; the [forwarder](https://etherscan.io/address/0xdc3129494eaf16f56021a2e7d6c6477f3d7eac29#code) recovers that sender with ECDSA.

## Reviewer notes

### Mechanism

The cNGN token at 0xE812925f (proxy, implementation 0x5e4418aa) answers true to isTrustedForwarder(0xdc312949) at the block. Its mint (contracts/Cngn.sol line 208) has the onlyDeployerOrForwarder modifier (line 37: msg.sender == owner() or isTrustedForwarder(msg.sender)), reads the minter as msgSender() from the last 20 bytes of calldata when the caller is the trusted forwarder (lines 78-86), and requires IAdmin(adminOperationsContract).canMint(signer) (line 223) and mintAmount(signer) == amount before minting. It then calls IAdmin(adminOperationsContract).removeCanMint(signer) (line 232) on the admin at 0x9a09c6bf (the token's storage slot 0xcf). That admin does not trust the token at the block (trustedContract(0xE812925f) is false), so removeCanMint reverts Not authorized and mint reverts for every caller, the owner included: a call with the owner appended from the forwarder reverts Not authorized after the mint checks pass. The admin's owner 0x18645845, an EOA, can call addTrustedContract(0xE812925f), which returns true at the block, and reopen the path. The forwarder's verify (contracts/Forwarder.sol line 96) recovers the request's sender with ECDSA (line 113) and requires it to equal req.from; there is no ERC-1271 branch. execute is onlyOwner (line 176) and executeByBridge onlyAuthorizedBridge (line 180). totalSupply of the token is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the forwarder uses ECDSA.recover only, and the runtime codes lack 0x1626ba7e.
- Ruled out: a direct call for the minter: mint is onlyDeployerOrForwarder, so only the token owner or the forwarder may call it.
- Ruled out: a live path at the block: mint reverts Not authorized at removeCanMint because the admin does not trust the token; the owner can reopen it with addTrustedContract.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
