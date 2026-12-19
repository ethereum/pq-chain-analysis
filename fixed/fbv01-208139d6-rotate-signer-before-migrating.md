---
id: fbv01-208139d6-rotate-signer-before-migrating
format: 2
title: 'FBV01 bridge: replace the quote operator before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the operator's account takes real code; the admin can name a new operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x208139d6481419e4454782fe9cb118ba67812f14'
  name: FBV01
  code: verified
  code_url: https://etherscan.io/address/0x208139d6481419e4454782fe9cb118ba67812f14#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7d775ad4771cc2c6a760f9373a35e93ea149d02d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a new operator with setOperator before account 0x7d77…d02d moves to real code, if the bridge is unpaused.
evidence_level: source
checks:
- id: sig-bridge
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: contracts/ParseCctpBridge.sol
  line: 348
  has: if (l.hash.toEthSignedMessageHash().recover(signature) != operator) revert InvalidSignature();
  says: bridge recovers the quote signer with ECDSA and reverts unless it is the operator
  for:
  - evidence-1
  - justification
  - what
- id: sig-auth
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: contracts/ParseCctpBridge.sol
  line: 511
  has: if (l.hash.toEthSignedMessageHash().recover(operatorSignature) != operator) revert InvalidSignature();
  says: bridgeWithAuth recovers the quote signer with ECDSA and reverts unless it is the operator
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 88
  - 91
  has: _throwError(error);
  says: recover throws on any recovery error
  for:
  - notes
- id: zero
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery from ecrecover becomes an InvalidSignature error
  for:
  - justification
  - what
- id: throw
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'that error reverts with ''ECDSA: invalid signature'''
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x208139d6481419e4454782fe9cb118ba67812f14'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x208139d6481419e4454782fe9cb118ba67812f14'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: operator
  call: '0x208139d6481419e4454782fe9cb118ba67812f14'
  fn: operator()(address)
  is: '0x7d775ad4771cc2c6a760f9373a35e93ea149d02d'
  says: the stored operator is 0x7d77…d02d
  for:
  - action
  - evidence-2
  - what
- id: admin
  call: '0x208139d6481419e4454782fe9cb118ba67812f14'
  fn: admin()(address)
  is: '0x7d775ad4771cc2c6a760f9373a35e93ea149d02d'
  says: the admin is the same account 0x7d77…d02d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: op-code
  code: '0x7d775ad4771cc2c6a760f9373a35e93ea149d02d'
  is: empty
  says: the operator and admin account has no code
  for:
  - action
  - evidence-2
  - justification
- id: op-nonce
  nonce: '0x7d775ad4771cc2c6a760f9373a35e93ea149d02d'
  min: 90
  says: the operator and admin account has sent at least 90 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x208139d6481419e4454782fe9cb118ba67812f14'
  fn: paused()(bool)
  is: 'true'
  says: the bridge is paused at the block
  for:
  - action
  - evidence-2
  - what
- id: guard-bridge
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: contracts/ParseCctpBridge.sol
  line: 340
  has: external payable nonReentrant whenNotPaused
  says: bridge runs only while not paused
  for:
  - what
- id: guard-auth
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: contracts/ParseCctpBridge.sol
  line: 503
  has: external payable nonReentrant whenNotPaused
  says: bridgeWithAuth runs only while not paused
  for:
  - what
