---
id: contract-3bcdd306-7702-own-key-only
format: 2
title: 'Account''s own-key signatures stop if it takes this logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x404d418c751c25104d86ae70bc0aae2057f3007d#code
  proxy_of:
  copies: 7
  family: '0x9799302424c7e58aecf393b83f1983fb835315760c43f64ae44cd255977d5a6b'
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
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: 'deleg'
  code: '0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4'
  is: 'delegation'
  target: '0x404d418c751c25104d86ae70bc0aae2057f3007d'
  says: 'the account''s code is an EIP-7702 delegation to 0x404d418c751c25104d86ae70bc0aae2057f3007d'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4'
  is: 1
  says: 'the account''s nonce is 1'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4']
  is: '0'
  says: 'the account holds 0 ETH'
  for:
  - evidence-3
- id: 'sel'
  bytecode: '0x404d418c751c25104d86ae70bc0aae2057f3007d'
  has: '1626ba7e'
  says: 'the delegate dispatches the signed path 0x1626ba7e'
  for:
  - evidence-1
  - evidence-2
- id: 'badsig'
  call: '0x404d418c751c25104d86ae70bc0aae2057f3007d'
  fn: 'isValidSignature(bytes32,bytes)(bytes4)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000001', '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b']
  is: '0x00000000'
  says: 'a signature that recovers to no one returns 0x00000000, not the magic value'
  for:
  - evidence-1
  - notes
- id: 'eip'
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - what
  - justification
  - action
- id: 'eip3607'
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
  - notes
sources:
  - who: "skylenet:01a26141-617a-72c1-8f0c-f924eb7e9138"
    date: 2026-12-10
    by: ai-assisted
    verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Disassembly shows the ERC-1271 check returns the magic value only for a recover equal to ADDRESS; no SLOAD or SSTORE; a dead signature returns 0x00000000. Corrected the card's ecrecover count to two runtime sites."
  claims: "d61574d8b7e5dd6e7d040613800ee0706777a51f8f5c1dc67d5a1bbac20da309"
related: []
---

## What happens

This account runs code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The delegate's [bytecode](https://etherscan.io/address/0x404d418c751c25104d86ae70bc0aae2057f3007d#code) returns the ERC-1271 magic value only after ecrecover returns the address the code runs at.
- The [delegate](https://etherscan.io/address/0x404d418c751c25104d86ae70bc0aae2057f3007d#code) is verified on Etherscan and carries no stored signer beside the own-key checks.
- The [account](https://etherscan.io/address/0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4) delegates to this code, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to 0x404d418c (SDADelegate), verified on Etherscan only. isValidSignature accepts 64- and 65-byte signatures, recovers with ecrecover, and returns the ERC-1271 magic value 0x1626ba7e only when the masked result equals ADDRESS, otherwise 0. The runtime calls ecrecover in two places (that check and a shared recover helper) and keeps no storage at all (no SLOAD or SSTORE), so no stored key can stand beside the own-key checks; it holds only a transient-storage reentrancy lock. The instruction paths (execute, executeInstruction, replaceInstruction, deactivateInstruction) bind their signature to ADDRESS too, and also require CALLER to be the fixed gateway 0x118149e0, the instruction addressed to this account, and the instruction not deactivated at the fixed storage 0xb5abcce9; the remaining entry points are getters. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x404d418c751c25104d86ae70bc0aae2057f3007d)
- Sourcify/Blockscout: not verified; the delegate's source is on Etherscan only
- value at block 26,590,000: 0 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 7 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Disassembled the delegate's runtime at block 26,590,000: isValidSignature (0x1626ba7e) masks the ecrecover result and returns 0x1626ba7e only when it equals ADDRESS, otherwise 0; the runtime's only ecrecover sites are that check and the shared recover helper at 0x0e0c, and there is no SLOAD or SSTORE (the single 0x54 byte sits inside a PUSH constant)
- Called gateway() and instructionStorage() at block 26,590,000: they return 0x118149e0701d88098a76b0bb4a6f091ba9cf2298 and 0xb5abcce930093ea03ece61e8b2b265de892262c9, the constants the instruction paths compare CALLER against and staticall
- State of the signed path at block 26,590,000: live. The ERC-1271 check is callable by anyone at any time and its only guard is the own-key comparison; the code keeps no storage, so no flag, cap or setter can close or reopen the path. The instruction paths share the own-key signature binding behind the fixed gateway and storage contracts
- Ruled out: a stored signer beside the own-key checks; the delegate keeps no storage, and its ERC-1271 answer is the own-key check itself

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): disassembled the runtime (ERC-1271 masks the recover and compares to ADDRESS, else 0; no SLOAD or SSTORE; the only ecrecover sites are that check and a shared helper), called gateway() and instructionStorage() (the fixed constants the instruction paths use), called isValidSignature with a dead signature (0x00000000). Corrected the ecrecover count from five to two call sites.
