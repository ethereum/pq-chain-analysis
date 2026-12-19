---
id: bitcoinsafeowner-f6e3a492-signer-upgrade-only
format: 2
title: Bitcoin-key Safe owner stops signing once the key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key holder moves that Ethereum account to real code; the key changes only by an
  upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6e3a4924de5008137e0f1711edcfa64606bbca8'
  name: BitcoinSafeOwner
  code: verified
  code_url: https://etherscan.io/address/0x8873b07428f621e543ff4577e812ee7bda43a4d5#code
  proxy_of: '0x8873b07428f621e543ff4577e812ee7bda43a4d5'
  copies: 2176
  family: fc6b4d11c75bde53ae36d2d477b0b395
  upgradeable: 'yes'
  admin: '0x98d8899c3030741925be630c710a98b57f397c7a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the key's Ethereum account to real code, swap this contract out of the Safe's owners with
  a signature from the key.
evidence_level: source
checks:
- id: recover
  source: '0x8873b07428f621e543ff4577e812ee7bda43a4d5'
  file: contracts/v1.0.0-beta.3/BitcoinSafeOwner.sol
  line: 505
  has: return ecrecover(signedMessage, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8873b07428f621e543ff4577e812ee7bda43a4d5'
  file: contracts/v1.0.0-beta.3/BitcoinSafeOwner.sol
  lines:
  - 479
  - 482
  has: publicKeyToEthereumAddress(x, y) &&
  says: the recovered address must be the Ethereum address of the supplied key, and the key must hash to the stored
    Bitcoin address
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: legacy1271
  source: '0x8873b07428f621e543ff4577e812ee7bda43a4d5'
  file: contracts/v1.0.0-beta.3/BitcoinSafeOwner.sol
  lines:
  - 261
  - 270
  has: LEGACY_SAFE_ERC1271_MAGIC_VALUE
  says: the legacy isValidSignature(bytes,bytes) that Safe 1.4.1 asks approves when validateSignature passes
  for:
  - action
  - what
- id: upgrade
  source: '0x8873b07428f621e543ff4577e812ee7bda43a4d5'
  file: contracts/v1.0.0-beta.3/BitcoinSafeOwner.sol
  lines:
  - 189
  - 191
  has: if (!validateSignature(digest, signature)) {
  says: upgradeSingleton needs a signature from the same key
  for:
  - evidence-3
  - justification
  - upgradeable
- id: emergency
  source: '0x8873b07428f621e543ff4577e812ee7bda43a4d5'
  file: contracts/v1.0.0-beta.3/BitcoinSafeOwner.sol
  lines:
  - 222
  - 228
  has: msg.sender != emergencyGovernance.emergencyUpgrader()
  says: emergencyUpgradeSingleton lets the emergency upgrader switch the code
  for:
  - admin
  - evidence-3
  - justification
  - upgradeable
  - what
- id: key
  call: '0xf6e3a4924de5008137e0f1711edcfa64606bbca8'
  fn: truncatedBitcoinAddress()(bytes20)
  is: '0x1a35eb994f4fa6aabf4d9bd0fae60add7a05cb38'
  says: the stored Bitcoin address hash is set
  for:
  - evidence-1
  - what
  - whose
- id: gov
  call: '0xf6e3a4924de5008137e0f1711edcfa64606bbca8'
  fn: emergencyGovernance()(address)
  is: '0x719b4850f34d42057183e2ff78e0759307e0dcfe'
  says: the emergency governance contract this proxy trusts
  for:
  - admin
  - evidence-3
  - what
- id: upgrader
  call: '0x719b4850f34d42057183e2ff78e0759307e0dcfe'
  fn: emergencyUpgrader()(address)
  is: '0x98d8899c3030741925be630c710a98b57f397c7a'
  says: the emergency upgrader at the block
  for:
  - admin
  - evidence-3
  - what
- id: disabled
  call: '0x719b4850f34d42057183e2ff78e0759307e0dcfe'
  fn: disabled()(bool)
  is: false
  says: emergency upgrades are not disabled
  for:
  - admin
  - evidence-3
  - upgradeable
  - what
- id: upgrader-threshold
  call: '0x98d8899c3030741925be630c710a98b57f397c7a'
  fn: getThreshold()(uint256)
  is: 4
  says: the emergency upgrader is a Safe with a threshold of 4
  for:
  - evidence-3
- id: safe-owner
  call: '0x1faef5cd99352fa08534d42b4790a496a6380d61'
  fn: getOwners()(address[])
  is:
  - '0xf6e3a4924de5008137e0f1711edcfa64606bbca8'
  says: this contract is the Safe's only owner
  for:
  - action
  - evidence-2
  - what
  - whose
- id: safe-threshold
  call: '0x1faef5cd99352fa08534d42b4790a496a6380d61'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner's approval executes the Safe's transactions
  for:
  - action
  - evidence-2
  - what
- id: swap
  selector: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  fn: swapOwner(address,address,address)
  says: the Safe's singleton has swapOwner
  for:
  - action
- id: keyacct
  code: '0x93c478f87d127151ccb39529fe1cf2629affb523'
  is: empty
  says: the key's Ethereum account has no code at the block
  for:
  - notes
- id: sigtx
  tx: '0x80c754498b20d1b4be977e2768c3a6c625344efb7331d58948a2747e506e14f1'
  to: '0xf9d64d54d32ee2bdceaabfa60c4c438e224427d0'
  ok: true
  says: a transaction in which this contract signed for the Safe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f6e3a492, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: BitcoinSafeOwner, the only owner of a Safe, trusts one Bitcoin key''s
    ECDSA signature; only that key''s signed upgrade or a 4-of-7 emergency upgrader can change it. Author and refuter
    agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignature compares only the ecrecover result to the key (BitcoinSafeOwner.sol:479-482,505); the key changes only via upgradeSingleton or the 4-of-7 emergency upgrader (node read)"
  claims: "7412c2ad2d2a2701372f8c26cdc301ceb8126fbb2ff2ab10dba811e73cd85b55"
related: []
---

## What happens

This contract is the one owner of a Safe and approves for it when the holder of one Bitcoin key signs. If that key's Ethereum account moves to real code, its signatures stop counting until the emergency upgrader changes the code; an EIP-7702 delegation keeps working.

## Evidence

- [validateSignature](https://etherscan.io/address/0x8873b07428f621e543ff4577e812ee7bda43a4d5#code) recovers the signer with ecrecover and requires its key to hash to the stored Bitcoin address.
- [The Safe](https://etherscan.io/address/0x1faef5cd99352fa08534d42b4790a496a6380d61#readProxyContract) lists this contract as its only owner, with a threshold of 1.
- [upgradeSingleton](https://etherscan.io/address/0x8873b07428f621e543ff4577e812ee7bda43a4d5#code) needs the same key's signature; emergencyUpgradeSingleton needs the emergency upgrader, a 4-of-7 Safe.

## Reviewer notes

### Mechanism

The address is a Safe-style proxy whose slot 0 points at BitcoinSafeOwner v1.0.0-beta.3. isValidSignature (both the bytes32 and the legacy bytes forms, lines 245-271) calls validateSignature, which takes a 129-byte signature with the public key (x, y), recovers with ecrecover (recover, line 505, all gas forwarded), and requires the recovered address to equal keccak(x, y) and hash160 of the key to equal the stored truncatedBitcoinAddress (0x1a35eb99...). setup can run once (line 113). The stored key changes only by switching the singleton: upgradeSingleton needs a signature from the same key (lines 189-191), emergencyUpgradeSingleton needs msg.sender to be EmergencyGovernance's emergencyUpgrader (line 222), which at the block is 0x98d8... (a 4-of-7 Safe), with emergency upgrades not disabled. The only owner of Safe 0x1faef5cd... (v1.4.1, threshold 1) is this contract; Safe 1.4.1 asks owners with code through the legacy isValidSignature(bytes,bytes). The key's Ethereum account, 0x93c478f8..., recovered in tx 0x80c75449..., has no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2,176 addresses run this code.
- Ruled out: an ERC-1271 path for the key: the key is an Ethereum account derived from a Bitcoin public key and validateSignature only compares the ecrecover result (lines 479-482); it never asks that account.
- Ruled out: a fixed gas amount: recover calls the ecrecover builtin, which forwards all gas (line 505); nothing breaks with nobody migrating.
- Ruled out: unset or wrong key: truncatedBitcoinAddress is 0x1a35eb994f4fa6aabf4d9bd0fae60add7a05cb38 at the block; the key in tx 0x80c754498b20d1b4be977e2768c3a6c625344efb7331d58948a2747e506e14f1 (v 168, P2WPKH) hashes to it and its Ethereum address is 0x93c478f87d127151ccb39529fe1cf2629affb523, which has no code.
- Ruled out: value: the proxy and its Safe hold 0 ETH and 0 tBTC at the block, so the impact is liveness, not locked funds. The Safe has one module enabled (0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226) whose powers were not read; the card does not claim the Safe has no other path.
- Ruled out: other copies: 2,175 more addresses run this code, each with its own key and Safe; they are not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
