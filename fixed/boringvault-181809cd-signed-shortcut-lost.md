---
id: boringvault-181809cd-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed permit stops for an owner with real code; the owner's direct approve call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x181809cdadb3a393947fdea5a60bd43663300a03'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x181809cdadb3a393947fdea5a60bd43663300a03#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x181809cdadb3a393947fdea5a60bd43663300a03'
  file: node_modules/boring-vault/src/base/BoringVault.sol
  line: 13
  has: contract BoringVault is
  says: the contract's name
  for:
  - name
- id: permit-hdr
  source: '0x181809cdadb3a393947fdea5a60bd43663300a03'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: the permit function header
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x181809cdadb3a393947fdea5a60bd43663300a03'
  file: node_modules/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 158
  has: recoveredAddress == owner
  says: permit recovers with ecrecover and requires the result to equal owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-hdr
  source: '0x181809cdadb3a393947fdea5a60bd43663300a03'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(
  says: the direct approve header
  for:
  - action
  - evidence-2
  - what
- id: approve-do
  source: '0x181809cdadb3a393947fdea5a60bd43663300a03'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: the direct call approves for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x181809cdadb3a393947fdea5a60bd43663300a03'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x181809cdadb3a393947fdea5a60bd43663300a03'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply at the block
  for:
  - what
- id: recover
  source: '0x181809cdadb3a393947fdea5a60bd43663300a03'
  file: node_modules/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 158
  has: ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x181809cd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed permit stops for an owner with real code; the owner''s direct
    approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (solmate ERC20.sol:116-158) has ecrecover and recoveredAddress == owner; 1626ba7e absent; approve sets allowance[msg.sender][spender]; totalSupply reads 0."
  claims: "d75c680c21c06e0fcb4ba53bfc7d32decc80cdd7584738cc240a3720a9bb5f5c"
related: []
---

## What happens

The permit function recovers the signer with ECDSA and compares it with the owner; the code has no ERC-1271 selector. An owner whose account takes real code can no longer use it; the owner's direct approve call still approves. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x181809cdadb3a393947fdea5a60bd43663300a03#code) recovers the signer with ECDSA and compares it with the owner.
- [approve](https://etherscan.io/address/0x181809cdadb3a393947fdea5a60bd43663300a03#code) approves for the caller.

## Reviewer notes

### Mechanism

permit-body shows permit recovering with ECDSA and comparing the result with owner; no1271 shows the selector absent; approve-do shows the direct call; supply reads the total supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the 1626ba7e selector is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
