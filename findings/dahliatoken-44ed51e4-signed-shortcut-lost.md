---
id: dahliatoken-44ed51e4-signed-shortcut-lost
format: 2
title: Dahlia Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code, and a direct approve still sets
  the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44ed51e422b230282e40107055b8a170b515f8de'
  name: DahliaToken
  code: verified
  code_url: https://etherscan.io/address/0xd9d4d1442dd9c4638620eec6927981e0432c9a36#code
  proxy_of: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  copies: 2
  family: 8f784c5fe37327892d98c2d9bf811e3c
  upgradeable: 'yes'
  admin: '0x351a6741b45fd744d0419c5770dcc9f1a7787018'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell DAHL holders to set any allowance they need with approve before moving their account to real code;
  permit stops working for them.
evidence_level: source
checks:
- id: name
  call: '0x44ed51e422b230282e40107055b8a170b515f8de'
  fn: name()(string)
  is: Dahlia Token
  says: the token's name reads Dahlia Token at the block
  for:
  - what
- id: supply
  call: '0x44ed51e422b230282e40107055b8a170b515f8de'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the total supply reads 1,000,000,000 DAHL at the block
  for:
  - what
- id: owner
  call: '0x44ed51e422b230282e40107055b8a170b515f8de'
  fn: owner()(address)
  is: '0x351a6741b45fd744d0419c5770dcc9f1a7787018'
  says: the token's owner reads 0x351a6741b45fd744d0419c5770dcc9f1a7787018 at the block
  for:
  - notes
- id: owner-balance
  call: '0x44ed51e422b230282e40107055b8a170b515f8de'
  fn: balanceOf(address)(uint256)
  args:
  - '0x351a6741b45fd744d0419c5770dcc9f1a7787018'
  is: 640000000000000000000000000
  says: the owner address holds 640,000,000 of the 1,000,000,000 DAHL at the block
  for:
  - what
- id: init-mint
  source: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  file: src/DahliaToken.sol
  line: 29
  has: _mint(owner, TOTAL_SUPPLY);
  says: initialize minted the whole supply to the owner argument
  for:
  - what
- id: upgrade
  source: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  file: src/DahliaToken.sol
  line: 39
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner { }
  says: changing the token's code needs the owner
  for:
  - notes
- id: permit-recover
  source: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature with ECDSA and requires the recovered address to equal the holder argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 152
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: a direct approve stands beside permit and takes the message sender as the allowance's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile, which forwards all remaining gas
  for:
  - evidence-1
  - what
- id: ecrecover-zero
  source: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery result is treated as an invalid signature and the call reverts
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  has: 1626ba7e
  absent: true
  says: the code that runs holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd9d4d1442dd9c4638620eec6927981e0432c9a36'
  has: 20c13b0b
  absent: true
  says: the code that runs holds no legacy ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: permit-valid
  call: '0x44ed51e422b230282e40107055b8a170b515f8de'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x43f73d3e4a7ed2a1a677e8540973338648b5f04f'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 9999999999
  - 27
  - '0x1b5ffd588da53bed2fc3258058d40854f6f4d638c37ab977a5adbf2c39a7261d'
  - '0x6592f06dadb4ce99d4ebe39516cd8115d4be17812495e42d4c9ca9f9c85f5518'
  is: 0x
  says: a valid permit from a plain key succeeds at the block
  for:
  - evidence-3
- id: permit-wrong
  call: '0x44ed51e422b230282e40107055b8a170b515f8de'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x43f73d3e4a7ed2a1a677e8540973338648b5f04f'
  - '0x000000000000000000000000000000000000bEEF'
  - 2
  - 9999999999
  - 27
  - '0x1b5ffd588da53bed2fc3258058d40854f6f4d638c37ab977a5adbf2c39a7261d'
  - '0x6592f06dadb4ce99d4ebe39516cd8115d4be17812495e42d4c9ca9f9c85f5518'
  reverts_with: '0x4b800e46000000000000000000000000e2d6833ee551b148f9cb8e3eb05ef6f25debfad100000000000000000000000043f73d3e4a7ed2a1a677e8540973338648b5f04f'
  says: a permit with a changed value reverts naming the signer mismatch, so the signature is checked
  for:
  - evidence-3
- id: approve-call
  call: '0x44ed51e422b230282e40107055b8a170b515f8de'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x43f73d3e4a7ed2a1a677e8540973338648b5f04f'
  is: true
  says: a direct approve from the same plain account succeeds at the block
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-44ed51e4, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-152, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: a check cannot settle it.'
- who: "reader-152"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers a plain ECDSA signature matched to the holder with no ERC-1271 path, a live permit call succeeded and a tampered one reverted at the block, and the supply checks re-ran ok"
  claims: "3c024a1eceaf7a9a14318217573497e4cd4423f8ebdf98b491a62bc33f0cb3ef"
related: []
---

## What happens

Dahlia Token lets a holder approve a spender with a signed permit or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. One billion DAHL was minted to the owner address; 640 million reads there at the block.

## Evidence

- [permit](https://etherscan.io/address/0xd9d4d1442dd9c4638620eec6927981e0432c9a36#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xd9d4d1442dd9c4638620eec6927981e0432c9a36#code) sets the message sender's own allowance without a signature.
- A [permit](https://etherscan.io/address/0xd9d4d1442dd9c4638620eec6927981e0432c9a36) from a plain key succeeds at the block, and a permit with a changed value reverts naming the signer.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy delegating to the verified implementation. permit (lines 49-72) builds the EIP-712 digest from PERMIT_TYPEHASH, the holder, the spender, the value, the holder's nonce and the deadline; the domain comes from the token's name 'Dahlia Token', version '1', the chain id and the proxy's address. It calls ECDSA.recover (line 66); tryRecover checks the s range (line 143), calls the ecrecover precompile (line 148) and treats a zero result as an invalid signature (lines 149-150), which _throwError turns into ECDSAInvalidSignature (lines 172-173). The recovered address must equal the holder argument (line 67) or permit reverts ERC2612InvalidSigner; a valid permit then sets the allowance (line 71). Under EIP-8151 the precompile returns nothing for an account with real code, so a genuine signature from a holder whose account takes real code reverts permit; an EIP-7702 delegation still recovers. approve (lines 150-153) takes the message sender as the owner and writes the allowance with no signature. State at the block: initialize minted the whole supply to its owner argument (lines 22-30); the supply reads one billion DAHL and 640 million of it reads at the owner address 0x351a6741b45fd744d0419c5770dcc9f1a7787018, which the upgrade guard also needs (line 39). A permit from a plain key succeeds at the block, and a permit with a changed value reverts naming the mismatch.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with real code: the verified source has no isValidSignature call, and neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code; the recovered address is compared only with the holder argument (line 67).
- Ruled out: another signed function: the only ecrecover call in the verified source is in the ECDSA library (line 148), reached only from permit; burn and the owner's functions take no signature.
- Ruled out: a fixed gas amount on the recovery beside this notice: the recovery calls the ecrecover builtin (line 148), which forwards all remaining gas, and the dossier holds no replay of a transaction at this address.
- Ruled out: a signature another party holds and the contract checks later: permit is checked and used in the same call, so no earlier holder of the signature is involved.
- Ruled out: the row's second address running this code: this card describes this proxy alone, and its name, supply and balances are read at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
