---
id: privatevaultautomator-0fb6e8ec-signed-shortcut-lost
format: 2
title: Vault owners whose accounts take real code lose signed automation orders
status: confirmed
severity: INFORMATIONAL
justification: Works until a vault owner moves to real code; that owner then loses automation but still calls the
  vault directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089'
  name: PrivateVaultAutomator
  code: verified
  code_url: https://etherscan.io/address/0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3726
impact: liveness
action: Ask vault owners to call their vault directly before their account takes real code, or accept ERC-1271 approvals
  from them.
evidence_level: source
checks:
- id: order-role
  source: '0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089'
  file: contracts/private-vault/core/PrivateVaultAutomator.sol
  line: 66
  has: external onlyRole(OPERATOR_ROLE_HASH) whenNotPaused
  says: only an operator runs a user order, while the contract is not paused
  for:
  - what
- id: order-owner
  source: '0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089'
  file: contracts/private-vault/core/PrivateVaultAutomator.sol
  lines:
  - 67
  - 68
  has: _validateOrder(abiEncodedUserOrder, orderSignature, vault.vaultOwner());
  says: the order is checked against the vault owner, then the vault's multicall runs
  for:
  - evidence-1
  - what
  - whose
- id: order-cmp
  source: '0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089'
  file: contracts/private-vault/core/PrivateVaultAutomator.sol
  lines:
  - 92
  - 93
  has: require(userAddress == actor, InvalidSignature());
  says: the recovered order signer must equal the vault owner
  for:
  - evidence-1
  - justification
  - what
- id: allow-cmp
  source: '0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089'
  file: contracts/private-vault/core/PrivateVaultAutomator.sol
  lines:
  - 82
  - 83
  has: require(actor == IPrivateVault(vault).vaultOwner(), InvalidSignature());
  says: a signed agent allowance must also recover to the vault owner
  for:
  - evidence-2
  - what
- id: recover
  source: '0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089'
  file: contracts/private-vault/core/CustomEIP712.sol
  lines:
  - 24
  - 32
  has: return ECDSA.recover(digest, signature);
  says: orders and allowances are recovered with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: paused
  call: '0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the automator is not paused at the block
  for:
  - notes
- id: tx-order
  tx: '0xd68df703826129327d463de35743d067fbe02c8c72cb9647bc54bfa33fee5831'
  to: '0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089'
  ok: true
  says: an operator ran a multicall on vault 0x2886f5a5 under a signed agent allowance successfully
  for:
  - evidence-2
- id: vault-owner
  call: '0x2886f5a53d6d1e4e2bc3f2b2fb2e05a5a8315caf'
  fn: vaultOwner()(address)
  args: []
  is: '0x3372c9cf2a099928c3d22f7996eb635f7c8d759e'
  says: the example vault belongs to the user who signed its order
  for:
  - evidence-2
  - whose
- id: direct-owner
  call: '0x2886f5a53d6d1e4e2bc3f2b2fb2e05a5a8315caf'
  data: '0x94c4d556000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3372c9cf2a099928c3d22f7996eb635f7c8d759e'
  is: 0x
  says: the vault owner may call the vault's multicall directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x2886f5a53d6d1e4e2bc3f2b2fb2e05a5a8315caf'
  data: '0x94c4d556000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: an unrelated caller is refused, so the direct call is an owner's right
  for:
  - what
- id: sel-allow
  selector: '0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089'
  fn: executeMulticallWithAgentAllowance(address,address[],uint256[],bytes[],uint8[],bytes,bytes)
  says: 0x9d83fd7f, the example transaction's selector, is executeMulticallWithAgentAllowance
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0fb6e8ec, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the linked tx calls executeMulticallWithAgentAllowance (0x9d83fd7f), not a user order;
    the bullet should say an operator ran a multicall under an agent allowance signed by the vault''s owner (the
    card was edited after this answer)'
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x0fb6e8ec is a PrivateVaultAutomator (verified): operators run vault multicalls on the vault
    owner''s ECDSA-signed order or agent allowance, with no ERC-1271 path (SignatureChecker is imported but unused),
    so an owner whose account takes real code loses that automation; it can still call the vault directly. PQ-19,
    INFORMATIONAL (re-rated from LOW). Refuter''s one objection held and was corrected: the linked transaction runs
    an agent allowance, not an order.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: both execute paths recover ECDSA only to vault.vaultOwner() (CustomEIP712.sol:26, automator lines 82-93) with no ERC-1271 call, and the owner's direct multicall succeeds (direct-owner)"
  claims: "f7cf28a2477aac3031efed2b945c1a0789f6186d7e6a372d0b2bc10e500ff031"
related: []
---

## What happens

Operators of this automator run a multicall on a user's vault when the vault owner signed an order or allowance with ECDSA. An owner whose account takes real code stops passing that check; an EIP-7702 delegation keeps working. The owner can still call the vault directly.

## Evidence

- [executeMulticallWithUserOrder](https://etherscan.io/address/0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089#code) requires the order's ECDSA signer to equal the vault's owner.
- An operator [ran a multicall](https://etherscan.io/tx/0xd68df703826129327d463de35743d067fbe02c8c72cb9647bc54bfa33fee5831) under an agent allowance signed by its vault's owner, who can also call that vault directly.

## Reviewer notes

### Mechanism

executeMulticallWithUserOrder (lines 58-69) is restricted to OPERATOR_ROLE and whenNotPaused; it calls _validateOrder with vault.vaultOwner(), which recovers the EIP-712 order digest with ECDSA.recover (CustomEIP712 line 26) and requires the result to equal the owner (line 93). executeMulticallWithAgentAllowance (lines 37-48) does the same with an AgentAllowance (line 83). On success the automator calls vault.multicall. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so both paths revert for that owner. cancelOrder (line 100-104) also requires ECDSA.recover == msg.sender. The example vault 0x2886f5a5 (an EIP-1167 clone) accepts multicall from its owner directly and refuses an unrelated caller with Unauthorized (0x82b42900).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: SignatureChecker is imported but never called; both order paths use ECDSA.recover only (CustomEIP712 lines 24-32).
- Ruled out: a pause or closed path: paused() is false at the block and the operator that sent the example order still holds OPERATOR_ROLE.
- Ruled out: a break with nobody migrating: the study's replay of the example order succeeds under EIP-8151 alone and with a delegation at the signer; it fails only with real code at the signer. The replay is not cited because the multicall's other steps were not read.
- Ruled out: the vault's own code: its source is not in the dossier; the direct call was shown only with an empty multicall, so per-target restrictions inside the vault apply to both paths alike and were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
