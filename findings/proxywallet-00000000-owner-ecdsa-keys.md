---
id: proxywallet-00000000-owner-ecdsa-keys
format: 2
title: "Shared wallet acts on two authorized ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged authorized keys move what the wallet holds; the signers can replace keys, not the scheme."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x00000000001bcad2be91675bd695690f3480c2f9"
  name: "ProxyWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00000000001bcad2be91675bd695690f3480c2f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the wallet's assets to one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x00000000001bcad2be91675bd695690f3480c2f9"
  file: "ProxyWallet.sol"
  line: 620
  has: "address signer = data.recover(signatures[i]);"
  says: "each signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "auth"
  source: "0x00000000001bcad2be91675bd695690f3480c2f9"
  file: "ProxyWallet.sol"
  line: 621
  has: "require(authorized[signer]"
  says: "the recovered address must be authorized"
  for:
  - evidence-1
  - what
- id: "quorum"
  call: "0x00000000001bcad2be91675bd695690f3480c2f9"
  fn: "quorumNeeded()(uint256)"
  is: "2"
  says: "the stored quorum number reads 2"
  for:
  - what
  - justification
  - action
- id: "setperm"
  source: "0x00000000001bcad2be91675bd695690f3480c2f9"
  file: "ProxyWallet.sol"
  line: 596
  has: "function setAddressPermit("
  says: "setAddressPermit sets an authorized flag"
  for:
  - justification
  - action
- id: "deploy"
  tx: "0xc25ddc3a70b5dada2b06cfd90046189c262b1050c9bd77e33540b192ef9add78"
  ok: true
  says: "the deployment, whose constructor named three authorized addresses"
  for:
  - notes
- id: "no-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x00000000001bcad2be91675bd695690f3480c2f9"]
  is: "0"
  says: "the wallet holds no ETH at the block"
  for:
  - notes
- id: "auth-1"
  storage: "0x00000000001bcad2be91675bd695690f3480c2f9"
  slot: "0xc780a856026eb104399822bdab9bca31dbdf053b2910bb5394f6cf4994619fea"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x0000000000 is still authorized at the block"
  for:
  - notes
  - what
- id: "auth-1-code"
  code: "0x00000000008c7861c5e3735fc58993365f81cbcb"
  is: "empty"
  says: "0x0000000000 is a key account"
  for:
  - notes
- id: "auth-2"
  storage: "0x00000000001bcad2be91675bd695690f3480c2f9"
  slot: "0x9bb984cc4dc4d52613ddc1e1d451f51349f12dbeea7c5ddcfab78ec48fd5a31b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x0000000000 is still authorized at the block"
  for:
  - notes
  - what
- id: "auth-2-code"
  code: "0x00000000000388c2b568972ac8aa9fea5430952e"
  is: "empty"
  says: "0x0000000000 is a key account"
  for:
  - notes
- id: "auth-3"
  storage: "0x00000000001bcad2be91675bd695690f3480c2f9"
  slot: "0x8eb5ec27e028334dbe987686eb46d04031d07f028cb01145a68010b9b5ff2d02"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x0000000000 is still authorized at the block"
  for:
  - notes
  - what
- id: "auth-3-code"
  code: "0x0000000000d4075cbdbeed08a867ca1bc343c88c"
  is: "empty"
  says: "0x0000000000 is a key account"
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Three authorized keys still set, quorum 2, no ETH, no upgrade: read at the block; MEDIUM per step 3 (signers move to a new wallet)."
  claims: "81ba5dfdd0a460cb5d6a67b8fda463648f636e827b7df3778f57060eef406587"
related:
- proxywallet-00000000-rotate-signer-before-migrating
---

## What happens

This wallet acts when two of its authorized addresses have signed a call with ECDSA. A quantum attacker who derives two of those keys can move what the wallet holds and change who is authorized.

## Evidence

- [checkQuorum](https://etherscan.io/address/0x00000000001bcad2be91675bd695690f3480c2f9#code) recovers each signature and requires the result to be authorized.

## Reviewer notes

### Mechanism

checkQuorum recovers each signature with ECDSA and requires the recovered address to be authorized; setAddressPermit changes an authorized flag after checkQuorum passes. Rated MEDIUM (exposure rubric, step 3): the signers have to move to a new wallet. The three addresses the constructor authorized are still authorized at the block, all key accounts without code. No call is paused or dated; nonces are single use. The wallet holds no ETH at the block. Two authorized signatures change the authorized set or the quorum, and the set can only hold other keys.

### Checks

- eth_getCode at block 26,700,000: 8,121 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x00000000001bcad2be91675bd695690f3480c2f9: verified, name ProxyWallet
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the three authorized keys, the quorum and the ETH held read at the block; MEDIUM kept (exposure rubric, step 3: the signers move to a new wallet).