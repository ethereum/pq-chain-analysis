---
id: contract-0b8ee438-signature-rechecked
format: 2
title: "Payment provider loses its signed earnings if a user takes real code"
status: confirmed
severity: HIGH
justification: "The user's signature no longer pays the provider it already served; only an upgrade by the live admin prevents that."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x0b8ee4387fb603424e070688a1337e56369f7184"
  name:
  project:
  label:
  code: decompiled
  code_url: code/ecb011d53ccb20f60b7b6c14f851d52f91b8b8e1c4fa0834766cf12525bb17e7.sol
  proxy_of: "0xb8de3e7b6db09b1534dd20e77d237209ebf1c31f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0dc35fc93101325a824c83be1a3c1f3dbffce185"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to accept ERC-1271 signatures of users with real code before anyone opens a channel here."
evidence_level: bytecode
checks:
- id: logic
  storage: "0x0b8ee4387fb603424e070688a1337e56369f7184"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000b8de3e7b6db09b1534dd20e77d237209ebf1c31f"
  says: "the proxy runs the payment channel code"
  for: [proxy_of, upgradeable, what, notes]
- id: recover
  bytecode: "0xb8de3e7b6db09b1534dd20e77d237209ebf1c31f"
  has: "008060006020850151925060408501519150606085015160001a90507f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0826001900411156145915760009350505050614627565b601b8160ff16141580156145a95750601c8160ff1614155b156145ba5760009350505050614627565b60018682858560405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa"
  says: "that code recovers the signer of a balance with ecrecover"
  for: [what, evidence-1, justification, notes]
- id: dispute-signed
  call: "0x3b12309c7544cd27bfc39c1367537c7a444eaf80"
  data: "0x57a4bfeda593eaf9fac38b646aaf9e9a619c9cd1f4eae92a06d3f88f1a58152332d293410000000000000000000000000000000000000000000000000853a0d2313c00000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041b5108669e5abaa141d52e7ea8c118ad8209685ff68ad87d2af7f2108245becc45f382c6cfedd49e0f5b4764747f7d1281599d0e3b312f6473abee89481d355b11c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x3b12309c7544cd27bfc39c1367537c7a444eaf80":
      code: "0x365f5f375f5f365f5f730b8ee4387fb603424e070688a1337e56369f71845af16025575ffd5b6370a082315f5273ddebd3487305ed78278ac0331579ecae36b56afa60205260205f6024601c736b175474e89094c44da98b954eedeac495271d0f5afa5060205ff3"
    "0x0b8ee4387fb603424e070688a1337e56369f7184":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000036": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x766c3ad585c0f56698373abbcdaf3b73ec687b30d661a95384c189f13f187af5": "0x000000000000000000000170997970c51812dc3a010c7d01b50e0d17dc79c802"
        "0x766c3ad585c0f56698373abbcdaf3b73ec687b30d661a95384c189f13f187af6": "0x000000000000000000000000000000000000000000000000000000000197e804"
        "0x766c3ad585c0f56698373abbcdaf3b73ec687b30d661a95384c189f13f187af7": "0x0000000000000000000000006b175474e89094c44da98b954eedeac495271d0f"
        "0x766c3ad585c0f56698373abbcdaf3b73ec687b30d661a95384c189f13f187af8": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
        "0xc8d050660db7de1cb54b0b2ae12a1e727ddc36d11356185f15379c5a67da3d0a": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x6b175474e89094c44da98b954eedeac495271d0f":
      stateDiff:
        "0xb2dcee911dfae462aaaa30d10603c1e58f0e03cfb155826a00566ef2b138bb58": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  is: "0x0000000000000000000000000000000000000000000000000853a0d2313c0000"
  says: "a test channel its user closed at 0: with the user's signature over 0.6 DAI, the provider is paid 0.6"
  for: [what, evidence-1, justification, notes]
- id: dispute-refused
  call: "0x3b12309c7544cd27bfc39c1367537c7a444eaf80"
  data: "0x57a4bfeda593eaf9fac38b646aaf9e9a619c9cd1f4eae92a06d3f88f1a58152332d293410000000000000000000000000000000000000000000000000853a0d2313c00000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ca62be86d483192f0db345f4d676f46b818df6b931b576ca250b29f765de0a753ee96abacd876583a23e5c599acb25af12bbf05470f850a04c6818c377d0022f1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x3b12309c7544cd27bfc39c1367537c7a444eaf80":
      code: "0x365f5f375f5f365f5f730b8ee4387fb603424e070688a1337e56369f71845af16025575ffd5b6370a082315f5273ddebd3487305ed78278ac0331579ecae36b56afa60205260205f6024601c736b175474e89094c44da98b954eedeac495271d0f5afa5060205ff3"
    "0x0b8ee4387fb603424e070688a1337e56369f7184":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000036": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x766c3ad585c0f56698373abbcdaf3b73ec687b30d661a95384c189f13f187af5": "0x000000000000000000000170997970c51812dc3a010c7d01b50e0d17dc79c802"
        "0x766c3ad585c0f56698373abbcdaf3b73ec687b30d661a95384c189f13f187af6": "0x000000000000000000000000000000000000000000000000000000000197e804"
        "0x766c3ad585c0f56698373abbcdaf3b73ec687b30d661a95384c189f13f187af7": "0x0000000000000000000000006b175474e89094c44da98b954eedeac495271d0f"
        "0x766c3ad585c0f56698373abbcdaf3b73ec687b30d661a95384c189f13f187af8": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
        "0xc8d050660db7de1cb54b0b2ae12a1e727ddc36d11356185f15379c5a67da3d0a": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x6b175474e89094c44da98b954eedeac495271d0f":
      stateDiff:
        "0xb2dcee911dfae462aaaa30d10603c1e58f0e03cfb155826a00566ef2b138bb58": "0x0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same dispute with a signature that isn't the user's: the call passes and the provider is paid nothing"
  for: [what, evidence-1, justification, notes]
