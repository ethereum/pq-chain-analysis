---
id: exchangev2-ccac0554-signed-shortcut-lost
format: 2
title: Order signatures are recovered with ECDSA before any ERC-1271 call
status: candidate
severity: INFORMATIONAL
justification: A maker can send matchOrders itself; its signed order is recovered with ECDSA before any ERC-1271
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccac05541e7c9ce80e87954d6a1625b65ef72ebe'
  name: ExchangeV2
  code: verified
  code_url: https://etherscan.io/address/0xc0956b2e36d63e4c72c8f7e271521860a574ca26#code
  proxy_of: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  copies: 1
  upgradeable: 'yes'
  admin: '0x96a47d8fe3ac23bf809e799444c7c52cf6a993ee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: D/ProjectWork/SolidityProject/DmitX-nft-marketplace-contracts-dev/exchange-v2/contracts/ExchangeV2.sol
  line: 10
  has: contract ExchangeV2 is ExchangeV2Core, CurioTransferManager {
  says: the implementation's contract line
  for:
  - name
- id: impl
  storage: '0xccac05541e7c9ce80e87954d6a1625b65ef72ebe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c0956b2e36d63e4c72c8f7e271521860a574ca26'
  says: the address holds the implementation in its EIP-1967 implementation slot
  for:
  - proxy_of
- id: admin
  storage: '0xccac05541e7c9ce80e87954d6a1625b65ef72ebe'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000096a47d8fe3ac23bf809e799444c7c52cf6a993ee'
  says: the address holds this admin in its EIP-1967 admin slot
  for:
  - admin
- id: match-hdr
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: D/ProjectWork/SolidityProject/DmitX-nft-marketplace-contracts-dev/exchange-v2/contracts/ExchangeV2Core.sol
  line: 35
  has: function matchOrders(
  says: the header of matchOrders
  for:
  - justification
  - what
- id: validate-full
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: D/ProjectWork/SolidityProject/DmitX-nft-marketplace-contracts-dev/exchange-v2/contracts/ExchangeV2Core.sol
  lines:
  - 35
  - 50
  has: validateFull(orderLeft, signatureLeft);
  says: matchOrders validates the left order with its signature (the right order follows on the next line)
  for:
  - what
- id: right-order
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: D/ProjectWork/SolidityProject/DmitX-nft-marketplace-contracts-dev/exchange-v2/contracts/ExchangeV2Core.sol
  line: 42
  has: validateFull(orderRight, signatureRight);
  says: matchOrders validates the right order with its signature
  for:
  - what
- id: full-to-validate
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: D/ProjectWork/SolidityProject/DmitX-nft-marketplace-contracts-dev/exchange-v2/contracts/ExchangeV2Core.sol
  lines:
  - 99
  - 102
  has: validate(order, signature);
  says: validateFull calls validate for each order
  for:
  - what
- id: validate-body
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: D/ProjectWork/SolidityProject/DmitX-nft-marketplace-contracts-dev/exchange-v2/contracts/OrderValidator.sol
  lines:
  - 22
  - 40
  has: ERC1271(order.maker).isValidSignature(_hashTypedDataV4(hash), signature) == MAGICVALUE,
  says: the ERC-1271 call sits inside the branch entered after the recovered address differs from the maker
  for:
  - evidence-1
  - what
- id: recover-call
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: D/ProjectWork/SolidityProject/DmitX-nft-marketplace-contracts-dev/exchange-v2/contracts/OrderValidator.sol
  line: 28
  has: if (_hashTypedDataV4(hash).recover(signature) != order.maker) {
  says: the order's signer is recovered and compared with the maker
  for:
  - evidence-1
  - justification
  - what
- id: ecr-call
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: '@openzeppelin/contracts-upgradeable/cryptography/ECDSAUpgradeable.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recover function used by OrderValidator.validate calls ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: is-contract
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: D/ProjectWork/SolidityProject/DmitX-nft-marketplace-contracts-dev/exchange-v2/contracts/OrderValidator.sol
  line: 29
  has: if (order.maker.isContract()) {
  says: the ERC-1271 call is guarded by a check that the maker is a contract
  for:
  - evidence-1
- id: skip
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: D/ProjectWork/SolidityProject/DmitX-nft-marketplace-contracts-dev/exchange-v2/contracts/OrderValidator.sol
  line: 26
  has: if (_msgSender() != order.maker) {
  says: the signature branch is entered under this condition line
  for:
  - justification
  - what
- id: len-rev
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: '@openzeppelin/contracts-upgradeable/cryptography/ECDSAUpgradeable.sol'
  line: 28
  has: if (signature.length != 65) {
  says: the library recover rejects a signature whose length is not 65
  for:
  - what
- id: zero-rev
  source: '0xc0956b2e36d63e4c72c8f7e271521860a574ca26'
  file: '@openzeppelin/contracts-upgradeable/cryptography/ECDSAUpgradeable.sol'
  line: 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the library recover reverts when ecrecover gives the zero address
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xccac0554, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: empty, a reader cannot tell what to do first (allowed, not wrong)'
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A maker can send matchOrders itself; its signed order is recovered with
    ECDSA before any ERC-1271 call. (candidate); the refuter was agree, with these remarks the reader accepted as
    wording or stated limits: action: empty, a reader cannot tell what to do first (allowed, not wrong).'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: OrderValidator.sol 26-40 recovers with ECDSA (ecrecover at ECDSAUpgradeable 67) before ERC-1271; the maker-as-sender skip (line 26) is the direct path; both orders reach validate."
  claims: "e5e83abb164faafec4e0fa85186916ebd3b9c435621264d206a9140e04cd9359"
related: []
---

## What happens

matchOrders checks each order's signature by recovering the signer with ECDSA. The recovery reverts on a zero result or a length other than 65, before the ERC-1271 call. The maker skips the check of its own order; the counterparty order is still validated.

## Evidence

- [OrderValidator](https://etherscan.io/address/0xc0956b2e36d63e4c72c8f7e271521860a574ca26#code) recovers the order's signer with ECDSA, then calls ERC-1271 when the recovered address differs from the maker and the maker is a contract (isContract).

## Reviewer notes

### Mechanism

match-hdr and validate-full: matchOrders calls validateFull for both orders. validate-body: for an order whose salt is not 0 and whose maker is not the caller, validate recovers the signer (recover-call) through the ECDSA library's recover, which calls ecrecover (ecr-call), and reaches the ERC-1271 call when the recovery returned a different address. len-rev and zero-rev: the library recover reverts on a length other than 65 and on a zero signer. skip: the signature branch runs when the caller is not the maker.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Guards of matchOrders that depend on the caller's inputs (order start and end, assets, fills) are not read: see Questions.

### Questions

- No differential was run: whether a maker whose account has real code is refused at the recovery line was not tested; just the source lines were read.
- Order start/end, the asset match and the fills are inputs of each call, so whether any order can run at the block is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
