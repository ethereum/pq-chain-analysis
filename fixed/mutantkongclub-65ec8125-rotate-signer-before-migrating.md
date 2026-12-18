---
id: mutantkongclub-65ec8125-rotate-signer-before-migrating
format: 2
title: Mutant Kong Club presale signers must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints stop if a signer moves to real code; the owner can replace both signer keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  name: MutantKongClub
  code: verified
  code_url: https://etherscan.io/address/0x65ec81259dbffaff767c901229eb8791b7cb5d39#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf81383054f2c6223dcf23d0f5eebec624951e3d9'
value:
  usd: 54
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Replace the signer keys with setSigners before moving either signer account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  file: MutantKongClub.sol
  line: 185
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  file: MutantKongClub.sol
  line: 70
  has: require(rarity == signer_free || rarity == signer_wl,"Not Whitelisted");
  says: the recovered address must be one of the two stored signers
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  file: MutantKongClub.sol
  lines:
  - 160
  - 163
  has: function setSigners(address _free, address _wl) public onlyOwner{
  says: the owner replaces both signer keys
  for:
  - action
  - justification
- id: toggle
  source: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  file: MutantKongClub.sol
  lines:
  - 116
  - 129
  has: function setPresaleActive(bool val) public onlyOwner {
  says: the owner switches the sales on and off
  for:
  - what
- id: owner
  call: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  fn: owner()(address)
  is: '0xf81383054f2c6223dcf23d0f5eebec624951e3d9'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xf81383054f2c6223dcf23d0f5eebec624951e3d9'
  min: 107
  says: the owner account has sent transactions
  for:
  - justification
- id: wl
  storage: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  slot: 17
  is: '0x000000000000000000000000d07e94bbf196c7a7bb4d26ea77567356134669f3'
  says: the whitelist signer is set
  for:
  - what
- id: free
  storage: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  slot: 18
  is: '0x000000000000000000000000615fcd932969f8df4099b5c9f7749a21c7a1be1a'
  says: the free mint signer is set
  for:
  - what
- id: wlcode
  code: '0xd07e94bbf196c7a7bb4d26ea77567356134669f3'
  is: empty
  says: the whitelist signer has no code
  for:
  - what
- id: freecode
  code: '0x615fcd932969f8df4099b5c9f7749a21c7a1be1a'
  is: empty
  says: the free mint signer has no code
  for:
  - what
- id: pre
  call: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  fn: presaleActive()(bool)
  is: 'false'
  says: the presale is off
  for:
  - what
- id: sale
  call: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  fn: saleActive()(bool)
  is: 'false'
  says: the public sale is off
  for:
  - what
- id: freeon
  call: '0x65ec81259dbffaff767c901229eb8791b7cb5d39'
  fn: freeActive()(bool)
  is: 'false'
  says: the free mint is off
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65ec8125-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintPresale (lines 67-89) calls rarityCheck, which hashes the caller, wraps it in the Ethereum
    signed message prefix and calls ecrecover (lines 176-186). The result must equal signer_free or signer_wl (line
    70), read at storage slots 18 and 17. setSigners (lines 160-163) is onlyOwner and replaces both keys; the owner
    is an account with no code and 107 transactions. presaleActive, saleActive and freeActive are all false at the
    block; the owner can set them with setPresaleActive and setFreeActive. INFORMATIONAL PQ-17 (was LOW), as the
    author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signer keys are stored, replaceable by the live owner via setSigners, and ecrecover-only; INFORMATIONAL PQ-17 notice fits and every claim is backed by passing checks."
  claims: "a28a8ab46972ea4ac52bd5578f18640ff246313982236db3ee4b6a84b8b0467d"
related: []
---

## What happens

Mutant Kong Club lets an address mint in the presale or free mint if one of two stored keys signed it. If a signer account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. All three sales are switched off at this block, and the owner can switch them on again.

## Evidence

- [MintPresale](https://etherscan.io/address/0x65ec81259dbffaff767c901229eb8791b7cb5d39#code) accepts a caller only if ecrecover returns the stored free or whitelist signer.

## Reviewer notes

### Mechanism

MintPresale (lines 67-89) calls rarityCheck, which hashes the caller, wraps it in the Ethereum signed message prefix and calls ecrecover (lines 176-186). The result must equal signer_free or signer_wl (line 70), read at storage slots 18 and 17. setSigners (lines 160-163) is onlyOwner and replaces both keys; the owner is an account with no code and 107 transactions. presaleActive, saleActive and freeActive are all false at the block; the owner can set them with setPresaleActive and setFreeActive.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: recoverSigner calls ecrecover only (lines 183-186).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas.
- Ruled out: an unset key: both signer slots hold addresses with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
