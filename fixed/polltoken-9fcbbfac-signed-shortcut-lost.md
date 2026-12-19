---
id: polltoken-9fcbbfac-signed-shortcut-lost
format: 2
title: PollToken delegateBySig recovers the signer with ecrecover
status: confirmed
severity: INFORMATIONAL
justification: delegateBySig recovers the delegator with ecrecover and the direct delegate function is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  name: PollToken
  code: verified
  code_url: https://etherscan.io/address/0x9fcbbfac8202706eb05f271adda8a8fce8418159#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4eee85110341b65415c8254debf904d379926a75'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  call: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  fn: name()(string)
  is: PollToken
  says: name() returns PollToken
  for:
  - what
- id: decl
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: contract PollToken is ERC20(
  says: the contract declaration line
  line: 673
  for:
  - name
- id: sig-head
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: function delegateBySig(
  says: the signed function's header line
  line: 905
  for:
  - what
- id: sig-body
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: ecrecover(digest, v, r, s)
  says: the whole signed function recovers the signer with ecrecover
  lines:
  - 905
  - 946
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: return _delegate(signatory, delegatee);
  says: the recovered signer is the delegator
  line: 945
  for:
  - evidence-1
  - justification
  - what
- id: sig-nonce
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: require(nonce == nonces[signatory]++
  says: the nonce line
  line: 943
  for:
  - what
- id: sig-expiry
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: require(now <= expiry
  says: the expiry line
  line: 944
  for:
  - what
- id: direct-head
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: function delegate(address delegatee) external {
  says: the direct function's header line
  line: 892
  for:
  - justification
  - what
- id: direct-act
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: return _delegate(msg.sender, delegatee);
  says: the direct function delegates for msg.sender
  line: 893
  for:
  - justification
  - what
- id: del-head
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: function _delegate(address delegator, address delegatee)
  says: the internal function's header line
  line: 1007
  for:
  - what
- id: del-act
  source: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  file: POLL.sol
  has: _delegates[delegator] = delegatee;
  says: the internal function records the delegatee for the delegator
  line: 1012
  for:
  - what
- id: no1271
  selector: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the selector of isValidSignature(bytes32,bytes) is absent from the runtime code
  for:
  - notes
- id: supply
  call: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply() reads 0
  for:
  - what
- id: diff-ok
  call: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  - '99999999999'
  - '27'
  - '0x9294942dfe1f513ace5378a2a99ac7edc253c91a759dd81817d71f366bbeb62a'
  - '0x00ddd0bd515aab90820246bbab28c922d17f6ddbcc612a7ffc3a4281582183c3'
  is: ''
  says: a signature from a test key with nonce 0 and a far expiry returns without reverting
  for:
  - what
- id: diff-bad
  call: '0x9fcbbfac8202706eb05f271adda8a8fce8418159'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - '27'
  - '0x9294942dfe1f513ace5378a2a99ac7edc253c91a759dd81817d71f366bbeb62a'
  - '0x00ddd0bd515aab90820246bbab28c922d17f6ddbcc612a7ffc3a4281582183c3'
  reverts_with: 'Poll::delegateBySig: invalid nonce'
  says: the same call with nonce 1 reverts with the invalid nonce message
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
- who: r-0x9fcbbfac, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: delegateBySig recovers the delegator with ecrecover and the direct delegate
    function is declared.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: sig-body (whole delegateBySig lines 905-946 has ecrecover(digest, v, r, s)), sig-act (_delegate(signatory,...)), direct-head/direct-act (delegate for msg.sender), name/decl, supply, diff-ok/diff-bad (one variable changed), no1271 absent. Source has no isValidSignature and no second signed function; the card states only reads, no live/dormant claim."
  claims: "3b93197245d26e4ef7088c919e86247451ab57515c4117a3a2f4be76d271b810"
related: []
---

## What happens

PollToken's delegateBySig recovers the signer with ecrecover and delegates for the recovered address; delegate does the same for msg.sender. totalSupply() reads 0. A test key's signature with nonce 0 returns; nonce 1 reverts.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x9fcbbfac8202706eb05f271adda8a8fce8418159#code) recovers the signer with ecrecover and delegates for it.

## Reviewer notes

### Mechanism

sig-body shows ecrecover in delegateBySig; sig-act delegates for the recovered address; direct-act delegates for msg.sender; no1271 shows the selector of isValidSignature(bytes32,bytes) is absent from the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: diff-ok and diff-bad show the signed function runs for a valid signature and rejects a wrong nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
