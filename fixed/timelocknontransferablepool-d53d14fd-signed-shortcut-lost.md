---
id: timelocknontransferablepool-d53d14fd-signed-shortcut-lost
format: 2
title: SCTZNLP holders lose signed delegation when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves the account to real code loses the signed delegation; the direct call stays, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  name: TimeLockNonTransferablePool
  code: verified
  code_url: https://etherscan.io/address/0xd53d14fddf2e4d9107624b720209cc9d16befd53#code
  copies: 2
  family: e090dc94d982500a4f2f4430cd6d22ad
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Delegate voting power by a direct call if you move your account to real code.
evidence_level: source
checks:
- id: code
  code: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  is: contract
  bytes: 15236
  says: the 15,236-byte contract at the block is the code every other check runs
  for:
  - notes
- id: symbol
  call: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  fn: symbol()(string)
  is: SCTZNLP
  says: the token's symbol, so SCTZNLP names this token's holders
  for:
  - notes
- id: supply
  call: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  fn: totalSupply()(uint256)
  is: '1429036350223850'
  says: 'live pool-token supply: positions exist for the delegation paths'
  for:
  - what
  - whose
- id: held
  call: '0x3e436c4908c64c93d80ca6a2694b53bd970c4e33'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  is: '1429000000000000'
  says: the pool holds its depositors' locked LP tokens, the value behind the minted pool token
  for:
  - whose
- id: dom
  call: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x11f19361948463e4bc9dc273a8e879661a2aa7d5a0bd046da08a503dba9f34e4'
  says: 'the EIP-712 domain is set: the signed paths are initialized and live'
  for:
  - notes
- id: deposit-mints
  source: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  file: contracts/TimeLockPool.sol
  lines:
  - 78
  - 92
  has: depositToken.safeTransferFrom(_msgSender(), address(this), _amount);
  says: a deposit pulls the depositor's LP tokens in and mints the pool token for the receiver
  for:
  - what
  - whose
