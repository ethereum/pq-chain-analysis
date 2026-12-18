---
id: erc20plus-253f1bd8-signed-shortcut-lost
format: 2
title: Revolut GBP holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x253f1bd8ac469e2d5cd8cea66a5a170739163191'
  name: ERC20Plus
  code: verified
  code_url: https://etherscan.io/address/0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41#code
  proxy_of: '0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41'
  copies: 3
  family: b62f75431385e74738646359e6731453
  upgradeable: 'yes'
  admin: '0x356eb0fb121bd96429726466a655b8d525830e6e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders to call approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit.
evidence_level: source
checks:
- id: name
  call: '0x253f1bd8ac469e2d5cd8cea66a5a170739163191'
  fn: name()(string)
  is: Revolut GBP
  says: the token's name read through the proxy
  for:
  - what
- id: permit-fn
  selector: '0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: permit-body
  source: '0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x253f1bd8ac469e2d5cd8cea66a5a170739163191'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: paused
  call: '0x253f1bd8ac469e2d5cd8cea66a5a170739163191'
  fn: isPaused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: minter
  call: '0x253f1bd8ac469e2d5cd8cea66a5a170739163191'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0xC398551B3869C2776657e3667635CF034734E907'
  says: the minter role is held at the block
  for:
  - evidence-2
  - what
- id: burn-tx
  tx: '0xfada7da554c7758fcb05e1483007881988bb998ae4bbe972d9bceb77f28f45f3'
  ok: true
  says: the latest transaction that called the token succeeded
  for:
  - evidence-2
- id: burn-log
  logs: '0x253f1bd8ac469e2d5cd8cea66a5a170739163191'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25939369
  to: 25939369
  count: 1
  has: c398551b3869c2776657e3667635cf034734e907
  says: in that block the token emitted one Transfer, from the minter to the zero address
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-253f1bd8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Revolut GBP ERC20Plus permit is stock OZ ECDSA, approve direct.
    Dormant: supply 0 after the minter''s burn; the minter can mint again. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ permit ECDSA vs holder, no 1271 selectors; approve direct; state stated: supply 0, a minter can mint (dormant); burn tx cited"
  claims: "997f2599269f986f2bddae231bcc0c38bd6bd6f75bc9510b8dd08bfdbb602a03"
related: []
---

## What happens

This Revolut GBP token lets a holder approve a spender by an ECDSA permit signature or by calling approve itself. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. Its supply is zero; a minter can still mint.

## Evidence

- [permit](https://etherscan.io/address/0xb06b7fe5b05e99e4c1757188d80dfbbe239fcd41#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [The latest transaction](https://etherscan.io/tx/0xfada7da554c7758fcb05e1483007881988bb998ae4bbe972d9bceb77f28f45f3) to the token burns tokens of its minter.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running ERC20Plus (LayerZero, version 1.1.0) at 0xb06b7fe5. permit (ERC20PermitUpgradeable, lines 47-70) checks only the deadline (line 56), consumes the holder's nonce (line 60), recovers the signer with ECDSA (line 64) and reverts unless it equals the holder (line 65), then sets the allowance. approve (ERC20Upgradeable, line 143) sets the caller's own allowance. ERC20Plus overrides transfer and transferFrom with pause and allowlist modifiers (lines 96-130) but not permit or approve, so neither is paused or allowlisted. At the block the token is not paused, its supply is 0, and MINTER_ROLE has one member, an account without code; the latest transaction burned tokens from that minter.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a closed path: permit has no pause, allowlist or phase guard, only the deadline and the nonce; isPaused() is false and the minter role is held, so tokens can be minted again.
- Ruled out: an unused implementation: this address is the proxy users call, with its own state (name Revolut GBP, DOMAIN_SEPARATOR readable); the dossier lists no other proxy of interest.
- Ruled out: a rated issue: no fixed gas amount; the ECDSA library calls the precompile with all gas, and no replay is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
