---
id: myrt-3fc98a88-sender-gas-limits
format: 2
title: MYRT relayed transfers sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: The recovery gets all remaining gas, so only a sender's tight gas limit fails; raising the limit
  fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fc98a885e99420d0ce43bcb81bf21a4e3f45e5f'
  name: MYRT
  code: verified
  code_url: https://etherscan.io/address/0xb6522e94f18f53806ac5feac97584181521639d3#code
  proxy_of: '0xb6522e94f18f53806ac5feac97584181521639d3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1b6505e2629e708d87f35b848cb2acba2ff24389'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate gas limits for relayed transferWithAuthorization calls under EIP-8151 before the fork.
evidence_level: source
checks:
- id: bytes-entry
  source: '0xb6522e94f18f53806ac5feac97584181521639d3'
  file: MYRT.sol
  lines:
  - 7882
  - 7901
  has: bytes memory signature ) external whenNotPaused { _transferWithAuthorization(
  says: the bytes overload of transferWithAuthorization is whenNotPaused and calls _transferWithAuthorization
  for:
  - action
  - evidence-1
  - what
- id: verify
  source: '0xb6522e94f18f53806ac5feac97584181521639d3'
  file: MYRT.sol
  line: 8174
  has: if (!SignatureChecker.isValidSignatureNow(from, digest, signature)) revert InvalidSignature();
  says: the transfer reverts unless the signature is valid for the payer
  for:
  - evidence-1
  - what
- id: tryrecover
  source: '0xb6522e94f18f53806ac5feac97584181521639d3'
  file: MYRT.sol
  lines:
  - 7135
  - 7140
  has: ECDSA.tryRecover(hash, signature); return (error == ECDSA.RecoverError.NoError && recovered == signer) ||
    isValidERC1271SignatureNow(signer, hash, signature);
  says: the check recovers with ECDSA first, and asks the payer through ERC-1271 when that does not match
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xb6522e94f18f53806ac5feac97584181521639d3'
  file: MYRT.sol
  line: 6913
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which gives the precompile all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xb6522e94f18f53806ac5feac97584181521639d3'
  file: MYRT.sol
  lines:
  - 9503
  - 9510
  has: balances[from] -= value; balances[to] += value;
  says: the authorized transfer moves the payer's own balance to the payee
  for:
  - what
  - whose
- id: proxy-gas
  source: '0x3fc98a885e99420d0ce43bcb81bf21a4e3f45e5f'
  file: Proxy.sol
  line: 48
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: this proxy delegatecalls the implementation with all remaining gas
  for:
  - justification
  - what
- id: paused
  call: '0x3fc98a885e99420d0ce43bcb81bf21a4e3f45e5f'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s commit: a successful recovery costs 200 gas more warm, 3,100 more cold'
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0xfc510770ea954119e42c7e499a84444591c169756ae9700e9a2ded8ec845c692'
  to: '0x3fc98a885e99420d0ce43bcb81bf21a4e3f45e5f'
  ok: true
  says: the relayed transfer was a direct call to this proxy and succeeded
  for:
  - evidence-2
  - justification
- id: auth-log
  logs: '0x3fc98a885e99420d0ce43bcb81bf21a4e3f45e5f'
  topic: '0x98de503528ee59b575ef0c0a2576a82497bfc029a5685b209e9ec333479b10a5'
  from: 26345826
  to: 26347825
  min: 1
  has: cd1911e676090728515e4a32ce81d8793d4c6aa8
  says: this token logged AuthorizationUsed for the payer 0xcd19...6aa8 up to the transaction's block
  for:
  - evidence-2
- id: payer-eoa
  code: '0xcd1911e676090728515e4a32ce81d8793d4c6aa8'
  is: empty
  says: the payer has no code at the block
  for:
  - evidence-2
- id: not-frozen
  call: '0x3fc98a885e99420d0ce43bcb81bf21a4e3f45e5f'
  fn: isFrozen(address)(bool)
  args:
  - '0xcd1911e676090728515e4a32ce81d8793d4c6aa8'
  is: false
  says: the transaction's payer is not frozen at the block
  for:
  - notes
- id: pause-setter
  source: '0xb6522e94f18f53806ac5feac97584181521639d3'
  file: MYRT.sol
  lines:
  - 9315
  - 9318
  has: function pause() public onlyRole(PAUSE_ROLE) {
  says: only a PAUSE_ROLE holder can pause the token
  for:
  - notes
- id: admin-live
  nonce: '0x2004554cf7f117fd24f3a4962b6ed3fdf94f8017'
  min: 1
  says: the default admin returned by defaultAdmin() has sent transactions
  for:
  - notes
- id: default-admin
  call: '0x3fc98a885e99420d0ce43bcb81bf21a4e3f45e5f'
  fn: defaultAdmin()(address)
  is: '0x2004554CF7f117fD24f3a4962b6ed3fDF94F8017'
  says: the token's default admin at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3fc98a88, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW PQ-18, candidate: MYRT transferWithAuthorization recovers with all remaining gas; tx 0xfc5107
    used 80,915 of 81,819 (904 spare, under the 3,100 a cold recovery adds), so tight limits fail and more gas fixes
    it. Live: not paused, payer not frozen, last relayed transfer at block 26,347,825. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferWithAuthorization recovers with all gas; step 6: live, not paused, payer not frozen; spec ref is a written record"
  claims: "214ae5d0364c44caa1f4052d2900b47e2d4ad8c253f9445065fb7ff416cb5239"
related: []
---

## What happens

MYRT moves a holder's tokens on a signed transferWithAuthorization when the signature recovers to the payer; the token is not paused at this block. Under EIP-8151 each recovery costs up to 3,100 gas more, so a call sent with a tight gas limit runs out of gas.

## Evidence

- [transferWithAuthorization](https://etherscan.io/address/0xb6522e94f18f53806ac5feac97584181521639d3#code) checks the payer's signature with ecrecover, which gets all remaining gas, then ERC-1271.
- A [relayed transfer](https://etherscan.io/tx/0xfc510770ea954119e42c7e499a84444591c169756ae9700e9a2ded8ec845c692) to this token succeeded at block 26,347,825; its payer has no code, so only the price changes for it.

## Reviewer notes

### Mechanism

This address is a ZeppelinOS AdminUpgradeabilityProxy; its fallback delegatecalls the MYRT implementation with gas() (Proxy.sol line 48). transferWithAuthorization (lines 7882-7901; the v,r,s overload builds the same bytes) is whenNotPaused and calls _transferWithAuthorization (8150-8181): it checks validAfter and validBefore, skips a used nonce, builds the EIP-712 digest and calls SignatureChecker.isValidSignatureNow(from, ...) (line 8174), which runs ECDSA.tryRecover (line 7136; Solidity ecrecover at 6913, all remaining gas) and, if that does not match, an ERC-1271 staticcall to from. It then marks the nonce and moves from's balance (_transfer, 9503-9510, which refuses frozen parties). Transaction 0xfc51...c692 (block 26,347,825) is a direct call from the EOA 0x96ae...448c to this proxy, selector 0xcf092995, payer 0xcd19...6aa8 (no code). Its receipt shows a gas limit of 81,819 and 80,915 used, so 904 gas was left: below the 3,100 more a cold recovery costs under EIP-8151. No gas amount is fixed in the code, so the sender's limit is what runs out. At the block: paused() is false; payer and payee are not frozen; totalSupply is 452,983.9 MYRT (6 decimals); defaultAdmin() is the EOA 0x2004...8017 (nonce 99) and the proxy admin is the EOA 0x1b65...4389 (nonce 2).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed: paused() is false (pause() needs PAUSE_ROLE, whose holders need logs); the transaction's payer is not frozen; two authorizations were used in the 2,000 blocks up to the transaction, none in the 2,000 before the pinned block.
- Ruled out: a bundled step failing instead: the transaction is a direct call to this proxy; the only signature checked is the payer's, by this token.
- Ruled out: fixed gas in code: the recovery is Solidity ecrecover (line 6913), which forwards all gas; the proxy delegatecalls with gas().
- Ruled out: code at the signer: the payer has no code, so only the price changes; a signer with real code is asked through ERC-1271 (lines 7135-7160), so no migration notice applies.
- Ruled out: the implementation 0xb6522e94 itself: settled as not affected (a locked implementation); this proxy is the address in use.
- Ruled out: project: the source names Paxos only in its base contracts; no line names the MYRT issuer, so project is empty.

### Questions

- No fork-engine replay of transaction 0xfc510770...c692 is in the dossier or results/replays.tsv. The failure under EIP-8151 rests on its receipt (gas limit 81,819, gas used 80,915, 904 left) and the 3,100 gas a cold recovery adds, and the fix rests on the code forwarding all gas. Please replay it (today, eip8151, eip8151_more_gas) to confirm.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
