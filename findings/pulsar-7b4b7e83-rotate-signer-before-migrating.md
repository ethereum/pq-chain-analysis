---
id: pulsar-7b4b7e83-rotate-signer-before-migrating
format: 2
title: Pulsar's price operator must rotate its key before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the price operator's account takes real code, and the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  name: Pulsar
  code: verified
  code_url: https://etherscan.io/address/0x7b4b7e83b6674026958cae26bdc6ee743023df1b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 54
impact: liveness
action: Replace the price operator key with setPriceOperator before that account moves to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: stored-key
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: contracts/Pulsar.sol
  line: 38
  has: address private _priceOperator;
  says: the trusted price signer is one address kept in storage
  for:
  - what
- id: mint-gate
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: contracts/Pulsar.sol
  line: 148
  has: _verifyPriceInfo(priceDenominator, nonce, deadline, signature, _priceOperator);
  says: mint checks the price signature against that stored operator
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: contracts/SignatureVerification.sol
  line: 30
  has: recovered = digest.recover(signature);
  says: the signature is recovered with ECDSA and the signer's account is never asked
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: contracts/SignatureVerification.sol
  lines:
  - 31
  - 33
  has: if (recovered == address(0)) { revert InvalidSignature(); }
  says: the contract also rejects a zero recovered address
  for:
  - notes
