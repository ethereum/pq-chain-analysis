---
id: srcbridge-e80f9207-sender-gas-limits
format: 2
title: SrcBridge withdrawals with gas limits set before EIP-8151 can run out of gas
status: candidate
severity: LOW
justification: A real withdrawal reverts under EIP-8151 with the limit its bridge operator sender gave; that sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  name: SrcBridge
  code: verified
  code_url: https://etherscan.io/address/0xecd91c77b98d507e3c20bac86d2541ecbdc881e3#code
  proxy_of: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  copies: 2
  family: 2664bab46f355246759f1d21614f099c
  upgradeable: 'yes'
  admin: '0x76962391e8435f70e20753c09d0ceef31e58229e'
value:
  usd: 92829
  whose: users
  basis: held
activity:
  txs_90d: 232
impact: liveness
action: Re-estimate the bridge operator's withdraw gas limits after EIP-8151 activates; a withdrawal that runs out
  can be sent again.
evidence_level: executed
checks:
- id: impl
  storage: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  says: the proxy runs SrcBridge at 0xecd91c77b98d507e3c20bac86d2541ecbdc881e3
  for:
  - evidence-2
- id: impl-then
  storage: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  at: 26412154
  says: the proxy ran the same implementation just before the replayed withdrawal
  for:
  - notes
- id: delegate
  source: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  file: solc_0.8/openzeppelin/proxy/Proxy.sol
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy delegates with all gas
  for:
  - action
  - evidence-2
