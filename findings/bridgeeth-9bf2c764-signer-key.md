---
id: bridgeeth-9bf2c764-signer-key
format: 2
title: "ETH-EKTA bridge pays withdrawals on one key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out all deposits; the proxy's admin can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c"
  name: "BridgeEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c#code
  proxy_of: "0xb7519025a58d7046a8a0e38d99d525be0b657666"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xb7519025a58d7046a8a0e38d99d525be0b657666"
  file: "/home/gowthamparamasivam/BlockchainX/Eth_Besu/contracts/BridgeEth.sol"
  lines: [356, 360]
  has: ".recover(signature) == admin;"
  says: "the signature is recovered with ECDSA and compared with the stored admin address"
  for: [evidence-1, what, justification, action]
- id: "withdraw"
  source: "0xb7519025a58d7046a8a0e38d99d525be0b657666"
  file: "/home/gowthamparamasivam/BlockchainX/Eth_Besu/contracts/BridgeEth.sol"
  line: 190
  has: "require(_verify(abi.encodePacked(user, amount, nonce, \"ETH_WITHDRAW\", _ethToken, _ektaToken), signature), \"Bridge: Invalid signature\");"
  says: "withdraw requires the signer's signature before paying out"
  for: [evidence-1, what, justification, action]
- id: "rotate"
  source: "0xb7519025a58d7046a8a0e38d99d525be0b657666"
  file: "/home/gowthamparamasivam/BlockchainX/Eth_Besu/contracts/BridgeEth.sol"
  lines: [262, 266]
  has: "function updateAdminAddress(address _admin) external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "the DEFAULT_ADMIN_ROLE holder replaces the signer"
  for: [evidence-2, what]
- id: "signer"
  call: "0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c"
  fn: "admin()(address)"
  is: "0x2fa49eb88b9c0a93dd62fc7bd7fb4b3195ac24e7"
  says: "the stored signer at the block"
  for: [what]
- id: "saferole"
  call: "0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6"]
  is: true
  says: "the Safe holds DEFAULT_ADMIN_ROLE"
  for: [evidence-2]
- id: "threshold"
  call: "0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe needs 3 owner signatures"
  for: [evidence-2]
- id: "do-upgrade"
  call: "0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c"
  data: "0x3659cfe6000000000000000000000000b7519025a58d7046a8a0e38d99d525be0b657666"
  from: "0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6"
  is: "0x"
  says: "an upgrade passes when 0x21e7…a2b6 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c"
  data: "0x3659cfe6000000000000000000000000b7519025a58d7046a8a0e38d99d525be0b657666"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "unpaused"
  call: "0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block, so the signed withdrawals can run"
  for: [what, notes]
- id: "withdraw-guard"
  source: "0xb7519025a58d7046a8a0e38d99d525be0b657666"
  file: "/home/gowthamparamasivam/BlockchainX/Eth_Besu/contracts/BridgeEth.sol"
  line: 182
  has: "uint256 amount, uint256 nonce, bytes calldata signature) external nonReentrant whenNotPaused returns(bool) {"
  says: "withdraw takes the user and the amount as arguments and checks only the pause before its signature"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: _verify (356-360) gates both withdrawals, which name user and amount; the bridge is unpaused; the 3-of-4 Safe upgrades it (do-upgrade passes, do-upgrade-other reverts)"
  claims: "873555aa6d23792bd83457ae27ad7f6c6a84cf13c31308dc8995a9c0a95e5c91"
related:
- bridgeeth-9bf2c764-rotate-signer-before-migrating
---

## What happens

This bridge pays withdrawals of ETH and tokens when one stored key signs them with ECDSA. A quantum attacker who derives that key can sign withdrawals of everything deposited to any address.

## Evidence

- The [verified source](https://etherscan.io/address/0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c#code) recovers each withdrawal signature with ECDSA and compares it with the stored signer.
- updateAdminAddress replaces the signer; its caller role is held by a [3-of-4 Safe](https://etherscan.io/address/0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6).

## Reviewer notes

### Mechanism

withdraw (182) and withdrawNativeToToken (236) require _verify (356-360): an eth-signed hash recovered with OpenZeppelin ECDSA must return the stored admin. updateAdminAddress (262-266) needs the default admin role, held by a 3-of-4 Safe. Both withdrawals also need the bridge unpaused, which it is at the block; a withdrawal names its user and amount, with no cap. The last withdrawal was in 2023. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xb7519025a58d7046a8a0e38d99d525be0b657666
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x21e7841c33ce0ecb00c8a12051b3e384cdf3a2b6
- the verified source of 0xb7519025a58d7046a8a0e38d99d525be0b657666 can upgrade: _authorizeUpgrade in BridgeEth does not always revert
- Sourcify for 0x9bf2c76400ecbb22666e43ea2df1449d9690ee2c: verified, name ERC1967Proxy
- Sourcify for 0xb7519025a58d7046a8a0e38d99d525be0b657666: verified, name BridgeEth
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second signature being needed: one key's passes.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the signed path is open (not paused) and pays any user any amount; the Safe's upgrade is the fix, so MEDIUM stands.
