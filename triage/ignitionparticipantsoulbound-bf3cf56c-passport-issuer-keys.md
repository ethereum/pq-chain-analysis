---
id: ignitionparticipantsoulbound-bf3cf56c-passport-issuer-keys
format: 2
title: Sale pass mints on identity proofs that forged issuer keys would pass
status: candidate
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0xbf3cf56c587f5e833337200536a52e171ef29a09"
  name: "IgnitionParticipantSoulbound"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf3cf56c587f5e833337200536a52e171ef29a09#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x81a62d779d696fed5893e043fd5eb95e5ad887a1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Plan to trust only post-quantum issuer certificates in the registry root once passport issuers adopt them.
evidence_level: source
checks:
- id: provider-allowed
  source: "0xbf3cf56c587f5e833337200536a52e171ef29a09"
  file: "src/soulbound/IgnitionParticipantSoulbound.sol"
  line: 382
  has: "require(identityProviders[_identityProvider], IgnitionParticipantSoulbound__InvalidAuth(_identityProvider));"
  says: "only an allowed identity provider can approve a mint"
  for: [what, evidence-1]
- id: provider-verify
  source: "0xbf3cf56c587f5e833337200536a52e171ef29a09"
  file: "src/soulbound/IgnitionParticipantSoulbound.sol"
  line: 408
  has: "IWhitelistProvider(_identityProvider).verify(_identityAddress, _identityData),"
  says: "the provider's verdict on the user's data decides"
  for: [what, evidence-1]
- id: mint
  source: "0xbf3cf56c587f5e833337200536a52e171ef29a09"
  file: "src/soulbound/IgnitionParticipantSoulbound.sol"
  line: 420
  has: "_mint(_soulboundRecipient, uint256(_tokenId), 1, \"\");"
  says: "then the pass is minted"
  for: [what]
- id: zk-provider
  call: "0xbf3cf56c587f5e833337200536a52e171ef29a09"
  fn: "identityProviders(address)(bool)"
  args: ["0xe4f80f2597fa53bf5adb013ae1e1eb1de4fef479"]
  is: "true"
  says: "the ZKPassport provider is an allowed identity provider"
  for: [what, evidence-2]
- id: oracle
  call: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  fn: "oracle()(address)"
  is: "0x4eaea347a937d087f4143651b1ec210d46f4b468"
  says: "the certificate registry's oracle, the one account that posts new issuer roots"
  for: [justification, action, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
---

## What happens

This contract mints soulbound passes for a token sale when an allowed identity provider approves the buyer. One allowed provider checks ZKPassport proofs, so a forged issuer signature would earn a pass.

## Evidence

- [_internalMint](https://etherscan.io/address/0xbf3cf56c587f5e833337200536a52e171ef29a09#code) requires an allowed provider's verify to pass before minting.
- [identityProviders](https://etherscan.io/address/0xbf3cf56c587f5e833337200536a52e171ef29a09#code) lists the ZKPassport provider as allowed.

## Reviewer notes

### Mechanism

mint and mintFromSale call _internalMint, which requires identityProviders[_identityProvider] and IWhitelistProvider(_identityProvider).verify(...) before _mint. The ZKPassport provider is allowed at the block; its verdict comes from the ZKPassport root verifier. The owner can change the providers. Rated LOW: one operator, the certificate registry's oracle, changes the trusted keys. The oracle is the account that posts certificate roots; a quantum attacker who factors or forges an issuer key needs no oracle action.

### Checks

- eth_getCode at block 26,639,000: 8,600 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,639,000: 0x81a62d779d696fed5893e043fd5eb95e5ad887a1
- Sourcify/Blockscout/Routescan for 0xbf3cf56c587f5e833337200536a52e171ef29a09: verified, name IgnitionParticipantSoulbound
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.

### Questions

- impact: what a forged document lets an app built on this do; left for the confirmer.
- Whether the sale this pass gates is still open (explorer leads say it ended).
