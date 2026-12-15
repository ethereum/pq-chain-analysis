---
id: wasdcoreupgrade-80495c71-rotate-signer-before-migrating
format: 2
title: Upgrade requests stop if an operator's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an operator moves its account to real code; the owner can replace operators first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80495c711cf050000470e794c285cd72e43a56ea'
  name: WASDCoreUpgrade
  code: verified
  code_url: https://etherscan.io/address/0x80495c711cf050000470e794c285cd72e43a56ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new operator key with setOperators before moving any signing operator's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x80495c711cf050000470e794c285cd72e43a56ea'
  file: WASDCoreUpgrade.sol
  line: 1160
  has: _operators[messageHash.recover(signature)],
  says: the request's signature is recovered with ECDSA and the recovered address must be an operator
  for:
  - evidence-1
  - justification
  - what
- id: fee
  source: '0x80495c711cf050000470e794c285cd72e43a56ea'
  file: WASDCoreUpgrade.sol
  line: 1166
  has: msg.value >= upgradingFee,
  says: the request must pay the signed fee
  for:
  - what
- id: setops
  source: '0x80495c711cf050000470e794c285cd72e43a56ea'
  file: WASDCoreUpgrade.sol
  lines:
  - 1108
  - 1117
  has: _operators[operators[i]] = isOperators[i];
  says: setOperators, onlyOwner, sets any address on or off as operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x80495c711cf050000470e794c285cd72e43a56ea'
  fn: owner()(address)
  is: '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
  says: the owner that can call setOperators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
  is: empty
  says: the owner has no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
  min: 179
  says: the owner has sent transactions, so its key is live
  for:
  - action
  - justification
- id: owner-op
  storage: '0x80495c711cf050000470e794c285cd72e43a56ea'
  slot: '0xf1f820db47c6ac26f8cd63c2fc40a506f6c66bef9841952cb9c9f510e76f34e4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner is itself an operator (_operators, slot 4)
  for:
  - notes
- id: core
  call: '0x80495c711cf050000470e794c285cd72e43a56ea'
  fn: wasdCoreContract()(address)
  is: '0x3c4f5bf9ec9bdddf886bf5ce97c5e2eae21fd511'
  says: the WASDCore contract whose tokens it upgrades
  for:
  - what
- id: minter
  call: '0x3c4f5bf9ec9bdddf886bf5ce97c5e2eae21fd511'
  data: '0x156e29f6000000000000000000000000dd92351e90340fe7d1f7ac4f22efa7b70450d30b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x80495c711cf050000470e794c285cd72e43a56ea'
  is: 0x
  says: 'a mint called from this contract succeeds: it holds the minter role on WASDCore'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-80495c71, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): WASD core upgrade requests need an ECDSA signature from a
    stored operator (no ERC-1271 or code-size branch); the owner (keyless, 179 txs, itself an operator) can setOperators.
    Checked once when the user pays; fulfilment is gated by caller. Holds /bin/bash; whose null. The refuter agrees;
    no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "c79852d9fc6f591cac2c49ae7b611c82be0405c17543a6e7939e6e12a5eee136"
related: []
---

## What happens

Users pay a fee to upgrade tokens of its WASDCore contract, and each request needs a signature from an operator kept in storage. If that operator's account takes real code, its signatures stop counting and requests fail; an EIP-7702 delegation keeps working. The owner can add or remove operators.

## Evidence

- [requestWASDCoreUpgrade](https://etherscan.io/address/0x80495c711cf050000470e794c285cd72e43a56ea#code) recovers the signature with ECDSA and requires the recovered address to be an operator.
- [setOperators](https://etherscan.io/address/0x80495c711cf050000470e794c285cd72e43a56ea#code) lets the owner, an account without real code, set any address as operator or not.

## Reviewer notes

### Mechanism

requestWASDCoreUpgrade (lines 1131-1186) builds a message from msg.sender, the request id, the fee, the tiers and extra data, hashes it as an eth_sign message and requires _operators[recover(signature)] (line 1160), then takes the fee (line 1166) and records a pending request. OpenZeppelin ECDSA calls ecrecover with all remaining gas, so no fixed gas amount is involved. fulfillWASDCoreUpgrade and updateConfigs are called directly by an operator (onlyOperators, msg.sender), with no signature. setOperators (lines 1108-1118) is onlyOwner and sets any address on or off. At the block the owner is 0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b, an account with no code and nonce 179, and it is itself an operator (mapping slot 4). The contract holds the minter role on its WASDCore contract: a mint simulated from this address succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for operators with real code: the check at line 1160 only looks up the recovered address.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call with all gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a signature checked later on chain: the user submits the operator's signature in the same transaction that pays the fee, and the operator can already refuse to sign, so migrating adds nothing for the user.
- Ruled out: an owner that cannot act: the owner has no code and has sent 179 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
