---
id: lalanft-e1533d27-fixed-signer
format: 2
title: LalaNFT vouchers stop minting if its one minter key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  name: LalaNFT
  code: verified
  code_url: https://etherscan.io/address/0xe1533d27ae482ca809fe876659f9a3b5180db2b3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedf40f29af0162a68a9f244006351b1874877065'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the minter account free of real code while vouchers must redeem; a new minter key needs a new contract.
evidence_level: source
checks:
- id: recover
  source: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  file: contracts/LalaNFT.sol
  line: 231
  has: return digest.toEthSignedMessageHash().recover(signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  source: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  file: contracts/LalaNFT.sol
  line: 185
  has: require(hasRole(MINTER_ROLE, signer), "Signature invalid or unauthorized");
  says: redeem requires that the recovered signer holds the minter role
  for:
  - evidence-1
  - justification
  - what
- id: roles-setup
  source: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  file: contracts/LalaNFT.sol
  lines:
  - 77
  - 79
  has: _setupRole(MINTER_ROLE, minter);
  says: the constructor gives the minter role to one address and never gives the default admin role
  for:
  - action
  - evidence-2
  - what
- id: grant-guard
  source: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole needs the admin role of the role granted
  for:
  - evidence-2
  - justification
- id: admin-none
  call: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of the minter role is the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: grant-reverts
  call: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  fn: grantRole(bytes32,address)()
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xedf40f29af0162a68a9f244006351b1874877065'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: the owner cannot grant the minter role to another key
  for:
  - action
  - evidence-2
  - justification
- id: minter-owner
  call: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xedf40f29af0162a68a9f244006351b1874877065'
  is: true
  says: the owner holds the minter role
  for:
  - what
- id: owner
  call: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  fn: owner()(address)
  is: '0xedf40f29af0162a68a9f244006351b1874877065'
  says: the contract's owner
  for:
  - notes
- id: owner-eoa
  code: '0xedf40f29af0162a68a9f244006351b1874877065'
  is: empty
  says: the minter account has no code at the block
  for:
  - what
- id: no-1271
  selector: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
- id: shares
  call: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  fn: getTotalShares()(uint256)
  is: 0
  says: no voucher has been redeemed
  for:
  - what
- id: sold
  call: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  fn: _soldShares()(uint16)
  is: 0
  says: no share has been sold, so the cap does not close redeem
  for:
  - what
- id: paused
  call: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: who-sends
  source: '0xe1533d27ae482ca809fe876659f9a3b5180db2b3'
  file: 'contracts/LalaNFT.sol'
  line: 214
  has: '_mint(msg.sender, voucher.tokens[i].tokenId);'
  says: 'redeem gives the result to its sender, who brings the signature'
  for:
  - what
  - justification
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
- who: r-e1533d27, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17 INFORMATIONAL): LalaNFT redeem needs the minter role''s voucher; the
    owner is the only minter and no admin can grant the role. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "e999eca2058a6918ad82c3b17b27f833c87742702b439e16e5f4aca8dfc5b3e1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "84f41eeb815bef0e5f7781fb331911399ea9875da5922e4f4d950be12f5bc0d0"
related: []
---

## What happens

LalaNFT mints a token when a buyer redeems a voucher signed with ECDSA by a holder of its minter role, which is its owner. If that account moves to real code, vouchers stop working. Minters can't make the key vouch; an EIP-7702 delegation still works. Nothing has been minted yet.

## Evidence

- [redeem](https://etherscan.io/address/0xe1533d27ae482ca809fe876659f9a3b5180db2b3#code) recovers the voucher's signer with ECDSA and requires that it holds the minter role.
- [grantRole](https://etherscan.io/address/0xe1533d27ae482ca809fe876659f9a3b5180db2b3#code) needs the default admin role, which the constructor gives nobody; a call from the owner reverts.

## Reviewer notes

### Mechanism

redeem (LalaNFT.sol 177-222) calls _verify (226-232), which hashes the voucher with EIP-712, wraps it with toEthSignedMessageHash and recovers the signer with OpenZeppelin ECDSA.recover; line 185 requires hasRole(MINTER_ROLE, signer). There is no ERC-1271 path. Other guards: msg.value >= price, msg.sender == voucher.buyer, at most 350 tokens, sold shares at most 10,000, and ERC721Pausable's not-paused check on mint. At the block paused() is false and _soldShares is 0, so the path is open. Roles are given only in the constructor (77-79): MINTER_ROLE and MAINTAINER_ROLE to the minter argument, MAINTAINER_ROLE to the deployer. DEFAULT_ADMIN_ROLE is never granted, and it is the admin of both roles, so grantRole and revokeRole can never be called; only renounceRole by the holder itself. So MINTER_ROLE is held by at most the constructor's minter; owner() holds it, so the owner is the single minter. The owner is an account with no code at the block. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the contract's code has no isValidSignature selector and ECDSA.recover asks no account.
- Ruled out: replacing the minter: grantRole from the owner reverts for missing role 0x00; no other function calls _grantRole or _setupRole.
- Ruled out: a rated voucher finding: nothing shows a buyer acted on a voucher before redeeming; payment happens in redeem itself and no token has been minted.
- Ruled out: a direct mint path for the minter: _mint is called only in redeem.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
