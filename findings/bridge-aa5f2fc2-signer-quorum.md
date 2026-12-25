---
id: bridge-aa5f2fc2-signer-quorum
format: 2
title: "Broxus bridge pays on two of three relays' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any payout; the team's multisig can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7#code
  proxy_of: "0x06ca62541955e2330927f0489a957df211220b04"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x498b71573314b92378b4823217013a28a54ca968"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum relay signatures."
evidence_level: source
checks:
- id: "count"
  source: "0x06ca62541955e2330927f0489a957df211220b04"
  file: "contracts/Bridge.sol"
  lines: [57, 80]
  has: "if (isOwner(signer)) {"
  says: "a signature counts when the address it recovers to is a stored relay, each relay once"
  for: [evidence-1, what, justification, action]
- id: "ecdsa"
  source: "0x06ca62541955e2330927f0489a957df211220b04"
  file: "contracts/libraries/ECDSA.sol"
  line: 42
  has: "return ecrecover(hash, v, r, s);"
  says: "the signer is whatever ecrecover returns, with no other way to accept a signer"
  for: [evidence-1, what, justification, action]
- id: "relays"
  call: "0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7"
  fn: "getOwners()(address[])"
  is: ["0x2b2232e1d8a3f9b5c80f339e00457b737176cad2", "0xb3afd4a211b09b5074d55df0f56ed19b25e7d162", "0x7eee573266eaea18003e49d09a910a593b9a9677"]
  says: "the bridge stores three relays"
  for: [evidence-1, what]
- id: "config"
  call: "0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7"
  fn: "getConfiguration()((uint16,uint16))"
  is: [0, 2]
  says: "two relay signatures are needed for an update of the bridge"
  for: [evidence-2]
- id: "zero"
  call: "0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7"
  fn: "isRelay(address)(bool)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: false
  says: "the zero address is not a relay, so an empty recovery does not count"
  for: [what]
- id: "rotate"
  source: "0x06ca62541955e2330927f0489a957df211220b04"
  file: "contracts/Bridge.sol"
  lines: [113, 136]
  has: ") >= bridgeConfiguration.bridgeUpdateRequiredConfirmations,"
  says: "updateBridgeRelay adds or removes one relay once enough stored relays have signed it"
  for: [evidence-2]
- id: "lock-callback"
  source: "0x133b611ee055543222a1e1e0c41298e17c64c159"
  file: "contracts/examples/ProxyTokenLock.sol"
  lines: [117, 150]
  has: "IBridge(configuration.bridge).countRelaysSignatures("
  says: "broxusBridgeCallback is public, asks the bridge to count the relay signatures, and pays the recipient named in the signed event"
  for: [what, whose]
- id: "lock-gate"
  source: "0x133b611ee055543222a1e1e0c41298e17c64c159"
  file: "contracts/examples/ProxyTokenLock.sol"
  lines: [117, 120]
  has: ") public onlyActive {"
  says: "broxusBridgeCallback has no caller check, only an active flag"
  for: [what]
- id: "lock-config"
  call: "0x41670d468d078771f31b3c1c54dd8d4e2226e669"
  fn: "configuration()(address,address,bool,uint16,uint128,uint128)"
  is: ["0xdac17f958d2ee523a2206206994597c13d831ec7", "0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7", true, 2, 1, 1000]
  says: "the USDT lock names this bridge, is active, and requires two relay signatures"
  for: [what]
- id: "lock-open"
  call: "0x41670d468d078771f31b3c1c54dd8d4e2226e669"
  fn: "broxusBridgeCallback(bytes,bytes[])()"
  args: ["0x", []]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Not enough relays signed"
  says: "any account reaches the signature count of the active USDT lock, and too few signatures are refused"
  for: [what]
- id: "lock-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x41670d468d078771f31b3c1c54dd8d4e2226e669"]
  is: 10000000
  says: "the USDT lock holds 10 USDT"
  for: [what]
- id: "lock-impl"
  storage: "0x41670d468d078771f31b3c1c54dd8d4e2226e669"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000133b611ee055543222a1e1e0c41298e17c64c159"
  says: "the USDT lock runs the ProxyTokenLock code cited here"
  for: [what]
- id: "safe"
  call: "0xfad2c3b926a2751aa27b4b24acbac3b13eed9771"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner of the proxy admin is a multisig that needs two signatures"
  for: [evidence-2, what]
