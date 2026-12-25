---
id: contract-cfd4b4bc-signer-key
format: 2
title: "Ankr's POL pool can price unstaking on a forgeable signature"
status: confirmed
severity: LOW
justification: "The notary is a Safe now; if a key is named again, forging it only lowers the caller's own fee."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89#code
  proxy_of: "0x002b1e30dd6bc8a50481954639f6410fba14cda0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x105dde3c9d87bd4c600c20afa0e39ea77aab0548"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the notary off ECDSA keys, or check fee quotes with a post-quantum signature."
evidence_level: source
checks:
- id: "execfalse"
  call: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  fn: "_checkUnstakeAnkrFeeSignature(uint256,uint256,address,bytes)(bool)"
  args: ["1", "26439000", "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0xff2de98f25fc7443161f38f38b0bebf094baf59092ad3ac1f89b384adc426bb868fa85cd89aee8774ab3e2d0ee4324cc0b0a7fa24487303e946f6a57c3d1b7751c"]
  is: false
  says: "a valid signature by another account fails: the check compares against the stored key"
  for: [what, evidence-1, notes]
- id: "execmatch"
  call: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  fn: "_checkUnstakeAnkrFeeSignature(uint256,uint256,address,bytes)(bool)"
  args: ["1", "26439000", "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0xff2de98f25fc7443161f38f38b0bebf094baf59092ad3ac1f89b384adc426bb868fa85cd89aee8774ab3e2d0ee4324cc0b0a7fa24487303e946f6a57c3d1b7751c"]
  override: {"0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89": {"stateDiff": {"0x00000000000000000000000000000000000000000000000000000000000000cc": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}
  is: true
  says: "with the stored key replaced by the signer's address in a simulation, the check passes: the signed path is live at the block"
  for: [what, evidence-1, justification, action, notes]
- id: "owner"
  call: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  fn: "owner()(address)"
  is: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  says: "the pool's owner, which alone can call setNotary"
  for: [evidence-2]
- id: "notary-now"
  storage: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  slot: "0xcc"
  is: "0x000000000000000000000000a3464e1b86ee6941a600f9f69c61a47322af918f"
  says: "the stored notary is the owner Safe at the block"
  for: [what, evidence-2, justification, notes]
- id: "notary-code"
  code: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  is: "contract"
  says: "the notary is a contract, not a key"
  for: [what, evidence-2, justification, notes]
- id: "name-key"
  call: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  data: "0xa394a0e60000000000000000000000000000000000000000000000000000000000000001"
  from: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  is: "0x"
  says: "the owner can name a key as notary again"
  for: [what, evidence-2, notes]
- id: "name-key-other"
  call: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  data: "0xa394a0e60000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [what, evidence-2, notes]
- id: "proxy-admin"
  storage: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000105dde3c9d87bd4c600c20afa0e39ea77aab0548"
  says: "the proxy's admin contract is 0x105d…0548"
  for: [justification, action]
- id: "upgrader"
  call: "0x105dde3c9d87bd4c600c20afa0e39ea77aab0548"
  fn: "owner()(address)"
  is: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  says: "the admin contract's owner is 0xa346…918f"
  for: [justification, action]
- id: "do-upgrade"
  call: "0x105dde3c9d87bd4c600c20afa0e39ea77aab0548"
  data: "0x99a88ec4000000000000000000000000cfd4b4bc15c8bf0fd820b0d4558c725727b3ce89000000000000000000000000002b1e30dd6bc8a50481954639f6410fba14cda0"
  from: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xa346…918f calls the admin contract"
  for: [justification, action]
- id: "do-upgrade-other"
  call: "0x105dde3c9d87bd4c600c20afa0e39ea77aab0548"
  data: "0x99a88ec4000000000000000000000000cfd4b4bc15c8bf0fd820b0d4558c725727b3ce89000000000000000000000000002b1e30dd6bc8a50481954639f6410fba14cda0"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action]
- id: "feebranch"
  source: "0x82af704a46d358b979f64b2e43823097312adf3d"
  file: "contracts/upgrades/PolygonPool_R8.sol"
  lines: [333, 339]
  has: "PolygonPool: invalid unstake fee signature"
  says: "a token-fee unstake reverts unless that check passes, then takes the fee from the staker's Ankr token balance"
  for: [whose, notes]
- id: "polbal"
  call: "0x455e53cbb86018ac2b8092fdcd39d8444affc3f6"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"]
  is: 7303468750000000000
  says: "the pool holds 7.3 POL at the block"
  for: [whose]
- id: "pendstakes"
  call: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  fn: "getPendingStakes()(address[],uint256[])"
  is: [["0x4fac1acb3b89406aa07891507ab0111cf2a54e9f", "0x9a980e22322bd938d95993a2f04e5db6e2aae746"], [6198000000000000000, 1105468750000000000]]
  says: "the two stakes still pending are 6.198 and 1.105 POL, which sum to the balance"
  for: [whose]
- id: "upgraded"
  logs: "0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89"
  topic: "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b"
  topics: ["0x000000000000000000000000002b1e30dd6bc8a50481954639f6410fba14cda0"]
  from: 26684844
  to: 26684844
  count: 1
  says: "the pool's implementation was replaced with the current one in block 26,684,844"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: with a test key set as notary its fee quote passes (execmatch); the notary is now the owner Safe, a contract (notary-code), so the path is shut; the fee comes from the staker's own balance"
  claims: "a4dcff6b56f8b9c2e0427cf9fb2b9b54d37c30ab2f381f08ffb306769a31a521"
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: with a test key set as notary its fee quote passes (execmatch); the notary is now the owner Safe, a contract, so the path is shut; the implementation changed in block 26,684,844 (upgraded); the fee is the staker's own"
  claims: "7d5738b4e17fc0414d624f0dcb29bb5be6c32543bcb64b3dc682ac83b21557a6"
related:
- polygonpool-r8-cfd4b4bc-rotate-signer-before-migrating
---

## What happens

This staking pool can take an unstake fee at a price its notary signs with ECDSA. The notary is now the owner Safe, which has no key, so that path is shut until the owner names a key again. Forging one would then only lower a staker's own fee.

## Evidence

- The [fee check](https://etherscan.io/address/0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89#code) recovers the quote's signer with ECDSA: with the stored notary set to a test key, that key's quote passes.
- The [notary](https://etherscan.io/address/0xa3464e1b86ee6941a600f9f69c61a47322af918f) is the owner Safe; the owner can call setNotary.

## Reviewer notes

### Mechanism

_collectFee, behind the unstake functions, takes the ETH fee without a signature, or an Ankr-token fee at a price that _checkUnstakeAnkrFeeSignature passes: ECDSA recovery over the chain, the pool, the fee, the block and the staker must return the stored notary. The team replaced the implementation in block 26,684,844 with one that isn't verified; this check still answers through the pool. The notary is now the owner Safe, and no signature recovers to a contract's address. setNotary, the owner's, can name a key again. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x002b1e30dd6bc8a50481954639f6410fba14cda0
- EIP-1967 admin slot at block 26,700,000: 0x105dde3c9d87bd4c600c20afa0e39ea77aab0548
- Sourcify for 0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0x002b1e30dd6bc8a50481954639f6410fba14cda0: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a forged quote passing today: the notary is a contract.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the notary is a Safe, so the signed fee path is shut, and the fee is the staker's own; LOW stands.
