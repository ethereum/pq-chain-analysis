---
id: contract-b6dbf4e5-signer-upgrade-only
format: 2
title: "ClashOfNFT's signed mints stop if the broker's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "If the key takes real code, buyers lose the signed mint and can't make it vouch; only an upgrade replaces the key."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xb6dbf4e52969b07efd49d956eed149e6ed3948eb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb6dbf4e52969b07efd49d956eed149e6ed3948eb#code
  proxy_of: "0xf122ad6d71bed71ae93ef19acf80dff448618669"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Before the broker's account takes real code, upgrade the config proxy 0x32a5d69f to code that names another key."
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0xf122ad6d71bed71ae93ef19acf80dff448618669"
  has: "039080840390855afa"
  says: "the code calls ecrecover"
  for: [what, notes]
- id: match
  bytecode: "0xf122ad6d71bed71ae93ef19acf80dff448618669"
  has: "5b6001600160a01b0316816001600160a01b031614611d7b"
  says: "the recovered address must be the broker"
  for: [what, evidence-1, justification, notes]
- id: asks
  bytecode: "0xf122ad6d71bed71ae93ef19acf80dff448618669"
  has: "7332a5d69f59de8271cf5fb9f613d5487a713924b8"
  says: "the code asks the config proxy for the broker"
  for: [what, evidence-2, notes]
- id: no-1271
  bytecode: "0xf122ad6d71bed71ae93ef19acf80dff448618669"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [justification, notes]
- id: real
  call: "0xb6dbf4e52969b07efd49d956eed149e6ed3948eb"
  from: "0x655d88758daa558be9888dd45bacbfd4877e76a0"
  at: 18185097
  data: "0xd6b5ca2800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000003f990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004175c9f605c26369ed39ae006b0a9e29226fd4270fa8df4099b7934de21a5b41e139ae36498048b196870093a21590ca6db539c3d828814c40d54c6814976ba08f1c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000006700000000000002"
  says: "a real signed mint, replayed one block before it ran"
  for: [what, evidence-1, notes]
- id: real-other
  call: "0xb6dbf4e52969b07efd49d956eed149e6ed3948eb"
  from: "0x655d88758daa558be9888dd45bacbfd4877e76a0"
  at: 18185097
  data: "0xd6b5ca2800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000003f990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004175c9f605c26369ed39ae006b0a9e29226fd4270f18df4099b7934de21a5b41e139ae36498048b196870093a21590ca6db539c3d828814c40d54c6814976ba08f1c00000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "the same mint is refused with another signature"
  for: [what, evidence-1, justification, notes]
- id: real-tx
  tx: "0xe613c377ee3008f3b1d91225fddab7cec60d5e334df32c6499b55b9871a4f877"
  to: "0xb6dbf4e52969b07efd49d956eed149e6ed3948eb"
  ok: true
  says: "that mint succeeded"
  for: [evidence-1, notes]
- id: broker
  call: "0x32a5d69f59de8271cf5fb9f613d5487a713924b8"
  fn: "broker()(address)"
  is: "0x1d78064b9bb8986ddad3b537a5c5621645611177"
  says: "the config proxy names this broker"
  for: [what, evidence-2, notes]
- id: broker-code
  code: "0x1d78064b9bb8986ddad3b537a5c5621645611177"
  is: "empty"
  says: "the broker has no code"
  for: [what, notes]
- id: broker-const
  bytecode: "0x59dea8bb448b5167fb1cc6380a40a088588aa6c1"
  has: "731d78064b9bb8986ddad3b537a5c5621645611177"
  says: "the broker is a constant in the code of the config proxy"
  for: [evidence-2, justification, notes]
- id: config
  storage: "0x32a5d69f59de8271cf5fb9f613d5487a713924b8"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000059dea8bb448b5167fb1cc6380a40a088588aa6c1"
  says: "the config proxy runs that code"
  for: [evidence-2, notes]
