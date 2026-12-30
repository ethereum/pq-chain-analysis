---
id: pindex-f5904a28-rotate-signer-before-migrating
format: 2
title: "Pool withdrawals stop if the authorizer's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the authorizer's account takes real code; the owner can name another by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xf5904a28527fa82523374cdecd6882a8c44a0808"
  name: "PIndex"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf5904a28527fa82523374cdecd6882a8c44a0808#code
  proxy_of: "0x6fa7683ef658c6d1cfadad127670afb734e2d274"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf5c56c1de1577e5fbd631735efd9585dcebabc55"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Name another authorizer with setAuthorizer before the current one's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x6fa7683ef658c6d1cfadad127670afb734e2d274"
  file: "contracts/PIndex.sol"
  line: 255
  has: "address recoveredAddress = ecrecover(digest, v, r, s);"
  says: "permit recovers the signer with ecrecover"
  for: [what, evidence-1, justification, notes]
- id: match
  source: "0x6fa7683ef658c6d1cfadad127670afb734e2d274"
  file: "contracts/PIndex.sol"
  line: 256
  has: "recoveredAddress != address(0) && recoveredAddress == signer"
  says: "it must be the signer asked for"
  for: [what, evidence-1, justification, notes]
- id: withdraw
  source: "0x6fa7683ef658c6d1cfadad127670afb734e2d274"
  file: "contracts/PIndex.sol"
  line: 200
  has: "permit(asset, authorizer, to, amount, deadline, salt, v, r, s)"
  says: "withdraw asks for the stored authorizer"
  for: [what, evidence-1, notes]
- id: no-1271
  bytecode: "0x6fa7683ef658c6d1cfadad127670afb734e2d274"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x6fa7683ef658c6d1cfadad127670afb734e2d274"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: authorizer
  call: "0xf5904a28527fa82523374cdecd6882a8c44a0808"
  fn: "authorizer()(address)"
  is: "0x1b1b675c0598c1e0b34cc2a58b7b135b706d35b6"
  says: "the stored authorizer"
  for: [what, evidence-2, notes]
- id: authorizer-key
  code: "0x1b1b675c0598c1e0b34cc2a58b7b135b706d35b6"
  is: "empty"
  says: "it is an account without code"
  for: [what, evidence-2, notes]
- id: signed
  call: "0xf5904a28527fa82523374cdecd6882a8c44a0808"
  data: "0x716042d900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007dff085b0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000001c9e34d60b958df5e949858e50e2563cea4776164864600dcc717552fa6494a6bc7d2027175c63c04b4de15fbb4d4f290b5399a54476554f7681127cbd3968a12f"
  from: "0x00000000000000000000000000000000000000cc"
  override:
    "0xf5904a28527fa82523374cdecd6882a8c44a0808":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000000000000000000000eb0a163a440a079c34275ba22e7760887fff6500"
  is: "0x"
  says: "a withdrawal signed by a test key passes once that key is the authorizer"
  for: [evidence-1, notes]
- id: signed-other
  call: "0xf5904a28527fa82523374cdecd6882a8c44a0808"
  data: "0x716042d900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007dff085b0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000001c9e34d60b958df5e949858e50e2563cea4776164864600dcc717552fa6494a6bc7d2027175c63c04b4de15fbb4d4f290b5399a54476554f7681127cbd3968a12f"
  from: "0x00000000000000000000000000000000000000cc"
  reverts_with: "invalid signatrue"
  says: "the same withdrawal is refused while it is not"
  for: [evidence-1, justification, notes]
- id: setter
  source: "0x6fa7683ef658c6d1cfadad127670afb734e2d274"
  file: "contracts/PIndex.sol"
  lines: [71, 75]
  has: "function setAuthorizer(address _authorizer) public onlyOwner"
  says: "setAuthorizer is for the owner"
  for: [evidence-2, action, notes]
- id: replace
  call: "0xf5904a28527fa82523374cdecd6882a8c44a0808"
  data: "0x058a628f00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x35032c1833ef35e04a78dc978fd74554db385a95"
  is: "0x"
  says: "the owner names another signer by a direct call to setAuthorizer"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0xf5904a28527fa82523374cdecd6882a8c44a0808"
  data: "0x058a628f00000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: owner
  call: "0xf5904a28527fa82523374cdecd6882a8c44a0808"
  fn: "owner()(address)"
  is: "0x35032c1833ef35e04a78dc978fd74554db385a95"
  says: "the owner"
  for: [evidence-2, notes]
