---
id: interchaingaspaymaster-9e6b1022-rotate-signer-before-migrating
format: 2
title: Gas paymaster refuses signed fee quotes once a quote signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a quote signer moves to real code; none is set and the owner can swap keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  name: InterchainGasPaymaster
  project: hyperlane
  code: verified
  code_url: https://etherscan.io/address/0xb6b16b5eede90e93c8e558f49effb06193b04edf#code
  proxy_of: '0xb6b16b5eede90e93c8e558f49effb06193b04edf'
  copies: 1
  upgradeable: 'yes'
  admin: '0x75ee15ee1b4a75fa3e2fdf5df3253c25599cc659'
value:
  usd: 57
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace a quote signer with removeQuoteSigner and addQuoteSigner before that signer's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xb6b16b5eede90e93c8e558f49effb06193b04edf'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 177
  - 178
  has: if (!isQuoteSigner(signer)) revert InvalidSigner();
  says: a quote's signer is recovered with ECDSA and must be in the stored quote-signer set
  for:
  - evidence-1
  - what
- id: submit
  source: '0xb6b16b5eede90e93c8e558f49effb06193b04edf'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 84
  - 103
  has: _verifyQuoteSigner(sq, signature);
  says: submitQuote, open to any caller or the named submitter, checks the quote's signature
  for:
  - what
- id: fallback
  source: '0xb6b16b5eede90e93c8e558f49effb06193b04edf'
  file: contracts/hooks/igp/InterchainGasPaymaster.sol
  lines:
  - 343
  - 350
  has: return _getExchangeRateAndGasPrice(_feeToken, _destinationDomain);
  says: with no signed quote in force, the fee is priced by the stored gas oracle
  for:
  - what
- id: set
  source: '0xb6b16b5eede90e93c8e558f49effb06193b04edf'
  file: contracts/hooks/igp/InterchainGasPaymaster.sol
  lines:
  - 594
  - 600
  has: function removeQuoteSigner(address _signer) external onlyOwner {
  says: the owner adds and removes quote signers with addQuoteSigner and removeQuoteSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signers
  call: '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  fn: quoteSigners()(address[])
  is: []
  says: no quote signer is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  fn: owner()(address)
  is: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  says: the owner who can add or remove quote signers
  for:
  - action
  - evidence-2
  - what
- id: add-owner
  call: '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  data: '0xb5727e6a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  is: 0x
  says: addQuoteSigner succeeds when the owner calls it at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-other
  call: '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  data: '0xb5727e6a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: addQuoteSigner reverts for any other caller
  for:
  - evidence-2
- id: claim
  source: '0xb6b16b5eede90e93c8e558f49effb06193b04edf'
  file: contracts/hooks/igp/InterchainGasPaymaster.sol
  lines:
  - 142
  - 145
  has: '(bool success, ) = beneficiary.call{value: address(this).balance}("");'
  says: the ETH it holds is gas fees that claim sends to the beneficiary
  for:
  - whose
- id: benef
  call: '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  fn: beneficiary()(address)
  is: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  says: the beneficiary of the fees is the owner's account
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  is: 31611352382346238
  says: the ETH the paymaster holds from gas fees at the block
  for:
  - whose
- id: ns
  source: '0xb6b16b5eede90e93c8e558f49effb06193b04edf'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 48
  has: erc7201:hyperlane.storage.AbstractOffchainQuoter
  says: the verified source is Hyperlane's
  for:
  - project
  - what
- id: no1271
  source: '0xb6b16b5eede90e93c8e558f49effb06193b04edf'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 161
  - 179
  has: address signer = ECDSA.recover(digest, signature);
  says: the quote check has no ERC-1271 route for a signer with real code
  for:
  - evidence-1
  - what
- id: pays
  logs: '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  topic: '0x65695c3748edae85a24cc2c60b299b31f463050bc259150d2e5802ec8d11720a'
  from: 26437000
  to: 26438999
  count: 179
  says: 179 GasPayment events in the 2,000 blocks up to the block
  for:
  - evidence-3
- id: owner-code
  code: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not a contract
  for:
  - evidence-2
- id: impl
  storage: '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b6b16b5eede90e93c8e558f49effb06193b04edf'
  says: the proxy runs implementation 0xb6b16b5e at the block
  for:
  - notes
- id: ver
  call: '0x9e6b1022be9bbf5afd152483dad9b88911bc8611'
  fn: PACKAGE_VERSION()(string)
  is: 11.3.1
  says: the paymaster runs Hyperlane package version 11.3.1
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9e6b1022, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Hyperlane''s main IGP proxy, implementation 0xb6b16b5e, same family as
    the removed 0x0bad2e52): signed per-sender or per-transaction quotes from stored ECDSA quote signers; none set,
    live owner 0xa7eccdb9 can add (dormant, not closed); the gas oracle can''t set per-sender prices, so not the
    automation ruling; 179 payments in the last 2,000 blocks. INFORMATIONAL PQ-17, liveness, whose operator. Refuter
    agreed.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team hyperlane rests on `ns`: contracts/libs/AbstractOffchainQuoter.sol lines 48-48: /// @custom:storage-location erc7201:hyperlane.storage.AbstractOffchainQuoter"
  claims: "21e9f701c0d02a4b26ad07e7860f8b2e6e1004dc3e671f3e10159a44e38f4d41"