- id: withdraw-direct
  source: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  file: contracts/TimeLockPool.sol
  lines:
  - 94
  - 96
  has: function withdraw(uint256 _depositId, address _receiver) external {
  says: withdrawing a deposit is a direct call on the caller's own deposits, checking no signature
  for:
  - notes
- id: permit
  source: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  file: draft-ERC20Permit.sol
  lines:
  - 56
  - 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit writes the allowance only when the signature recovers the owner named in it
  for:
  - what
- id: deleg-sig
  source: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  file: ERC20Votes.sol
  lines:
  - 142
  - 149
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's voting power
  for:
  - evidence-1
  - justification
  - what
- id: del-direct
  source: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  file: ERC20Votes.sol
  lines:
  - 126
  - 128
  has: _delegate(_msgSender(), delegatee);
  says: the direct delegate call moves the caller's own voting power, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nontransfer
  source: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  file: TimeLockNonTransferablePool.sol
  lines:
  - 26
  - 31
  has: revert("NON_TRANSFERABLE");
  says: 'the token''s transfer override reverts for every from, to and amount: no pool token can move'
  for:
  - justification
  - what
- id: transferfrom
  source: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  file: ERC20.sol
  lines:
  - 158
  - 166
  has: _spendAllowance(from, spender, amount);
  says: 'transferFrom is the only allowance consumer: it spends the allowance and then reverts in the transfer'
  for:
  - what
- id: erc1271a
  bytecode: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  has: '0x1626ba7e'
  absent: true
  says: 'the final ERC-1271 selector appears nowhere in the runtime code: accounts with code are never asked through
    it'
  for:
  - notes
- id: erc1271b
  bytecode: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - notes
- id: zero-revert
  call: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 9999999999
  - 27
  - '0xfffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a signature that recovers nothing is rejected - the gate an account with real code falls into under the
    change
  for:
  - notes
- id: sig-ok
  call: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 9999999999
  - 28
  - '0xaace1779ef688d1c813d4c7d89161134959a6a4ebf3cf1e6279871f5f7358e7d'
  - '0x3ccc7c7c8047486df724b25f24aeeb22ade33fe7b31ac7bc5ffc16b6e7e98227'
  is: 0x
  says: 'a fresh key''s valid delegation signature executes the whole path at the pinned block: recovery, nonce,
    delegation move'
  for:
  - evidence-1
- id: permit-ok
  call: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3440a9a7e698190a8bc66820d4de1b2f6ec2b9f2'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 9999999999
  - 28
  - '0x43a347d16b46a318101511a7e9e72d291bf5610049cdcbb3c9a8785f14c0f8ac'
  - '0x1032577b0b5eedb5fe7d145afeee08a6481916fdd8a3877f23e0e73b3ae05c96'
  is: 0x
  says: a permit the contract validates against its named owner executes at the pinned block, though its allowance
    is unspendable
  for:
  - notes
- id: del-ok
  call: '0xd53d14fddf2e4d9107624b720209cc9d16befd53'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x3440a9a7e698190a8bc66820d4de1b2f6ec2b9f2'
  is: 0x
  says: 'the same fresh key''s direct delegate call passes: the act needs no signature'
  for:
  - action
  - evidence-2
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
- who: r-d53d14fd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TimeLockNonTransferablePool (SCTZNLP), a pool escrowing depositors'' locked UNI-V2 LP and minting
    a non-transferable voting token. Kept as PQ-19 INFORMATIONAL migration notice: the pool token carries permit
    and delegateBySig beside their direct calls, both recovering through plain ECDSA.recover with no ERC-1271 path,
    so a holder whose account takes real code loses signed delegation, while the direct delegate call stays and
    nothing locks — impact liveness. The old row overstated permit: the transfer override reverts unconditionally
    and transferFrom is the only allowance consumer, so a permit''s allowance can never be spent; the real loss
    is delegateBySig only. Executed checks prove the signed paths live at the block (a fresh key''s delegateBySig,
    permit and delegate all ran). The pool holds unpriced LP, so value.usd 0 and whose stays empty; the study''s
    tables hold no call counts, so activity stays empty, and the row''s ''1 more address runs this code'' is unverified
    — left in Reviewer notes. Fix: delegate voting power by a direct call if you move your account to real code.
    No corrections needed: author and refuter agreed on every field, and verify_card (another model, from --prepare)
    accepted; the study''s LOW rating is re-rated to INFORMATIONAL by the migration-notice rubric.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check, including executed calls: a fresh key's delegateBySig, permit and direct delegate all ran at the block, transfers revert so permit's allowance is unspendable, and no 1271 path exists."
  claims: "ba2979fb0c57285688282afd81b139249a77c9bad63227786f3b831b938b3b05"
related: []
---

## What happens

This pool escrows users' locked LP tokens and mints a non-transferable voting token. A holder whose account takes real code loses signed delegation; a direct call works, nothing is locked, and an EIP-7702 delegation still signs. Permit grants an allowance no one can spend: every transfer reverts.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xd53d14fddf2e4d9107624b720209cc9d16befd53#code) recovers the signer with ECDSA and delegates that signer's voting power.
- [delegate](https://etherscan.io/address/0xd53d14fddf2e4d9107624b720209cc9d16befd53#code) delegates the caller's own voting power with no signature; a fresh key's call passes at the block.

## Reviewer notes

### Mechanism

BasePool inherits ERC20Votes and ERC20Permit, so the pool token carries both signed shortcuts beside their direct calls. permit (draft-ERC20Permit.sol lines 41-60) requires the signature to recover the owner named in it, over the EIP-712 domain of this token's name, version 1, chain id 1 and this address, before writing that owner's allowance. delegateBySig (ERC20Votes.sol lines 133-150) recovers the signer the same way and moves that signer's voting power to the delegatee after the signer's stored nonce matches. Both recover through the high-level precompile call at ECDSA.sol line 169, which passes all remaining gas. The direct paths act on the caller: delegate (lines 126-128) and approve (ERC20.sol lines 136-140). The token is non-transferable, so a permit's allowance can never be spent, and deposits, withdrawals and reward claims (TimeLockPool.sol lines 67-92 and 94-123) check no signature. At the block the pool-token supply stands over the escrowed LP tokens (supply, held), and a fresh key's delegation signature, its permit and its direct delegate call all executed (sig-ok, permit-ok, del-ok).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) appears in the runtime code (erc1271a, erc1271b), and both recoveries compare plain ecrecover output (permit, deleg-sig).
- Ruled out: A fixed gas amount: ECDSA.sol line 169 calls the precompile at high level and passes all remaining gas, so nothing fails with nobody migrating.
- Ruled out: A stored signer set: permit compares the recovery with the owner named in the call, delegateBySig with that signer's nonce; no address is stored otherwise.
- Ruled out: A closed or paused path: the domain is set (dom) and a fresh key's delegation signature, permit and direct delegate call all executed at the block (sig-ok, permit-ok, del-ok); no pause exists.
- Ruled out: A dead pool: 1,429,036,350,223,850 pool tokens are outstanding over the escrowed LP tokens (supply, held); the tables hold no call counts here, so last use is unknown.
- Ruled out: Implementation code: the scaffold read no proxy pattern, no delegation and no upgrade selectors; the card describes this address alone.
- Ruled out: A rated failure with nobody migrating: nothing re-checks a signature another party holds; a signer taking code only stops its own signatures.
- Ruled out: A way to spend an allowance: the transfer override reverts for every from, to and amount (nontransfer), transferFrom is the only consumer and reverts with the transfer (transferfrom), and nothing enables transfers or changes the code.
- Ruled out: Another address running this code: the dossier lists no copies and the tables hold no family addresses, so the card claims nothing about other addresses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
