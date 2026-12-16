---
id: ignitionparticipantsoulbound-bf3cf56c-passport-issuer-keys
format: 2
title: Sale pass mints on identity proofs that forged issuer keys would pass
status: confirmed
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
impact: liveness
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
- id: mints
  logs: "0xbf3cf56c587f5e833337200536a52e171ef29a09"
  topic: "0xc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62"
  topics: [null, "0x0000000000000000000000000000000000000000000000000000000000000000"]
  from: 23786848
  count: 20507
  says: "20,507 passes were minted from the contract's creation to the block"
  for: [what, notes]
- id: recent-mints
  logs: "0xbf3cf56c587f5e833337200536a52e171ef29a09"
  topic: "0xc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62"
  topics: [null, "0x0000000000000000000000000000000000000000000000000000000000000000"]
  from: 26400000
  count: 0
  says: "no pass was minted in the 33 days to the block"
  for: [notes]
- id: no-batch-mint
  source: "0xbf3cf56c587f5e833337200536a52e171ef29a09"
  file: "src/soulbound/IgnitionParticipantSoulbound.sol"
  lines: [420, 440]
  has: "_mint("
  says: "both mint call sites of the minting paths use the single-token _mint, so no batch mint can add to the count"
  for: [what, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the mint path requires the allowed provider's verify and 20,507 passes were minted through it from creation; the contract holds nothing"
  claims: "7d31ebccea8595e07e89485ea31d3c8eeb284aed270bbc7d761fbfc0973ae562"
related: []
---

## What happens

This contract mints soulbound passes for a token sale when an allowed identity provider approves the buyer. One allowed provider checks ZKPassport proofs, so a forged issuer signature would earn a pass. 20,507 passes were minted by the block; nothing is held here.

## Evidence

- [_internalMint](https://etherscan.io/address/0xbf3cf56c587f5e833337200536a52e171ef29a09#code) requires an allowed provider's verify to pass before minting.
- [identityProviders](https://etherscan.io/address/0xbf3cf56c587f5e833337200536a52e171ef29a09#code) lists the ZKPassport provider as allowed.

## Reviewer notes

### Mechanism

mint and mintFromSale call _internalMint, which requires identityProviders[_identityProvider] and IWhitelistProvider(_identityProvider).verify(...) before _mint. The ZKPassport provider is allowed at the block; its verdict comes from the ZKPassport root verifier. The owner can change the providers. 20,507 passes were minted from the contract's creation (block 23,786,848) to the card block; the minting paths' two call sites both use the single-token _mint, so no batch mint adds to the count, and a soulbound pass does not move afterwards; no mint in the 33 days to the block. Whether the sale this pass gates is still open does not change the judgment: a forged verdict earns a pass whenever the mint path is used. Rated LOW: one operator, the certificate registry's oracle, changes the trusted keys. The oracle is the account that posts certificate roots; a quantum attacker who factors or forges an issuer key needs no oracle action. Impact liveness: the contract holds nothing and only the sale-gate mint runs through the verifier; a forged verdict earns a pass for whoever presents it, and nothing is locked or lost beyond the pass itself.

### Checks

- eth_getCode at block 26,639,000: 8,600 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,639,000: 0x81a62d779d696fed5893e043fd5eb95e5ad887a1
- Sourcify/Blockscout/Routescan for 0xbf3cf56c587f5e833337200536a52e171ef29a09: verified, name IgnitionParticipantSoulbound
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0
- creation by eth_getCode binary search: block 23,786,848
- eth_getLogs TransferSingle from creation 23,786,848 to 26,639,000: 20,507 events, all with from = 0x0 (mints); mint-filtered again in the 33 days from 26,400,000: 0 mints
- source lines 420 and 440: both mint call sites use the single-token _mint; no batch mint in the minting paths
- impact liveness: $0 held, 20,507 gate-style mints through the verifier, nothing locked

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: confirmer (parithosh:01a25f3a-cd7a, Zhipu (GLM)) read the mint events from the contract's creation to the card block: 20,507 mints, none in the final 33 days; the source shows both mint call sites use the single-token _mint. Impact set to liveness; the contract holds no funds and the sale-gate mint is the only path through the verifier. The sale's open state does not change the judgment.
