---
id: contract-9c8a18b5-owner-keys
format: 2
title: "Recovery wallet changes owner on its guardian's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged guardian key takes the wallet; the owner can withdraw its funds by a direct call."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x256feb745389575e7ac7d739fd61533e42402034"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the funds to a wallet whose owner and guardians use post-quantum signatures."
evidence_level: bytecode
checks:
- id: "ecrecover"
  bytecode: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile in the OpenZeppelin try-recover layout"
  for: [what, justification, action, notes]
- id: "complete-recovery"
  selector: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: "completeRecovery(bytes[])"
  says: "the code has completeRecovery(bytes[])"
  for: [what, justification, action, notes]
- id: "no-add-guardian"
  selector: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: "addGuardian(address)"
  absent: true
  says: "the code has no addGuardian(address), so no direct call adds a guardian"
  for: [what, notes]
- id: "no-set-guardians"
  selector: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: "setGuardians(address[],uint256)"
  absent: true
  says: "the code has no setGuardians(address[],uint256), so no direct call replaces the guardian set"
  for: [what, notes]
- id: "stranger-completes"
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  data: "0x2ef1f99b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412d69b1a8f86f0350a7cdf916339fcebac93a383c724a30602324fb09dece6aeb59bc87168e035381f2ef2edae8155dd05a24b380b160c82e6f3535ab22e99f9c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000dead1"
  override: {"0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000010000000000000001000000000000000000000000000000000000beef", "0x1eb00e85dc42fb194571950b089b1bd69ab1e8bd7497f343620c6b12dd75e59b": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "with a recovery open and test key 0x0376aac0 made a guardian, a stranger's completeRecovery with that key's ECDSA signature succeeds"
  for: [what, evidence-1, notes]
- id: "stranger-not-guardian"
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  data: "0x2ef1f99b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000412d69b1a8f86f0350a7cdf916339fcebac93a383c724a30602324fb09dece6aeb59bc87168e035381f2ef2edae8155dd05a24b380b160c82e6f3535ab22e99f9c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000dead1"
  override: {"0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000005": "0x000000010000000000000001000000000000000000000000000000000000beef"}}}
  reverts_with: "Invalid signatures"
  says: "the same call reverts with Invalid signatures when the signing key is not a guardian, so the recovered address is what counts"
  for: [what, evidence-1, notes]
- id: "guardian-count"
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: "guardianCount()(uint256)"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the wallet has one guardian at the block"
  for: [what, evidence-2]
- id: "guardian-0"
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: "guardians(uint256)(address)"
  args: ["0"]
  is: "0x0000000000000000000000000da6ca2131f76748fc3ea9e9738e432914f4f4dc"
  says: "the guardian is 0x0da6ca21"
  for: [evidence-2, notes]
- id: "guardian-eoa"
  code: "0x0da6ca2131f76748fc3ea9e9738e432914f4f4dc"
  is: "empty"
  says: "the guardian 0x0da6ca21 has no code: a plain account"
  for: [notes]
- id: "recovery-tx"
  tx: "0x276508b11c57c1a49161c440b49f7295bf41b49331a0e02dab7a30221ba00524"
  to: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  ok: true
  says: "a completeRecovery transaction to the wallet succeeded; its trace recovers the guardian 0x0da6ca21"
  for: [evidence-1]
- id: "start-guardian"
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: "startRecovery(address)()"
  args: ["0x000000000000000000000000000000000000bEEF"]
  from: "0x0da6ca2131f76748fc3ea9e9738e432914f4f4dc"
  is: "0x"
  says: "the guardian's account starts a recovery naming any new owner"
  for: [what, notes]
- id: "start-stranger"
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: "startRecovery(address)()"
  args: ["0x000000000000000000000000000000000000bEEF"]
  from: "0x00000000000000000000000000000000000dead1"
  reverts_with: "Not guardian"
  says: "another account cannot start a recovery"
  for: [what, notes]
- id: "owner-withdraws"
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: "withdrawAll(address)()"
  args: ["0x000000000000000000000000000000000000bEEF"]
  from: "0x256feb745389575e7ac7d739fd61533e42402034"
  is: "0x"
  says: "the owner's withdrawAll(address) to an address of its choice succeeds"
  for: [justification, action, notes]
- id: "stranger-withdraw"
  call: "0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491"
  fn: "withdrawAll(address)()"
  args: ["0x000000000000000000000000000000000000bEEF"]
  from: "0x00000000000000000000000000000000000dead1"
  reverts_with: "Not owner"
  says: "another account's withdrawAll(address) reverts with Not owner"
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show the guardian's signature completes a recovery, only the guardian starts one, and only the owner withdraws; MEDIUM fits the owner moving funds."
  claims: "3a62bb3e1b07807d99a3c6e7f5900c74d1f434a6afea07a55d8e27521144c084"
related:
- contract-9c8a18b5-rotate-signer-before-migrating
---

## What happens

This wallet gives itself a new owner when its guardians sign a recovery with ECDSA. It has one guardian. A quantum attacker who derives that key can start and complete a recovery and take everything the wallet holds.

## Evidence

- A [completed recovery](https://etherscan.io/tx/0x276508b11c57c1a49161c440b49f7295bf41b49331a0e02dab7a30221ba00524) carries the guardian's signature; the same call signed by a key that is not a guardian is refused.
- The wallet has one [guardian](https://etherscan.io/address/0x0da6ca2131f76748fc3ea9e9738e432914f4f4dc), an account with no code, and holds nothing.

## Reviewer notes

### Mechanism

Unverified code. completeRecovery(bytes[]) reads no msg.sender: it recovers each signature with ecrecover and counts only a guardian's, so the guardian's key completes a recovery that hands over the wallet. The guardian is a plain account. Only the guardian's account starts a recovery, and only the owner's calls withdrawAll(address). No function adds or replaces guardians. Rated MEDIUM (exposure rubric, step 3): the fix is the owner moving to a new wallet.

### Checks

- eth_getCode at block 26,700,000: 2,681 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x256feb745389575e7ac7d739fd61533e42402034
- Sourcify and Etherscan for 0x9c8a18b5cd9a802c22ba4bffdad7d557bfce4491: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the owner's key alone being the risk: the guardian's key takes over without it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed MEDIUM; evidence reworded to what the checks show.