related: []
---

## What happens

Hyperlane's gas paymaster accepts a signed fee quote only when ECDSA recovers a signer in its stored quote-signer set. No quote signer is set at the block; the owner can add or remove one. A signer whose account takes real code is refused, and fees fall back to the gas oracle.

## Evidence

- [The quote check](https://etherscan.io/address/0xb6b16b5eede90e93c8e558f49effb06193b04edf#code) recovers the signer with ECDSA only and reverts unless it is in the stored set.
- [The owner-only setters](https://etherscan.io/address/0xb6b16b5eede90e93c8e558f49effb06193b04edf#code) can fill the empty set; the owner is an account with an EIP-7702 delegation.
- [The paymaster](https://etherscan.io/address/0x9e6b1022be9bbf5afd152483dad9b88911bc8611) took 179 gas payments in the 2,000 blocks before the block.

## Reviewer notes

### Mechanism

submitQuote (AbstractOffchainQuoter.sol 84-117) checks expiry and the optional submitter, then _verifyQuoteSigner (161-179) builds the EIP-712 digest bound to this address and recovers the signer with OpenZeppelin ECDSA.recover; isQuoteSigner must hold or it reverts InvalidSigner. A valid quote is stored for the transaction or as a standing quote, and _resolveExchangeRateAndGasPrice (InterchainGasPaymaster.sol 337-351) uses it to price payForGas and postDispatch; with no quote in force it reads the stored gas oracle. The set lives in this proxy's own storage; addQuoteSigner and removeQuoteSigner (594-600) are onlyOwner. Under EIP-8151 a signer whose account takes real code recovers nothing, so its quotes are refused until the owner swaps the key. Removing a signer leaves its unexpired standing quotes in force (137-139).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first route for a signer with real code: _verifyQuoteSigner uses ECDSA.recover only (lines 161-179).
- Ruled out: a gas amount fixed in code: OpenZeppelin ECDSA.recover calls the precompile with all but 1/64 of the remaining gas, and with no signer set no real submitQuote has passed here, so no sender gas row.
- Ruled out: a signature others already acted on: a quote is checked in the same call that stores it, so this is a notice, not a rechecked signature.
- Ruled out: the owner's direct act: the owner can change gas oracles, but cannot write a per-sender or per-destination quote without a signature, so the signer is not mere automation of an owner act.
- Ruled out: other code in this family: proxy 0x366de53b2e254004c7271d0b683dd67db1abe6a5 (implementation 0x0bad2e52, package 12.2.0, the same quoter code) is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
