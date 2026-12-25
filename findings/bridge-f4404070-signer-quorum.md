---
id: bridge-f4404070-signer-quorum
format: 2
title: "MultiVault's bridge accepts events on nine of 13 forgeable relay keys"
status: confirmed
severity: MEDIUM
justification: "Forged relay keys fake any withdrawal; the owner's Safe can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a#code
  proxy_of: "0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5889d26ad270540e315b028dd39ae0ecb3de6179"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum relay signatures before starting a new round."
evidence_level: source
checks:
- id: "recover"
  source: "0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  file: "contracts/bridge/Bridge.sol"
  lines: [400, 406]
  has: "if (isRelay(round, signer) && !isBanned(signer)) {"
  says: "each recovered signer counts only if it is a relay of the round and not banned"
  for: [evidence-1, what, justification, action]
- id: "ecrecover"
  source: "0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  file: "contracts/libraries/ECDSA.sol"
  line: 42
  has: "return ecrecover(hash, v, r, s);"
  says: "the signature is recovered with the ecrecover precompile"
  for: [evidence-1, what, justification, action]
- id: "required"
  source: "0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  file: "contracts/bridge/Bridge.sol"
  line: 225
  has: "if (count < rounds[round].requiredSignatures) return 3;"
  says: "verification fails below the round's required signatures"
  for: [what]
- id: "rottencheck"
  source: "0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  file: "contracts/bridge/Bridge.sol"
  line: 228
  has: "if (isRoundRotten(round)) return 4;"
  says: "verification fails for a rotten round"
  for: [what]
- id: "setround"
  source: "0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  file: "contracts/bridge/Bridge.sol"
  lines: [290, 295]
  has: "verifySignedEverscaleEvent("
  says: "setRoundRelays needs an event the current relays signed"
  for: [what]
- id: "force"
  source: "0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  file: "contracts/bridge/Bridge.sol"
  lines: [257, 265]
  has: "require(msg.sender == roundSubmitter, \"Bridge: sender not round submitter\");"
  says: "forceRoundRelays lets the round submitter set the next round's relays without signatures"
  for: [evidence-2, what]
- id: "round241"
  call: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  fn: "rounds(uint32)(uint32,uint32,uint32,uint32)"
  args: [241]
  is: [1791289526, 1792499126, 13, 9]
  says: "round 241 has 13 relays, needs 9 signatures and its ttl is 1792499126"
  for: [what]
- id: "lastround"
  call: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  fn: "lastRound()(uint32)"
  is: 241
  says: "the latest round is 241"
  for: [what]
- id: "rotten241"
  call: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  fn: "isRoundRotten(uint32)(bool)"
  args: [241]
  is: true
  says: "round 241 has expired at the block"
  for: [what]
- id: "submitter"
  call: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  fn: "roundSubmitter()(address)"
  is: "0xe29b04b9c6712080f79b2dac5211b18b279d5de0"
  says: "the round submitter is the Safe 0xe29b…5de0"
  for: [evidence-2, what]
- id: "owner"
  call: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  fn: "owner()(address)"
  is: "0xe29b04b9c6712080f79b2dac5211b18b279d5de0"
  says: "the bridge's owner is the same Safe"
  for: [evidence-2, what]
- id: "safe-threshold"
  call: "0xe29b04b9c6712080f79b2dac5211b18b279d5de0"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the Safe needs 2 signatures"
  for: [evidence-2]
- id: "multivault"
  call: "0x54c55369a6900731d22eacb0df7c0253cf19dfff"
  fn: "bridge()(address)"
  is: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  says: "the MultiVault names this proxy as its bridge"
  for: [what]
- id: "proxy-admin"
  storage: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000005889d26ad270540e315b028dd39ae0ecb3de6179"
  says: "the proxy's admin contract is 0x5889…6179"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x5889d26ad270540e315b028dd39ae0ecb3de6179"
  fn: "owner()(address)"
  is: "0xe29b04b9c6712080f79b2dac5211b18b279d5de0"
  says: "the admin contract's owner is 0xe29b…5de0"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x5889d26ad270540e315b028dd39ae0ecb3de6179"
  data: "0x99a88ec4000000000000000000000000f4404070f63a7e19be0b1dd89a5fb88e12c0173a000000000000000000000000103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  from: "0xe29b04b9c6712080f79b2dac5211b18b279d5de0"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xe29b…5de0 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x5889d26ad270540e315b028dd39ae0ecb3de6179"
  data: "0x99a88ec4000000000000000000000000f4404070f63a7e19be0b1dd89a5fb88e12c0173a000000000000000000000000103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "name"
  source: "0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011"
  file: "contracts/bridge/Bridge.sol"
  line: 17
  has: "contract Bridge is OwnableUpgradeable, PausableUpgradeable, Cache, IBridge {"
  says: "the code behind the proxy is the contract Bridge"
  for: [name]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release or redeem path is source-checked, the consumer-side gates (pause, withdraw, upgrade or the roles) read at the block with the owner's calls passing, and the rating case under the ruling on live signers is stated"
  claims: "eb30df074ba26e96f2f2f244c53f7e559395b116b436bb1a715a74d63e21494f"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payout or release path is checked at the block, and the rating now follows R1/R2 (the owner, 2026-12-25): the forgeable signers paying the pool out is not a fix, and the fix the card names is the contract's own administration"
  claims: "a8329d17a1e41bd44e64ee1994cc37486f4b31490357e4f3f1d884d79a8882c8"
related:
- bridge-f4404070-rotate-signer-before-migrating
---

## What happens

The MultiVault pays on Everscale events that this bridge verifies: nine of a round's 13 relays must sign with ECDSA. The last round has expired, and the owner's Safe can start a new one. A quantum attacker who then derives nine relay keys can fake withdrawals.

## Evidence

- [_countRelaySignatures](https://etherscan.io/address/0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011#code) recovers each signature with ecrecover and counts it only for a relay of the round.
- [forceRoundRelays](https://etherscan.io/address/0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011#code) lets the round submitter, the owner's 2-of-3 Safe, set the next round's relays without signatures.

## Reviewer notes

### Mechanism

verifySignedEverscaleEvent (Bridge.sol 203-234) finds the event's round, _countRelaySignatures (391-411) recovers each with ecrecover and counts a relay of that round, and it needs the round's requiredSignatures, a round that hasn't expired and an unpaused bridge. Round 241 has expired, so signatures count again once the round submitter, a 2-of-3 Safe, forces new relays (257-266). The same Safe owns the proxy admin. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade. By R1/R2 (the owner, 2026-12-25): the relays paying the pool out is not a fix; the fix is the upgrade the owner’s Safe can make, the bridge’s own administration, which ends the forgery, so MEDIUM.

### Checks

- eth_getCode at block 26,700,000: 2,004 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011
- EIP-1967 admin slot at block 26,700,000: 0x5889d26ad270540e315b028dd39ae0ecb3de6179
- Sourcify for 0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a: verified, name TransparentUpgradeableProxy
- Sourcify for 0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged signatures of round 241 counting today: the round has expired.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader. MEDIUM kept: R1/R2 (the owner, 2026-12-25) — the relays paying the pool out is not a fix; the fix is the upgrade by the Safe, the bridge’s own administration.
