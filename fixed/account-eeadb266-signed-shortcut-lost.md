---
id: account-eeadb266-signed-shortcut-lost
format: 2
title: Brink account loses its relayed ECDSA calls if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed ECDSA path stops; the owner still acts by direct call or by the ERC-1271 variant.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeeadb266782cea0e16d81e31c12d637c2b6c5784'
  name: Account
  code: bytecode
  code_url: https://etherscan.io/address/0xeeadb266782cea0e16d81e31c12d637c2b6c5784#code
  copies: 124
  family: 5086db7bcb7210b0c8b6ab4409c6a85b
value:
  usd: 3738
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Switch relayed calls to metaDelegateCall_EIP1271 or direct calls before the owner moves its account to real
  code.
evidence_level: source
checks:
- id: proxy
  bytecode: '0xeeadb266782cea0e16d81e31c12d637c2b6c5784'
  has: 3d3d3d3d363d3d37363d6fafcbce78c080f96032a5c1cb1b832d7b5af43d3d93803e602657fd5bf3
  says: the address is a minimal proxy that delegatecalls the fixed Brink Account implementation
  for:
  - what
- id: owner
  bytecode: '0xeeadb266782cea0e16d81e31c12d637c2b6c5784'
  has: 5e51bcb7eb350e66b2e96067e87f31991fc56c03
  says: the proxy code carries its owner's address, which proxyOwner reads
  for:
  - whose
- id: owneroc
  code: '0x5e51bcb7eb350e66b2e96067e87f31991fc56c03'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeeadb266782cea0e16d81e31c12d637c2b6c5784'
  is: '801678610898668000'
  says: the account holds its owner's ETH
  for:
  - whose
- id: name
  source: '0x00000000afcbce78c080f96032a5c1cb1b832d7b'
  file: brink-core/Account/Account.sol
  line: 25
  has: contract Account is EIP712SignerRecovery, EIP1271Validator {
  says: the code that runs is Brink's Account
  for:
  - name
- id: meta
  source: '0x00000000afcbce78c080f96032a5c1cb1b832d7b'
  file: brink-core/Account/Account.sol
  lines:
  - 114
  - 123
  has: if (proxyOwner() != signer) {
  says: metaDelegateCall runs only when the recovered signer is the proxy owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x00000000afcbce78c080f96032a5c1cb1b832d7b'
  file: brink-core/Account/ECDSA.sol
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ECDSA, all gas forwarded
  for:
  - evidence-1
  - what
- id: direct
  source: '0x00000000afcbce78c080f96032a5c1cb1b832d7b'
  file: brink-core/Account/Account.sol
  lines:
  - 87
  - 93
  has: if (proxyOwner() != msg.sender) {
  says: delegateCall lets the owner do the same delegatecall directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip1271
  source: '0x00000000afcbce78c080f96032a5c1cb1b832d7b'
  file: brink-core/Account/Account.sol
  lines:
  - 149
  - 154
  has: if(!_isValidSignature(proxyOwner(), hash, signature)) {
  says: metaDelegateCall_EIP1271 asks an owner with code through ERC-1271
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
reviews:
- who: r-eeadb266, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Brink account (verified, 60-byte proxy with fixed owner and implementation): metaDelegateCall
    takes only the owner''s ECDSA signature; a separate metaDelegateCall_EIP1271 needs the relayer to switch and
    the owner to sign again, which is not an ERC-1271 fallback of the same path; the owner can still act by direct
    delegateCall or externalCall. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes and backs its claim: a relayed ECDSA call path stops for an owner with real code, while the direct call and the ERC-1271 variant stay open, which is PQ-19, INFORMATIONAL. The owner's nonce of 107 was confirmed on the node."
  claims: "9e653c4af19e57dc5108a56852657a51c614fb019ba021ceaf0301537918d637"
related: []
---

## What happens

This Brink account runs calls that its owner signs with ECDSA and anyone relays. If the owner's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. The owner can still call the account directly, or sign through the ERC-1271 variant.

## Evidence

- [metaDelegateCall](https://etherscan.io/address/0x00000000AfCbce78c080F96032a5C1cB1b832D7B#code) recovers the signer with ECDSA and requires it to be the owner.
- [delegateCall](https://etherscan.io/address/0x00000000AfCbce78c080F96032a5C1cB1b832D7B#code) does the same act when the owner calls it directly.

## Reviewer notes

### Mechanism

The 60-byte proxy delegatecalls the fixed implementation 0x00000000AfCbce78c080F96032a5C1cB1b832D7B and carries its owner, 0x5e51bcb7eb350e66b2e96067e87f31991fc56c03, in its own code (proxyOwner reads code bytes 0x28-0x3c, Account.sol 174-180). metaDelegateCall (114-138) recovers an EIP-712 signature with ECDSA (EIP712SignerRecovery 13-30, ECDSA.recover with all gas) and requires the owner. delegateCall and externalCall (66-103) let the owner do the same directly; metaDelegateCall_EIP1271 (149-170) asks the owner's code through ERC-1271. Owner and implementation are constants of the proxy code: nothing changes them. The proxy's implementation is a constant in its code, not a storage slot.

### Checks

- Header facts: this address alone, at block 26,438,999; 124 addresses run this code.
- Ruled out: fixed gas: ecrecover is the plain Solidity builtin (ECDSA.sol line 67), which forwards all gas.
- Ruled out: a lock: direct delegateCall/externalCall need no signature, and the owner is an account with no code and nonce 107 at the block.
- Ruled out: use: no transaction called this address in the 90 days to the block (dossier); its recoveries in the study's table end at block 14,727,471 (2022), not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