- id: owner-key
  code: "0x35032c1833ef35e04a78dc978fd74554db385a95"
  is: "delegation"
  says: "the owner is an account with an EIP-7702 delegation, which can call"
  for: [notes]
- id: owner-key-live
  nonce: "0x35032c1833ef35e04a78dc978fd74554db385a95"
  min: 31
  says: "it has sent transactions"
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf5904a28527fa82523374cdecd6882a8c44a0808"]
  is: 0
  says: "the contract holds no ETH"
  for: [what, notes]
- id: logic
  storage: "0xf5904a28527fa82523374cdecd6882a8c44a0808"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006fa7683ef658c6d1cfadad127670afb734e2d274"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf5904a28527fa82523374cdecd6882a8c44a0808"]
  is: "900000"
  says: "the pool holds 0.9 USDT, all of the value"
  for: [whose, notes]
- id: deposit-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000035032c1833ef35e04a78dc978fd74554db385a95", "0x000000000000000000000000f5904a28527fa82523374cdecd6882a8c44a0808"]
  from: 24389712
  to: 24389712
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000000989680"
  says: "the owner deposited 10 USDT"
  for: [whose, notes]
- id: deposit-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000035032c1833ef35e04a78dc978fd74554db385a95", "0x000000000000000000000000f5904a28527fa82523374cdecd6882a8c44a0808"]
  from: 24756760
  to: 24756760
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000000f4240"
  says: "and 1 USDT more"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw pays only when ecrecover returns the stored authorizer; the owner names another with setAuthorizer, nobody else can; whose=operator backed by the owner's two USDT deposits and 0.9 USDT held."
  claims: "bb1912db99fc8ef26b9f3f12e23b800884aa81a720566408c16d1a3383bbb77f"
related: []
---

## What happens

Users deposit tokens in this pool, and every withdrawal needs an ECDSA signature of one authorizer. If the authorizer's account takes real code, nobody can withdraw until the owner names another; an EIP-7702 delegation keeps working. The contract holds no ETH at this block.

## Evidence

- withdraw in [the code](https://etherscan.io/address/0x6fa7683ef658c6d1cfadad127670afb734e2d274#code) pays only when ecrecover returns the stored authorizer.
- [The contract](https://etherscan.io/address/0xf5904a28527fa82523374cdecd6882a8c44a0808) stores one authorizer, an account without code, and its owner can name another with setAuthorizer.

## Reviewer notes

### Mechanism

The proxy runs 0x6fa7683ef658c6d1cfadad127670afb734e2d274. withdraw (lines 182 to 228) calls permit with the stored authorizer (line 200); permit recovers the signer (line 255) and refuses an empty result (line 256). No function pays out without that signature, so deposits wait while the authorizer's signatures are refused. setAuthorizer (line 71) is a direct call of the owner, so they aren't lost.

### Checks

- eth_getCode at block 26,732,540: 1,167 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x6fa7683ef658c6d1cfadad127670afb734e2d274
- EIP-1967 admin slot at block 26,732,540: 0xf5c56c1de1577e5fbd631735efd9585dcebabc55
- Sourcify for 0xf5904a28527fa82523374cdecd6882a8c44a0808: verified, name TransparentUpgradeableProxy
- Routescan for 0x6fa7683ef658c6d1cfadad127670afb734e2d274: verified, name PIndex
- value at block 26,732,540: 0.00 ETH + 1 priced token = $1
- The code the proxy runs has an entry of its own, `pindex-6fa7683e-rotate-signer-before-migrating`; the authorizer and the owner here are this address's own.
- The withdrawal was for an amount of zero, signed with a key made for the test. The pool for ETH is open; two deposits and three withdrawals ran between blocks 24,389,712 and 24,756,813.
- Whose it is: both USDT deposits, 11 USDT, came from the pool's owner, who took 10.1 back.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` filled in, with checks (#6427).
