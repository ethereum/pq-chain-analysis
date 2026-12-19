---
id: xijinping-433d672d-signed-shortcut-lost
format: 2
title: XJP token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  name: Xijinping
  code: verified
  code_url: https://etherscan.io/address/0x433d672de9a3ebb999cd85a26352184da02f508e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; their permit signatures stop counting.
evidence_level: source
checks:
- id: permit-match
  source: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  file: Xijinping.sol
  lines:
  - 4349
  - 4354
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it equals the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  file: Xijinping.sol
  lines:
  - 4341
  - 4345
  has: if (block.timestamp > deadline) {
  says: permit's only guards before the signature are its deadline and the owner's nonce
  for:
  - what
- id: ecrecover
  source: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  file: Xijinping.sol
  lines:
  - 1231
  - 1233
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover and treats a zero result as an invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  file: Xijinping.sol
  lines:
  - 802
  - 805
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: supply
  call: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  fn: totalSupply()(uint256)
  is: 100
  says: the total supply is 100 base units
  for:
  - whose
- id: holder-balance
  call: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3fa9ccb85689932c52131d0471139d63ffba56bb'
  is: 100
  says: 0x3fa9ccb85689932c52131d0471139d63ffba56bb holds 100 base units, the whole supply
  for:
  - whose
- id: admin-role
  call: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3fa9ccb85689932c52131d0471139d63ffba56bb'
  is: true
  says: 0x3fa9ccb85689932c52131d0471139d63ffba56bb holds the default admin role
  for:
  - whose
- id: minter-role
  call: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x3fa9ccb85689932c52131d0471139d63ffba56bb'
  is: true
  says: 0x3fa9ccb85689932c52131d0471139d63ffba56bb holds the minter role
  for:
  - whose
- id: mint
  source: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  file: Xijinping.sol
  lines:
  - 4393
  - 4395
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {
  says: a minter can mint more tokens
  for:
  - notes
- id: holder-eoa
  code: '0x3fa9ccb85689932c52131d0471139d63ffba56bb'
  is: empty
  says: the holder has no code
  for:
  - notes
- id: holder-nonce
  call: '0x433d672de9a3ebb999cd85a26352184da02f508e'
  fn: nonces(address)(uint256)
  args:
  - '0x3fa9ccb85689932c52131d0471139d63ffba56bb'
  is: 0
  says: 'the holder''s permit nonce is 0: it has never used permit'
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
- who: r-433d672d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XJP token: permit recovers the owner''s ECDSA signature, with no ERC-1271; approve stays open.
    Live: guarded only by deadline and nonce, no pause. The 100-unit supply sits with one EOA, which also holds
    the admin and minter roles (from the creation RoleGranted logs, confirmed with hasRole), so whose is operator.
    LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks confirm live ECDSA-only permit, surviving direct approve, and holder state; PQ-19 fits and no duplicate is filed."
  claims: "5d3b99de809fe9920121b07039b4ac382a9a6a19c8efc5f4ff014453253e0570"
related: []
---

## What happens

The xijinping token lets a holder set an allowance by a signed permit or by calling approve directly. Permit stops for a holder whose account takes real code; approve still works, and an EIP-7702 delegation keeps permit working. Permit is open at the block: no pause guards it.

## Evidence

- [permit](https://etherscan.io/address/0x433d672de9a3ebb999cd85a26352184da02f508e#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x433d672de9a3ebb999cd85a26352184da02f508e#code) sets the caller's allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit checks only the deadline, builds the EIP-712 digest with the owner's next nonce, recovers the signer with ECDSA.recover and reverts unless it equals the owner; then it sets the allowance. ECDSA.recover calls ecrecover and reverts when it returns zero, which is what EIP-8151 returns for an owner whose account has real code; an EIP-7702 delegation still recovers. There is no ERC-1271 branch. approve sets the same allowance for the caller with no signature, so the holder keeps the act. The token has no pause function and is not upgradeable. At the block the total supply is 100 base units, all held by 0x3fa9ccb85689932c52131d0471139d63ffba56bb, an account without code that holds the default admin role and the minter role and can mint more. That account's permit nonce is 0: it has never used permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit compares the recovered address with the owner and asks the owner nothing.
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity with all gas forwarded, so no fixed gas amount is involved.
- Ruled out: a closed signed path: permit has only a deadline and a nonce check, and the code has no pause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
