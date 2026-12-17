---
id: jarocointoken-2e5fb919-signed-shortcut-lost
format: 2
title: JaroCoin holders whose accounts take real code can no longer sign cheques
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses cheques but keeps transfer and send; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  name: JaroCoinToken
  code: verified
  code_url: https://etherscan.io/address/0x2e5fb91975c3fb6f6d61c5859314e7c53af07912#code
  copies: 1
  upgradeable: 'no'
  admin: '0x85ac27e4124863492db18eafbb358102cad8fc96'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to send JARO with transfer or send, not signed cheques, once their accounts take real code.
evidence_level: source
checks:
- id: cheque
  source: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  file: JaroCoinToken.sol
  line: 167
  has: address signer = ecrecover(hash, v, r, s);
  says: sendByCheque recovers the cheque's signer with ecrecover and no other scheme
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cheque-from
  source: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  file: JaroCoinToken.sol
  line: 173
  has: doSend(signer, _to, _amount, _userData, signer, "", true);
  says: the tokens move from the recovered signer's balance
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  file: JaroCoinToken.sol
  line: 335
  has: doSend(msg.sender, _to, _value, "", msg.sender, "", false);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: send
  source: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  file: JaroCoinToken.sol
  line: 149
  has: doSend(msg.sender, _to, _amount, _userData, msg.sender, "", true);
  says: send moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so a holder with code is not asked another way
  for:
  - what
- id: all-gas
  bytecode: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  has: 6000865af1
  says: the ecrecover call passes all remaining gas, not a fixed amount
  for:
  - notes
- id: balance
  source: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  file: JaroCoinToken.sol
  line: 316
  has: require(balanceOf[_from] >= _amount);
  says: a cheque pays only while the signer still holds the amount
  for:
  - notes
- id: supply
  call: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  fn: totalSupply()(uint256)
  is: '2990024800000000000000000'
  says: about 2.99 million JARO are in holders' hands
  for:
  - notes
- id: no-proxy
  storage: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: owner
  call: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  fn: owner()(address)
  is: '0x85ac27e4124863492db18eafbb358102cad8fc96'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x85ac27e4124863492db18eafbb358102cad8fc96'
  is: contract
  bytes: 2211
  says: the owner is a contract with 2,211 bytes of code
  for:
  - notes
- id: mint-owner
  source: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  file: JaroCoinToken.sol
  line: 403
  has: function mint(address _to, uint256 _amount, bytes _operatorData) public onlyOwner {
  says: mint is owner-only
  for:
  - notes
- id: transfer-owner
  source: '0x2e5fb91975c3fb6f6d61c5859314e7c53af07912'
  file: JaroCoinToken.sol
  line: 109
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: transferOwnership is owner-only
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
- who: r-2e5fb9191, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sendByCheque recovers the holder with ecrecover only (JaroCoinToken.sol:167,173); transfer and send (335,149) stay open; no pause guard, supply 2.99M: live"
  claims: "7baa3ff60f8bf1bbc0d28cdccee6bf20d136b40fe4660f9a187d91c7554307d6"
related: []
---

## What happens

JaroCoin (JARO) lets a holder sign a cheque with ECDSA that anyone can submit to move the holder's tokens. A holder whose account takes real code can no longer sign cheques; an EIP-7702 delegation keeps working. The holder can still send tokens directly with transfer or send.

## Evidence

- [sendByCheque](https://etherscan.io/address/0x2e5fb91975c3fb6f6d61c5859314e7c53af07912#code) recovers the cheque's signer with ecrecover and moves that signer's tokens.
- [transfer and send](https://etherscan.io/address/0x2e5fb91975c3fb6f6d61c5859314e7c53af07912#code) move the caller's own tokens without a signature.

## Reviewer notes

### Mechanism

sendByCheque (lines 159-174) hashes (to, amount, userData, nonce) under the eth_sign prefix, recovers the signer with ecrecover, requires a nonzero signer and an unused nonce for it, and calls doSend from the signer. The recovered address is the token holder itself, so under EIP-8151 a holder whose account has real code gets no address back and cannot use cheques. send (line 149), transfer (line 335) and operatorSend or transferFrom by an approved operator move the same tokens without a signature. The ecrecover call forwards all remaining gas (PUSH1 0, DUP7, GAS, CALL), so the higher price breaks nothing by itself. The EIP-1967 implementation slot is empty. The owner at the block is 0x85ac27e4124863492db18eafbb358102cad8fc96, a contract with 2,211 bytes of code; onlyOwner guards mint (line 403) and transferOwnership (line 109). About 2.99 million JARO are in circulation, so the signed path has tokens to move.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: sendByCheque has none and isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: a fixed gas amount: the ecrecover call passes all remaining gas (bytecode 6000865af1).
- Ruled out: a rated rechecked signature: a cheque holder relies on the signer's balance, which the signer can already empty with transfer without migrating (line 316 requires the balance), so migrating adds nothing.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
