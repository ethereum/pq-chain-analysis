---
id: prismbridge-15da62ca-signer-key
format: 2
title: "Ethernal Elves bridge credits tokens on one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key credits tokens once the bridge reopens; nothing shows that no user waits to bring tokens back."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x15da62caae17bc3b526483897a14196c43377c72"
  name: "PrismBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x15da62caae17bc3b526483897a14196c43377c72#code
  proxy_of: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7779f54e74fd020f25679d9af568e5ca9eed7901"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep the bridge closed, or upgrade it to check a post-quantum signature first."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  file: "contracts/PrismBridge.sol"
  line: 179
  has: "address signer = ecrecover(_hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  file: "contracts/PrismBridge.sol"
  line: 180
  has: "return signer == validator;"
  says: "the recovered address must equal the stored validator"
  for:
  - evidence-1
  - what
- id: "validator"
  storage: "0x15da62caae17bc3b526483897a14196c43377c72"
  slot: "0x1"
  is: "0x0000000000000000000000005a5f094437df669a2ec79a99589bb0e7aa9c26bb"
  says: "the stored validator is 0x5a5f...26bb, not empty"
  for:
  - evidence-1
- id: "closed"
  call: "0x15da62caae17bc3b526483897a14196c43377c72"
  fn: "isBridgeOpen()(bool)"
  is: false
  says: "the bridge is closed at the block"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "not-auth"
  call: "0xa351b769a01b445c04aa1b8e6275e03ec05c1e75"
  fn: "auth(address)(bool)"
  args: ["0x15da62caae17bc3b526483897a14196c43377c72"]
  is: false
  says: "Elves does not authorize the bridge"
  for:
  - evidence-2
  - justification
  - action
- id: "path-tokens"
  source: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  file: "contracts/PrismBridge.sol"
  line: 105
  has: "require(_isSignedByValidator(encodeTokenForSignature("
  says: "transferTokensIn requires the validator's signature for each item"
  for:
  - what
- id: "admin"
  call: "0x15da62caae17bc3b526483897a14196c43377c72"
  fn: "admin()(address)"
  is: "0xe7af77629e7eced41c7b7490ca9c4788f7c385e5"
  says: "the bridge's admin at the block"
  for:
  - justification
  - action
- id: "team"
  source: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  file: "contracts/PrismBridge.sol"
  line: 12
  has: "The Ethernal Elves Gasles multichain bridge"
  says: "the verified source names the Ethernal Elves bridge"
  for:
  - notes
- id: "admin-eoa"
  code: "0xe7af77629e7eced41c7b7490ca9c4788f7c385e5"
  is: "empty"
  says: "the admin is an account without code"
  for:
  - notes
  - justification
- id: "admin-live"
  nonce: "0xe7af77629e7eced41c7b7490ca9c4788f7c385e5"
  min: 748
  says: "the admin account has sent 748 transactions"
  for:
  - notes
  - justification
- id: "validator-eoa"
  code: "0x5a5f094437df669a2ec79a99589bb0e7aa9c26bb"
  is: "empty"
  says: "the validator key's account has no code today"
  for:
  - notes
  - justification
- id: "elves-impl"
  storage: "0xa351b769a01b445c04aa1b8e6275e03ec05c1e75"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d51cd85504d2e9baa8c8c052d3c68535ab9a0b2e"
  says: "the Elves proxy runs implementation 0xd51c...0b2e"
  for:
  - notes
  - justification
- id: "no-setbal"
  selector: "0xd51cd85504d2e9baa8c8c052d3c68535ab9a0b2e"
  fn: "setAccountBalance(address,uint256,bool,uint256)"
  absent: true
  says: "the Elves implementation has no setAccountBalance, which transferTokensIn calls"
  for:
  - notes
  - justification
- id: "setbal-reverts"
  call: "0xa351b769a01b445c04aa1b8e6275e03ec05c1e75"
  fn: "setAccountBalance(address,uint256,bool,uint256)()"
  args: ["0x0000000000000000000000000000000000000001", 1, false, 0]
  from: "0x15da62caae17bc3b526483897a14196c43377c72"
  reverts: true
  says: "a credit call from the bridge to Elves reverts"
  for:
  - notes
  - justification
