---
id: vault-3b51bba1-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the direct approve call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x3b51bba174478d641770bf4356a1bf3c215aed49#code
  copies: 1
  upgradeable: 'no'
  admin: '0x22f5413c075ccd56d575a54763831c4c27a37bdb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  file: src/vault/Vault.sol
  has: contract Vault is
  says: the contract declaration line
  line: 24
  for:
  - name
- id: permit-head
  source: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  file: src/vault/Vault.sol
  has: function permit(
  says: the permit function header
  line: 742
  for:
  - what
- id: permit-body
  source: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  file: src/vault/Vault.sol
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  lines:
  - 742
  - 785
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  file: src/vault/Vault.sol
  has: recoveredAddress != owner
  says: the recovered address is compared with owner
  line: 780
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  file: src/vault/Vault.sol
  has: _approve(recoveredAddress, spender, value);
  says: permit approves the spender
  line: 783
  for:
  - what
- id: permit-deadline
  source: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  file: src/vault/Vault.sol
  has: if (deadline < block.timestamp) revert PermitDeadlineExpired(deadline);
  says: permit reverts when the deadline is before the block time
  line: 751
  for:
  - notes
- id: approve-head
  source: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: function approve(address spender, uint256 amount)
  says: the direct approve header
  line: 141
  for:
  - justification
- id: approve-act
  source: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: _approve(owner, spender, amount);
  says: approve calls the same internal approval
  lines:
  - 141
  - 144
  for:
  - justification
- id: no-1271
  bytecode: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  for:
  - what
- id: paused
  call: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: nonce
  call: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  fn: nonces(address)(uint256)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: 0
  says: the throwaway signer's nonce reads 0
  for:
  - what
- id: permit-pass
  call: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001be0a679811c622c0a183106c12389dd3f4666bc1d23a647f576e64eda3c08276d29ba13254700dfa26a1dc534355d2dbca8dc1d54783de800efac78910fdd620c'
  is: 0x
  says: a permit signed by a throwaway key is accepted at the block
  for:
  - what
- id: permit-bad
  call: '0x3b51bba174478d641770bf4356a1bf3c215aed49'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001be0a679811c622c0a183106c12389dd3f4666bc1d23a647f576e64eda3c08276d29ba13254700dfa26a1dc534355d2dbca8dc1d54783de800efac78910fdd620c'
  reverts_with: '0xbf18af43'
  says: the same signature with a changed value reverts with InvalidSigner
  for:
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
- who: r-0x3b51bba1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the direct approve
    call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecovers and requires owner (Vault.sol:742-785); direct approve (ERC20Upgradeable.sol:141-144) does the same act; no ERC-1271 selector; live: valid permit passes, paused false, no pause guard on permit."
  claims: "6e079f26db111e45356acf3c6616ed1f1b178c02dfecb3e80c4231ca6fa9879d"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal the owner, then approves the spender. The runtime code does not contain the ERC-1271 selector. A permit signed by a throwaway key passes at the block; with a changed value it reverts. paused() reads false.

## Evidence

- [permit](https://etherscan.io/address/0x3b51bba174478d641770bf4356a1bf3c215aed49#code) recovers with ecrecover and compares the result with owner.

## Reviewer notes

### Mechanism

permit-body shows permit recovering with ecrecover; permit-compare compares the recovered address with owner; permit-approve approves. permit-deadline is the deadline guard. approve-head and approve-act show the direct approve. no-1271 reads the runtime code for the ERC-1271 selector. permit-pass and permit-bad show the signed path accepted for a valid signature and refused for a changed value; paused reads false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: no-1271 reads the selector absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
