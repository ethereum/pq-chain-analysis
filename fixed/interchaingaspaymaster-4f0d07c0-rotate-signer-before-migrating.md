---
id: interchaingaspaymaster-4f0d07c0-rotate-signer-before-migrating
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
  address: '0x4f0d07c0837219690ee59ff31ff5bb477a815da9'
  name: InterchainGasPaymaster
  project: hyperlane
  code: verified
  code_url: https://etherscan.io/address/0x6508a915449d930394f5459835282d82f833cc7a#code
  proxy_of: '0x6508a915449d930394f5459835282d82f833cc7a'
  copies: 5
  family: 1928a6e01fb9770ff344bb65999f7570
  upgradeable: 'yes'
  admin: '0x55396d92c41e0d4682532da760c7a1f1f7e9fbf7'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace a quote signer with removeQuoteSigner and addQuoteSigner before that signer's account takes real
  code.
evidence_level: source
checks:
- id: name
  source: '0x6508a915449d930394f5459835282d82f833cc7a'
  file: contracts/hooks/igp/InterchainGasPaymaster.sol
  line: 42
  has: contract InterchainGasPaymaster is
  says: the verified contract is named InterchainGasPaymaster
  for:
  - name
- id: ns
  source: '0x6508a915449d930394f5459835282d82f833cc7a'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 48
  has: erc7201:hyperlane.storage.AbstractOffchainQuoter
  says: the verified source is Hyperlane's
  for:
  - project
  - what
- id: submit
  source: '0x6508a915449d930394f5459835282d82f833cc7a'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 84
  - 95
  has: _verifyQuoteSigner(sq, signature);
  says: submitQuote, open to any caller or the named submitter, checks the quote's signature
  for:
  - what
- id: recover
  source: '0x6508a915449d930394f5459835282d82f833cc7a'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 169
  - 170
  has: if (!isQuoteSigner(signer)) revert InvalidSigner();
  says: a quote's signer is recovered with ECDSA and must be in the stored quote-signer set
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x6508a915449d930394f5459835282d82f833cc7a'
  file: contracts/hooks/igp/InterchainGasPaymaster.sol
  lines:
  - 343
  - 350
  has: return _getExchangeRateAndGasPrice(_feeToken, _destinationDomain);
  says: with no signed quote in force, the fee is priced by the stored gas oracle
  for:
  - what
- id: set
  source: '0x6508a915449d930394f5459835282d82f833cc7a'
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
  call: '0x4f0d07c0837219690ee59ff31ff5bb477a815da9'
  fn: quoteSigners()(address[])
  is: []
  says: no quote signer is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x4f0d07c0837219690ee59ff31ff5bb477a815da9'
  fn: owner()(address)
  is: '0xd01f5a8761f388797429c8c4957d9559ffde8b96'
  says: the owner who can add or remove quote signers
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner-code
  code: '0xd01f5a8761f388797429c8c4957d9559ffde8b96'
  is: empty
  says: the owner is a plain account with no code
  for:
  - evidence-2
  - what
- id: add-owner
  call: '0x4f0d07c0837219690ee59ff31ff5bb477a815da9'
  data: '0xb5727e6a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd01f5a8761f388797429c8c4957d9559ffde8b96'
  is: 0x
  says: addQuoteSigner succeeds when the owner calls it at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-other
  call: '0x4f0d07c0837219690ee59ff31ff5bb477a815da9'
  data: '0xb5727e6a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: addQuoteSigner reverts for any other caller
  for:
  - evidence-2
- id: claim
  source: '0x6508a915449d930394f5459835282d82f833cc7a'
  file: contracts/hooks/igp/InterchainGasPaymaster.sol
  lines:
  - 142
  - 145
  has: '(bool success, ) = beneficiary.call{value: address(this).balance}("");'
  says: the ETH it holds is gas fees that claim sends to the beneficiary
  for:
  - whose
- id: benef
  call: '0x4f0d07c0837219690ee59ff31ff5bb477a815da9'
  fn: beneficiary()(address)
  is: '0xd01f5a8761f388797429c8c4957d9559ffde8b96'
  says: the beneficiary of the fees is the owner's account
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f0d07c0837219690ee59ff31ff5bb477a815da9'
  is: 0
  says: the paymaster holds no ETH at the block
  for:
  - whose