- id: "mint-config"
  call: "0xdceeae4492732c04b5224841286bf7146aa299df"
  fn: "configuration()(address,address,bool,uint16,uint128,uint128)"
  is: ["0xdb3c2515da400e11bcaf84f3b5286f18fff1868f", "0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7", true, 2, 0, 1000]
  says: "the wrapped TON minter trusts this bridge, is active and needs two relay signatures"
  for: [what]
- id: "mint-open"
  call: "0xdceeae4492732c04b5224841286bf7146aa299df"
  fn: "broxusBridgeCallback(bytes,bytes[])()"
  args: ["0x", []]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Not enough relays signed"
  says: "any sender reaches the signature count of the minter"
  for: [what]
- id: "proxy-admin"
  storage: "0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000498b71573314b92378b4823217013a28a54ca968"
  says: "the proxy's admin contract is 0x498b…a968"
  for: [evidence-2, justification, action, notes]
- id: "upgrader"
  call: "0x498b71573314b92378b4823217013a28a54ca968"
  fn: "owner()(address)"
  is: "0xfad2c3b926a2751aa27b4b24acbac3b13eed9771"
  says: "the admin contract's owner is 0xfad2…9771"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade"
  call: "0x498b71573314b92378b4823217013a28a54ca968"
  data: "0x99a88ec4000000000000000000000000aa5f2fc251b1387f8b828ed66d4508215b1b6ee700000000000000000000000006ca62541955e2330927f0489a957df211220b04"
  from: "0xfad2c3b926a2751aa27b4b24acbac3b13eed9771"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xfad2…9771 calls the admin contract"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade-other"
  call: "0x498b71573314b92378b4823217013a28a54ca968"
  data: "0x99a88ec4000000000000000000000000aa5f2fc251b1387f8b828ed66d4508215b1b6ee700000000000000000000000006ca62541955e2330927f0489a957df211220b04"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, justification, action, notes]
- id: "lock-deposit"
  source: "0x133b611ee055543222a1e1e0c41298e17c64c159"
  file: "contracts/examples/ProxyTokenLock.sol"
  lines: [88, 110]
  has: "IERC20(configuration.token).universalTransferFrom("
  says: "users deposit the tokens that the lock later pays out"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: countRelaysSignatures (57-80) counts stored relays from ecrecover; the active USDT lock (10 USDT) and TON minter pay on two; the 2-signature multisig's upgrade passes"
  claims: "efe29ca0e228ac130f12edd4e2a6b7a8881e40a7cb534777bd530f39077d3ccb"
related:
- bridge-aa5f2fc2-rotate-signer-before-migrating
---

## What happens

Token locks and minters ask this bridge whether two of its three relays signed a payout with ECDSA. The USDT lock holds 10 USDT and wrapped TON can still be minted. A quantum attacker who derives two relay keys can take both.

## Evidence

- [countRelaysSignatures](https://etherscan.io/address/0x06ca62541955e2330927f0489a957df211220b04#code) recovers each signature with ECDSA and counts it if the address is one of the three stored relays.
- [updateBridgeRelay](https://etherscan.io/address/0x06ca62541955e2330927f0489a957df211220b04#code) adds or removes a relay on two relay signatures; a [2-signature multisig](https://etherscan.io/address/0xfad2c3b926a2751aa27b4b24acbac3b13eed9771) can upgrade the bridge.

## Reviewer notes

### Mechanism

countRelaysSignatures (Bridge.sol 57-80) recovers each signature with ecrecover and counts each stored relay once. A lock (broxusBridgeCallback, 117-150) reads no msg.sender, needs its requiredConfirmations (2) and pays the recipient in the signed event; the wrapped TON minter does the same. updateBridgeRelay takes two relay signatures. A 2-signature multisig owns the proxy admin. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,581 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x06ca62541955e2330927f0489a957df211220b04
- EIP-1967 admin slot at block 26,700,000: 0x498b71573314b92378b4823217013a28a54ca968
- Sourcify for 0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7: verified, name AdminUpgradeabilityProxy
- Sourcify for 0x06ca62541955e2330927f0489a957df211220b04: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one relay being enough: two are required.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): two relays sign a payout of any amount to the recipient they name; the multisig's upgrade is the fix, so MEDIUM stands.
