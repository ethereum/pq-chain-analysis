---
id: bitcoinsafeowner-1e30ce1b-rotate-signer-before-migrating
format: 2
title: BitcoinSafeOwner's Bitcoin-key signatures stop if the key's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the Bitcoin key holder's account takes real code; the holder can rotate the key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1e30ce1bcacf2d23905757367532c2f63584fadc"
  name: "BitcoinSafeOwner"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e30ce1bcacf2d23905757367532c2f63584fadc#code
  proxy_of: "0x8873b07428f621e543ff4577e812ee7bda43a4d5"
  copies: 9
  family: "0x5254d32d7129bf80fe8ce6f86a76e822e6e420a8d7939daa6ae0461e507bfb49"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the Bitcoin key holder rotate the singleton by a signed upgradeSingleton before its account takes code.
evidence_level: source
checks:
- id: btc-addr
  call: "0x1e30ce1bcacf2d23905757367532c2f63584fadc"
  fn: truncatedBitcoinAddress()(bytes20)
  is: "0x5a4bf56c1c373f8700cee60570369a91de8d79ce"
  says: the instance holds a stored Bitcoin address hash its accepted signatures must match
  for: [what, justification]
- id: initialized
  call: "0x1e30ce1bcacf2d23905757367532c2f63584fadc"
  fn: initialized()(bool)
  is: true
  says: the instance is set up, so the stored Bitcoin key is live
  for: [notes]
- id: validate-src
  source: "0x8873b07428f621e543ff4577e812ee7bda43a4d5"
  file: contracts/v1.0.0-beta.3/BitcoinSafeOwner.sol
  lines: [492, 505]
  has: "return ecrecover(signedMessage, v, r, s);"
  says: validateSignature recovers the signer with ecrecover and compares the key with the stored Bitcoin address
  for: [what, evidence-1, justification]
- id: upgrade-src
  source: "0x8873b07428f621e543ff4577e812ee7bda43a4d5"
  file: contracts/v1.0.0-beta.3/BitcoinSafeOwner.sol
  lines: [163, 190]
  has: "function upgradeSingleton("
  says: replacing the singleton needs a signature of the same Bitcoin key, so the holder rotates before migrating
  for: [action, justification, evidence-2]
- id: emergency-src
  source: "0x8873b07428f621e543ff4577e812ee7bda43a4d5"
  file: contracts/v1.0.0-beta.3/BitcoinSafeOwner.sol
  lines: [211, 246]
  has: "function emergencyUpgradeSingleton("
  says: an emergency upgrade needs only the emergency governance's upgrader as caller
  for: [notes]
- id: emg
  call: "0x1e30ce1bcacf2d23905757367532c2f63584fadc"
  fn: emergencyGovernance()(address)
  is: "0x719b4850f34d42057183e2ff78e0759307e0dcfe"
  says: the instance's emergency governance contract
  for: [notes]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: validateSignature recovers with ecrecover against the stored truncatedBitcoinAddress (read at the block); upgradeSingleton replaces the key by the same key's signature"
  claims: "7df631756b6cd1dc9a370a8d780212369c620c059e1c56210c0a26740211dfc7"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: validateSignature recovers with ecrecover against the stored truncatedBitcoinAddress (read at the block); upgradeSingleton replaces the key by the same key's signature"
  claims: "1f02436726d184f93bdf9992cec306d5c917b1c00f6d9f2b58440fa23e048789"
related: []
---

## What happens

This BitcoinSafeOwner instance is an ERC-1271 signer that accepts only signatures of one stored Bitcoin address's key, the role it plays as a Safe owner. If that key holder's account takes real code, the Safe loses this owner's signature until the key is rotated or replaced by emergency governance.

## Evidence

- [validateSignature](https://etherscan.io/address/0x8873b07428f621e543ff4577e812ee7bda43a4d5#code) recovers the signer with ecrecover and matches it to the stored truncatedBitcoinAddress.
- [upgradeSingleton](https://etherscan.io/address/0x8873b07428f621e543ff4577e812ee7bda43a4d5#code) replaces the singleton only with a signature of the same Bitcoin key.

## Reviewer notes

### Mechanism

The address is a Safe-style proxy whose slot 0 holds the BitcoinSafeOwner 1.0.0-beta.3 implementation 0x8873b07428f621e543ff4577e812ee7bda43a4d5, initialized with truncatedBitcoinAddress 0x5a4bf56c1c373f8700cee60570369a91de8d79ce and emergencyGovernance 0x719b4850f34d42057183e2ff78e0759307e0dcfe. Its ERC-1271 isValidSignature (validateSignature, lines 289-506) accepts a 129-byte Bitcoin-message signature, recovers the key with ecrecover (line 505), and requires the recovered key to hash to the stored address; this is the signature a Safe counts when the instance is its owner. Under EIP-8151 the recovery returns nothing once the key's account takes real code. The holder can rotate before that (upgradeSingleton, lines 163-200, signed by the same key) or afterwards only through emergencyUpgradeSingleton (lines 211-246), which needs the emergency governance's upgrader as caller. The same code is the singleton's own open review row (signer-upgrade-only, the pool).

### Checks

- Header facts: the family counts 9 addresses running this implementation at block 26,590,000; none holds value; this one is the first row in file order and is set up.
- Ruled out: PQ-19: no direct call does what the signed path does (the instance's whole purpose is the signature check); the act is signing, so the loss is the signer's key.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
