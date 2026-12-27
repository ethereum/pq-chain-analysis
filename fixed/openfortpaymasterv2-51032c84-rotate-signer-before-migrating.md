---
id: openfortpaymasterv2-51032c84-rotate-signer-before-migrating
format: 2
title: 'OpenfortPaymasterV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  name: OpenfortPaymasterV2
  code: verified
  code_url: https://etherscan.io/address/0x51032c841e823bb487c33c9f1773b18c8d0e5209#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 91
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  file: contracts/paymaster/OpenfortPaymasterV2.sol
  line: 122
  has: if (owner() != ECDSA.recover(hash, signature)) {
  says: _validatePaymasterUserOp recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: owner()(address)
  is: '0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832'
  says: Its owner is 0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x0194b34d1f7436f4ace62178c3144538bb286330a94166293f7f7582cd9b49e6'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832'
  is: 0x
  says: the owner can hand the signer role to a new key with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'anyone else is refused: Ownable: caller is not the owner'
  for:
  - notes
- id: signer-setter-accept
  call: '0x51032c841e823bb487c33c9f1773b18c8d0e5209'
  fn: acceptOwnership()()
  args: []
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0x51032c841e823bb487c33c9f1773b18c8d0e5209':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the new owner completes the change with acceptOwnership, so the new key becomes the signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "bdb68d5ea86e48a6d6f829fe823190052986a8e7411b32f5f161edf4f5f6b04c"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: the signer is owner(); owner 0xb25f (no code, nonce 10) calls transferOwnership and the new key calls acceptOwnership (Ownable2Step); a stranger is refused; new checks ok."
  claims: "232b0d9b2e17474f9507a32e983740acab4c535e0a3294c5c6ae8532ecdb98b9"
related: []
---

## What happens

OpenfortPaymasterV2 accepts only its owner as the signer of each operation. If that account takes real code, sponsoring stops until transferOwnership sets another: the recovery runs before any code of the signer. An EIP-7702 delegation keeps working.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x51032c841e823bb487c33c9f1773b18c8d0e5209#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x51032c841e823bb487c33c9f1773b18c8d0e5209#code) changes the signer.
- The signer at the block is [0xb25f…7832](https://etherscan.io/address/0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832), an account without code.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (contracts/paymaster/OpenfortPaymasterV2.sol, line 110) recovers a signer on line 122 and tests it on line 122 against its owner (owner() returns 0xb25fe9d3e04fd2403bb3c31c76a8f8dc59ac7832). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-11-14, recovering 0xb25f…7832; 91 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered, not no-vouch, under the census ruling of 2026-12-27 (#5704): the live owner replaces the signer by direct calls, transferOwnership then acceptOwnership, behind a plain owner check.