- id: no-1271
  bytecode: "0xb8de3e7b6db09b1534dd20e77d237209ebf1c31f"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, justification, notes]
- id: no-1271-legacy
  bytecode: "0xb8de3e7b6db09b1534dd20e77d237209ebf1c31f"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: provider
  call: "0x0b8ee4387fb603424e070688a1337e56369f7184"
  fn: "provider()(address)"
  is: "0x3b12309c7544cd27bfc39c1367537c7a444eaf80"
  says: "a provider is set here"
  for: [what, evidence-2, notes]
- id: receiver
  call: "0x0b8ee4387fb603424e070688a1337e56369f7184"
  data: "0xf7260d3e"
  is: "0x000000000000000000000000ddebd3487305ed78278ac0331579ecae36b56afa"
  says: "its earnings go to this account"
  for: [notes]
- id: counter
  call: "0x0b8ee4387fb603424e070688a1337e56369f7184"
  data: "0x61bc221a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no channel has been opened yet"
  for: [what, evidence-2, notes]
- id: upgrade
  call: "0x0b8ee4387fb603424e070688a1337e56369f7184"
  data: "0x3659cfe6000000000000000000000000b8de3e7b6db09b1534dd20e77d237209ebf1c31f"
  from: "0x0dc35fc93101325a824c83be1a3c1f3dbffce185"
  is: "0x"
  says: "the proxy admin can replace the code"
  for: [upgradeable, justification, action, notes]
- id: upgrade-other
  call: "0x0b8ee4387fb603424e070688a1337e56369f7184"
  data: "0x3659cfe6000000000000000000000000b8de3e7b6db09b1534dd20e77d237209ebf1c31f"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [upgradeable, justification, notes]
- id: admin-key
  code: "0x0dc35fc93101325a824c83be1a3c1f3dbffce185"
  is: "empty"
  says: "the admin is an account without code"
  for: [justification, action, notes]
- id: admin-live
  nonce: "0x0dc35fc93101325a824c83be1a3c1f3dbffce185"
  min: 9
  says: "that has sent transactions"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c1b5-8235-758e-8f95-533c2df06642, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dispute-signed pays 0.6 DAI with the user's signature and dispute-refused pays 0 with another; no ERC-1271; the admin can upgrade and no channel is open yet."
  claims: "db6b5282d6892d3170f32c6dbbad8ba0ebecb944a063f13097dea9098aecf3e8"
related: []
---

## What happens

Users pay one provider through channels, with balances they sign off chain by ECDSA. A user can close its channel at a lower balance; the provider then disputes with the last signed one. If that user's account takes real code, the dispute pays the lower balance. No channel is open yet.

## Evidence

- [The dispute](code/ecb011d53ccb20f60b7b6c14f851d52f91b8b8e1c4fa0834766cf12525bb17e7.sol) recovers the user's signature. In a test channel it pays the provider 0.6 DAI with the user's signature and nothing with another one.
- [The contract](https://etherscan.io/address/0x0b8ee4387fb603424e070688a1337e56369f7184) has a provider and no channel yet.

## Reviewer notes

### Mechanism

The proxy runs 0xb8de3e7b, whose source isn't verified; the names here are ours. A user opens a channel with a deposit (0x098fc75e) and pays by signing the balance it owes. It closes with 0x5a95b4da, naming a balance itself, and the provider has until a set block to dispute with 0x57a4bfed and the last balance the user signed. The settlement by agreement, 0x908c1c06, also needs the user's signature.

The dispute doesn't revert on a signature that isn't the user's: it pays out at the user's own figure. EIP-8151 recovers nothing for an account with real code, so a user that was served, closed at 0 and moved its account gets its whole deposit back and the provider loses what it had earned. The user's code could vouch for the old signature only if the user wanted it to.

HIGH: the loss falls on a party that relied on a signature, and the admin can still replace the code.

### Checks

- eth_getCode at block 26,732,540: 2,269 bytes
- EIP-1967 implementation slot at block 26,732,540: 0xb8de3e7b6db09b1534dd20e77d237209ebf1c31f
- EIP-1967 admin slot at block 26,732,540: 0x0dc35fc93101325a824c83be1a3c1f3dbffce185
- Sourcify for 0x0b8ee4387fb603424e070688a1337e56369f7184: verified, name AdminUpgradeabilityProxy
- Sourcify and Etherscan for 0xb8de3e7b6db09b1534dd20e77d237209ebf1c31f: not verified
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The two dispute checks put a small probe at the provider's address that makes the call and returns the DAI balance of the payout account. The channel's storage is what the contract wrote when a test user opened it with 1 DAI and closed it at 0 on a fork.
- Ruled out: an exit that locks the user: it closes with its own call and needs no signature.
- Nothing was ever paid through this contract, so nobody loses anything today; it is set up and open to users.
- The code the proxy runs has an entry of its own, `contract-b8de3e7b-signature-rechecked`, with no provider and no admin.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: filed for #6053, on the proxy that runs the code of the entry named above.
