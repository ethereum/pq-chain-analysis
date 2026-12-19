---
id: interchaingaspaymaster-366de53b-rotate-signer-before-migrating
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
  address: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  name: InterchainGasPaymaster
  project: hyperlane
  code: verified
  code_url: https://etherscan.io/address/0x0bad2e5210a31716a922b8f71badcccde3e0a791#code
  proxy_of: '0x0bad2e5210a31716a922b8f71badcccde3e0a791'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3512eddad4a10f4d455b854ab863e1eca50db201'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace a quote signer with removeQuoteSigner and addQuoteSigner before that signer's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x0bad2e5210a31716a922b8f71badcccde3e0a791'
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
  source: '0x0bad2e5210a31716a922b8f71badcccde3e0a791'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 84
  - 103
  has: _verifyQuoteSigner(sq, signature);
  says: submitQuote, open to any caller or the named submitter, checks the quote's signature
  for:
  - what
- id: fallback
  source: '0x0bad2e5210a31716a922b8f71badcccde3e0a791'
  file: contracts/hooks/igp/InterchainGasPaymaster.sol
  lines:
  - 343
  - 350
  has: return _getExchangeRateAndGasPrice(_feeToken, _destinationDomain);
  says: with no signed quote in force, the fee is priced by the stored gas oracle
  for:
  - what
- id: set
  source: '0x0bad2e5210a31716a922b8f71badcccde3e0a791'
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
  call: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  fn: quoteSigners()(address[])
  is: []
  says: no quote signer is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  fn: owner()(address)
  is: '0x0e317b42b4479925a5b9336bc26211376fb9aff0'
  says: the owner who can add or remove quote signers
  for:
  - action
  - evidence-2
  - what
- id: add-owner
  call: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  data: '0xb5727e6a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0e317b42b4479925a5b9336bc26211376fb9aff0'
  is: 0x
  says: addQuoteSigner succeeds when the owner calls it at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-other
  call: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  data: '0xb5727e6a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: addQuoteSigner reverts for any other caller
  for:
  - evidence-2
- id: claim
  source: '0x0bad2e5210a31716a922b8f71badcccde3e0a791'
  file: contracts/hooks/igp/InterchainGasPaymaster.sol
  lines:
  - 142
  - 145
  has: '(bool success, ) = beneficiary.call{value: address(this).balance}("");'
  says: the ETH it holds is gas fees that claim sends to the beneficiary
  for:
  - whose
- id: benef
  call: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  fn: beneficiary()(address)
  is: '0x0e317b42b4479925a5b9336bc26211376fb9aff0'
  says: the beneficiary of the fees is the owner's account
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  is: 479999520000
  says: the ETH the paymaster holds from gas fees at the block
  for:
  - whose
- id: ns
  source: '0x0bad2e5210a31716a922b8f71badcccde3e0a791'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 48
  has: erc7201:hyperlane.storage.AbstractOffchainQuoter
  says: the verified source is Hyperlane's
  for:
  - project
  - what
- id: no1271
  source: '0x0bad2e5210a31716a922b8f71badcccde3e0a791'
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
  logs: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  topic: '0x65695c3748edae85a24cc2c60b299b31f463050bc259150d2e5802ec8d11720a'
  from: 26170000
  to: 26171999
  count: 1
  says: one gas payment in blocks 26,170,000 to 26,171,999, at block 26,170,161
  for:
  - evidence-3
- id: owner-code
  code: '0x0e317b42b4479925a5b9336bc26211376fb9aff0'
  is: empty
  says: the owner is a plain account with no code
  for:
  - evidence-2
- id: impl
  storage: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000bad2e5210a31716a922b8f71badcccde3e0a791'
  says: the proxy runs implementation 0x0bad2e52 at the block
  for:
  - notes
- id: pays-first
  logs: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  topic: '0x65695c3748edae85a24cc2c60b299b31f463050bc259150d2e5802ec8d11720a'
  from: 26168000
  to: 26169999
  count: 4
  says: four gas payments in blocks 26,168,000 to 26,169,999, after its deployment
  for:
  - notes
