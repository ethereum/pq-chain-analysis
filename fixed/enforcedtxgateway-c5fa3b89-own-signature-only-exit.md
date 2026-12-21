---
id: enforcedtxgateway-c5fa3b89-own-signature-only-exit
format: 2
title: Morph's relayed forced transactions stop working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its own account to real code; sending the forced transaction itself still
  works (EIP-8141).
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5fa3b8968c7fabeea2b530a20b88d0c2ed8abb7'
  name: EnforcedTxGateway
  code: verified
  code_url: https://etherscan.io/address/0xcb13746fc891fc2e7d824870d00a26f43fe6123e#code
  proxy_of: '0xcb13746fc891fc2e7d824870d00a26f43fe6123e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x31110622d6ca24c9ff307d6ae1715f16e47f16a0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have users who relay forced transactions by signature send them from the account itself, or force them before
  moving it to real code.
evidence_level: source
checks:
- id: eoa
  source: '0xcb13746fc891fc2e7d824870d00a26f43fe6123e'
  file: contracts/l1/gateways/EnforcedTxGateway.sol
  has: require(msg.sender == tx.origin, "Only EOA senders are allowed to send enforced transaction");
  says: the direct path requires the caller to be the transaction's origin
  lines:
  - 96
  - 99
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig
  source: '0xcb13746fc891fc2e7d824870d00a26f43fe6123e'
  file: contracts/l1/gateways/EnforcedTxGateway.sol
  has: require(_signer == _sender, "Incorrect signature");
  says: the signed path needs the sender's ECDSA signature
  lines:
  - 134
  - 137
  for:
  - action
  - evidence-1
  - justification
  - what
- id: send
  source: '0xcb13746fc891fc2e7d824870d00a26f43fe6123e'
  file: contracts/l1/gateways/EnforcedTxGateway.sol
  has: IL1MessageQueue(_messageQueue).appendEnforcedTransaction(_sender, _target, _value, _gasLimit, _data);
  says: both paths enqueue a forced L2 transaction from the sender
  line: 198
  for:
  - what
- id: paused
  call: '0xc5fa3b8968c7fabeea2b530a20b88d0c2ed8abb7'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5fa3b89, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Morph users whose L1 accounts take real code lose forced L2 transactions. Morph''s gateway lets
    a user force an L2 transaction from its own address, either by sending it from an EOA or by an ECDSA signature
    anyone relays. An account with real code can do neither: it cannot send transactions and its signature stops
    recovering. An EIP-7702 delegation keeps both. Have users that rely on forced inclusion exit or force their
    L2 transactions before moving their L1 account INFORMATIONAL PQ-16 (confirmed), moved from the old INFORMATIONAL
    entry. Refuter agreed.'
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 90-100 (msg.sender == tx.origin) and 112-140 (ECDSA recover must equal _sender, no ERC-1271) match the claims; not paused; no duplicate; PQ-19 fits the signed-plus-direct pair."
  claims: "a9b1e8ea7cc4e83b422f506fa40507f041c7208728f4f7b8d5032ab52f4ee20f"
related: []
---

## What happens

Morph's gateway lets a user force an L2 transaction from its own address, by sending it from the account or by an ECDSA signature anyone relays. An account with real code loses the signed path, as its signature stops recovering; sending the transaction itself works under EIP-8141.

## Evidence

- The signed [sendTransaction](https://etherscan.io/address/0xcb13746fc891fc2e7d824870d00a26f43fe6123e#code) needs a signature that ECDSA-recovers to the sender; the direct one, msg.sender == tx.origin.

## Reviewer notes

### Mechanism

sendTransaction(target, value, gasLimit, data) (EnforcedTxGateway.sol lines 90-100) requires msg.sender == tx.origin and enqueues an enforced transaction from msg.sender. The signed overload (lines 112-140) recovers an EIP-712 signature with ECDSAUpgradeable.recover and requires it to equal _sender. Under EIP-8151 an account with real code no longer recovers, so the signed path is lost. The direct path stays open: under EIP-8141 an account with code sends its own frame transaction and is tx.origin (decision #288), so it can still force a transaction from its own address; the gate refuses only an account acting through a relay. The gateway is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a sender with code: the signed overload uses ECDSA recovery only (line 134).
- Ruled out: a closed direct path: the direct overload refuses only a caller that is not tx.origin (line 97), which an account with code is under EIP-8141.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: re-patterned from PQ-16 to PQ-19 on decision #288 (option 1): under EIP-8141 an account with code is tx.origin of its own frame transaction, so the direct path stays open and only the signed path is lost. The claim that such an account "cannot send transactions" is dropped; the rating stays INFORMATIONAL.
