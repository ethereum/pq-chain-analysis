---
id: guardiankongz-5e90bb26-signer-key
format: 2
title: "GuardianKongz presale admits minters on one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged signature only lets a wallet mint; nothing holders own can be taken, and the owner can replace it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60"
  name: "GuardianKongz"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc886cabeebfa7f5d148cc1045184901a57ba6087"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check eligibility on chain, or with a post-quantum signature, in any new mint."
evidence_level: source
checks:
- id: "recover"
  source: "0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60"
  file: "contracts/GuardianKongz.sol"
  line: 165
  has: "return (recoverSigner(message, sig) == signatureAddress);"
  says: "isValidData recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60"
  file: "contracts/GuardianKongz.sol"
  line: 110
  has: "function setSignatureAddress"
  says: "setSignatureAddress changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "shut-flag"
  call: "0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60"
  fn: "presaleMintIsActive()(bool)"
  is: false
  says: "presaleMintIsActive at the block: presaleMint is shut"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "shut-setter"
  source: "0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60"
  file: "GuardianKongz.sol"
  lines: [118, 119]
  has: "function flipPresaleMintState() public onlyOwner { presaleMintIsActive = !presaleMintIsActive;"
  says: "the owner can turn it on with flipPresaleMintState"
  for:
  - evidence-2
  - what
- id: "shut-owner"
  call: "0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60"
  fn: "owner()(address)"
  is: "0xc886cabeebfa7f5d148cc1045184901a57ba6087"
  says: "the owner is an account without code"
  for:
  - evidence-2
  - justification
  - action
- id: "signer"
  call: "0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60"
  fn: "signatureAddress()(address)"
  is: "0xd044776a0f28793890982489f4884ec3ed26de60"
  says: "The signer it keeps in storage is 0xd044776a0f28793890982489f4884ec3ed26de60 at the block"
  for:
  - what
- id: "shut-condition"
  source: "0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60"
  file: "GuardianKongz.sol"
  line: 149
  has: "require(presaleMintIsActive, \"Presale mint is not active at the moment. Be patient.\");"
  says: "presaleMint reverts unless this condition holds"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidData compares the ECDSA-recovered signer with signatureAddress (165); presale is shut and only the owner can flip it"
  claims: "9ed978ff09a523692a041b8f5d84bff735575af29fe4a3557fcca100f0f8ed03"
related:
- guardiankongz-5e90bb26-rotate-signer-before-migrating
---

## What happens

This NFT collection lets a wallet mint in its presale when one stored key has signed for it. A quantum attacker who derives that key can admit any wallet to a presale. The presale is switched off at the block, and no holder's NFT can be taken this way.

## Evidence

- [isValidData](https://etherscan.io/address/0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setSignatureAddress and flipPresaleMintState](https://etherscan.io/address/0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60#code) change the signer and reopen presaleMint, which is shut at the block.

## Reviewer notes

### Mechanism

isValidData (contracts/GuardianKongz.sol, line 163) recovers a signer on line 165 and tests it on line 165 against the signer it keeps in storage (signatureAddress() returns 0xd044776a0f28793890982489f4884ec3ed26de60). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureAddress (contracts/GuardianKongz.sol, line 110) writes it. Rated LOW (exposure rubric): the signature only admits a mint, and one known operator can replace the key.

### Checks

- eth_getCode at block 26,700,000: 11,325 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xc886cabeebfa7f5d148cc1045184901a57ba6087
- Sourcify for 0x5e90bb26a930038d7c139ca6a39cb1b5da8e5f60: verified, name GuardianKongz
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
