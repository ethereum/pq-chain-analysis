---
id: hyperdao-fa0aad4a-signed-shortcut-lost
format: 2
title: HyperDAO token holders lose relayed transactions once they move to real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the relayed path; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  name: HyperDAO
  code: verified
  code_url: https://etherscan.io/address/0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call the token directly, not through relayed meta-transactions, once their accounts take
  real code.
evidence_level: source
checks:
- id: meta-entry
  source: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  file: contracts/hyperDAO2.sol
  lines:
  - 874
  - 877
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires the user's signature to verify before acting
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  file: contracts/hyperDAO2.sol
  lines:
  - 925
  - 927
  has: ecrecover(
  says: verify returns true only when the named user equals what ecrecover returns, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: nonce-guard
  source: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  file: contracts/hyperDAO2.sol
  line: 880
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: each signed call uses up the user's nonce
  for:
  - justification
- id: inner-call
  source: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  file: contracts/hyperDAO2.sol
  line: 892
  has: require(success, "Function call not successful");
  says: the signed call reverts if the inner call fails
  for:
  - notes
- id: direct-sender
  source: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  file: contracts/hyperDAO2.sol
  lines:
  - 956
  - 958
  has: sender = msg.sender;
  says: when the token is called directly, the acting account is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  file: contracts/hyperDAO2.sol
  line: 533
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  file: contracts/hyperDAO2.sol
  line: 552
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance
  for:
  - evidence-2
  - what
- id: code
  code: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  is: contract
  says: the token's code is deployed at the address at the block
  for:
  - what
- id: supply
  call: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  fn: totalSupply()(uint256)
  args: []
  is: '10000000000000000000000'
  says: 10,000 tokens exist at the block, so the token was set up and used at this address
  for:
  - what
- id: meta-selector
  selector: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the runtime code has the relayed entry point
  for:
  - notes
- id: no-1271
  bytecode: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fa0aad4a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HyperDAO token: relayed meta-transactions are checked with ecrecover against the named user, no ERC-1271
    path, while transfer and approve work directly: PQ-19 INFORMATIONAL, live (only a per-user nonce guards it;
    supply 10,000 at block 26438999). whose is left open as a question (the admin holds none of the supply), so
    it stays a candidate. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires verify, which only compares the user with ecrecover (hyperDAO2.sol:874-877, 917-933); transfer/approve use _msgSender, msg.sender on direct calls (533, 552, 956-958)"
  claims: "f8c24fce2675484a4bfc848abc7d01f4288bef5c2509d9c49774ad9fe55f2035"
related: []
---

## What happens

This token lets a relayer act for a holder when the holder signs the call with ECDSA. A holder whose account takes real code loses that relayed path; an EIP-7702 delegation keeps working. The same holder still transfers and approves by calling the token directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443#code) accepts the call only if ecrecover returns the named user, and has no ERC-1271 path.
- [transfer and approve](https://etherscan.io/address/0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443#code) act for msg.sender when the token is called directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 861-895) builds a MetaTransaction from the user's stored nonce, requires verify (lines 917-933): a non-zero user equal to ecrecover of the EIP-712 hash under the domain set in the constructor. It then bumps the nonce and calls the token itself with the user's address appended; msgSender (lines 941-960) reads that address when the caller is the token, else returns msg.sender. transfer, approve and transferFrom use _msgSender, so a direct call does the same act. The path has no pause, window, cap or setter: its only guards are the per-user nonce and the inner call's success.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: verify (lines 917-933) only compares with ecrecover, and neither 0x1626ba7e nor its shifted form is in the runtime code.
- Ruled out: a fixed gas amount to the precompile: ecrecover is the Solidity builtin (line 927), no gas argument is written in the source.
- Ruled out: an unused address: the token has a non-zero total supply at the block, so it was set up and used here.

### Questions

- Whose money it is: no check shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
