---
id: penguina-ad7d5347-signed-shortcut-lost
format: 2
title: Penguina (PENGA) holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  name: Penguina
  code: verified
  code_url: https://etherscan.io/address/0xad7d5347837cf4d67221c2458bee4db5aa95c2b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c9b776e4f41b76648f4fd7689697207a6653cb4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell PENGA holders whose accounts will take real code to approve spenders by a direct call instead of a
  signed permit.
evidence_level: source
checks:
- id: name
  call: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  fn: name()(string)
  is: Penguina
  says: the token's name is Penguina
  for:
  - what
- id: symbol
  call: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  fn: symbol()(string)
  is: PENGA
  says: the token's symbol is PENGA
  for:
  - what
- id: supply
  call: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: the supply is 1e29 base units, 100 billion tokens of 18 decimals
  for:
  - what
- id: mint-once
  source: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  file: Penguina.sol
  lines:
  - 4324
  - 4332
  has: _mint(msg.sender, MAX_SUPPLY);
  says: the constructor mints the fixed supply of 100 billion once to the deployer
  for:
  - what
- id: no-mint
  bytecode: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  has: 40c10f19
  absent: true
  says: the code holds no public mint(address,uint256) selector
  for:
  - what
- id: owner
  call: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  fn: owner()(address)
  is: '0x5c9B776e4F41B76648f4Fd7689697207A6653Cb4'
  says: the owner is 0x5c9b776e
  for:
  - what
- id: owner-eoa
  code: '0x5c9b776e4f41b76648f4fd7689697207a6653cb4'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: owner-bal
  call: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5c9b776e4f41b76648f4fd7689697207a6653cb4'
  is: '99993840880000000000000000000'
  says: the owner holds 99,993,840,880 tokens, 99.99% of the supply
  for:
  - what
- id: permit-recover
  source: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  file: Penguina.sol
  line: 4099
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  file: Penguina.sol
  lines:
  - 4100
  - 4104
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  file: Penguina.sol
  lines:
  - 855
  - 857
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  file: Penguina.sol
  line: 880
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  from: '0x8400794626Cd0F748976799B0FeA62d3633dAA1f'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b72eddc87d46d771e01d179e8a3510a31f7102855032318f632b691af2227691f08ffc8ae0b10d1935e6a5065215d9e26107b3608896c107db667f05ba6029c9d'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271
  call: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b72eddc87d46d771e01d179e8a3510a31f7102855032318f632b691af2227691f08ffc8ae0b10d1935e6a5065215d9e26107b3608896c107db667f05ba6029c9d'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - what
- id: no1271-bytes
  bytecode: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - what
- id: approve
  source: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  file: Penguina.sol
  lines:
  - 4388
  - 4396
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0xad7d5347837cf4d67221c2458bee4db5aa95c2b6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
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
- who: r-ad7d5347, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Penguina (PENGA) 0xad7d5347: standalone OpenZeppelin ERC20Permit token, not a proxy (EIP-1967
    slot empty). permit recovers the signer with ECDSA.recover and requires it to equal the named owner, with no
    ERC-1271 branch. A zero recovery reverts with ECDSAInvalidSignature, so a holder whose account takes real code
    loses permit; an EIP-7702 delegation keeps working. approve still sets the caller''s allowance directly. The
    fixed 1e29 supply is minted once and the code has no public mint. Owner 0x5c9b776e has no code and holds 99,993,840,880
    tokens. The path is live at block 26438999: a permit from a fresh key succeeds in eth_call. Rated INFORMATIONAL
    as a PQ-19 migration notice (signed-shortcut-lost), confirmed. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA-only permit, zero-recovery rejection, surviving direct approve, and supply/owner claims; no duplicate is filed."
  claims: "5ec699c9d976ad6c32d2410aa8c6fe15fa9dfd47acbdd0d1b77373259395de20"
related: []
---

## What happens

Penguina (PENGA) has a fixed supply of 100 billion; its owner, an account without code, holds 99.99% of it, and a holder can approve a spender by permit or by approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xad7d5347837cf4d67221c2458bee4db5aa95c2b6#code) accepts only an ECDSA signature of the named holder; a zero recovery reverts.
- [approve](https://etherscan.io/address/0xad7d5347837cf4d67221c2458bee4db5aa95c2b6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 4082-4105) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 4099) and reverts with ERC2612InvalidSigner unless it equals the named owner (line 4100), then sets that owner's allowance (line 4104). ECDSA.recover calls ecrecover with all remaining gas, flags a zero result (lines 855-857) and reverts with ECDSAInvalidSignature (line 880). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so that holder's permit reverts; an EIP-7702 delegation still recovers. Penguina overrides approve (lines 4388-4396) to set the caller's own allowance with no signature, so the holder keeps the same act by a direct call. The constructor mints the fixed supply of 100 billion once to the deployer (lines 4324, 4332), and the code has no public mint. At the block the supply is 1e29 base units and the owner 0x5c9b776e, an account with no code, holds 99,993,840,880 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature selector is not in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit signed by a fresh key for its own address succeeds in an eth_call at the block.
- Ruled out: an unused implementation: this address is not a proxy (its EIP-1967 implementation slot is empty) and holds its own supply; it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and a permit only sets an allowance the holder can also set with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
