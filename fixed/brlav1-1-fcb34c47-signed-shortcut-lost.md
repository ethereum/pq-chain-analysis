---
id: brlav1-1-fcb34c47-signed-shortcut-lost
format: 2
title: BRLA Token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  name: BRLAV1_1
  code: verified
  code_url: https://etherscan.io/address/0xec6f74e15777047d2a66d2cc0e775a2db6455c60#code
  proxy_of: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  copies: 1
  upgradeable: 'yes'
  admin: '0x08abf5f6e956b7de8b2880d0e5897f67f181de76'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve; then use transferFrom or burnFrom, not the permit
  functions.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ec6f74e15777047d2a66d2cc0e775a2db6455c60'
  says: the proxy's EIP-1967 implementation slot holds 0xec6f74e15777047d2a66d2cc0e775a2db6455c60, the BRLAV1_1
    code
  for:
  - what
- id: proxy-fallback
  source: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  file: ERC1967Proxy.sol
  lines:
  - 628
  - 639
  has: _delegate(_implementation());
  says: the proxy's fallback delegates every call to its implementation
  for:
  - notes
- id: proxy-impl
  source: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  file: ERC1967Proxy.sol
  lines:
  - 687
  - 689
  has: return ERC1967Upgrade._getImplementation();
  says: the implementation is the address in the proxy's EIP-1967 slot
  for:
  - notes
- id: token-name
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  line: 3140
  has: __ERC20_init("BRLA Token", "BRLA");
  says: the token's initializer names it BRLA Token, symbol BRLA
  for:
  - what
- id: permit-deadline
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  line: 2999
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's first guard is the deadline the holder signed
  for:
  - notes
- id: permit-recover
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  line: 3005
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 3006
  - 3008
  has: 'require(signer == owner, "ERC20Permit: invalid signature"); _approve(owner, spender, value);'
  says: permit reverts unless the recovered address is the owner, then sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  line: 871
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSAUpgradeable.recover uses the ecrecover precompile, with no gas amount set
  for:
  - what
- id: permit-nonce
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 3031
  - 3035
  has: nonce.increment();
  says: every permit uses up the owner's next nonce
  for:
  - notes
