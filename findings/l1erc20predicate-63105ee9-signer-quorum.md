---
id: l1erc20predicate-63105ee9-signer-quorum
format: 2
title: "Token bridge pays withdrawals on forgeable validator ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys pay out the held tokens; an upgrade can change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9"
  name: "L1ERC20Predicate"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9#code
  proxy_of: "0xa8372d6ff00d48a25baa1af16d6a86c936708f4e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 37590
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures on withdrawals."
evidence_level: source
checks:
- id: "recover"
  source: "0xa8372d6ff00d48a25baa1af16d6a86c936708f4e"
  file: "contracts/bridge/v2/core/L1/predicates/L1ERC20Predicate.sol"
  lines: [180, 182]
  has: "address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);"
  says: "each signature is recovered with ECDSA, must equal the listed validator and be valid in the registry"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "power"
  source: "0xa8372d6ff00d48a25baa1af16d6a86c936708f4e"
  file: "contracts/bridge/v2/core/L1/predicates/L1ERC20Predicate.sol"
  lines: [189, 198]
  has: "require(cumulativePower >= _powerThreshold"
  says: "the signers' summed power must reach the threshold"
  for:
  - what
  - evidence-1
- id: "deposit"
  source: "0xa8372d6ff00d48a25baa1af16d6a86c936708f4e"
  file: "contracts/bridge/v2/core/L1/predicates/L1ERC20Predicate.sol"
  line: 161
  has: "IERC20(_l1Token).safeTransferFrom(_from, address(this), _amount);"
  says: "deposits are users' tokens held by the bridge"
  for:
  - what
  - whose
- id: "registry"
  call: "0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9"
  fn: "bridgeRegistry()(address)"
  is: "0x624631881655a310adcf0d1336658cc977609b72"
  says: "the bridge reads validators from this registry"
  for:
  - what
  - evidence-2
- id: "threshold"
  call: "0x624631881655a310adcf0d1336658cc977609b72"
  fn: "consensusPowerThreshold()(uint256)"
  is: "80"
  says: "the power threshold is 80"
  for:
  - what
  - evidence-2
- id: "validators"
  call: "0x624631881655a310adcf0d1336658cc977609b72"
  fn: "getValidators()((address,uint256)[])"
  is: [["0x12ece4aa73ee8ea958be327dae41dd785c997118", 40], ["0x6f933814903561f79137099587737dfb24c6e86d", 20], ["0xb44c32dd1ec374224eed43fd827ebe64db16b0df", 20], ["0xab0ddc4b1fc1f24d4f7f67ab87b5dd8e5e0c5ac9", 40], ["0xc8225ca10f570d4d7ad6cdb6f0bfeb683dc7c938", 40]]
  says: "five validators hold 160 power"
  for:
  - what
  - evidence-2
  - justification
- id: "multisig"
  call: "0x624631881655a310adcf0d1336658cc977609b72"
  fn: "getMultisig()(address)"
  is: "0x3345702fea1669efa1e085610a62f89d159bc0c8"
  says: "the bridge multisig"
  for:
  - evidence-3
- id: "rotate-refused"
  call: "0x624631881655a310adcf0d1336658cc977609b72"
  data: "0x761c91c100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000012ece4aa73ee8ea958be327dae41dd785c99711800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000028"
  reverts_with: "Multisig required"
  says: "modifyValidators refuses any sender but the multisig"
  for:
  - evidence-3
- id: "rotate-ok"
  call: "0x624631881655a310adcf0d1336658cc977609b72"
  data: "0x761c91c100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000012ece4aa73ee8ea958be327dae41dd785c99711800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000028"
  from: "0x3345702fea1669efa1e085610a62f89d159bc0c8"
  is: "0x"
  says: "the multisig can modify the validator set"
  for:
  - evidence-3
- id: "paused"
  call: "0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9"
  fn: "isPaused()(bool)"
  is: "false"
  says: "withdrawals are not paused"
  for:
  - notes
- id: "up-ok"
  call: "0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9"
  data: "0x3659cfe6000000000000000000000000a8372d6ff00d48a25baa1af16d6a86c936708f4e"
  from: "0x3345702fea1669efa1e085610a62f89d159bc0c8"
  is: "0x"
  says: "the bridge's multisig can upgrade the contract at the block"
  for:
  - justification
  - action
- id: "up-other"
  call: "0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9"
  data: "0x3659cfe6000000000000000000000000a8372d6ff00d48a25baa1af16d6a86c936708f4e"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: syncWithdraw sums the ECDSA-recovered validators' power against the threshold of 80 of 160, withdrawals are not paused, and only the multisig upgrades"
  claims: "1c3b1d0277a2f7627ff065b42cdac2066c5a09478d8d982596d8c9cd0179e815"
related:
- l1erc20predicate-63105ee9-rotate-signer-before-migrating
---

## What happens

This bridge holds users' tokens. It pays a withdrawal that validators with at least 80 of 160 voting power sign with ECDSA. A quantum attacker who derives enough of the five validators' keys can sign withdrawals of the tokens to any address.

## Evidence

- [syncWithdraw](https://etherscan.io/address/0xa8372d6ff00d48a25baa1af16d6a86c936708f4e#code) recovers each signature with ECDSA and adds up the validators' power until it reaches the threshold.
- The [registry](https://etherscan.io/address/0x624631881655a310adcf0d1336658cc977609b72) lists five validators with 160 power and a threshold of 80.
- The bridge's [multisig](https://etherscan.io/address/0x3345702fea1669efa1e085610a62f89d159bc0c8) can replace validators, who still sign with ECDSA.

## Reviewer notes

### Mechanism

syncWithdraw (lines 72-102) hashes the order with the chain id and calls _checkValidatorSignatures (169-200): ECDSA.recover, equality with the listed validator, registry membership, then the power sum against consensusPowerThreshold. It then transfers the token to the recipient. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 190 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa8372d6ff00d48a25baa1af16d6a86c936708f4e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xa8372d6ff00d48a25baa1af16d6a86c936708f4e can upgrade: _authorizeUpgrade in L1ERC20Predicate does not always revert
- Sourcify for 0x63105ee97bfb22dfe23033b3b14a4f8fed121ee9: verified, name PredicateProxy
- Sourcify for 0xa8372d6ff00d48a25baa1af16d6a86c936708f4e: verified, name L1ERC20Predicate
- value at block 26,700,000: 0.00 ETH + 8 priced tokens = $37,590
- Ruled out: a pause in force: isPaused() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: the multisig upgrades the predicate).
