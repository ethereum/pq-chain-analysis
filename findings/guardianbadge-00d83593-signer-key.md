---
id: guardianbadge-00d83593-signer-key
format: 2
title: "GuardianBadge mint admits minters on one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged signature only lets a wallet mint; nothing holders own can be taken, and the owner can replace it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x00d835939cc14b175c43872c602e658a19680f12"
  name: "GuardianBadge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00d835939cc14b175c43872c602e658a19680f12#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x68dac27d70fd34be622a83aadf3998cb3ef72fd8"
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
  source: "0x00d835939cc14b175c43872c602e658a19680f12"
  file: "contracts/GuardianBadge.sol"
  line: 75
  has: "address recoveredSigner = ethSignedMessageHash.recover(signature);"
  says: "mint recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x00d835939cc14b175c43872c602e658a19680f12"
  file: "contracts/GuardianBadge.sol"
  line: 76
  has: "require(recoveredSigner == signerAddress, \"Invalid signature\");"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x00d835939cc14b175c43872c602e658a19680f12"
  file: "contracts/GuardianBadge.sol"
  line: 87
  has: "function setSigner"
  says: "setSigner changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x00d835939cc14b175c43872c602e658a19680f12"
  fn: "signerAddress()(address)"
  is: "0x33dbb930562e0c75359a4d2db204a12803ff9e53"
  says: "The signer it keeps in storage is 0x33dbb930562e0c75359a4d2db204a12803ff9e53 at the block"
  for:
  - what
- id: "owner-now"
  call: "0x00d835939cc14b175c43872c602e658a19680f12"
  fn: "owner()(address)"
  is: "0x68dac27d70fd34be622a83aadf3998cb3ef72fd8"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "signer-code"
  code: "0x33dbb930562e0c75359a4d2db204a12803ff9e53"
  is: "empty"
  says: "the signer's account has no code: an ECDSA key controls it"
  for:
  - notes
- id: "one-per-wallet"
  source: "0x00d835939cc14b175c43872c602e658a19680f12"
  file: "contracts/GuardianBadge.sol"
  line: 66
  has: "require(balanceOf(msg.sender) == 0, \"Already owns a badge\");"
  says: "mint's only other guard is one badge per wallet"
  for:
  - notes
- id: "minted"
  call: "0x00d835939cc14b175c43872c602e658a19680f12"
  fn: "totalSupply()(uint256)"
  is: "74"
  says: "74 badges are minted at the block"
  for:
  - notes
- id: "owner-live"
  nonce: "0x68dac27d70fd34be622a83aadf3998cb3ef72fd8"
  min: 22
  says: "the owner key has sent 22 transactions"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires the stored codeless signer and one badge per wallet (GuardianBadge.sol 66-76); 74 minted; owner key replaces the signer"
  claims: "69fcd215599048c66f8be185c4f565514e46ac414d1c425aaabba156609e4cee"
related:
- guardianbadge-00d83593-rotate-signer-before-migrating
---

## What happens

This contract mints a badge NFT to a wallet that brings one stored key's ECDSA signature. A quantum attacker who derives that key can mint badges to any wallet. No holder's badge can be taken this way.

## Evidence

- [mint](https://etherscan.io/address/0x00d835939cc14b175c43872c602e658a19680f12#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setSigner](https://etherscan.io/address/0x00d835939cc14b175c43872c602e658a19680f12#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

mint (contracts/GuardianBadge.sol, line 65) recovers a signer on line 75 and tests it on line 76 against the signer it keeps in storage (signerAddress() returns 0x33dbb930562e0c75359a4d2db204a12803ff9e53). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/GuardianBadge.sol, line 87) writes it. Rated LOW (exposure rubric): the signature only admits a mint, and one known operator can replace the key. The path is live at the block: mint has no pause, cap or window, only one badge per wallet; 74 are minted, the signer has no code and the owner key that replaces it has sent transactions.

### Checks

- eth_getCode at block 26,700,000: 10,348 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x68dac27d70fd34be622a83aadf3998cb3ef72fd8
- Sourcify for 0x00d835939cc14b175c43872c602e658a19680f12: verified, name GuardianBadge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the mint guards, the signer and the owner read at the block; LOW kept (exposure rubric, step 3: the signature only admits a mint, and one known operator can replace the key).