- id: transfer-with-permit
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 3272
  - 3274
  has: external onlyRole(OPERATOR_ROLE) { permit(owner, spender, value, deadline, v, r, s); transferFrom(owner,
    destination, value);
  says: transferWithPermit is operator-only and calls permit, then transferFrom
  for:
  - action
  - evidence-1
  - what
- id: burn-with-permit
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 3179
  - 3182
  has: external onlyRole(OPERATOR_ROLE) { require(msg.sender == spender); permit(owner, spender, value, deadline,
    v, r, s); burnFrom(owner, value);
  says: burnFromWithPermit is operator-only and calls permit, then burnFrom
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 2672
  - 2676
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 2649
  - 2653
  has: address owner = _msgSender(); _transfer(owner, to, amount);
  says: transfer moves the caller's own tokens without a signature
  for:
  - evidence-2
  - what
- id: burn
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 3071
  - 3073
  has: _burn(_msgSender(), amount);
  says: burn destroys the caller's own tokens without a signature
  for:
  - evidence-2
  - what
- id: transfer-from
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 2694
  - 2703
  has: address spender = _msgSender(); _spendAllowance(from, spender, amount); _transfer(from, to, amount);
  says: transferFrom is public and spends the caller's allowance, however it was approved
  for:
  - action
- id: burn-from
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 3086
  - 3089
  has: _spendAllowance(account, _msgSender(), amount); _burn(account, amount);
  says: burnFrom is public and spends the caller's allowance, however it was approved
  for:
  - action
- id: transfer-hook
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 3237
  - 3245
  has: whenNotPaused override { isWhiteListed(from); isWhiteListed(to);
  says: every transfer, mint and burn needs an unpaused token and neither end blacklisted
  for:
  - notes
- id: pause-setter
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 3193
  - 3199
  has: function unpause() external onlyRole(PAUSER_ROLE) {
  says: PAUSER_ROLE pauses and unpauses the token
  for:
  - notes
- id: authorize-upgrade
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 3247
  - 3251
  has: onlyRole(OWNER_ROLE) override {}
  says: an upgrade is authorised for OWNER_ROLE alone
  for:
  - admin
- id: upgrade-to
  source: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  file: BRLAV1_1.sol
  lines:
  - 1716
  - 1719
  has: function upgradeTo(address newImplementation) external virtual onlyProxy { _authorizeUpgrade(newImplementation);
  says: upgradeTo replaces the proxy's implementation after that authorisation
  for:
  - admin
- id: no-1271
  bytecode: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xec6f74e15777047d2a66d2cc0e775a2db6455c60'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of that selector that newer signature checkers compile to
  for:
  - what
- id: supply
  call: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  fn: totalSupply()(uint256)
  is: '28456659750000000000000'
  says: 28,456.66 BRLA are in circulation at this address, so the proxy is in use
  for:
  - evidence-3
- id: paused
  call: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - evidence-3
- id: operator
  call: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  fn: operatorWallet()(address)
  is: '0x08abf5f6e956b7de8b2880d0e5897f67f181de76'
  says: the operator wallet the token records at the block
  for:
  - evidence-3
- id: operator-role
  call: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x08abf5f6e956b7de8b2880d0e5897f67f181de76'
  is: 'true'
  says: that wallet holds OPERATOR_ROLE, which the two operator functions require
  for:
  - evidence-3
- id: owner
  call: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  fn: ownerWallet()(address)
  is: '0x08abf5f6e956b7de8b2880d0e5897f67f181de76'
  says: the owner wallet the token records at the block
  for:
  - admin
- id: owner-role
  call: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  - '0x08abf5f6e956b7de8b2880d0e5897f67f181de76'
  is: 'true'
  says: that wallet holds OWNER_ROLE, which authorises an upgrade
  for:
  - admin
- id: permit-foreign
  call: '0xfcb34c47f850f452c15ea1b84d51231c38a61783'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit for an owner that did not sign it is refused at this address
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fcb34c47, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BRLA token proxy running BRLAV1_1: permit (OpenZeppelin upgradeable 4.8.0) is ECDSA only and
    must recover to the holder; the operator-only transferWithPermit and burnFromWithPermit wrap the same permit;
    approve, transfer and burn stay by a direct call, and the operator can use transferFrom or burnFrom on a direct
    approval. Live at the block: supply outstanding, not paused, operator role held. PQ-19 INFORMATIONAL: a holder
    loses the permit paths only by moving its own account to real code. Fix: tell holders to call approve. The header''s
    admin is stated from ownerWallet() and its owner role. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner (lines 2990-3009); the operator's two wrappers call it; approve, transfer and burn stay; no ERC-1271; stated live: supply out, not paused"
  claims: "14d1156790285abeaddbfc419d7b8de5a6b0a01dca6b38d0c1dbd7db7dc0b055"
related: []
---

## What happens

The BRLA token takes a holder's ECDSA-signed permit, directly or through its operator's transferWithPermit and burnFromWithPermit. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. That holder can still call approve, transfer and burn itself.

## Evidence

- [permit](https://etherscan.io/address/0xec6f74e15777047d2a66d2cc0e775a2db6455c60#code) recovers the signer with ECDSA and requires it to be the owner; the operator-only transferWithPermit and burnFromWithPermit call it.
- [approve](https://etherscan.io/address/0xec6f74e15777047d2a66d2cc0e775a2db6455c60#code) sets the caller's allowance with no signature; transfer and burn move the caller's own tokens.
- [The token](https://etherscan.io/address/0xfcb34c47f850f452c15ea1b84d51231c38a61783#code) at the block: 28,456.66 BRLA in supply, not paused, its operator wallet holds the operator role; a permit with a foreign signature is refused.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose fallback delegates every call to the implementation in its slot, BRLAV1_1: a UUPS token on OpenZeppelin upgradeable 4.8.0. permit (lines 2990-3009) checks the deadline, builds the EIP-712 hash with the owner's next nonce, recovers it with ECDSAUpgradeable.recover (line 3005), which calls ecrecover with all gas (line 871), requires the recovered address to equal owner (line 3006) and calls _approve. It has no ERC-1271 branch and no pause or blacklist check. transferWithPermit (lines 3263-3275) and burnFromWithPermit (lines 3171-3183) are open to OPERATOR_ROLE alone; each calls permit, then transferFrom or burnFrom, which spend the caller's allowance and run _beforeTokenTransfer (lines 3237-3245): not paused, neither end blacklisted. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts. approve (line 2672), transfer (line 2649) and burn (line 3071) act for the caller with no signature, and the operator can use transferFrom or burnFrom on a direct approval. Upgrades go through upgradeTo, gated by OWNER_ROLE (lines 1716-1719 and 3247-3251). At the block the signed paths are live: the supply is 28,456.66 BRLA, the token is not paused, and one wallet, 0x08abf5f6, is both operatorWallet and ownerWallet and holds OPERATOR_ROLE and OWNER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 2990-3009), the verified file never names isValidSignature, and the implementation's code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: an unused implementation: this address is the proxy that holds the token's state (28,456.66 BRLA of supply); the implementation disables its initializers in its constructor (line 3131).
- Ruled out: a path closed or paused: permit has no pause, role or blacklist check; paused() is false and the operator wallet holds OPERATOR_ROLE at the block. PAUSER_ROLE can pause transfers, mints and burns (lines 3193-3199).
- Ruled out: a rated issue with nobody migrating: the ecrecover call sets no gas amount (line 871), and this row's dossier lists no replay.
- Ruled out: a signature checked later for another party: permit is checked in the call that uses it, and each permit uses up the owner's next nonce (lines 3031-3035).
- Ruled out: no direct path for the operator's two functions: transferFrom (line 2694) and burnFrom (line 3086) are public, so a direct approve by the holder gives the operator the same acts.
- Ruled out: the quantum exposure of ECDSA permits (a first-study issue) is a separate matter and not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