- id: match
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: contracts/SignatureVerification.sol
  line: 52
  has: if (recovered != expected) {
  says: the recovered address must equal the stored operator
  for:
  - evidence-1
- id: setter
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: contracts/Pulsar.sol
  line: 104
  has: function setPriceOperator(address operator) external payable onlyOwner {
  says: setPriceOperator replaces the key, and only the owner may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pays
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: contracts/Pulsar.sol
  line: 155
  has: IERC20(titanxAddress).transferFrom(msg.sender, address(this), toDistribute + toBridge);
  says: the caller pays TITANX into the contract for a mint
  for:
  - what
- id: fee
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: contracts/Pulsar.sol
  line: 197
  has: if ((titanxAmount / priceDenominator) != msg.value) {
  says: the caller must send ETH equal to the signed price
  for:
  - what
- id: operator
  call: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  fn: priceOperator()(address)
  is: '0xb8a42Fe852737e79c03B8172ea1531C69A79f2d2'
  says: the price operator at the block is this account
  for:
  - evidence-2
- id: owner
  call: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  fn: owner()(address)
  is: '0xb8a42Fe852737e79c03B8172ea1531C69A79f2d2'
  says: the owner that can replace the operator is the same account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator-eoa
  code: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  is: empty
  says: the operator account holds no code, so it signs with a key today
  for:
  - action
- id: operator-nonce
  nonce: '0xb8a42fe852737e79c03b8172ea1531c69a79f2d2'
  is: 334
  says: the operator account has sent 334 transactions, so its key is live
  for:
  - action
  - justification
- id: no-1271
  bytecode: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  has: 1626ba7e
  absent: true
  says: the contract neither implements nor calls ERC-1271, so it never asks the operator's account
  for:
  - what
- id: mint-refused
  call: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  fn: mint(uint256,uint256,uint256,uint256,bytes)
  args:
  - '1'
  - '1'
  - '123456789012345678901234567890'
  - '2000000000'
  - '0xb5271b6bb0eb75aa0d680a0a684b7ff5df82d3bf6b9fe6388226a0dafb9213a87677b32fa00d2ebf7838f82e92dc311e1c6e5412fa76ad7b76412d9baa6480201b'
  reverts_with: '0x8baa579f'
  says: a valid signature from a different key is refused with InvalidSignature
  for:
  - evidence-1
- id: real-mint
  tx: '0x551a4a77670f2e16a8e8ff8be050033b79e9d2696aab5f130e0b6d580b9de54f'
  to: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  ok: true
  says: a real mint by the operator's own account went through
  for:
  - evidence-3
- id: eip7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 still returns an address for an EIP-7702 delegation indicator
  for:
  - action
  - what
- id: ecdsa-zero
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that yields no address is an error in the ECDSA library
  for:
  - what
- id: ecdsa-throw
  source: '0x7b4b7e83b6674026958cae26bdc6ee743023df1b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 166
  - 167
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: that error reverts the whole call with ECDSAInvalidSignature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b4b7e83, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pulsar: a PQ-17 migration notice, kept. mint recovers the signer with ECDSA and requires the stored
    price operator, which is the live EOA 0xb8a42fe8… (no code, nonce 334) and also the owner; setPriceOperator
    succeeds for the owner and reverts OwnableUnauthorizedAccount for a stranger. There is no ERC-1271 path, the
    address is not a proxy and not upgradeable, and it holds $0. The only unsigned mint path, mintFromV0, is closed
    one week after deployment; the signed mint path looks unused since a 2024 transaction but is not closed, which
    the card states. INFORMATIONAL, PQ-17, liveness. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: mint recovers with ECDSA and requires the stored price operator (evidence-1), setPriceOperator is owner-only and the owner is the same live EOA (no code, nonce 334) (evidence-2), a 2024 mint by that account went through (evidence-3), there is no ERC-1271 path, and the address holds $0 and is not a proxy. The loss is only for the operator's account moving to real code, and the owner can replace the key first, which is the PQ-17 notice."
  claims: "3facb1af8ec4be7e6fbb6a339560d46c7fe89b92d2c2c363b06efbd7b0d79d40"
related: []
---

## What happens

Pulsar mints PULSAR to callers who bring TITANX and send the ETH fee the signed price sets. The operator is a key in storage, and only the owner can replace it. If that account takes real code, every call to mint reverts until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x7b4b7e83b6674026958cae26bdc6ee743023df1b#code) checks the price signature against the operator it keeps in storage, recovered with ECDSA; a valid signature from any other key is refused.
- [setPriceOperator](https://etherscan.io/address/0x7b4b7e83b6674026958cae26bdc6ee743023df1b#code) replaces that key, and only the owner can call it; the owner and the operator are the same account.
- [This mint](https://etherscan.io/tx/0x551a4a77670f2e16a8e8ff8be050033b79e9d2696aab5f130e0b6d580b9de54f) by the operator's own account went through in 2024 with a price signature.

## Reviewer notes

### Mechanism

mint (Pulsar.sol, lines 141-165) calls _verifyPriceInfo with _priceOperator (line 148). That reaches SignatureVerification._verifyFromOperator, which recovers the signature with ECDSA (SignatureVerification.sol, line 30). OpenZeppelin's recover reverts with ECDSAInvalidSignature when ecrecover returns no address (ECDSA.sol, lines 143-144 and 166-167); the contract also rejects a zero address (SignatureVerification.sol, lines 31-33) and any address other than the stored operator (line 52). setPriceOperator (Pulsar.sol, lines 104-106) writes the key and is onlyOwner; at the block the owner and the operator are the same account, 0xb8a4...f2d2, an EOA with a nonce of 334. Under EIP-8151 ecrecover returns empty output once the recovered account has real code, so every call to mint reverts until the owner installs another key; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with real code: neither isValidSignature selector is in the runtime code, and no branch of the recovery asks the signer's account.
- Ruled out: a mint that skips the operator's signature: mint is the only open function that mints PULSAR to a caller, mintFromV0 stops a week after deployment (Pulsar.sol, line 89), and every mint call runs the price check first (line 148).
- Ruled out: a second path gated by the operator: _priceOperator is written only by the constructor (line 77) and setPriceOperator (line 105) and read only by priceOperator() (line 81) and mint (line 148); the external verifyPriceInfo takes its expected address from its caller.
- Ruled out: an operator that is unset or dead: priceOperator() is 0xb8a4...f2d2 at the block, the account holds no code and its nonce is 334.
- Ruled out: a mint that would fail after the check: a real mint by the operator's own account went through at block 20,931,027.
- Ruled out: a proxy or upgrade that could change the code: the address is not a proxy, its code is 14,593 bytes of this verified source, and the study's scan groups this code alone.
- Ruled out: the earlier LOW rating: nothing fails with nobody acting and the owner can fix it with one setting, so this is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
