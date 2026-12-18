---
id: vault-434e7ea9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover and compares the result with owner; approve calls the same internal
  approval.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x434e7ea9bc77c93c3f4680862281603338c7ae02#code
  copies: 6
  family: 5882e6be0608efa90ecf5b0e2cd0d652
  admin: '0x22f5413c075ccd56d575a54763831c4c27a37bdb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  file: src/vault/Vault.sol
  has: contract Vault is
  says: the contract declaration line
  line: 24
  for:
  - name
- id: permit-head
  source: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  file: src/vault/Vault.sol
  has: function permit(
  says: the permit function header
  line: 742
  for:
  - what
- id: permit-body
  source: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  file: src/vault/Vault.sol
  has: address recoveredAddress = ecrecover(
  says: the whole permit body recovers with ecrecover
  lines:
  - 742
  - 785
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  file: src/vault/Vault.sol
  has: recoveredAddress != owner
  says: the recovered address is compared with owner
  line: 780
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  file: src/vault/Vault.sol
  has: _approve(recoveredAddress, spender, value);
  says: permit approves the spender
  line: 783
  for:
  - justification
  - what
- id: approve-head
  source: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: function approve(address spender, uint256 value)
  says: the direct approve header
  line: 155
  for:
  - evidence-2
- id: approve-act
  source: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: _approve(owner, spender, value);
  says: approve calls the same internal approval
  line: 157
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  for:
  - what
- id: permit-pass
  call: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  data: '0xd505accf00000000000000000000000024663957e8808f99f536e3b87619c8803e471be6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cab129f80d0f187758cb791d20601a618c7f69be519f611cf02935d9fab2d66994ba46c9de883ba366a4e65a4ff5104c3f0a4e39ca2b99d17aed2755f5758bdbb'
  is: 0x
  says: a permit signed by a throwaway key is accepted
  for:
  - what
- id: permit-bad
  call: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  data: '0xd505accf00000000000000000000000024663957e8808f99f536e3b87619c8803e471be6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cab129f80d0f187758cb791d20601a618c7f69be519f611cf02935d9fab2d66994ba46c9de883ba366a4e65a4ff5104c3f0a4e39ca2b99d17aed2755f5758bdbb'
  reverts_with: '0xbf18af43000000000000000000000000aebe2c669b475fb48b607662d31d827daa591942'
  says: the same signature with a changed value reverts
  for:
  - what
- id: paused
  call: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  fn: paused()(bool)
  is: 'false'
  says: paused() reads false
  for:
  - what
- id: approve-caller
  source: '0x434e7ea9bc77c93c3f4680862281603338c7ae02'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 156
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x434e7ea9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ecrecover and compares the result with owner; approve
    calls the same internal approval.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both halves backed: permit (Vault.sol 742-785) recovers with ecrecover, requires recovered==owner (780) and calls _approve (783); the direct twin approve (inherited ERC20Upgradeable 155-157, not overridden in Vault.sol) does the same _approve from _msgSender(). Live path read: permit-pass accepted at the block, permit-bad reverts, paused() false; ERC-1271 selector absent and no isValidSignature in source."
  claims: "2eb1d759837f9d77c54c024ae72131701daf02f5971b235f21308cdbb9b5db80"
related: []
---

## What happens

permit recovers a signer with ecrecover, requires it to equal the owner, then approves the spender. The runtime code lacks the ERC-1271 selector. A permit signed by a throwaway key passes at the block, and reverts with a changed value; paused() reads false.

## Evidence

- [permit](https://etherscan.io/address/0x434e7ea9bc77c93c3f4680862281603338c7ae02#code) recovers the signer with ecrecover and compares it with owner.
- [approve](https://etherscan.io/address/0x434e7ea9bc77c93c3f4680862281603338c7ae02#code) approves from the caller with the same internal approval.

## Reviewer notes

### Mechanism

permit-head and permit-body show permit recovering with ecrecover; permit-cmp compares the recovered address with owner; permit-approve approves. approve-head and approve-act show approve calling the same internal approval. no-1271 reads the runtime code for the ERC-1271 selector. permit-pass and permit-bad show a valid signature accepted and a changed value refused; paused reads false.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: permit-body covers lines 742 to 785 of the function, which carry the deadline line and the comparison line; permit-pass uses a deadline given in the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
