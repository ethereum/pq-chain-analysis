---
id: contract-0d74cab6-signed-shortcut-lost
format: 2
title: AROUNDZ buyers lose the signed whitelist mint but can still mint directly
status: candidate
severity: INFORMATIONAL
justification: If the signer's account takes real code, buyers lose only the signed whitelist path; mint still works
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d74cab64fa714eb05f4bd160df3fd7da0207cec'
  code: bytecode
  code_url: https://etherscan.io/address/0x0d74cab64fa714eb05f4bd160df3fd7da0207cec#code
  proxy_of: '0x90d4c52447e04750ca8a928de2961ca822e3b52d'
  copies: 4
  family: f00058fef0c2db907950802de1debc04
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the factory owner set a new whitelist signer with setSigner before the current signer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0d74cab64fa714eb05f4bd160df3fd7da0207cec'
  fn: name()(string)
  is: AROUNDZ
  says: name() returns AROUNDZ
  for:
  - what
- id: sel-wl
  selector: '0x90d4c52447e04750ca8a928de2961ca822e3b52d'
  fn: whitelistMint(bytes,uint256)
  says: the implementation's code has the whitelistMint selector
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x90d4c52447e04750ca8a928de2961ca822e3b52d'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the implementation's code holds the Ethereum signed-message prefix
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x90d4c52447e04750ca8a928de2961ca822e3b52d'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 selector bytes
  for:
  - notes
- id: ecdsa-zero
  call: '0x0d74cab64fa714eb05f4bd160df3fd7da0207cec'
  data: '0x08e3f868000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x14791697260e4c9a71f18484c9f997b308e59325'
  reverts_with: '0xf645eedf'
  says: whitelistMint with a zero signature reverts with error data 0xf645eedf
  for:
  - what
- id: wl-wrong
  call: '0x0d74cab64fa714eb05f4bd160df3fd7da0207cec'
  data: '0x08e3f8680000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000412a73a48efd61e18fb7cdda3d5f485badf0f7c1c5bb2e11d24eb26dcee295f92b29a81f6241147a1e25287e3702b4cd45ba6f15f6a968915bcacbeb11887e0f9d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x14791697260e4c9a71f18484c9f997b308e59325'
  reverts_with: Invalid signature
  says: whitelistMint signed by a key other than the factory's signer reverts with Invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: wl-ok
  call: '0x0d74cab64fa714eb05f4bd160df3fd7da0207cec'
  data: '0x08e3f8680000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000412a73a48efd61e18fb7cdda3d5f485badf0f7c1c5bb2e11d24eb26dcee295f92b29a81f6241147a1e25287e3702b4cd45ba6f15f6a968915bcacbeb11887e0f9d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x14791697260e4c9a71f18484c9f997b308e59325'
  override:
    '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  is: 0x
  says: with the factory's slot 6 set to the signing key, the same whitelistMint call for 100 token units succeeds
  for:
  - evidence-1
  - justification
  - what
- id: getsigner
  call: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  fn: getSigner()(address)
  is: '0x261efffbbe6fe6798999ebafaeacce642fea7632'
  says: the factory's getSigner returns 0x261efffbbe6fe6798999ebafaeacce642fea7632
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x261efffbbe6fe6798999ebafaeacce642fea7632'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: owner
  call: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  fn: owner()(address)
  is: '0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f'
  says: the factory's owner() is 0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f'
  is: 23
  says: the factory owner's account has sent 23 transactions
  for:
  - action
- id: setsigner-owner
  call: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  data: '0x6c19e78300000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  from: '0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f'
  is: 0x
  says: setSigner called by the factory owner succeeds
  for:
  - action
  - evidence-2
- id: setsigner-other
  call: '0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3'
  data: '0x6c19e78300000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  from: '0x14791697260e4c9a71f18484c9f997b308e59325'
  reverts_with: '0x118cdaa7'
  says: setSigner called by another account reverts with error data 0x118cdaa7
  for:
  - action
  - evidence-2
