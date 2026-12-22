---
id: contract-7117d49d-signed-shortcut-lost
format: 2
title: Smart wallet loses signed relayed calls from an auth key with real code
status: candidate
severity: INFORMATIONAL
justification: An auth key with real code loses only the signed relayed path; it can still call the wallet directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7117d49d27abefa26ff1090627db4eb36791d250'
  code: bytecode
  code_url: https://etherscan.io/address/0x7117d49d27abefa26ff1090627db4eb36791d250#code
  proxy_of: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  copies: 4
  family: 229f9c40214e2335d14f1733938e7cec
  upgradeable: 'yes'
  admin: '0xfc8cc2eec495d64a679e79a49713b7290ed5fc04'
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send calls directly from the auth key with executeTransaction, not as signed relayed calls, before moving
  it to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x7117d49d27abefa26ff1090627db4eb36791d250'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000008cfc7923107bc11a3bed9ca82a80da41d6393502'
  says: the proxy's implementation slot points at 0x8cfc7923...
  for:
  - proxy_of
- id: admin-slot
  storage: '0x7117d49d27abefa26ff1090627db4eb36791d250'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000fc8cc2eec495d64a679e79a49713b7290ed5fc04'
  says: the proxy's admin slot holds the proxy-admin contract 0xfc8cc2ee...
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  selector: '0x7117d49d27abefa26ff1090627db4eb36791d250'
  fn: upgradeTo(address)
  says: the proxy has an upgradeTo function
  for:
  - upgradeable
- id: proxyadmin-owner
  call: '0xfc8cc2eec495d64a679e79a49713b7290ed5fc04'
  fn: owner()(address)
  is: '0xaa0c264788F94EB24F6cA150449b3048777e11Ca'
  says: the proxy admin is owned by 0xaa0c2647...
  for:
  - upgradeable
- id: owner-live
  nonce: '0xaa0c264788f94eb24f6ca150449b3048777e11ca'
  min: 26
  says: the proxy admin's owner is an account that has sent transactions
  for:
  - upgradeable
- id: meta-dispatch
  bytecode: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  has: 63e3e077fb146113fb57
  says: the relayed auth-key call (selector 0xe3e077fb) enters at 0x13fb
  for:
  - what
- id: meta-body
  bytecode: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  has: 5b606060005a90506000612b9c30
  says: the relayed call's body hashes the call with the wallet's own address before checking it
  for:
  - what
- id: meta-validate
  bytecode: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  has: 5b90506000612baa82866135f956
  says: the relayed call validates its signature at 0x35f9 before executing
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  has: 5b60008061360f8385612efc90919063ffffffff16565b905061361a81612cfe56
  says: the signature check recovers the signer and passes it to the auth-key guard
  for:
  - justification
  - what
- id: ecrecover
  bytecode: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - what
- id: guard
  bytecode: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  has: 5b60011515603560008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1615151480612d8857503073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16145b612dfa57
  says: the guard requires the address to be an auth key (mapping at slot 0x35) or the sender to be the wallet itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  bytecode: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  has: 63e0eae14d1461128657
  says: executeTransaction (selector 0xe0eae14d) enters at 0x1286
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-body
  bytecode: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  has: 5b6060612a0133612cfe565b612a0d8585858561345756
  says: executeTransaction runs the auth-key guard on msg.sender, with no signature, then executes the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce-inc
  bytecode: '0x8cfc7923107bc11a3bed9ca82a80da41d6393502'
  has: 5b6036600081548092919060010191905055
  says: every executed call increments the nonce in slot 0x36
  for:
  - what
- id: nonce
  storage: '0x7117d49d27abefa26ff1090627db4eb36791d250'
  slot: '0x36'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the wallet''s nonce is 0: no call has run through it'
  for:
  - what
