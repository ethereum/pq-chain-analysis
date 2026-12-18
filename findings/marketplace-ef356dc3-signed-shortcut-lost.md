---
id: marketplace-ef356dc3-signed-shortcut-lost
format: 2
title: Polytrade marketplace offers fail for buyers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A buyer loses only the signed offer, and only by moving its account to real code; listing and buy
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef356dc3b8bc8e69b572dc84e4e85754c9545081'
  name: Marketplace
  project: polytrade
  code: verified
  code_url: https://etherscan.io/address/0x2e076465c7915bb86de9d875588e86894e124105#code
  proxy_of: '0x2e076465c7915bb86de9d875588e86894e124105'
  copies: 1
  upgradeable: 'yes'
  admin: '0xca7f1944386656a1bea1e9d6cc6019e6aa552201'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell buyers that signed offers fail once their account takes real code; buying a listing by direct call
  still works.
evidence_level: source
checks:
- id: offer
  source: '0x2e076465c7915bb86de9d875588e86894e124105'
  file: contracts/Marketplace/Marketplace.sol
  line: 157
  has: function offer(
  says: the marketplace has an offer function that takes the offeror's v, r, s
  for:
  - what
- id: ownercall
  source: '0x2e076465c7915bb86de9d875588e86894e124105'
  file: contracts/Marketplace/Marketplace.sol
  line: 174
  has: if (_msgSender() != owner) {
  says: offer must be sent by the asset owner named in the offer
  for:
  - what
- id: recover
  source: '0x2e076465c7915bb86de9d875588e86894e124105'
  file: contracts/Marketplace/Marketplace.sol
  line: 195
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: offer recovers the signer of the EIP-712 offer hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2e076465c7915bb86de9d875588e86894e124105'
  file: contracts/Marketplace/Marketplace.sol
  lines:
  - 196
  - 197
  has: if (signer != offeror) {
  says: offer reverts unless the recovered address equals the offeror argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2e076465c7915bb86de9d875588e86894e124105'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls the ecrecover precompile
  for:
  - what
- id: no1271
  selector: '0x2e076465c7915bb86de9d875588e86894e124105'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature entry
  for:
  - what
- id: buy
  source: '0x2e076465c7915bb86de9d875588e86894e124105'
  file: contracts/Marketplace/Marketplace.sol
  lines:
  - 216
  - 222
  has: _buy(mainId, subId, fractionToBuy, owner);
  says: buy lets the caller buy listed fractions with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: list
  source: '0x2e076465c7915bb86de9d875588e86894e124105'
  file: contracts/Marketplace/Marketplace.sol
  lines:
  - 90
  - 95
  has: _list(mainId, subId, listedInfo);
  says: an owner lists fractions for sale by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: collection
  call: '0xef356dc3b8bc8e69b572dc84e4e85754c9545081'
  fn: getAssetCollection()(address)
  is: '0x6bd42f82dbd545ed95d861cae21013b8e00bbf83'
  says: the proxy is initialized with its asset collection
  for:
  - what
- id: impl
  storage: '0xef356dc3b8bc8e69b572dc84e4e85754c9545081'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002e076465c7915bb86de9d875588e86894e124105'
  says: the proxy runs the Marketplace implementation 0x2e076465
  for:
  - notes
- id: implinit
  storage: '0x2e076465c7915bb86de9d875588e86894e124105'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the implementation's initializer slot is 0, so it was never set up at its own address
  for:
  - notes
- id: author
  source: '0x2e076465c7915bb86de9d875588e86894e124105'
  file: contracts/Marketplace/Marketplace.sol
  line: 21
  has: '@author Polytrade.Finance'
  says: the verified source names Polytrade as its author
  for:
  - project
- id: domain
  source: '0x2e076465c7915bb86de9d875588e86894e124105'
  file: contracts/Marketplace/Marketplace.sol
  line: 74
  has: __EIP712_init("Polytrade", "2.3");
  says: the signing domain is named Polytrade
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ef356dc3b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Polytrade Marketplace proxy (implementation 0x2e076465, project polytrade): offer checks only the
    offeror''s ECDSA signature, list and buy stay open as direct calls: PQ-19 INFORMATIONAL notice. Refuter agreed.
    No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: offer reverts unless ECDSA.recover equals offeror (Marketplace.sol:195-197, no 1271 selector) and buy (216-222) needs no signature; no pause or phase guards the offer path"
  claims: "2f8eb9b483e4090ce7413e94afe682a196fa824f8323586176b24c9d638e794a"
related: []
---

## What happens

This marketplace sells asset fractions by listing and direct buy, or by a buyer's signed offer the owner submits. Offers fail once the buyer's account takes real code (an EIP-7702 delegation still works); buy still works.

## Evidence

- [offer](https://etherscan.io/address/0x2e076465c7915bb86de9d875588e86894e124105#code) recovers the signer of the offer and reverts unless it equals the offeror argument.
- [buy](https://etherscan.io/address/0x2e076465c7915bb86de9d875588e86894e124105#code) lets the calling account buy listed fractions with no signature.

## Reviewer notes

### Mechanism

This address is a TransparentUpgradeableProxy whose EIP-1967 slot names the verified Marketplace implementation 0x2e076465; its admin slot names a ProxyAdmin owned by a plain address with no code. The proxy is initialized: its asset collection is 0x6bd42f82 and its fee manager 0xcfd4d25c, and its EIP-712 domain is Polytrade 2.3 at this address. offer() checks the deadline, requires the caller to be the asset owner, takes the offeror's nonce, hashes the offer with the EIP-712 domain and calls ECDSA.recover, which calls the ecrecover precompile; it reverts with InvalidSignature unless the result equals the offeror argument. It then moves the fractions from the owner to the offeror through the asset collection and pulls the price and fee from the offeror in the offer's token. The source has no pause flag and no ERC-1271 branch. Beside it, an owner lists fractions with list() and any account buys them with buy(), which moves the fractions and pulls the price from the caller with no signature. Under EIP-8151 an offeror whose account has real code recovers nothing, so its offers revert; it can still buy listed fractions by calling buy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for offerors with code: the implementation has no isValidSignature selector and offer compares the recovered address with the offeror only.
- Ruled out: The implementation in use alone: its initializer slot reads 0, so it was never set up; this proxy runs it with its own initialized state.
- Ruled out: A rated issue: the asset owner holds the offer but has given nothing before submitting it, and a failed offer locks nothing; no replay of this code is on record.
- Ruled out: A pause or phase on the offer path: the verified source has none; the guards are the deadline, the nonce, the owner's balance and the two parties' approvals.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