- id: unpause
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: contracts/ParseCctpBridge.sol
  lines:
  - 818
  - 820
  has: function unpause() external onlyAdmin {
  says: the admin can unpause the bridge
  for:
  - action
  - what
- id: onlyadmin
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: contracts/ParseCctpBridge.sol
  line: 269
  has: if (msg.sender != admin) revert NotAdmin();
  says: admin functions check only the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: contracts/ParseCctpBridge.sol
  lines:
  - 773
  - 777
  has: operator = _operator;
  says: the admin's setOperator replaces the operator
  for:
  - action
  - evidence-2
  - justification
- id: pull
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: contracts/ParseCctpBridge.sol
  line: 406
  has: if (!usdc.transferFrom(msg.sender, address(this), amount)) revert UsdcTransferFailed();
  says: bridge takes the caller's USDC
  for:
  - what
  - whose
- id: pull-auth
  source: '0x208139d6481419e4454782fe9cb118ba67812f14'
  file: contracts/ParseCctpBridge.sol
  lines:
  - 574
  - 578
  has: IERC20WithAuth(address(usdc)).receiveWithAuthorization(
  says: bridgeWithAuth takes the quoted user's USDC by its authorization
  for:
  - what
  - whose
- id: usdc
  call: '0x208139d6481419e4454782fe9cb118ba67812f14'
  fn: usdc()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the token it bridges is USDC
  for:
  - what
  - whose
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x208139d6481419e4454782fe9cb118ba67812f14'
  is: '0'
  says: the bridge holds 0 USDC
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x208139d6481419e4454782fe9cb118ba67812f14'
  is: '0'
  says: the bridge holds 0 ETH
  for:
  - notes
- id: used
  call: '0x208139d6481419e4454782fe9cb118ba67812f14'
  fn: nonceBitmap(address,uint256)(uint256)
  args:
  - '0x7d775ad4771cc2c6a760f9373a35e93ea149d02d'
  - '0'
  is: '192'
  says: two quote nonces for the operator's address have been used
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
- who: r-208139d6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FBV01 USDC bridge (CCTP): bridge and bridgeWithAuth burn only when ECDSA recovers the stored
    operator from the fee quote (lines 348, 511); no ERC-1271, and a zero recovery reverts. Dormant: paused, though
    the admin can unpause. Operator, admin and pauser are the same EOA 0x7d77 (nonce 90), which can rotate the operator
    with setOperator. It holds 0 USDC and 0 ETH. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified ECDSA checks and pinned state establish a paused, restartable bridge whose operator must be replaced if it migrates to real code; no duplicate exists."
  claims: "9ec84839083e72da7cd30ca9fecf7f9e2662863df14b7504771ca39596221c3f"
related: []
---

## What happens

This USDC bridge accepts a transfer only with a fee quote signed by its stored operator, checked with ECDSA. It is paused; its admin can unpause it. If the operator's account takes real code, every quote is refused; an EIP-7702 delegation still works.

## Evidence

- [bridge and bridgeWithAuth](https://etherscan.io/address/0x208139d6481419e4454782fe9cb118ba67812f14#code) recover the quote signature with ECDSA and revert unless it is the stored operator.
- [setOperator](https://etherscan.io/address/0x208139d6481419e4454782fe9cb118ba67812f14#code) lets the admin replace the operator; both roles are 0x7d77…d02d, an account without code, and the bridge is paused.

## Reviewer notes

### Mechanism

bridge (ParseCctpBridge.sol, line 348) and bridgeWithAuth (line 511) hash the quote with chain id and this address, apply the eth_sign prefix, recover the signer with OpenZeppelin ECDSA.recover and revert InvalidSignature unless it equals the stored operator. Under EIP-8151 ecrecover returns zero for an operator whose account has real code; the library's tryRecover turns zero into InvalidSignature (ECDSA.sol, lines 139-141) and recover reverts with 'ECDSA: invalid signature' (lines 26-27, 88-91), so every quote fails. There is no ERC-1271 branch. Both functions are whenNotPaused (lines 340, 503); paused() is true at the block. unpause (lines 818-820) and setOperator (lines 773-777) are onlyAdmin, a msg.sender check (line 269). operator, admin and pauser are all 0x7d77…d02d, an account without code with nonce 90, so it can unpause and can replace the operator, even after its own account takes code, because the admin acts by a direct call. bridge pulls the user's USDC with transferFrom (line 406); bridgeWithAuth pulls it with USDC's receiveWithAuthorization (line 574). The contract holds 0 ETH and 0 USDC at the block. The operator's own nonce bitmap word 0 is 192, so two quotes for that address have been used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a closed path: the bridge is paused, but the admin 0x7d77…d02d (no code, nonce 90) can call unpause, so the signed path is dormant, not closed.
- Ruled out: a signature rechecked later: the quote is checked in the same call that uses it, so no other party holds it beforehand.
- Ruled out: a fixed gas amount: recovery is the Solidity ecrecover builtin with all gas (ECDSA.sol, line 139).
- Ruled out: the user's own EIP-3009 signature in bridgeWithAuth is checked by the USDC contract, not here.
- Ruled out: funds at stake here: 0 ETH and 0 USDC at the block; other tokens it may hold were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
