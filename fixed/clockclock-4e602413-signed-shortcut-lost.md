---
id: clockclock-4e602413-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A permit signature is recovered with ecrecover and the direct approve call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  name: ClockClock
  code: verified
  code_url: https://etherscan.io/address/0x4e60241335aaf1eba97dee9a8c7d9f0387529286#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb84df1bcb8407f9160f36b615920b7cf75f38bfd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  file: src/Clock.sol
  line: 11
  has: contract ClockClock is ERC20, Owned {
  says: the contract declaration
  for:
  - name
- id: permit-head
  source: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: the permit header
  for:
  - what
- id: permit-body
  source: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 159
  has: ecrecover(
  says: the whole permit function recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: recoveredAddress == owner
  says: the recovered address is compared with owner
  for:
  - evidence-1
  - what
- id: permit-allow
  source: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the allowance
  for:
  - notes
- id: approve-head
  source: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(
  says: the approve header
  for:
  - justification
  - what
- id: approve-line
  source: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  has: 1626ba7e
  absent: true
  says: the selector 1626ba7e is absent from the runtime code
  for:
  - notes
- id: permit-ok
  call: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  - '4102444800'
  - '28'
  - '0x117047c7484e3a1ef357c87b854cdf60fb40449bf52ee48f62f0afacf55957c4'
  - '0x3df4b89006d956d32d43d431e67310bdb9998e951dd1b878dc325f405dfebb37'
  is: []
  says: a valid signature by a test key is accepted
  for:
  - what
- id: permit-bad
  call: '0x4e60241335aaf1eba97dee9a8c7d9f0387529286'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000001234'
  - '1001'
  - '4102444800'
  - '28'
  - '0x117047c7484e3a1ef357c87b854cdf60fb40449bf52ee48f62f0afacf55957c4'
  - '0x3df4b89006d956d32d43d431e67310bdb9998e951dd1b878dc325f405dfebb37'
  reverts_with: INVALID_SIGNER
  says: the same call with a changed value reverts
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
- who: r-0x4e602413, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A permit signature is recovered with ecrecover and the direct approve call
    is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both halves backed: whole-function source check on permit (ecrecover, own line check recoveredAddress == owner, header, allowance line), approve header and allowance[msg.sender] line, 1626ba7e absent, differential permit calls ok/INVALID_SIGNER; Clock.sol does not override permit/approve and has no isValidSignature or second signed function."
  claims: "89667aed7bc76f83de898cfa1cd3503ab3a9eee6ed86baa4e2fb5ebb77ec6143"
related: []
---

## What happens

Permit recovers the signature with ecrecover and requires the recovered address to equal the owner. The holder's direct approve call is declared. At the block a valid signature is accepted and a changed value reverts INVALID_SIGNER.

## Evidence

- [permit](https://etherscan.io/address/0x4e60241335aaf1eba97dee9a8c7d9f0387529286#code) recovers with ecrecover and compares the result with owner.

## Reviewer notes

### Mechanism

permit-body: the signature is recovered with ecrecover and permit-cmp compares it with owner; permit-allow sets the allowance. approve-head and approve-line declare the direct call. bytecode check no-1271 reads the selector absent. permit-ok and permit-bad show the function runs for a valid signature and rejects a changed one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the runtime code does not contain the selector 1626ba7e; permit-body shows no isValidSignature call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