- id: last-tx
  tx: '0x18b372edeeae41d7c424719a19c3631f49cf8f3c06420eef22fd4b3d93d2aaed'
  ok: true
  says: the owner's setDestinationGasConfigs call at block 25,931,828 succeeded
  for:
  - evidence-3
- id: oracle
  call: '0x4f0d07c0837219690ee59ff31ff5bb477a815da9'
  fn: tokenGasOracles(address,uint32)(address)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1
  is: '0xffcdcf1aedef61220b6b9daa0dc7f0e23846e431'
  says: a gas oracle prices native fees for domain 1 at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f0d07c0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hyperlane InterchainGasPaymaster proxy: signed fee quotes need a stored ECDSA quote signer; the
    set is empty (dormant) and the live owner can fill it. PQ-17 INFORMATIONAL. Four copies unnamed in the dossier.
    Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Hyperlane InterchainGasPaymaster proxy: signed quotes need a signer in a stored ECDSA set; set empty so dormant; the live owner can fill it. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "665efdb99a8cbe58412928df9d41f9deec535a703ad40e9a84f5ba22064bdcac"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quotes recover by ECDSA into a stored signer set (recover), empty at the block (signers) with a live owner who can add one (owner, owner-code, add-owner); fees fall back to the gas oracle (fallback)"
  claims: "665efdb99a8cbe58412928df9d41f9deec535a703ad40e9a84f5ba22064bdcac"
related: []
---

## What happens

Hyperlane's gas paymaster accepts a signed fee quote only from a signer in its stored set, recovered by ECDSA. It is dormant: no signer is set, and the owner, a plain account, can add or remove one. A signer with real code is refused (a 7702 delegation still works); fees then use the gas oracle.

## Evidence

- [The quote check](https://etherscan.io/address/0x6508a915449d930394f5459835282d82f833cc7a#code) recovers the signer with ECDSA only and reverts unless it is in the stored set.
- [The owner-only setters](https://etherscan.io/address/0x6508a915449d930394f5459835282d82f833cc7a#code) can fill the empty set; the owner is a plain account.
- [The owner's last call](https://etherscan.io/tx/0x18b372edeeae41d7c424719a19c3631f49cf8f3c06420eef22fd4b3d93d2aaed) set the gas oracles that price fees without a quote.

## Reviewer notes

### Mechanism

submitQuote (AbstractOffchainQuoter.sol 84-109) checks expiry and the optional submitter, then _verifyQuoteSigner (153-171) builds an EIP-712 digest bound to this address and recovers the signer with OpenZeppelin ECDSA.recover; isQuoteSigner must hold or it reverts InvalidSigner. A valid quote is stored for the transaction or as a standing quote, and _resolveExchangeRateAndGasPrice (InterchainGasPaymaster.sol 337-351) uses it to price payForGas and postDispatch; with no quote in force it reads the stored gas oracle (set for domains 1 and 70860602 at the block). The signer set lives in this proxy's storage and is empty at block 26,438,999; addQuoteSigner and removeQuoteSigner (594-600) are onlyOwner, and the owner 0xd01f5a87 (also the proxy admin's owner and the fee beneficiary) is a plain account with nonce 205. Under EIP-8151 a signer whose account takes real code recovers nothing, so its quotes are refused until the owner swaps the key.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-first route for a signer with real code: _verifyQuoteSigner uses ECDSA.recover only (lines 153-171).
- Ruled out: a gas amount fixed in code: OpenZeppelin ECDSA.recover calls the precompile through staticcall with all remaining gas; no replay is listed for this code family.
- Ruled out: a signature others already acted on: a quote is checked in the same call that stores it, so this is a notice, not a rechecked signature.
- Ruled out: the path closed for good: the signer set is empty, but the live owner can fill it with addQuoteSigner (simulated from the owner at the block: succeeds; from another caller: reverts).
- Ruled out: an unused implementation: this address is the initialized proxy with its own owner and oracle configuration; the implementation 0x6508a915 is not the card's address.
- Ruled out: use: no GasPayment log in the 2,000 blocks up to the block; the only call in the 90 days before the block is the owner's setDestinationGasConfigs at block 25,931,828. Other copies of this code (4 more addresses) are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