- id: pays-none
  logs: '0x366de53b2e254004c7271d0b683dd67db1abe6a5'
  topic: '0x65695c3748edae85a24cc2c60b299b31f463050bc259150d2e5802ec8d11720a'
  from: 26437000
  to: 26438999
  count: 0
  says: no gas payment in the 2,000 blocks up to the block
  for:
  - evidence-3
- id: last-tx
  tx: '0x19653be6ba67b367504fe02e100f23aa821f64a1558df8eede1673c129973e8f'
  ok: true
  says: the last gas payment found, at block 26,170,161 on 2026-10-11
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-366de53b, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Hyperlane IGP proxy on implementation 0x0bad2e52): signed fee quotes accepted
    only from stored quote signers by ECDSA; the set is empty but the live owner can fill it (dormant, not closed);
    fees fall back to the gas oracle; no direct call does the same act. INFORMATIONAL PQ-17, liveness, whose operator.
    Refuter agreed.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team hyperlane rests on `ns`: contracts/libs/AbstractOffchainQuoter.sol lines 48-48: /// @custom:storage-location erc7201:hyperlane.storage.AbstractOffchainQuoter"
  claims: "a9e37819b645cdd886ba11af66f7957d3fcf32071091397da12ec195fe60acb2"
related: []
---

## What happens

Hyperlane's gas paymaster accepts a signed fee quote only when ECDSA recovers a signer in its stored quote-signer set. No quote signer is set at the block; the owner can add or remove one. A signer whose account takes real code is refused, and fees fall back to the gas oracle.

## Evidence

- [The quote check](https://etherscan.io/address/0x0bad2e5210a31716a922b8f71badcccde3e0a791#code) recovers the signer with ECDSA only and reverts unless it is in the stored set.
- [The owner-only setters](https://etherscan.io/address/0x0bad2e5210a31716a922b8f71badcccde3e0a791#code) can fill the empty set; the owner is a plain account.
- [Its last gas payment found](https://etherscan.io/tx/0x19653be6ba67b367504fe02e100f23aa821f64a1558df8eede1673c129973e8f) is from 2026-10-11; none came in the 2,000 blocks before the block.

## Reviewer notes

### Mechanism

submitQuote (AbstractOffchainQuoter.sol 84-117) checks expiry and the optional submitter, then _verifyQuoteSigner (161-179) builds the EIP-712 digest bound to this address and recovers the signer with OpenZeppelin ECDSA.recover; isQuoteSigner must hold or it reverts InvalidSigner. A valid quote is stored for the transaction or as a standing quote, and _resolveExchangeRateAndGasPrice (InterchainGasPaymaster.sol 337-351) uses it to price payForGas and postDispatch; with no quote in force it reads the stored gas oracle. The set lives in this proxy's own storage; addQuoteSigner and removeQuoteSigner (594-600) are onlyOwner. Under EIP-8151 a signer whose account takes real code recovers nothing, so its quotes are refused until the owner swaps the key. Removing a signer leaves its unexpired standing quotes in force (137-139).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first route for a signer with real code: _verifyQuoteSigner uses ECDSA.recover only (lines 161-179).
- Ruled out: a gas amount fixed in code: OpenZeppelin ECDSA.recover calls the precompile with all but 1/64 of the remaining gas, and with no signer set no real submitQuote has passed here, so no sender gas row.
- Ruled out: a signature others already acted on: a quote is checked in the same call that stores it, so this is a notice, not a rechecked signature.
- Ruled out: the owner's direct act: the owner can change gas oracles, but cannot write a per-sender or per-destination quote without a signature, so the signer is not mere automation of an owner act.
- Ruled out: other code in this family: Hyperlane's main paymaster 0x9e6b1022be9bbf5afd152483dad9b88911bc8611 (implementation 0xb6b16b5e, package 11.3.1, the same quoter code) is its own row.
- Ruled out: use: five gas payments found after its deployment (blocks 26,168,929 to 26,170,161), the last on 2026-10-11; none in the 2,000 blocks before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