- id: "pa-owner"
  call: "0x7779f54e74fd020f25679d9af568e5ca9eed7901"
  fn: "owner()(address)"
  is: "0xe7af77629e7eced41c7b7490ca9c4788f7c385e5"
  says: "the ProxyAdmin is owned by the bridge's admin EOA"
  for:
  - notes
  - justification
- id: "waiting-read"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f0baaad0dbed19e4e348d6274daa06848970e996/closed-paths/README.md"
  says: "the record of its last use: 11 July 2022, a day before it closed"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the validator check compares ecrecover with the stored validator; the bridge is closed and Elves refuses its credits; the admin EOA could reopen both"
  claims: "ce7288ae791a46a3fae4b530381eaf47585ec90559e562389b92b65a62d99c64"
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the validator check compares ecrecover with the stored validator; the bridge is closed and Elves refuses its credits; the admin EOA could reopen both"
  claims: "ef5e6ae2842490c58f8e32d0f453cf3851d4b2625301e668a1ce90c609795a23"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: the closed bridge is the guard, but nothing shows nobody holds tokens on the other chain; the fix is the admin's upgrade of both proxies."
  claims: "4c2dfd7da16b446cafb92852323cd599ebe1344761836f475907827b2c59e452"
related:
- prismbridge-15da62ca-rotate-signer-before-migrating
---

## What happens

This bridge credits game tokens and Elves when one stored validator has signed the transfer with ECDSA. It is closed, and Elves no longer accepts its credits. If the admin reopens both, a quantum attacker who derives that key can credit itself tokens.

## Evidence

- [The validator check](https://etherscan.io/address/0x3e387f099a15ae749dc18ad2e1238a73c9289019#code) recovers each signature with ecrecover and accepts it only if it equals the stored validator.
- [The bridge](https://etherscan.io/address/0x15da62caae17bc3b526483897a14196c43377c72) is closed, and [Elves](https://etherscan.io/address/0xa351b769a01b445c04aa1b8e6275e03ec05c1e75#code) doesn't authorize it.

## Reviewer notes

### Mechanism

For each item they reject a signature byte string already used, then call _isSignedByValidator on an Ethereum signed-message hash of the item. _isSignedByValidator reads r, s and v from the bytes, calls ecrecover and returns signer == validator, where validator is a storage variable. setAddresses (onlyOwner: admin == msg.sender) writes both elves and validator; flipActiveStatus (onlyOwner) toggles isBridgeOpen. The proxy's ProxyAdmin 0x7779...7901 is owned by the same admin account, so the code can also be upgraded. Rated MEDIUM (exposure rubric, step 3) as if it were open (the census on #5908): it was last used in July 2022, and nothing shows whether anyone still holds game tokens on the other chain; none was found who does. A read of that chain that shows nobody left to bring tokens back would make it LOW. The fix is an upgrade by the admin to a post-quantum check. The path is closed at the block but can reopen: the bridge is closed and the Elves implementation lacks the functions it credits through, so a credit reverts. The admin, a key account with transactions, owns both proxies and could reopen both.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x3e387f099a15ae749dc18ad2e1238a73c9289019
- EIP-1967 admin slot at block 26,700,000: 0x7779f54e74fd020f25679d9af568e5ca9eed7901
- Sourcify for 0x15da62caae17bc3b526483897a14196c43377c72: verified, name TransparentUpgradeableProxy
- Sourcify for 0x3e387f099a15ae749dc18ad2e1238a73c9289019: verified, name PrismBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the open flag, the Elves side and the admin read at the block; LOW kept (exposure rubric, step 3: nothing can be credited through the check at the block).
- 2026-12-28: LOW to MEDIUM for #5908 (the census ruling on closed paths, 2026-12-28): nothing shows that no user is waiting; none was found who is.
