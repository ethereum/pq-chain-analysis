---
id: uniswapv2erc20-3be33d7e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the permit way once its account takes real code; the approve call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  name: UniswapV2ERC20
  code: verified
  code_url: https://etherscan.io/address/0x3be33d7e006917cce04a6f3155ce74f1ff771f24#code
  copies: 3
  family: a03fc1a911ab6988f08f30a2ee8213d4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-decl
  source: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  file: UniswapV2ERC20.sol
  line: 1053
  has: contract UniswapV2ERC20 is
  says: the contract at this address is declared here
  for:
  - name
- id: permit-fn
  source: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  file: UniswapV2ERC20.sol
  line: 1137
  has: function permit(
  says: permit is declared here
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  file: UniswapV2ERC20.sol
  lines:
  - 1137
  - 1149
  has: ecrecover(
  says: the whole permit function holds the ecrecover call
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  file: UniswapV2ERC20.sol
  line: 1138
  has: require(deadline >= block.timestamp, "EXPIRED");
  says: permit requires the deadline argument to be at or after the block time
  for:
  - notes
- id: recover
  source: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  file: UniswapV2ERC20.sol
  line: 1146
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  file: UniswapV2ERC20.sol
  line: 1147
  has: recoveredAddress == owner, "INVALID_SIGNATURE"
  says: permit requires the recovered address to equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  file: UniswapV2ERC20.sol
  line: 1148
  has: _approve(owner, spender, value);
  says: permit then calls _approve for the owner argument
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  file: UniswapV2ERC20.sol
  line: 1119
  has: function approve(
  says: approve is declared here
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  file: UniswapV2ERC20.sol
  line: 1120
  has: _approve(msg.sender, spender, value);
  says: approve calls _approve for the caller
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: totalSupply() reads 1000000000000000000000000000
  for:
  - what
- id: nonce
  call: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  fn: nonces(address)(uint256)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: 0
  says: nonces of the test owner reads 0
  for:
  - notes
- id: permit-runs
  call: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd96fd4199a7d817479b19fb66e1ab8ffed22f2b5b08594c68fdb6f05490b23b03949ff2182ed3cd0bfa24e719265b3dd8ff4d8891adc5f43de1b67c1c264e1f2'
  is: 0x
  says: a permit signed by the test owner's key, with the largest deadline, runs without reverting in a call at
    the block
  for:
  - what
- id: permit-bad
  call: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd96fd4199a7d817479b19fb66e1ab8ffed22f2b5b08594c68fdb6f05490b23b03949ff2182ed3cd0bfa24e719265b3dd8ff4d8891adc5f43de1b67c1c264e1f2'
  reverts_with: INVALID_SIGNATURE
  says: the same call with the value changed from 1 to 2 reverts with INVALID_SIGNATURE
  for:
  - what
- id: stub-owner
  call: '0x3be33d7e006917cce04a6f3155ce74f1ff771f24'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd96fd4199a7d817479b19fb66e1ab8ffed22f2b5b08594c68fdb6f05490b23b03949ff2182ed3cd0bfa24e719265b3dd8ff4d8891adc5f43de1b67c1c264e1f2'
  reverts_with: INVALID_SIGNATURE
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner whose code returns the ERC-1271 magic value is refused with INVALID_SIGNATURE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x3be33d7e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder loses the permit way once its account takes real code; the approve
    call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both halves backed: permit whole-function check holds ecrecover (line 1146), own check for the owner comparison (1147), _approve act (1148), no ERC-1271 selector, stub-owner differential refused; direct approve header (1119) and _approve(msg.sender) line (1120) checked. Permit run and bad-value revert read live behavior. No 'only'/'works' claims."
  claims: "bf7def0f31402dc5bb9ff4eb962162b45aa6fc7d5bfc705a45408b4b25bbfc9a"
related: []
---

## What happens

A holder approves a spender by a signed permit or a direct approve call. Permit recovers the signer with ecrecover (line 1146) and requires it to equal owner (line 1147); approve is the direct call (line 1119). A test permit runs; the supply reads 1e27.

## Evidence

- [permit](https://etherscan.io/address/0x3be33d7e006917cce04a6f3155ce74f1ff771f24#code) recovers the signer with ecrecover and requires it to equal the owner before it calls _approve.
- [approve](https://etherscan.io/address/0x3be33d7e006917cce04a6f3155ce74f1ff771f24#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit-body holds the ecrecover call (recover); match requires the recovered address to equal the owner argument, then permit-act calls _approve for it. approve-act calls _approve for the caller. no-1271 shows no ERC-1271 selector in the code; stub-owner shows an owner argument with magic-value code is still refused.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a signature check through the owner's code: no-1271 and stub-owner.
- Ruled out: a permit that cannot run: permit-runs passes and permit-bad reverts; deadline is the require on the caller-supplied deadline; nonce reads 0 for the test owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
