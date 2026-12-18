---
id: equity-f75a8093-signed-shortcut-lost
format: 2
title: nDEPS holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path, and approve and transfer
  still work for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  name: Equity
  code: verified
  code_url: https://etherscan.io/address/0xf75a8093f6eb7164877c5ea253977c4635039acc#code
  copies: 5
  family: 28e68521771a8344d823c06a0161a341
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell nDEPS holders whose accounts will take real code to approve and transfer directly; their permits and
  signed transfers stop working.
evidence_level: source
checks:
- id: code
  code: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  is: contract
  bytes: 12120
  says: the address runs 12,120 bytes of contract code
  for:
  - notes
- id: supply
  call: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: 10,000,000 nDEPS are in supply at the block, held by its holders
  for:
  - evidence-3
  - what
  - whose
- id: symbol
  call: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: symbol()(string)
  is: nDEPS
  says: the token's symbol is nDEPS
  for:
  - notes
- id: paused
  call: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: paused()(bool)
  reverts: true
  says: 'a call to paused() reverts: the token has no pause function'
  for:
  - what
- id: sel-paused
  selector: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: paused()(bool)
  absent: true
  says: the runtime code has no paused() selector
  for:
  - what
- id: permit-decl
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 52
  has: bytes32 s ) public virtual {
  says: permit is public and has no caller restriction
  for:
  - what
- id: permit-recover
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-compare
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-apply
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's own allowance
  for:
  - evidence-1
  - whose
- id: auth-decl
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: contracts/impl/ERC3009.sol
  lines:
  - 57
  - 67
  has: bytes32 s ) external {
  says: transferWithAuthorization is external and has no caller restriction
  for:
  - what
- id: auth-recover
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: contracts/impl/ERC3009.sol
  line: 164
  has: require(ECDSA.recover(hash, v, r, s) == from, _INVALID_SIGNATURE_ERROR);
  says: a signed transfer requires the recovered address to be the payer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth-move
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: contracts/impl/ERC3009.sol
  line: 169
  has: _transfer(from, to, value);
  says: a valid authorization moves the payer's shares
  for:
  - evidence-2
  - whose
- id: auth-window
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: contracts/impl/ERC3009.sol
  lines:
  - 156
  - 158
  has: require(!_authorizationStates[from][nonce], _AUTHORIZATION_USED_ERROR);
  says: a signed transfer's only guards are its own window and unused nonce
  for:
  - notes
- id: cancel-recover
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: contracts/impl/ERC3009.sol
  line: 138
  has: require(ECDSA.recover(hash, v, r, s) == authorizer, _INVALID_SIGNATURE_ERROR);
  says: cancelAuthorization takes only the authorizer's signature
  for:
  - evidence-2
- id: ecdsa
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 branch
  for:
  - what
- id: ecdsa-zero
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error
  for:
  - what
- id: transfer-direct
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 104
  - 106
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own shares with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-direct
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-call
  call: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a plain address can call approve at the block
  for:
  - action
  - what
- id: update-votes
  source: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  file: contracts/Equity.sol
  lines:
  - 122
  - 131
  has: super._update(from, to, value);
  says: a transfer only adjusts votes and then calls the ERC-20 update
  for:
  - what
- id: no-1271
  bytecode: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: sel-permit
  selector: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
- id: sel-twa
  selector: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the deployed code has transferWithAuthorization
  for:
  - evidence-2
- id: sel-rwa
  selector: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: receiveWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the deployed code has receiveWithAuthorization
  for:
  - notes
- id: sel-cancel
  selector: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: cancelAuthorization(address,bytes32,uint8,bytes32,bytes32)
  says: the deployed code has cancelAuthorization
  for:
  - notes
- id: impl-slot
  storage: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'not a proxy: the EIP-1967 implementation slot is empty'
  for:
  - upgradeable
- id: sel-upgrade
  selector: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - upgradeable
- id: owner-call
  call: '0xf75a8093f6eb7164877c5ea253977c4635039acc'
  fn: owner()(address)
  reverts: true
  says: 'a call to owner() reverts: there is no owner function'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f75a8093, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: nDEPS (Equity) 0xf75a8093, verified source read at the block: permit and the ERC-3009 transferWithAuthorization
    and cancelAuthorization recover the signer with ECDSA and ask nothing else, so an account that takes real code
    loses them while approve and transfer stay open; the path is live (10,000,000 nDEPS in supply, no pause, no
    owner, no proxy, and a real permit executes at the block), and the only guards are the signer''s deadline, window
    and unused nonce. PQ-19 migration notice, INFORMATIONAL rather than the study''s LOW: only the signed routes
    stop, by the holder''s own move to real code, and an EIP-7702 delegation keeps working. The refuter made all
    its attempts, executed a real permit and agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and the ERC-3009 signed transfers recover with ecrecover and ask nothing else, a real permit executes at the block, and approve and transfer stay open with no pause, owner or proxy."
  claims: "1c7215806fed17ea3e9811e697499c3de09126d2c5eefd8c51203db3c142e243"
related: []
---

## What happens

nDEPS has 10,000,000 shares in supply and no pause function, so its signed paths are live. A holder approves a spender or moves shares by an ECDSA signature anyone can submit. An account that takes real code loses that path; an EIP-7702 delegation keeps it, and approve and transfer still work.

## Evidence

- [permit](https://etherscan.io/address/0xf75a8093f6eb7164877c5ea253977c4635039acc#code) recovers the signer with ECDSA and requires it to be the owner; a valid one sets the owner's own allowance.
- [transferWithAuthorization](https://etherscan.io/address/0xf75a8093f6eb7164877c5ea253977c4635039acc#code) moves the payer's shares only when the recovered address is that payer; cancelAuthorization takes only the authorizer's signature.
- [approve and transfer](https://etherscan.io/address/0xf75a8093f6eb7164877c5ea253977c4635039acc#code) act for the caller with no signature, and 10,000,000 shares are in supply.

## Reviewer notes

### Mechanism

Equity is a plain ERC-20 with no proxy and no owner. permit (ERC20Permit.sol 44-66) checks the deadline, spends the owner's nonce, recovers the signer with ECDSA.recover and reverts unless it equals the owner (61-63), then sets the owner's allowance (66). transferWithAuthorization and receiveWithAuthorization (ERC3009.sol 57-122) call _transferWithAuthorization (144-170): the signer's own window and unused nonce are the only guards (156-158), the recovered address must equal the payer (164), and the payer's shares move (169). cancelAuthorization (132-142) marks a nonce used only on the authorizer's signature (138). ECDSA.recover calls the ecrecover precompile (ECDSA.sol 148); a zero result is an error (149-150) and reverts (173). Under EIP-8151 an account with real code recovers nothing, so these calls revert for it, while an EIP-7702 delegation still recovers. The code never asks the holder's account: neither ERC-1271 selector is in the runtime code. The direct calls stay: transfer (ERC20.sol 104-106) and approve (127-129) act for msg.sender, and Equity's _update (122-132) only adjusts votes before super._update, so no pause or blacklist gates a transfer. The path is live at the block: 10,000,000 nDEPS are in supply, paused() and owner() revert, and no upgradeTo selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit and the three authorization functions compare only the ecrecover result (ERC20Permit 61-62, ERC3009 138 and 164), and neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls Solidity's ecrecover, which forwards all gas (ECDSA.sol 148); nothing here fails without an account migrating.
- Ruled out: a signature another party holds and the contract rechecks later: each signed function acts in the same call that checks it (ERC20Permit 66, ERC3009 169).
- Ruled out: cancelAuthorization as a lost defensive act: it has no direct-call form, but an authorization signed by an account that later takes real code cannot be executed either, because the same recovery fails (ERC3009 164).
- Ruled out: an unused or proxy-only address: it is not a proxy (EIP-1967 implementation and admin slots empty), has no owner(), and 10,000,000 nDEPS are in supply at it.
- Ruled out: a direct call that does not exist: approve from a plain address returns true at the block, and transfer is the same inherited function for the caller.
- Ruled out: other addresses: the study counts this code in a family of 5 addresses and the dossier names none of them, so this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
