---
id: bridgevault-e6d64e6d-signer-quorum
format: 2
title: "Bridge vault pays withdrawals on two of five operators' forgeable keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pay out what it holds; the owner can upgrade the vault."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f"
  name: "BridgeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f#code
  proxy_of: "0xa626ae844aaf91e9b299fa55270d1dceb82b9300"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3"
value:
  usd: 200
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to check post-quantum operator signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xa626ae844aaf91e9b299fa55270d1dceb82b9300"
  file: "src/BridgeVault.sol"
  line: 328
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "each withdrawal signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action, notes]
- id: "paused"
  call: "0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f"
  fn: "paused()(bool)"
  is: false
  says: "the vault is not paused"
  for: [what, notes]
- id: "thr"
  call: "0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f"
  fn: "threshold()(uint8)"
  is: 2
  says: "two operator signatures are required"
  for: [what, notes]
- id: "opn"
  call: "0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f"
  fn: "operatorCount()(uint256)"
  is: 5
  says: "five operators are registered"
  for: [what, notes]
- id: "recent"
  tx: "0xa4163d508910891021676ff47dd3f722668ab44102f7a9899a583da2a4e139e9"
  to: "0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f"
  ok: true
  says: "a signed withdrawal succeeded in block 26,348,874"
  for: [evidence-2, notes]
- id: "do-upgrade"
  call: "0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f"
  data: "0x4f1ef286000000000000000000000000a626ae844aaf91e9b299fa55270d1dceb82b930000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3"
  is: "0x"
  says: "an upgrade passes when 0x39b8…6fb3 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f"
  data: "0x4f1ef286000000000000000000000000a626ae844aaf91e9b299fa55270d1dceb82b930000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "name"
  source: "0xa626ae844aaf91e9b299fa55270d1dceb82b9300"
  file: "src/BridgeVault.sol"
  line: 25
  has: "contract BridgeVault"
  says: "the code behind the proxy is the contract BridgeVault"
  for: [name, notes]
- id: "impl"
  storage: "0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xa626ae844aaf91e9b299fa55270d1dceb82b9300"
  says: "the proxy's implementation slot names the BridgeVault code"
  for: [proxy_of, notes]
- id: "owner"
  call: "0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f"
  fn: "owner()(address)"
  is: "0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3"
  says: "the owner read through the proxy"
  for: [admin, upgradeable, notes]
- id: "upg"
  source: "0xa626ae844aaf91e9b299fa55270d1dceb82b9300"
  file: "src/BridgeVault.sol"
  line: 308
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: "the owner can upgrade the implementation"
  for: [upgradeable, notes]
- id: "recipient-guard"
  source: "0xa626ae844aaf91e9b299fa55270d1dceb82b9300"
  file: "src/BridgeVault.sol"
  line: 172
  has: "require(recipient == msg.sender || isOperator[msg.sender], \"RECIPIENT_MISMATCH\");"
  says: "a withdrawal pays only the caller or an operator"
  for: [what, justification, notes]
- id: "processed"
  source: "0xa626ae844aaf91e9b299fa55270d1dceb82b9300"
  file: "src/BridgeVault.sol"
  line: 174
  has: "require(!processedBurns[burnHash], \"BURN_ALREADY_PROCESSED\");"
  says: "a burn hash is paid once"
  for: [what, notes]
- id: "deposit"
  source: "0xa626ae844aaf91e9b299fa55270d1dceb82b9300"
  file: "src/BridgeVault.sol"
  line: 126
  has: "IERC20(token).transferFrom(msg.sender, address(this), amount),"
  says: "deposits pull the sender's tokens into the vault"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: recipient and deposit guards read; $200 USDC in the vault, whose users."
  claims: "3753232e6654c1415af235f69eca9a3178a0f25d8c008e3247a75795d9de861d"
related:
- bridgevault-e6d64e6d-rotate-signer-before-migrating
---

## What happens

This vault holds bridged funds and pays a withdrawal when two of its five operators sign with ECDSA. A quantum attacker who derives two of those keys can sign withdrawals of everything to a recipient it controls.

## Evidence

- [claimWithdrawal](https://etherscan.io/address/0xa626ae844aaf91e9b299fa55270d1dceb82b9300#code) recovers each signature with ecrecover and requires a registered operator.
- [A signed withdrawal](https://etherscan.io/tx/0xa4163d508910891021676ff47dd3f722668ab44102f7a9899a583da2a4e139e9) went through in November 2026.

## Reviewer notes

### Mechanism

claimWithdrawal (BridgeVault 164-175) takes a burn hash, a recipient, an amount, a token and signatures, recovers each with ecrecover (328), requires registered operators and threshold() of them (2), and pays only msg.sender or an operator; an unprocessed burn hash is required. The owner replaces operators (241-258) and authorises upgrades (308). The signed path is live: the vault is not paused and two of five operators are registered. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 130 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa626ae844aaf91e9b299fa55270d1dceb82b9300
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3
- the verified source of 0xa626ae844aaf91e9b299fa55270d1dceb82b9300 can upgrade: _authorizeUpgrade in BridgeVault does not always revert
- Sourcify for 0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f: verified, name ERC1967Proxy
- Sourcify for 0xa626ae844aaf91e9b299fa55270d1dceb82b9300: verified, name BridgeVault
- value at block 26,700,000: 0.00 ETH + 1 priced token = $200
- Ruled out: one signature being enough: threshold() is 2.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; whose set to users and the withdrawal recipient guard corrected.