- id: config-upgrade
  call: "0x32a5d69f59de8271cf5fb9f613d5487a713924b8"
  data: "0x3659cfe600000000000000000000000059dea8bb448b5167fb1cc6380a40a088588aa6c1"
  from: "0xb78c4903c73b77c7fd562f18af4bf7df6bd3967d"
  is: "0x"
  says: "its master, a plain account, can upgrade it"
  for: [justification, action, notes]
- id: config-upgrade-other
  call: "0x32a5d69f59de8271cf5fb9f613d5487a713924b8"
  data: "0x3659cfe600000000000000000000000059dea8bb448b5167fb1cc6380a40a088588aa6c1"
  from: "0x00000000000000000000000000000000000000dd"
  reverts_with: "Must master"
  says: "nobody else can"
  for: [notes]
- id: paid
  bytecode: "0xf122ad6d71bed71ae93ef19acf80dff448618669"
  has: "63dd951ed7"
  says: "the code has another mint, which takes a payment"
  for: [what, notes]
- id: upgrade
  call: "0xb6dbf4e52969b07efd49d956eed149e6ed3948eb"
  data: "0x3659cfe6000000000000000000000000f122ad6d71bed71ae93ef19acf80dff448618669"
  from: "0xb78c4903c73b77c7fd562f18af4bf7df6bd3967d"
  is: "0x"
  says: "the same master can upgrade this contract"
  for: [upgradeable, notes]
- id: supply
  call: "0xb6dbf4e52969b07efd49d956eed149e6ed3948eb"
  fn: "totalSupply()(uint256)"
  is: 2
  says: "two passcards exist"
  for: [notes]
- id: logic
  storage: "0xb6dbf4e52969b07efd49d956eed149e6ed3948eb"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000f122ad6d71bed71ae93ef19acf80dff448618669"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: signed mints need the broker, a constant in the config's code that only its master's upgrade replaces; buyers can't make it vouch, so unfixed third-party; liveness only."
  claims: "3f7f5278432a3aa22b8894130306436fd08b3a57800aa55125d7ec6cfaaa7295"
related: []
---

## What happens

Buyers mint a ClashOfNFT Passcard with a voucher that one broker key signed by ECDSA. If the broker's account takes real code, vouchers are refused until a config proxy is upgraded to name another key, and buyers can't make the old one vouch. They can still mint by paying.

## Evidence

- A [real mint](https://etherscan.io/tx/0xe613c377ee3008f3b1d91225fddab7cec60d5e334df32c6499b55b9871a4f877) passes with the broker's signature and is refused with another one.
- [The config proxy](https://etherscan.io/address/0x32a5d69f59de8271cf5fb9f613d5487a713924b8) names the broker, a constant in its code; no function changes it, only an upgrade.

## Reviewer notes

### Mechanism

The proxy runs 0xf122ad6d71bed71ae93ef19acf80dff448618669, whose source isn't verified. mintForMe(bytes,uint256,uint8) (0xd6b5ca28) recovers the signer of the voucher, asks the config proxy 0x32a5d69f for broker() and reverts unless the two are equal. The broker is a constant in the config's code, 0x59dea8bb. Its proxy can be upgraded by the master, 0xb78c4903, a plain account. mintForMe(uint8,address) (0xdd951ed7) mints for a payment and needs no voucher.

Amended text: buyers need the broker's signature and lose the mint when it is refused; they can't make it vouch, and no function called directly replaces it: unfixed third-party (PQ-17).

### Checks

- eth_getCode at block 26,732,540: 914 bytes
- EIP-1967 implementation slot at block 26,732,540: 0xf122ad6d71bed71ae93ef19acf80dff448618669
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify and Etherscan for 0xb6dbf4e52969b07efd49d956eed149e6ed3948eb: not verified
- Sourcify and Etherscan for 0xf122ad6d71bed71ae93ef19acf80dff448618669: not verified
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The proxy ran the code of `contract-5b63c639-signer-upgrade-only` before; that entry is about a bare implementation with no passcard. The new code reads the same config.
- In use: two signed mints ran, the last in block 18,185,098.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
