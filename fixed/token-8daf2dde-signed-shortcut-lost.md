---
id: token-8daf2dde-signed-shortcut-lost
format: 2
title: Fumot permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost, and only by a holder moving to real code; a direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  name: __Token__
  code: verified
  code_url: https://etherscan.io/address/0x8daf2ddef984751335a655c37be2aa89366e37a0#code
  copies: 11
  family: 0415b76b62c51e087caf4a142c471e9e
  upgradeable: 'no'
  admin: '0x3ec3abc4933b7468671886094d2a4c797adc167d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  is: contract
  bytes: 14549
  says: the address holds its own 14,549-byte runtime code at the block, so it is not an implementation or a clone
  for:
  - notes
- id: name
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: name()(string)
  is: Fumot
  says: the token calls itself Fumot
  for:
  - what
- id: symbol
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: symbol()(string)
  is: FMT
  says: the token's symbol is FMT
  for:
  - notes
- id: supply
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token's supply is 1,000,000 FMT at the block
  for:
  - what
  - whose
- id: owner
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: owner()(address)
  is: '0x3ec3abc4933b7468671886094d2a4c797adc167d'
  says: the owner is 0x3ec3abc4933b7468671886094d2a4c797adc167d at the block
  for:
  - what
  - whose
- id: owner-balance
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ec3abc4933b7468671886094d2a4c797adc167d'
  is: '1000000000000000000000000'
  says: the owner holds the whole supply, 1,000,000 FMT, at the block
  for:
  - what
  - whose
- id: owner-code
  code: '0x3ec3abc4933b7468671886094d2a4c797adc167d'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - whose
- id: domain
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xd221ea01bb53d3a460f0b412af6b249a1cddbb3ce24d8ec05ac9b58a94a70973'
  says: the token reports its own EIP-712 domain separator at the block
  for:
  - notes
- id: permit-selector
  selector: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code carries the EIP-2612 permit selector
  for:
  - what
- id: approve-selector
  selector: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: approve(address,uint256)
  says: the code carries the direct approve selector
  for:
  - what
- id: permit-open
  source: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  file: Lionel Messi.sol
  line: 1411
  has: ) public virtual override nonReentrant {
  says: permit is open to any caller; its only modifier is the reentrancy guard
  for:
  - notes
- id: permit-ecdsa
  source: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  file: Lionel Messi.sol
  lines:
  - 1431
  - 1434
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner_) { revert ERC2612InvalidSigner(signer,
    owner_); }
  says: permit recovers the signer with ECDSA and requires the result to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approves
  source: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  file: Lionel Messi.sol
  line: 1435
  has: _approve(owner_, spender, value);
  says: a valid permit records the allowance of the owner named in it
  for:
  - evidence-1
- id: ecdsa-only
  source: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  file: Lionel Messi.sol
  line: 825
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA helper recovers with the ecrecover precompile and nothing else
  for:
  - notes
