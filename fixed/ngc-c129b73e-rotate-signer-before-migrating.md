---
id: ngc-c129b73e-rotate-signer-before-migrating
format: 2
title: NGC's mint-list signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  name: NGC
  code: verified
  code_url: https://etherscan.io/address/0xc129b73ef4d51eee4c46cadd8817d224c72cc38b#code
  copies: 1
  admin: '0x2a55ad6171eb8b57373cbd6fe2092770efa4dcdc'
value:
  usd: 758
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim and presale signer with setClaimSignerAddress and setPresaleSignerAddress before that
  account takes real code.
evidence_level: source
checks:
- id: claim-sig
  source: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  file: NGC.sol
  line: 1689
  has: require(_claimSignerAddress == keccak256(
  says: claim requires the recovered address to equal the stored claim signer
  for:
  - evidence-1
  - justification
  - what
- id: presale-sig
  source: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  file: NGC.sol
  line: 1717
  has: require(_presaleSignerAddress == keccak256(
  says: presale requires the recovered address to equal the stored presale signer
  for:
  - evidence-1
  - what
- id: set-claim
  source: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  file: NGC.sol
  lines:
  - 1829
  - 1831
  has: function setClaimSignerAddress(address signerAddress) external onlyOwner {
  says: the owner can replace the claim signer
  for:
  - action
  - evidence-2
  - justification
- id: set-presale
  source: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  file: NGC.sol
  lines:
  - 1833
  - 1835
  has: function setPresaleSignerAddress(address signerAddress) external onlyOwner {
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
- id: toggle
  source: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  file: NGC.sol
  lines:
  - 1837
  - 1843
  has: function toggleVIPSaleActive() external onlyOwner {
  says: the owner toggles the claim and presale phases
  for:
  - what
- id: withdraw
  source: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  file: NGC.sol
  lines:
  - 1860
  - 1862
  has: '(bool success,) = msg.sender.call{value : address(this).balance}("");'
  says: the owner withdraws the contract's ETH, the mint proceeds
  for:
  - whose
- id: claim-signer
  storage: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  slot: '0x9'
  is: '0x00000000000000000000000000340ae83922b0af68124f7ea96ff38d034ffbf9'
  says: the claim signer is set
  for:
  - what
- id: presale-signer
  storage: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  slot: '0xa'
  is: '0x00000000000000000000000000340ae83922b0af68124f7ea96ff38d034ffbf9'
  says: the presale signer is the same key, and the flags packed beside it are false
  for:
  - what
- id: claim-off
  call: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  fn: isClaimActive()(bool)
  is: 'false'
  says: claim is off
  for:
  - what
- id: presale-off
  call: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  fn: isPreSaleActive()(bool)
  is: 'false'
  says: presale is off
  for:
  - what
- id: owner
  call: '0xc129b73ef4d51eee4c46cadd8817d224c72cc38b'
  fn: owner()(address)
  is: '0x2a55ad6171eb8b57373cbd6fe2092770efa4dcdc'
  says: the owner
  for:
  - action
  - justification
  - whose
- id: owner-live
  nonce: '0x2a55ad6171eb8b57373cbd6fe2092770efa4dcdc'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0x00340ae83922b0af68124f7ea96ff38d034ffbf9'
  is: empty
  says: the signer has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c129b73e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NGC (verified): the claim and presale mints accept only an ECDSA signature from one stored signer,
    a key account, no ERC-1271; the owner, a live key account, replaces it and can reopen the signed phases. The
    paid public mint does not replace the free claim. Re-rated from LOW to INFORMATIONAL PQ-17, as the author found
    and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that passed at the block: the claim and presale functions require the recovered address to equal the stored signer, and the live owner can replace that signer. INFORMATIONAL PQ-17 migration notice with impact liveness follows the rules."
  claims: "09d335f984a5d07fb6585fb701b066ef53e50f8d5f68773c1008042c11505fea"
related: []
---

## What happens

NGC lets wallets claim or presale-mint only with ECDSA signatures from one stored signer key. Both phases are off at the block; the owner can switch them on. If the signer's account takes real code, these mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [claim and presale](https://etherscan.io/address/0xc129b73ef4d51eee4c46cadd8817d224c72cc38b#code) compare the recovered address with the stored signer.
- [setClaimSignerAddress and setPresaleSignerAddress](https://etherscan.io/address/0xc129b73ef4d51eee4c46cadd8817d224c72cc38b#code) let the owner replace the signer.

## Reviewer notes

### Mechanism

claim (line 1687 on) and presale (line 1714 on) each recover two eth_sign signatures (over the caller and over quantityAllowed) with OpenZeppelin ECDSA.recover and require them to equal _claimSignerAddress or _presaleSignerAddress (slots 9 and 10, both 0x00340ae83922b0af68124f7ea96ff38d034ffbf9 at the block). The owner (0x2a55ad61..., an account without code that has sent transactions) replaces either key with onlyOwner setters and toggles the phases. All three sale flags are false at the block. The public mint() needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the checks compare only the ecrecover result (lines 1689-1729), no isValidSignature call.
- Ruled out: fixed gas: OpenZeppelin ECDSA calls ecrecover as a precompile with all gas.
- Ruled out: unset key: both signer slots hold a nonzero address with no code.
- Ruled out: path closed for good: the owner is live and can toggle claim and presale back on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
