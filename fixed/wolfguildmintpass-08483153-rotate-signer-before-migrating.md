---
id: wolfguildmintpass-08483153-rotate-signer-before-migrating
format: 2
title: 'WolfGuildMintPass: no signer is set at the block'
status: confirmed
severity: INFORMATIONAL
justification: Nothing can break while no signer is set; one set later can be replaced before its account moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08483153802fa9877029690312846afb2e9baa63'
  name: WolfGuildMintPass
  code: verified
  code_url: https://etherscan.io/address/0x08483153802fa9877029690312846afb2e9baa63#code
  copies: 1
  upgradeable: 'no'
  admin: '0x114d4ee2afb41f026764c631d6efe7defd65e914'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: If a signer is set again, replace it with setSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x08483153802fa9877029690312846afb2e9baa63'
  file: WolfGuildMintPass.sol
  line: 130
  has: if (signer != ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(digest)), signature))
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x08483153802fa9877029690312846afb2e9baa63'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x08483153802fa9877029690312846afb2e9baa63'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x08483153802fa9877029690312846afb2e9baa63'
  file: WolfGuildMintPass.sol
  line: 68
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x08483153802fa9877029690312846afb2e9baa63'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: zero-refused
  source: '0x08483153802fa9877029690312846afb2e9baa63'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 171
  has: 'if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);'
  says: tryRecover reports an invalid signature when ecrecover returns the zero address
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: zero-reverts
  source: '0x08483153802fa9877029690312846afb2e9baa63'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 103
  - 104
  has: '(address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error);'
  says: recover reverts on that error, so it never returns the zero address and no signature matches a zero signer
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: not-paused
  call: '0x08483153802fa9877029690312846afb2e9baa63'
  fn: paused()(bool)
  is: false
  says: mint is not paused at the block
  for:
  - notes
- id: supply-left
  call: '0x08483153802fa9877029690312846afb2e9baa63'
  fn: supply(uint256)(uint256)
  args:
  - 2
  is: 275
  says: 275 of token 2's 463 maximum are minted, so supply is left once a signer is set
  for:
  - what
  - notes
- id: admin
  call: '0x08483153802fa9877029690312846afb2e9baa63'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfeda5284f8b253be598e95d85641ef4eaabb93ad'
  is: true
  says: 0xfeda5284f8b253be598e95d85641ef4eaabb93ad holds DEFAULT_ADMIN_ROLE, which setSigner requires
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin-code
  code: '0xfeda5284f8b253be598e95d85641ef4eaabb93ad'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
  - notes
- id: admin-live
  nonce: '0xfeda5284f8b253be598e95d85641ef4eaabb93ad'
  min: 1
  says: the admin's account has sent transactions, so it can set a signer
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (WolfGuildMintPass.sol:130) checks ECDSA.recover against stored signer, zero at the block; setSigner (line 68) is DEFAULT_ADMIN_ROLE-gated, held by live EOA 0xfeda"
  claims: "f75ef0e0121d531b5feee372f51332cc17dc6c0bc1494214efbfa9bfb44fa9b3"
related: []
---

## What happens

WolfGuildMintPass accepts a call to mint only with an ECDSA signature of the signer it keeps in storage, but the path is shut at the block: no signer is set, and no signature recovers to the zero address. The admin can set a signer with setSigner; a signer that later takes real code breaks mints.

## Evidence

- [mint](https://etherscan.io/address/0x08483153802fa9877029690312846afb2e9baa63#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x08483153802fa9877029690312846afb2e9baa63#code) sets the signer; only the admin role holder can call it, [0xfeda…93ad](https://etherscan.io/address/0xfeda5284f8b253be598e95d85641ef4eaabb93ad), an account without code.
- No signer is set at the block: [signer()](https://etherscan.io/address/0x08483153802fa9877029690312846afb2e9baa63#readContract) returns the zero address, which ECDSA recovery never returns.

## Reviewer notes

### Mechanism

mint (WolfGuildMintPass.sol, line 117) recovers a signer on line 130 and tests it on line 130 against the signer it keeps in storage (signer() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (WolfGuildMintPass.sol, line 68) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint (line 117) requires signer == ECDSA.recover(...) (line 130), signer() is the zero address at the block, and OpenZeppelin's recover reverts instead of returning the zero address (ECDSA.sol lines 103-104, 170-171). paused() is false and token 2 has 275 of 463 minted. The DEFAULT_ADMIN_ROLE holder 0xfeda…93ad, an account without code that has sent transactions, can set a signer with setSigner (line 68); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the unset signer that shuts mint and that the admin role holder can set one; migration notice and rating stand.
