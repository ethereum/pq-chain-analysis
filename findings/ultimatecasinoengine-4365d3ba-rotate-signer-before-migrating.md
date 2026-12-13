---
id: ultimatecasinoengine-4365d3ba-rotate-signer-before-migrating
format: 2
title: Casino withdrawals stop if the dealer oracle takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the dealer oracle's account takes real code; the owner can set another oracle."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4365d3baab7f9d816d7f776d96a5b9edd93a75bf"
  name: "UltimateCasinoEngine"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4365d3baab7f9d816d7f776d96a5b9edd93a75bf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x37cd3ad11bedebd6de6f7a0a54c7714d4bf8efea"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh dealer oracle with setDealerOracle before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x4365d3baab7f9d816d7f776d96a5b9edd93a75bf"
  file: "UltimateCasinoEngine.sol"
  line: 133
  has: "require(recoverSigner(voucherHash, _signature) == dealerOracle, \"Oracle verification failed\");"
  says: "a withdrawal voucher must recover to the stored dealer oracle"
  for: [what, evidence-1]
- id: setter
  source: "0x4365d3baab7f9d816d7f776d96a5b9edd93a75bf"
  file: "UltimateCasinoEngine.sol"
  line: 64
  has: "function setDealerOracle(address _oracle) external onlyOwner { dealerOracle = _oracle; }"
  says: "the owner replaces the dealer oracle"
  for: [justification, action]
- id: oracle
  call: "0x4365d3baab7f9d816d7f776d96a5b9edd93a75bf"
  fn: "dealerOracle()(address)"
  is: "0x69cde70dca8dfd48852c358eb6e077463b0ba8f5"
  says: "the dealer oracle is 0x69cd...a8f5"
  for: [evidence-2]
- id: oracle-code
  code: "0x69cde70dca8dfd48852c358eb6e077463b0ba8f5"
  is: "empty"
  says: "the dealer oracle is a plain key"
  for: [justification]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawFromCasino (line 133) requires ecrecover == dealerOracle, a plain key; setDealerOracle (line 64) is onlyOwner; no other payout path or pause guard."
  claims: "292d8789aa8881145df169bdde7c0ab58dac2d3c1a7a76bc08cd6324b497c694"
related: []
---

## What happens

This casino pays a player's winnings only with a voucher signed by its dealer oracle, recovered with ecrecover. If the oracle's account takes real code, withdrawals stop until the owner sets another oracle.

## Evidence

- [withdrawFromCasino](https://etherscan.io/address/0x4365d3baab7f9d816d7f776d96a5b9edd93a75bf#code) requires the voucher to recover to the stored dealer oracle.
- [setDealerOracle](https://etherscan.io/address/0x4365d3baab7f9d816d7f776d96a5b9edd93a75bf#code) is the owner's.

## Reviewer notes

### Mechanism

withdrawFromCasino (125-147) hashes the round, sender, bonus and nonce, requires recoverSigner(...) == dealerOracle (133) and pays the principal plus bonus. recoverSigner (149-163) wraps the hash in the Ethereum signed-message prefix and calls ecrecover. setDealerOracle (64) is onlyOwner. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 57 of the post-snapshot rows (#465, task #1436).
- The oracle is a plain key with nonce 0; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
