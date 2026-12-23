---
id: manychainmultisig-117ec8ad-rotate-signer-before-migrating
format: 2
title: ManyChainMultiSig signers must rotate keys before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the owner can then replace that signer with setConfig.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  name: ManyChainMultiSig
  code: verified
  code_url: https://etherscan.io/address/0x117ec8ad107976e1dbcc21717ff78407bc36aadc#code
  copies: 3
  family: '0xb51105411a098e9ff103cb5162fcdf2dc9064fcc238a58d91c949936119af4fc'
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace a signer's address with setConfig before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  file: src/ManyChainMultiSig.sol
  line: 220
  has: address signerAddress = ECDSA.recover(signedHash, sig.v, sig.r, sig.s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  file: src/ManyChainMultiSig.sol
  lines:
  - 228
  - 230
  has: if (signer.addr != signerAddress) {
  says: the recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: setconfig
  source: '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  file: src/ManyChainMultiSig.sol
  lines:
  - 393
  - 399
  has: ) external onlyOwner {
  says: setConfig, which installs a new signer set, is owner-only
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  fn: owner()(address)
  args: []
  is: '0x44835bBBA9D40DEDa9b64858095EcFB2693c9449'
  says: the owner is this address
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-117ec8ad, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setRoot recovers signers with ECDSA.recover (line 220), rejects non-members (228-230); setConfig is onlyOwner; no ERC-1271 or pause in source."
  claims: "38efc43089c320b6a2614564375bf27d65d89afab459b363ee641ea4397ababe"
- who: "skylenet:T-01a2a547-073f-7004-aa63-17b4e8086884, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Family 0xb5110541 is the runtime code at block 26,438,999; setRoot recovers signers with ECDSA.recover (220) into s_signers (228-230); setConfig is onlyOwner; no ERC-1271 or pause."
  claims: "3a840a2ca3fe88151809fb336aaff611ee8515666a9bcf85ecf325c5dfcd26e1"
related: []
---

## What happens

This multisig sets a root only when signers from its stored set sign it with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its owner, a contract, can replace the signer set with setConfig.

## Evidence

- [setRoot](https://etherscan.io/address/0x117ec8ad107976e1dbcc21717ff78407bc36aadc#code) recovers each signature with ECDSA and rejects any address outside the stored signer set.

## Reviewer notes

### Mechanism

setRoot (ManyChainMultiSig.sol, lines 195-235) recovers each signature with ECDSA.recover and looks the address up in s_signers, reverting InvalidSigner otherwise. There is no ERC-1271 path. setConfig is onlyOwner and replaces the whole set. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a signer's signature stops counting.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code, and the family's list holds the 3 in use: those that hold ETH or were called between blocks 26,032,000 and 26,680,000 (#4326).
- Ruled out: an ERC-1271 path for signers with real code: the source has none.
- Ruled out: a direct call by the signer: setRoot takes only signatures, so there is no direct path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4922: names the family by its code hash and `copies` 3, as the list and manychainmultisig-e53289f3 do; its `no-card.tsv` line is dropped, since it has this card.