- id: published
  call: '0x0d74cab64fa714eb05f4bd160df3fd7da0207cec'
  fn: published()(bool)
  is: false
  says: published() returns false
  for:
  - evidence-3
  - what
- id: mint-direct
  call: '0x0d74cab64fa714eb05f4bd160df3fd7da0207cec'
  data: '0x40c10f1900000000000000000000000014791697260e4c9a71f18484c9f997b308e593250000000000000000000000000000000000000000000000000000000000000064'
  from: '0x14791697260e4c9a71f18484c9f997b308e59325'
  is: 0x
  says: mint(address,uint256) for 100 token units, which cost 0 wei, succeeds without a signature
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d74cab6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the same mint stays open by mint(address,uint256) without a signature at the same price,
    so patterns.md step 3 gives PQ-19 (as for the sibling clone 0x049c74d1985490e39e75fb9610745ecf904dedb2), not
    PQ-17; title and justification: say that a buyer loses only the signed whitelist shortcut and keeps the direct
    mint, not that whitelist mints stop (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: AROUNDZ clone whitelistMint checks a factory-named signer by ECDSA
    only; plain mint stays open, as for sibling 0x049c74d1985490e39e75fb9610745ecf904dedb2. Refuter''s objections
    (pattern; title) were fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "ce4ffb0cc07c80cd3ba4adb5b77286bdbb2a52a719033b5f8faa0b9486a4c9fe"
related: []
---

## What happens

The AROUNDZ token's whitelistMint mints only with an ECDSA signature from the signer its factory stores; mint does the same with no signature. If that signer's account takes real code, buyers lose only the signed path and can still mint directly. An EIP-7702 delegation keeps working.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x90d4c52447e04750ca8a928de2961ca822e3b52d#code) recovers the signed mint hash of the caller and reverts with "Invalid signature" for any key but the factory's signer.
- [The factory](https://etherscan.io/address/0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3#code) stores the signer 0x261efffbbe6fe6798999ebafaeacce642fea7632; its owner 0xe2ed404e46f7bb3040739c469c4d3d273fe2fa8f can replace it with setSigner.
- [Buyers](https://etherscan.io/address/0x0d74cab64fa714eb05f4bd160df3fd7da0207cec) can still mint without a signature through mint(address,uint256) at the block.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x90d4c52447e04750ca8a928de2961ca822e3b52d (unverified). whitelistMint(bytes,uint256) staticcalls tokenFactory().getSigner() on 0x0e6ea01c55f1c2560eafacf78d4b58a6b73ae6e3, builds getMintHash(msg.sender), applies the Ethereum signed-message prefix and recovers with OpenZeppelin's ECDSA (a zero signature reverts ECDSAInvalidSignature 0xf645eedf); a recovered address other than the factory signer reverts 'Invalid signature'. With the factory's slot 6 replaced by a test key, the same call signed by that key succeeds. The factory's getSigner reads the low 160 bits of slot 6; setSigner (0x6c19e783) is owner-only (OwnableUnauthorizedAccount 0x118cdaa7 for others), rejects the zero address and writes slot 6. The factory owner is an EOA with 23 transactions. The token has no setter for its factory. The public mint(address,uint256) needs no signature and succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the token's code holds no 0x1626ba7e selector and calls only getSigner on the factory before the recovery.
- Ruled out: a fixed gas amount: every staticcall in the token's code forwards GAS, so the higher recovery price breaks nothing by itself.
- Ruled out: path closed: the token is not published, mintStart is 0 and a whitelist mint signed by the stored signer key would succeed (shown with a test key in its slot).
- Ruled out: unused implementation: this clone is initialized (name AROUNDZ, 5,000,000 tokens minted); the code hash of 0x90d4c52447e04750ca8a928de2961ca822e3b52d matches the dossier. Three other clones of the same code exist; each is its own row.
- Ruled out: rotate-signer-before-migrating: the recovered key is the factory's signer, which the factory owner can replace with setSigner, but buyers keep the same act through mint(address,uint256) with no signature, so the signed path is a shortcut beside a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
