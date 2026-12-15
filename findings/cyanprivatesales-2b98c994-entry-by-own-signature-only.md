---
id: cyanprivatesales-2b98c994-entry-by-own-signature-only
format: 2
title: Cyan private sales refuse sellers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a seller moves its account to real code; the items move seller to buyer, so nothing
  is held here.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b98c994213ceed5745ef18a775d69398a08da23'
  name: CyanPrivateSales
  project: cyan
  code: verified
  code_url: https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code
  proxy_of: '0xa300c891157803e72370d15a30ccedffc7153142'
  copies: 1
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to finish private sales before their accounts take real code; an upgrade can add an ERC-1271
  path.
evidence_level: source
checks:
- id: seller-recover
  source: '0xa300c891157803e72370d15a30ccedffc7153142'
  file: contracts/main/CyanPrivateSales.sol
  line: 293
  has: if (signedHash.recover(signature) != item.sellerAddress) {
  says: the offer's signature is recovered with ECDSA and must equal the seller named in the sale
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buy-gate
  source: '0xa300c891157803e72370d15a30ccedffc7153142'
  file: contracts/main/CyanPrivateSales.sol
  line: 128
  has: verifySellerSignature(item, signature);
  says: buy checks the seller's signature before moving the item
  for:
  - evidence-1
  - what
- id: item-move
  source: '0xa300c891157803e72370d15a30ccedffc7153142'
  file: contracts/main/CyanPrivateSales.sol
  line: 130
  has: transferItem(item, item.sellerAddress, mainAddress);
  says: the item moves from the seller to the buyer within the sale
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xa300c891157803e72370d15a30ccedffc7153142'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xa300c891157803e72370d15a30ccedffc7153142'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: eth-open
  call: '0x2b98c994213ceed5745ef18a775d69398a08da23'
  fn: supportedCurrency(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: ETH is a supported currency at the block, so sales are open
  for:
  - what
- id: proxyadmin-owner
  call: '0x891222addfaf54ab043152e651d7908433941374'
  fn: owner()(address)
  is: '0xdF57686394c637e38c05e595DF31c58D25d8e50C'
  says: the proxy's admin contract is owned by a live account that can upgrade it
  for:
  - action
- id: team
  source: '0xa300c891157803e72370d15a30ccedffc7153142'
  file: contracts/main/CyanPrivateSales.sol
  line: 28
  has: /// @author Bulgantamir Gankhuyag - <bulgaa@usecyan.com>
  says: the author line names the Cyan team's own domain, usecyan.com
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b98c994, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Cyan private sales: buy fills an offer only if the seller''s ECDSA signature recovers to the seller''s
    own address, with no ERC-1271 path, so a seller whose account takes real code cannot sell there; PQ-21 notice,
    INFORMATIONAL, fixed by an upgrade from the live ProxyAdmin owner. Refuter agreed with no objections; the collection-signer
    issue is a separate card on this address.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy (CyanPrivateSales.sol:128) always calls verifySellerSignature, which requires ECDSA recover to equal item.sellerAddress (line 293); no ERC-1271 or direct-call sale path exists."
  claims: "5a685842af3f6242514d3d75bfc639b65cb7caf9071b2f462ef2944ed44955ee"
related: []
---

## What happens

Cyan's private sales contract completes a sale only with the seller's ECDSA signature of the offer, recovered to the seller's own address. A seller whose account takes real code can no longer sell here; an EIP-7702 delegation keeps working. Items move straight from seller to buyer.

## Evidence

- [verifySellerSignature](https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code) recovers the offer's signature with ECDSA and requires the seller named in the sale; buy always calls it.
- [The contract's code](https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code) has no ERC-1271 check, so a seller with real code has no other way to sign.

## Reviewer notes

### Mechanism

buy (CyanPrivateSales.sol 97-151) calls verifySellerSignature on line 128 before transferItem moves the item. verifySellerSignature (274-304) hashes the offer (buyer, dates, price, currency, token, collection signature) with the eth_sign prefix and, on line 293, reverts unless OpenZeppelin ECDSA recover returns item.sellerAddress. Under EIP-8151 the precompile returns nothing for an account with real code, so recover reverts and the seller's offers cannot be filled. transferItem moves the item from the seller (or the seller's Cyan wallet, line 183) to the buyer, and payment goes from buyer to seller, in the same call; the contract escrows nothing. cancelSignature (197-208) also requires the seller's signature, but an offer of a seller with real code cannot be filled anyway. The proxy is upgradeable through its ProxyAdmin 0x8912...1374, owned by the EOA 0xdf57...e50c at the block. ETH is a supported currency, so the sale path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a seller with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's bytecode.
- Ruled out: a direct listing or sale by the seller's own call: the contract has no such function; CYAN_ROLE only lifts the buyer check (lines 119-126), not the seller's signature.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls the precompile with all gas forwarded; no fixed gas amount.
- Ruled out: the collection signature from the stored cyanSigner (line 301) is a separate signer notice already on its own card for this address.
- Ruled out: the path being closed: the proxy is initialized and ETH is a supported currency at the block.
- Ruled out: copies: none listed in the dossier; whether other proxies run this implementation was not checked further.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