- id: skip-validator
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 285
  has: if (!hasRole(BRIDGE_OPERATOR_ROLE, msg.sender)) {
  says: the validator recovery runs only when the sender is not a bridge operator
  for:
  - what
- id: sig-gate
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 321
  has: if (account != msg.sender) {
  says: the account's signatures are checked when someone else sends the withdrawal
  for:
  - what
- id: proof
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 258
  has: bool validProofSignature = SignatureChecker.isValidSignatureNow(account, digest, proofSignature);
  says: a session signer's proof is checked against the account with SignatureChecker
  for:
  - evidence-2
  - what
- id: validate
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  lines:
  - 235
  - 240
  has: SignatureChecker.isValidSignatureNow(
  says: the request signature is checked against the signer with SignatureChecker
  for:
  - evidence-2
  - what
- id: chk25
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol'
  line: 25
  has: (address recovered, ECDSAUpgradeable.RecoverError error) = ECDSAUpgradeable.tryRecover(hash, signature);
  says: SignatureChecker first recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: ecdsa139
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile
  for:
  - evidence-2
- id: ecgas
  bytecode: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  has: 9182805260015afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-2
  - what
- id: done-check
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 318
  has: if (completedTransactions[requestHash]) revert AlreadyProcessed();
  says: a request already completed is refused
  for:
  - action
- id: done-set
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 319
  has: completedTransactions[requestHash] = true;
  says: the request is marked inside the call, undone if it reverts
  for:
  - action
- id: deposit
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 113
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: deposit pulls the users' tokens into the bridge
  for:
  - whose
- id: pay
  source: '0xecd91c77b98d507e3c20bac86d2541ecbdc881e3'
  file: contracts/SrcBridge.sol
  line: 333
  has: IERC20(token).safeTransfer(address(recipient), amount);
  says: a withdrawal pays the recipient in the user's signed request
  for:
  - whose
- id: op-role
  call: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7045adfe67d5f94dbfddcdb901e44bef55baacabb398c7cddda1bfd7620b1568'
  - '0x0eee2e82d76cb655f57bb1a4b62610020d69ff85'
  is: 'true'
  says: the withdrawal's sender holds BRIDGE_OPERATOR_ROLE at the block
  for:
  - action
  - justification
  - what
- id: op-role-then
  call: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7045adfe67d5f94dbfddcdb901e44bef55baacabb398c7cddda1bfd7620b1568'
  - '0x0eee2e82d76cb655f57bb1a4b62610020d69ff85'
  is: 'true'
  at: 26412154
  says: the sender held BRIDGE_OPERATOR_ROLE before the replayed withdrawal
  for:
  - evidence-1
  - justification
- id: op-hash
  call: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  fn: BRIDGE_OPERATOR_ROLE()(bytes32)
  args: []
  is: '0x7045adfe67d5f94dbfddcdb901e44bef55baacabb398c7cddda1bfd7620b1568'
  says: this is the BRIDGE_OPERATOR_ROLE identifier
  for:
  - notes
- id: op-code
  code: '0x0eee2e82d76cb655f57bb1a4b62610020d69ff85'
  is: empty
  says: the bridge operator sender is a plain account that sets its own limit
  for:
  - action
  - justification
- id: op-nonce
  nonce: '0x0eee2e82d76cb655f57bb1a4b62610020d69ff85'
  is: 646
  says: the bridge operator sender has nonce 646 at the block
  for:
  - action
- id: acct-code
  code: '0x21a016e2cce75cb88a9a83bc57d71fd3688a038f'
  is: empty
  at: 26412154
  says: the withdrawal's account had no code before its block
  for:
  - notes
- id: signer-code
  code: '0x84b37faf95f16cb5c68e871fb41a92aaa78e6d92'
  is: empty
  at: 26412154
  says: the withdrawal's session signer had no code before its block
  for:
  - notes
- id: paused
  call: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - notes
- id: tx
  tx: '0xe15e25b57f69ae9e9ffe8cad106b4e802da6c21d1005c3a9667c3a29b5530579'
  to: '0xe80f92077131b9890599e418ae323de71ce1c35a'
  ok: true
  says: a real withdraw with limit 120,313 used 113,334 gas and succeeded
  for:
  - evidence-1
  - justification
  - what
- id: r-today
  replay: '0xe15e25b57f69ae9e9ffe8cad106b4e802da6c21d1005c3a9667c3a29b5530579'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-1
  - justification
  - what
- id: r-8151
  replay: '0xe15e25b57f69ae9e9ffe8cad106b4e802da6c21d1005c3a9667c3a29b5530579'
  run: eip8151
  ok: false
  says: under EIP-8151 as sent, the withdrawal reverts
  for:
  - evidence-1
  - justification
  - what
- id: r-delegated
  replay: '0xe15e25b57f69ae9e9ffe8cad106b4e802da6c21d1005c3a9667c3a29b5530579'
  run: eip8151_signer_delegated
  ok: false
  says: with an EIP-7702 delegation at the signer it also reverts
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e80f9207, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: SrcBridge proxy (impl 0xecd9...81e3; 92,851.13 USDC of users). Operator-sent withdrawals check two
    signatures (account and session signer) via OpenZeppelin SignatureChecker, each paying the 3,100 cold surcharge.
    Replay 0xe15e...: limit 120,313, receipt 113,334 after a 2,800 refund (about 116,134 consumed); +6,200 exceeds
    the limit; the EIP-8151 run reverts at 118,884 with ~1/64 left (out of gas inside the delegatecall), and a signature
    failure would stop earlier (86,513). No fixed gas in code. LOW PQ-18, liveness, candidate (no more-gas run);
    a failed withdrawal can be resent. Refuter agreed with no objection.'
related: []
---

## What happens

SrcBridge pays a withdrawal after checking the account's signatures with ECDSA, given all remaining gas; its bridge operator sends them. A real withdrawal used 113,334 of its 120,313 gas limit; replayed under EIP-8151 as sent, it reverts.

## Evidence

- [A real withdrawal](https://etherscan.io/tx/0xe15e25b57f69ae9e9ffe8cad106b4e802da6c21d1005c3a9667c3a29b5530579) sent by the bridge operator succeeded; replayed under EIP-8151 as sent, it reverts, as it does with a delegation at the signer.
- [withdraw](https://etherscan.io/address/0xecd91c77b98d507e3c20bac86d2541ecbdc881e3#code) checks signatures with SignatureChecker, whose ECDSA step gets all remaining gas; no gas amount is fixed in the code.

## Reviewer notes

### Mechanism

withdraw (SrcBridge.sol 151-161) runs _withdraw (276-336). A BRIDGE_OPERATOR_ROLE sender skips the validator recovery (285-292). When the request's account is not the sender (321), a session signer needs a proof signed by the account (258) and the request needs the signer's signature (230-241). SignatureChecker tries ECDSA first (line 25), a STATICCALL to address 1 with all remaining gas; the proxy delegates all gas (Proxy.sol 31). Tx 0xe15e25b57f69ae9e9ffe8cad106b4e802da6c21d1005c3a9667c3a29b5530579 (block 26,412,155) is a direct withdraw from the operator 0x0eee2e82d76cb655f57bb1a4b62610020d69ff85 (no code, nonce 646) for account 0x21a016e2cce75cb88a9a83bc57d71fd3688a038f with session signer 0x84b37faf95f16cb5c68e871fb41a92aaa78e6d92, both without code: two recoveries. Limit 120,313, used 113,334. Under EIP-8151 as sent it reverts after 118,884 gas, below the limit, as does the delegated run; an inner call left short by the 63/64 rule fits. A reverted withdrawal leaves its request unmarked (318-319), so it can be sent again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery and the ERC-1271 call forward all remaining gas (bytecode), and the proxy delegates all gas.
- Ruled out: another contract's check: the transaction calls this proxy directly, its operator sender skips the validator recovery, and both recoveries are SrcBridge's own, of accounts without code.
- Ruled out: a lasting stop: the operator's limits sit about 7,000 above use (also 120,326 for 113,346 in 0x60755d838c8eee3e51dc9607c6c558f0a5fce47578656ecb3fbed54d37a929fc), so they follow each estimate; one made after activation includes the dearer recovery.
- Ruled out: the old card's claim that it passes with more gas: the dossier has no eip8151_more_gas run for it.
- Ruled out: a migration notice here: SignatureChecker asks a signer with code through ERC-1271 with the whole signature.
- Ruled out: the row stands for 2 addresses of this code; the dossier names no copy, so this card covers this proxy only.

### Questions

- The dossier has no eip8151_more_gas run for 0xe15e25b57f69ae9e9ffe8cad106b4e802da6c21d1005c3a9667c3a29b5530579 (block 26,412,155), and no replay of the operator's other withdrawal 0x60755d838c8eee3e51dc9607c6c558f0a5fce47578656ecb3fbed54d37a929fc (block 26,431,144). If the study holds them, please copy them in; until then that a higher limit lets it pass rests on the code forwarding all gas, and the action gives no figure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