- id: authkey
  call: '0x7117d49d27abefa26ff1090627db4eb36791d250'
  fn: authKeys(address)(bool)
  args:
  - '0x5f841f227857f36c59f4018b01c1dbcf1059170f'
  is: 'true'
  says: 0x5f841f22... is an auth key of the wallet
  for:
  - what
  - whose
- id: numkeys
  call: '0x7117d49d27abefa26ff1090627db4eb36791d250'
  fn: getAuthKeysArrayLength()(uint256)
  is: '1'
  says: the wallet has one auth key
  for:
  - what
- id: keycode
  code: '0x5f841f227857f36c59f4018b01c1dbcf1059170f'
  is: empty
  says: the auth key has no code at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7117d49d27abefa26ff1090627db4eb36791d250'
  is: '5000000000000000'
  says: the wallet holds 0.005 ETH, its user's
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7117d49d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified smart-wallet proxy (Authereum-like): a signed relayed call counts only when the recovered
    signer is an auth key, which can still call executeTransaction directly. Moved to signed-shortcut-lost, PQ-19
    INFORMATIONAL, as on the filed Authereum cards; implementation and admin stated with checks. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: e3e077fb recovers via the one ecrecover (0x2fd9) and checks authKeys at 0x2cfe; e0eae14d runs the same guard on msg.sender unsigned; nonce slot 0x36 is 0, one auth key, 0.005 ETH"
  claims: "55edb0793ef4293ede3dd70681357f84bbdb8b01fab82aa5ec8322edf0ca61a6"
related: []
---

## What happens

This smart wallet runs relayed calls when its one auth key signs them with ECDSA. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working, and the key can still call the wallet directly. The wallet holds 0.005 ETH and has never run a call.

## Evidence

- The [wallet's code](https://etherscan.io/address/0x8cfc7923107bc11a3bed9ca82a80da41d6393502#code) recovers a relayed call's signer and requires an auth key; executeTransaction lets an auth key call with no signature.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation slot (keccak of org.zeppelinos.proxy.implementation) holds 0x8cfc7923..., unverified code. Its admin slot holds a proxy-admin contract 0xfc8cc2ee..., whose owner 0xaa0c2647... is an account without code (nonce 26), so the code can be upgraded. In the implementation, executeAuthKeyMetaTx (selector 0xe3e077fb, entry 0x13fb) jumps to 0x2a17, which hashes the call with the wallet's address and nonce, turns it into an eth-signed hash and calls 0x35f9: that recovers the signer (0x2efc, an ecrecover STATICCALL that forwards all gas, 0x2fd9) and passes it to 0x2cfe, which requires authKeys[signer] (mapping at slot 0x35) or the signer to be the wallet itself. executeTransaction (selector 0xe0eae14d, entry 0x1286, body 0x29f6) runs the same guard on msg.sender with no signature, then executes the call (0x3457), which requires the given nonce to equal slot 0x36 and increments it. At the block the wallet has one auth key, 0x5f841f22..., an account without code; slot 0x36 is 0, so no call has run through the wallet; it holds 0.005 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: rotate-signer as the root issue: the auth key keeps the same act by calling executeTransaction directly (guard at 0x2cfe accepts msg.sender as an auth key), so the signed path is a shortcut.
- Ruled out: a failure with nobody migrating: the recovery is an ecrecover STATICCALL with all remaining gas (0x2fd8-0x2fd9), not a fixed amount; the dossier lists no replay and no recovery by this address.
- Ruled out: an ERC-1271 path for an auth key with code: the meta-transaction check only recovers and looks the result up in authKeys (0x35f9, 0x2cfe).
- Ruled out: an unused implementation: this address is a proxy that was initialized with its own auth key (authKeys and getAuthKeysArrayLength at the block).
- Ruled out: the other three addresses the study groups with this code have their own state and are not covered by this card.

### Questions

- Which team deployed this wallet code? Its functions match Authereum's early account (auth keys, login keys, daily limit), but the code is unverified and no check here names the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
