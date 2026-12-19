---
id: props-591e153e-rotate-signer-before-migrating
format: 2
title: Master signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code; a delegate can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  name: PROPS
  code: verified
  code_url: https://etherscan.io/address/0x591e153ed42b10da5eafa06d120c00500f9bf016#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa94f799a34887582987ec8c050f080e252b70a21'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setMasterSigConf with a new signer before the master signer's account takes real code.
evidence_level: source
checks:
- id: contract
  source: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  file: contracts/PROPS.sol
  line: 56
  has: contract PROPS is ERC721B2FAEnumLitePausable {
  says: the contract declaration
  for:
  - name
- id: decl
  source: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  file: contracts/PROPS.sol
  line: 74
  has: address internal MASTER_SIGNER = address(0);
  says: the stored master signer
  for:
  - notes
- id: mint-hdr
  source: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  file: contracts/PROPS.sol
  line: 303
  has: function propsMint(
  says: the signed mint function header
  for:
  - evidence-1
  - what
- id: mint-fn
  source: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  file: contracts/PROPS.sol
  lines:
  - 303
  - 327
  has: get_signer(m_a, _master_sig) == MASTER_SIGNER
  says: the whole propsMint body compares the get_signer result with the stored signer
  for:
  - notes
- id: cmp
  source: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  file: contracts/PROPS.sol
  line: 313
  has: get_signer(m_a, _master_sig) == MASTER_SIGNER,
  says: the comparison line
  for:
  - evidence-1
  - what
- id: recover
  source: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  file: contracts/PROPS.sol
  lines:
  - 153
  - 162
  has: return ecrecover(digest, v, r, s);
  says: get_signer returns the ecrecover result
  for:
  - evidence-1
  - what
- id: setter
  source: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  file: contracts/PROPS.sol
  lines:
  - 255
  - 261
  has: MASTER_SIGNER = _master_signer;
  says: setMasterSigConf assigns the stored signer and carries the onlyDelegates modifier
  for:
  - action
  - evidence-2
  - justification
- id: guard-mod
  source: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  file: contracts/Delegated.sol
  line: 10
  has: require(_delegates[msg.sender], "Invalid delegate");
  says: onlyDelegates requires the caller to be a delegate
  for:
  - notes
- id: signer
  call: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  fn: get_master_signer()(address)
  from: '0xa94f799a34887582987ec8c050f080e252b70a21'
  is: '0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645'
  says: the stored master signer, read as a delegate
  for:
  - what
- id: signer-code
  code: '0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645'
  min: 1
  says: the signer account has sent transactions
  for:
  - what
- id: mint-open
  call: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  fn: MINT_OPEN()(bool)
  is: true
  says: mint open reads true
  for:
  - what
- id: rotate-ok
  call: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  fn: setMasterSigConf(address,uint256)()
  args:
  - '0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645'
  - 180
  from: '0xa94f799a34887582987ec8c050f080e252b70a21'
  is: ''
  reverts: false
  says: the same call simulated from the owner, a delegate, does not revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-guard
  call: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  fn: setMasterSigConf(address,uint256)()
  args:
  - '0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645'
  - 180
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Invalid delegate
  says: from a stranger the setter reverts Invalid delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x591e153ed42b10da5eafa06d120c00500f9bf016'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x591e153e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks until the signer''s account takes real code; a delegate can
    then set a new signer. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: propsMint (PROPS.sol:313) compares get_signer's ecrecover result with MASTER_SIGNER, an empty-code account with nonce 7; setMasterSigConf is onlyDelegates, simulated ok from the admin and reverting for a stranger."
  claims: "35371d9e25c3d1c60414cdd28ba97cc76f20a8735e150cafc452dab5e7256938"
related: []
---

## What happens

propsMint compares the address recovered from the signature with the stored master signer. That signer reads an address with no code that has sent transactions; mint open reads true. If its account takes real code, line 313's comparison fails until a delegate sets a new signer.

## Evidence

- [propsMint](https://etherscan.io/address/0x591e153ed42b10da5eafa06d120c00500f9bf016#code) requires the recovered address to equal the stored master signer.
- [setMasterSigConf](https://etherscan.io/address/0x591e153ed42b10da5eafa06d120c00500f9bf016#code) replaces the signer; a delegate passes its guard and a stranger gets Invalid delegate.

## Reviewer notes

### Mechanism

Checks mint-fn and cmp show propsMint comparing the result of get_signer (check recover) with the stored signer (check decl); check signer reads it; checks setter, guard-mod, rotate-ok and rotate-guard show the setter and its delegate guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: checks recover and cmp show the compare takes the ecrecover result directly, and check no-1271 reads the selector absent from the bytecode.
- Ruled out: A closed path: checks mint-open and signer read mint open true and a non-zero signer; the signature timestamp and approved address are caller inputs and are not read.

### Questions

- Whether a given signed approval is inside the signature validity window depends on its timestamp, which the minter supplies; it is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
