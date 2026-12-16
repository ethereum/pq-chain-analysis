---
id: openfortpaymasterv2-51032c84-paymaster-signer
format: 2
title: Openfort paymaster's gas deposit open to a quantum-forged owner signature
status: confirmed
severity: MEDIUM
justification: The owner's exposed ECDSA key signs sponsorships, and only a new deployment can change that, so MEDIUM.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26632000
contract:
  address: "0x51032c841e823bb487c33c9f1773b18c8d0e5209"
  name: "OpenfortPaymasterV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51032c841e823bb487c33c9f1773b18c8d0e5209#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a paymaster that verifies sponsorship with a post-quantum scheme, and move the deposit to it.
evidence_level: source
checks:
- id: recover
  source: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  file: 'contracts/paymaster/OpenfortPaymasterV2.sol'
  line: 122
  has: 'if (owner() != ECDSA.recover(hash, signature)) {'
  says: 'an operation is sponsored only if ECDSA recovers the owner from the paymaster signature'
  for: [what, evidence-1, justification]
- id: no-upgrade
  selector: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: 'upgradeTo(address)'
  absent: true
  says: 'the code has no upgrade function'
  for: [justification, action]
- id: no-1271
  selector: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: 'the code never asks a contract signer through ERC-1271'
  for: [evidence-2, justification]
- id: owner
  call: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: 'owner()(address)'
  is: '0xb25fE9d3e04fD2403bB3c31c76a8F8dc59ac7832'
  says: 'the owner, whose key signs sponsorships'
  for: [what, notes]
- id: owner-exposed
  nonce: '0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832'
  min: 1
  says: 'the owner has sent transactions, exposing its public key'
  for: [what, notes]
- id: owner-code
  code: '0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832'
  is: empty
  says: 'the owner is an account without code'
  for: [what, notes]
- id: published-signer
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9d8fdb65093e8f7c0f0a875866df7db1dea8d825bcd50e482864e8e41e7587fa000000000000000000000000000000000000000000000000000000000000001c2d2f50ca4921faca8f3b6e12aa9c8e0257337f54cab157ba3c9b2de95bed9c4d2bf4fb03e92b899d0cce3bf5ebdc815e94899a995abf90453d0c47180dd4ce12'
  is: '0x000000000000000000000000b25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832'
  says: 'a sponsorship signature published in signature-tx recovers the owner'
  for: [notes]
- id: signature-tx
  tx: '0x4412136c8b360b869faae304f353aad6bb5f63708bb6e123e7c68b7202405bc8'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: 'the handleOps transaction that carries that sponsorship succeeded'
  for: [notes]
- id: owner-share
  call: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: 'getDepositFor(address)(uint256)'
  args: ['0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832']
  is: '1043162864213748980'
  says: 'the owner''s share of the deposit, which a sponsorship naming the owner as depositor spends: all of it'
  for: [what, whose, notes]
- id: depositor-check
  source: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  file: 'contracts/paymaster/OpenfortPaymasterV2.sol'
  line: 126
  has: 'if (strategy.depositor != owner() && requiredPreFund > depositorBalances[strategy.depositor]) {'
  says: 'a sponsorship naming the owner as depositor skips the balance check'
  for: [notes]
- id: erc20-from-sender
  source: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  file: 'contracts/paymaster/OpenfortPaymasterV2.sol'
  line: 167
  has: 'IERC20(strategy.erc20Token).safeTransferFrom(sender, strategy.depositor, actualTokenCost);'
  says: 'the ERC-20 modes pull tokens only from the operation''s own sender'
  for: [notes]
- id: owner-withdraw
  source: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  file: 'contracts/paymaster/OpenfortPaymasterV2.sol'
  line: 211
  has: 'function withdrawTo(address payable _withdrawAddress, uint256 _amount) public override onlyOwner {'
  says: 'the owner withdraws its share directly'
  for: [notes]
- id: entrypoint
  call: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: 'entryPoint()(address)'
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: 'the paymaster serves EntryPoint v0.6'
  for: [evidence-3, notes]
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: 'balanceOf(address)(uint256)'
  args: ['0x51032c841e823bb487c33c9f1773b18c8d0e5209']
  is: '1043162864213748980'
  says: 'the paymaster''s deposit at EntryPoint v0.6, which pays the gas of the operations it sponsors'
  for: [what, evidence-3, whose]
sources:
- who: "skylenet:T-01a27716-b077-7483-9bff-0e5a04b707b5"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 122 sponsors only when ECDSA.recover returns owner(); the owner is a keyed account that has signed sponsorships, the code has no upgrade or ERC-1271 path, and the deposit is all the owner's share. The PQ-17 card at this address covers a migrating signer, a different issue."
  claims: "78bcfd8a12e925ba7f9ef3caf6d36c76eb78d69785d1afb48e261e20b2ead188"
related: [openfortpaymasterv2-51032c84-rotate-signer-before-migrating]
---

## What happens

This ERC-4337 paymaster pays gas for a user operation that carries a signature by its owner, an ECDSA key that has signed on chain. A quantum attacker who derives that key can sponsor its own operations and spend the paymaster's deposit. The code cannot be upgraded and takes no other kind of signer.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x51032c841e823bb487c33c9f1773b18c8d0e5209#code) sponsors an operation only when ECDSA recovers the owner from the paymaster signature.
- The [code](https://etherscan.io/address/0x51032c841e823bb487c33c9f1773b18c8d0e5209#code) has no upgrade function and never asks a contract signer through ERC-1271.
- The paymaster's [deposit at EntryPoint v0.6](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) is 1.0432 ETH at the block, what a forged sponsorship can spend.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (OpenfortPaymasterV2.sol line 110) hashes the operation with validUntil, validAfter and a PolicyStrategy (mode, depositor, token, rate), and fails unless ECDSA.recover returns owner() (line 122). A strategy naming the owner as depositor skips the per-depositor balance check (line 126) and draws on the owner's share, which getDepositFor shows is the whole deposit at the block. EntryPoint v0.6 then charges the gas. Ownable2Step lets the owner hand over ownership, but any new owner must again sign with ECDSA, and a contract owner cannot sign at all, so no setting fixes it: a new deployment does. The same owner key also calls withdrawTo directly.

### Checks

- Found by ranking paymasters by EntryPoint.balanceOf at the block (issue 2727); its only card is the rotate-signer notice. It sponsored 13 operations at EntryPoint v0.6 between blocks 26,416,000 and 26,632,000, the latest in signature-tx at block 26,486,434 (Routescan UserOperationEvent logs).
- published-signer: signature-tx's handleOps input decoded, getHash called at block 26,486,433 with the strategy from paymasterAndData[20:212], EIP-191 digest and paymasterAndData[212:] passed to ecrecover.
- Read for #2748: postOp's ERC-20 modes pull tokens from the operation's own sender (line 167), whose account must sign the operation, so a forged sponsorship spends only the deposit, as gas paid to the bundle's beneficiary. After the owner moves its account to post-quantum keys, its old ECDSA key still signs sponsorships here.
- Value: value.usd counts what the address holds; the deposit sits in the EntryPoint (check `deposit`), all of it the owner's share (check `owner-share`).
- eth_getCode at block 26,632,000: 11,437 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,632,000: 0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832
- Sourcify/Blockscout/Routescan for 0x51032c841e823bb487c33c9f1773b18c8d0e5209: verified, name OpenfortPaymasterV2
- value at block 26,632,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26632000.
- 2026-12-15: confirmed for #2748: payout path and postOp read; MEDIUM kept.
