---
id: morpholiquidationvault-ac3722e4-rotate-signer-before-migrating
format: 2
title: Optimex liquidation vault stops if its agent key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an agent account takes real code; the protocol's admin Safe can grant the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac3722e4b8e876371e5985d3235da84d7648004a'
  name: MorphoLiquidationVault
  project: optimex
  code: verified
  code_url: https://etherscan.io/address/0xac3722e4b8e876371e5985d3235da84d7648004a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the liquidator agent role to a new key and revoke the old one before moving an agent account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xac3722e4b8e876371e5985d3235da84d7648004a'
  file: contracts/MorphoLiquidationVault.sol
  line: 70
  has: signer = digestHash.recover(signature);
  says: the signer is recovered with ECDSA from the EIP-712 digest
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xac3722e4b8e876371e5985d3235da84d7648004a'
  file: contracts/MorphoLiquidationVault.sol
  line: 59
  has: require(_isAuthorized(_AGENT, signer), ErrorLib.Unauthorized(signer));
  says: the recovered signer must hold the agent role
  for:
  - evidence-1
  - justification
  - what
- id: batch
  source: '0xac3722e4b8e876371e5985d3235da84d7648004a'
  file: contracts/MorphoLiquidationVault.sol
  line: 61
  has: _handleMessage(message);
  says: after the check the vault runs the batch of calls
  for:
  - evidence-1
  - what
- id: team
  source: '0xac3722e4b8e876371e5985d3235da84d7648004a'
  file: contracts/MorphoLiquidationVault.sol
  line: 16
  has: '@author Optimex Protocol'
  says: the verified source names Optimex Protocol as author
  for:
  - project
- id: agent1
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd55b048ca41e0bee5bc7d59750b85310ddeabe770fbf0f13b0ed7032c7bc23fa'
  - '0x50f3f19db2e5976fa8a61a3f0d0310fd70463c09'
  is: true
  says: the signer recovered in past calls holds the agent role
  for:
  - what
- id: agent2
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd55b048ca41e0bee5bc7d59750b85310ddeabe770fbf0f13b0ed7032c7bc23fa'
  - '0xb0592f5dc91b675e1158980876be9243dceb3a7e'
  is: true
  says: a second recovered signer holds the agent role
  for:
  - notes
- id: agentcode
  code: '0x50f3f19db2e5976fa8a61a3f0d0310fd70463c09'
  is: empty
  says: the main agent account has no code at the block
  for:
  - what
- id: protocol
  call: '0xac3722e4b8e876371e5985d3235da84d7648004a'
  fn: getProtocol()(address)
  is: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  says: the protocol contract the vault asks about roles
  for:
  - notes
- id: roleadmin
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xd55b048ca41e0bee5bc7d59750b85310ddeabe770fbf0f13b0ed7032c7bc23fa'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the agent role is administered by the default admin role
  for:
  - action
  - justification
- id: safeadmin
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  is: true
  says: the protocol owner Safe holds the default admin role
  for:
  - action
  - justification
- id: owner
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: owner()(address)
  is: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  says: the protocol owner is the Safe
  for:
  - notes
- id: threshold
  call: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs 2 signatures and is live
  for:
  - notes
- id: grant
  selector: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: grantRole(bytes32,address)
  says: the protocol contract has grantRole
  for:
  - action
- id: revoke
  selector: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: revokeRole(bytes32,address)
  says: the protocol contract has revokeRole
  for:
  - action
- id: tx1
  tx: '0x18cc3bb4f44dfc2f0aa8ff77d30ec77f8e6c0c40269085eba729504938861c89'
  to: '0xac3722e4b8e876371e5985d3235da84d7648004a'
  ok: true
  says: a past handleMessage call to the vault succeeded
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xac3722e4b8e876371e5985d3235da84d7648004a'
  is: 1167545
  says: the vault holds 1.17 USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac3722e4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): MorphoLiquidationVault runs a batch only on an ECDSA signature
    from a MORPHO_LIQUIDATOR_AGENT key; the role''s admin, a live 2-of-3 Safe, can grant it to a new key. Holds
    1.17 USDC; whose left open. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; a role-gated ECDSA signer that a live admin can replace: a PQ-17 notice at INFORMATIONAL."
  claims: "bdfd7267fba6e8c37b1aaee49d298843dcc9bb1c9e96b22068101bd551a7151f"
related: []
---

## What happens

Optimex's Morpho liquidation vault runs a batch of calls only when an ECDSA signature recovers an address holding the protocol's liquidator agent role. If an agent account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [handleMessage](https://etherscan.io/address/0xac3722e4b8e876371e5985d3235da84d7648004a#code) recovers the signer with ECDSA and requires the MORPHO_LIQUIDATOR_AGENT role before it runs the calls.
- [A past handleMessage call](https://etherscan.io/tx/0x18cc3bb4f44dfc2f0aa8ff77d30ec77f8e6c0c40269085eba729504938861c89) succeeded on an agent signature.

## Reviewer notes

### Mechanism

handleMessage (MorphoLiquidationVault.sol lines 47-62) checks the deadline, hashes (msg.sender, deadline, message), recovers the EIP-712 digest with OpenZeppelin ECDSA (line 70) and requires _isAuthorized(_AGENT, signer) (line 59), which asks the stored protocol contract hasRole(MORPHO_LIQUIDATOR_AGENT, signer) (OptimexAdminGuard lines 130-135). It then decodes and runs an arbitrary batch of calls with value (Connector lines 213-222). At the block the protocol is 0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6; both addresses recovered in past calls (0x50f3...3c09 and 0xb059...3a7e) hold the agent role and have no code. The role's admin role is 0x00, held by the protocol owner, a Safe 1.4.1 with threshold 2 of 3, whose code has grantRole and revokeRole. The protocol owner can also replace the protocol contract with setProtocol (lines 122-128).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an agent with real code: handleMessage has none (lines 47-71).
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA through staticcall with all gas.
- Ruled out: an exit that skips the signature: the vault's own functions are handleMessage, setProtocol and getters; setProtocol is owner-only and moves no funds, but a new protocol decides who counts as agent.
- Ruled out: holdings: the vault holds 1.17 USDC and no ETH at the block; other unpriced tokens were not listed, so the card does not say it holds nothing.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
