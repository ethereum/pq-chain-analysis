---
id: stealthintentaccountv2-728cb79a-7702-own-key-only
format: 2
title: StealthIntentAccountV2 account's signed intents stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x728cb79a0505b766d26f40e087deffe1bb3e4698"
  name: "StealthIntentAccountV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8ec40fbf614141e8f914f95a4580aa9e61706fda#code
  proxy_of:
  copies: 1
  family: '0x6ede18b3fc094a41e7c8db3f5c634d9e252e1acb01c0cbc207a1c28d08e7cd18'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x728cb79a0505b766d26f40e087deffe1bb3e4698'
  is: delegation
  target: '0x8ec40fbf614141e8f914f95a4580aa9e61706fda'
  says: the account's code is an EIP-7702 delegation to 0x8ec40fbf
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x728cb79a0505b766d26f40e087deffe1bb3e4698'
  is: 13
  says: the account's nonce is 13
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x728cb79a0505b766d26f40e087deffe1bb3e4698'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: name
  source: '0x8ec40fbf614141e8f914f95a4580aa9e61706fda'
  file: StealthIntentAccountV2.sol
  line: 14
  has: 'contract StealthIntentAccountV2 is ReentrancyGuardTransient {'
  says: the verified logic is StealthIntentAccountV2
  for:
  - name
  - what

- id: own1
  source: '0x8ec40fbf614141e8f914f95a4580aa9e61706fda'
  file: StealthIntentAccountV2.sol
  line: 161
  has: 'if (ECDSA.tryRecoverCalldata(intentDigest(intent), signature) != address(this)) revert BadSignature();'
  says: an intent runs only on a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - action

- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; the own checks show every signed path of the verified logic compares the recovered signer with the account itself; no stored key"
  claims: "9c2c2920273196dbcb31240a25dc5a2b441e79447d62bcda4ed011e1ff80b40a"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires ECDSA.tryRecoverCalldata(intentDigest, signature) == address(this); no owner or stored key in the verified source"
  claims: "f4752d8815ebc5cab4854457dd6224d4417ccfd39e7318490710005bdeaa23d1"
related: []
---

## What happens

This account runs StealthIntentAccountV2 through an EIP-7702 delegation, which keeps working. Its intents, relayed by anyone for a fee, run only on a signature by the account's own key. As real code that key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x8ec40fbf614141e8f914f95a4580aa9e61706fda#code) runs an intent only when its signature recovers to the account itself.
- It keeps [no other key](https://etherscan.io/address/0x8ec40fbf614141e8f914f95a4580aa9e61706fda#code): the relayer only submits and is paid a fee.
- The [account](https://etherscan.io/address/0x728cb79a0505b766d26f40e087deffe1bb3e4698) delegates to this logic, has nonce 13 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to StealthIntentAccountV2 (verified, immutable registry). execute(intent, feeAmount, signature) recovers the EIP-712 intent digest and requires the account itself (line 161), checks the calls against the registry's allowlist, runs them and pays the caller's fee. Callbacks are accepted only from the active call target during execution. No owner or stored key exists. As real code the account's key would recover nothing, and EIP-3607 stops the account sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x8ec40fbf614141e8f914f95a4580aa9e61706fda)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x728cb79a0505b766d26f40e087deffe1bb3e4698: not verified
- Sourcify/Blockscout for 0x8ec40fbf614141e8f914f95a4580aa9e61706fda: verified, name StealthIntentAccountV2
- value at block 26,590,000: 0.00 ETH + 1 priced token = $0
- Delegated accounts: 1 accounts delegated to 0x8ec40fbf at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this is the one holding the most ETH (XATU balance diffs), value at block 26,590,000: 0.00 ETH + 1 priced token = $0.
- Ruled out: the delegate's own address as the row's subject: it is a contract nothing uses as an account; the delegated accounts are the addresses in use.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