- id: approve-direct
  source: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  file: Lionel Messi.sol
  lines:
  - 1119
  - 1123
  has: function approve(address spender, uint256 amount) public virtual override nonReentrant returns (bool) { address
    owner_ = _msgSender(); _approve(owner_, spender, amount);
  says: approve records an allowance for the caller itself with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: recover-gas
  bytecode: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  has: '0x6020604051602081039080840390855afa'
  says: the one call to the recovery precompile forwards all remaining gas, so no gas amount is fixed
  for:
  - notes
- id: permit-ok
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  data: '0xd505accf0000000000000000000000004555DDB70C8e7D51FFfe492EC426F101DDc64AB90000000000000000000000000E3e6FcAbD4ae3e0c057f4B05eb12E107Cd4C3ab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b3b3829769fc9f491c380ea80896a68cdcd54b98f385319cc78fd1231accf5109068f01c5e4540f3efa77477685d5db309b813374fbf0fe18d01879644ef18acd'
  from: '0x0E3e6FcAbD4ae3e0c057f4B05eb12E107Cd4C3ab'
  is: 0x
  says: a permit signed by an account with no code passes at the block, sent by a caller that is not that account
  for:
  - evidence-1
  - evidence-3
- id: permit-bad
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  data: '0xd505accf0000000000000000000000003ec3abc4933b7468671886094d2a4c797adc167d0000000000000000000000000E3e6FcAbD4ae3e0c057f4B05eb12E107Cd4C3ab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b3b3829769fc9f491c380ea80896a68cdcd54b98f385319cc78fd1231accf5109068f01c5e4540f3efa77477685d5db309b813374fbf0fe18d01879644ef18acd'
  reverts_with: '0x4b800e46000000000000000000000000f38893fb750e0e66b79deefd869ff45d4d36abb80000000000000000000000003ec3abc4933b7468671886094d2a4c797adc167d'
  says: the same signature naming another owner is refused, with the recovered address and that owner in the error
  for:
  - evidence-3
- id: permit-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000008daf2ddef984751335a655c37be2aa89366e37a0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf0000000000000000000000004555ddb70c8e7d51fffe492ec426f101ddc64ab90000000000000000000000000e3e6fcabd4ae3e0c057f4b05eb12e107cd4c3ab00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b3b3829769fc9f491c380ea80896a68cdcd54b98f385319cc78fd1231accf5109068f01c5e4540f3efa77477685d5db309b813374fbf0fe18d01879644ef18acd000000000000000000000000000000000000000000000000000000000000000000000000000000008daf2ddef984751335a655c37be2aa89366e37a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e0000000000000000000000004555ddb70c8e7d51fffe492ec426f101ddc64ab90000000000000000000000000e3e6fcabd4ae3e0c057f4b05eb12e107cd4c3ab00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: a permit and an allowance read in one call show the allowance set to 1 by that signature
  for:
  - evidence-1
- id: approve-call
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0E3e6FcAbD4ae3e0c057f4B05eb12E107Cd4C3ab'
  - 5
  from: '0x4555DDB70C8e7D51FFfe492EC426F101DDc64AB9'
  is: true
  says: an account approves a spender by calling approve directly, with no signature
  for:
  - evidence-2
  - what
- id: nonce-unused
  call: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: nonces(address)(uint256)
  args:
  - '0x3ec3abc4933b7468671886094d2a4c797adc167d'
  is: 0
  says: the owner has not used the permit at the block
  for:
  - notes
- id: impl-slot
  storage: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - notes
- id: admin-slot
  storage: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is zero, so no proxy admin sits behind it
  for:
  - notes
- id: no-upgrade
  selector: '0x8daf2ddef984751335a655c37be2aa89366e37a0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8daf2dde, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: __Token__ (Fumot, FMT): a PQ-19 migration notice, kept. The address is a live token in use on its
    own: 14,549 bytes of its own code, both EIP-1967 slots zero, its own domain separator, and its whole 1,000,000
    supply held by the owner EOA 0x3ec3abc4, so whose is the operator. permit (Lionel Messi.sol 1431-1435) recovers
    the signer with ECDSA and requires it to equal the named owner, with neither ERC-1271 selector in the code;
    a signed permit passed from an unrelated caller and set the allowance, and the same signature naming another
    owner reverted ERC2612InvalidSigner. approve (1119-1123) sets the caller''s own allowance with no signature,
    so a holder whose account takes real code loses only the signed approval. The header name is the verified source''s
    __Token__ while the token''s on-chain name is Fumot; the card says both. INFORMATIONAL, PQ-19. The refuter agreed
    with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the verified source and the calls at the block: permit recovers with ECDSA and requires the named owner (a signed permit passed from an unrelated caller, the same signature naming another owner reverted ERC2612InvalidSigner), neither ERC-1271 selector exists, approve sets the caller's own allowance with no signature, the address runs its own code with both EIP-1967 slots zero, and the whole supply sits with the owner EOA. A holder whose account takes real code loses only the signed approval, which is the PQ-19 notice."
  claims: "3a538929c42111816722e99c7241d52ea33449bee087b213b3d777ebf486c4dc"
related: []
---

## What happens

Fumot is a token whose whole 1,000,000 FMT supply sits with its owner. A holder approves a spender with an ECDSA permit or by calling approve from its account. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working and approve stays open, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x8daf2ddef984751335a655c37be2aa89366e37a0#code) recovers the signer with ECDSA and requires it to equal the named owner, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x8daf2ddef984751335a655c37be2aa89366e37a0#code) sets the caller's own allowance with no signature, so a direct approve call does the same.
- A permit signed for one account passes from another caller; naming another owner, it is refused ([contract](https://etherscan.io/address/0x8daf2ddef984751335a655c37be2aa89366e37a0#code)).

## Reviewer notes

### Mechanism

permit (Lionel Messi.sol, lines 1395-1436) checks the deadline, increments the named owner's nonce (line 1425), builds the EIP-2612 digest (lines 1419-1430), recovers the signer with ECDSA.recover (line 1431) and reverts ERC2612InvalidSigner unless it equals the named owner (lines 1432-1434); on success it records the allowance (line 1435). ECDSA.tryRecover (line 825) calls the ecrecover precompile with all remaining gas and returns address(0) when it returns nothing, which ECDSA.recover turns into an ECDSAInvalidSignature revert. approve (lines 1119-1123) records an allowance for the caller itself with no signature. Neither ERC-1271 selector is in the runtime code. The address is not a proxy (both EIP-1967 slots are zero) and has no upgradeTo. The other guarded functions, configure, initialize and deinitialize, admit only the entropy address (the deployer, the same account as owner) and touch no allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b, and permit calls no isValidSignature.
- Ruled out: a fixed gas amount on the recovery: the one call to the recovery precompile forwards all remaining gas (GAS before STATICCALL), so the higher price under the change cannot make it fail; this is not a gas finding.
- Ruled out: a signature another party holds and the contract checks later: permit sets the allowance in the same call, so nothing is relied on after the fact.
- Ruled out: a proxy or an upgrade path: the EIP-1967 implementation and admin slots are zero, the address holds its own 14,549-byte code, and the code has no upgradeTo.
- Ruled out: an unused or retired address: it is not an implementation and no proxy runs it; it holds its own 1,000,000 FMT supply, its own EIP-712 domain, and its permit runs at the block.
- Ruled out: another signed entry point: permit is the only function that reaches a recovery, and the library's other recover helpers have no caller; transfer, approve and transferFrom take no signature, and configure, initialize and deinitialize admit only the entropy address.
- Ruled out: the sole holder being unable to sign: owner() is an account with no code at the block, so it can sign a permit today.
- Ruled out: a replay under the change: the study's record holds no replay of a transaction of this token, so no transaction is shown to fail on its sender's limit.
- Ruled out: a fault usable today: the permit check is a read-only call signed with a throwaway key, not a way to take funds.
- Ruled out: the other addresses that run this code: this card is about this address alone; its own supply, owner and domain were read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
