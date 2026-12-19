---
id: boringvault-b63b43e9-signed-shortcut-lost
format: 2
title: Vault share permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses the signed permit but keeps approve by a direct call; nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb63b43e96a06d2e5fc7ad570482a270f7542d848'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0xb63b43e96a06d2e5fc7ad570482a270f7542d848#code
  copies: 4
  family: c5e8c4f2c30b7f43110e21688e2a27dd
  upgradeable: 'no'
  admin: '0x7e97cafdd8772706dbc3c83d36322f7bfc0f63c7'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to approve spenders directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xb63b43e96a06d2e5fc7ad570482a270f7542d848'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xb63b43e96a06d2e5fc7ad570482a270f7542d848'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 154
  - 156
  has: recoveredAddress == owner
  says: the recovered address must be the share owner, whose own allowance is then set
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xb63b43e96a06d2e5fc7ad570482a270f7542d848'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: vault-erc20
  source: '0xb63b43e96a06d2e5fc7ad570482a270f7542d848'
  file: src/BoringVault.sol
  line: 13
  has: contract BoringVault is ERC20, Auth, ERC721Holder, ERC1155Holder {
  says: BoringVault's shares are the solmate ERC20
  for:
  - what
- id: permit-sel
  selector: '0xb63b43e96a06d2e5fc7ad570482a270f7542d848'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
- id: no-1271
  selector: '0xb63b43e96a06d2e5fc7ad570482a270f7542d848'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry
  for:
  - notes
- id: supply
  call: '0xb63b43e96a06d2e5fc7ad570482a270f7542d848'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x7e97cafdd8772706dbc3c83d36322f7bfc0f63c7'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x7e97cafdd8772706dbc3c83d36322f7bfc0f63c7'
  is: 463
  says: the owner has sent 463 transactions
  for:
  - notes
- id: enter-auth
  source: '0xb63b43e96a06d2e5fc7ad570482a270f7542d848'
  file: src/BoringVault.sol
  lines:
  - 74
  - 82
  has: _mint(to, shareAmount);
  says: enter mints shares for an authorised caller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b63b43e9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoringVault (share token Test1) deployed on its own: share permit is ECDSA only with no ERC-1271;
    approve stays direct. A holder whose account takes real code loses only permit. A migration notice: INFORMATIONAL
    PQ-19 (was LOW). No shares and nothing held at the block; its owner (a live account without code) can still
    mint shares through enter, so not closed. Its 3 other copies are not covered. No corrections by the reader;
    refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires recoveredAddress == owner (solmate ERC20.sol:130,154-156); approve (68-69) keeps the act by direct call; totalSupply 0 and no 1271 confirmed"
  claims: "e50d24377f66e507e0af29377c76e79228a526348cb1e0bc819fdd5bf33134ea"
related: []
---

## What happens

This BoringVault's shares let a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses the permit; approve still works, and an EIP-7702 delegation keeps permits working. No shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0xb63b43e96a06d2e5fc7ad570482a270f7542d848#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.
- [totalSupply](https://etherscan.io/address/0xb63b43e96a06d2e5fc7ad570482a270f7542d848#readContract) is 0 at the block.

## Reviewer notes

### Mechanism

BoringVault is a solmate ERC20 whose shares are minted by enter and burned by exit, both gated by requiresAuth. It does not override permit or approve. permit (ERC20, lines 116-159) builds the EIP-712 Permit digest, recovers it with ecrecover, requires the recovered address to be non-zero and equal to owner, and sets that owner's allowance. approve (lines 68-69) sets the caller's allowance with no signature, so the same act stays open by a direct call. At block 26,438,999 totalSupply is 0 and the share token's name is Test1; the owner is an account without code that has sent 463 transactions, so the owner (with its authority) could still mint shares through enter.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and permit has no code-size branch (lines 154-156).
- Ruled out: a failure with nobody migrating: the recovery is Solidity's ecrecover, which forwards the available gas; no fixed gas amount is given in the source.
- Ruled out: a dead contract: the owner is an account without code with 463 transactions at the block, and enter can still mint shares.
- Ruled out: the row's other copies of this code (3 more): not listed in the dossier and not read here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
