---
id: wethtester-10a66a5d-signed-shortcut-lost
format: 2
title: Wrapped Ether Tester permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permits of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  name: WETHTester
  code: verified
  code_url: https://etherscan.io/address/0x10a66a5dc2aa94ff7d9d212409f381c5c252687a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: tester
  source: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  file: test/TestContracts/WETHTester.sol
  line: 8
  has: contract WETHTester is ERC20Faucet, IWETH {
  says: the contract is WETHTester, a test contract built on ERC20Faucet
  for:
  - what
- id: faucet
  source: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  file: test/TestContracts/ERC20Faucet.sol
  line: 8
  has: contract ERC20Faucet is ERC20Permit, Ownable {
  says: ERC20Faucet inherits OpenZeppelin's ERC20Permit
  for:
  - what
- id: name
  call: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  fn: name()(string)
  is: Wrapped Ether Tester
  says: the token's name is Wrapped Ether Tester
  for:
  - what
- id: permit-deadline
  source: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 57
  - 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit checks only its deadline before the signature
  for:
  - what
- id: permit-recover
  source: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to be the owner named in the call, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-recovery
  source: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: ecrecover is called with all gas and a zero recovery is reported as InvalidSignature
  for:
  - justification
  - what
- id: zero-revert
  source: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on that error'
  for:
  - justification
  - what
- id: approve
  source: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder's account through the legacy ERC-1271 interface
  for:
  - what
- id: no-pause
  selector: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  fn: paused()
  absent: true
  says: the code has no pause switch
  for:
  - what
- id: supply
  call: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: owner
  call: '0x10a66a5dc2aa94ff7d9d212409f381c5c252687a'
  fn: owner()(address)
  is: '0xeba5864d192954D02FB0dA889bd1BD60493d83F6'
  says: the owner is 0xeba5864d
  for:
  - notes
- id: owner-code
  code: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
  is: empty
  says: the owner has no code at the block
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
- who: r-10a66a5d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WETHTester (Wrapped Ether Tester) 0x10a66a5d, a verified test WETH built on OpenZeppelin 4.x
    ERC20Permit and Ownable. permit recovers the EIP-712 signer with ECDSA.recover and requires it to equal owner;
    a zero recovery reverts with ''ECDSA: invalid signature''. approve sets the same allowance with no signature.
    It has no ERC-1271 path and no pause switch. Owner 0xeba5864d has no code at the block. Live but empty at block
    26,438,999: totalSupply 0, no ETH. Not upgradeable. Rated INFORMATIONAL, impact liveness, PQ-19 signed-shortcut-lost:
    holders whose accounts take real code lose permit and keep approve; an EIP-7702 delegation keeps working. whose
    null because nobody holds any token. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; guards leave permit open, pinned reads confirm zero supply and ETH, and no duplicate is listed."
  claims: "df4879c41fb3cd3ae1d2bf8afcf3f0d8759839541f3828fd583b33e62ad6fbd4"
related: []
---

## What happens

Wrapped Ether Tester, a test WETH token, lets holders approve spenders by ECDSA-signed permit or by approve. Holders whose accounts take real code lose permit and keep approve; an EIP-7702 delegation keeps working. Permit has no pause; at the block no token exists and the contract holds no ETH.

## Evidence

- [permit](https://etherscan.io/address/0x10a66a5dc2aa94ff7d9d212409f381c5c252687a#code) sets an allowance only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

WETHTester inherits ERC20Faucet, which inherits OpenZeppelin 4.x ERC20Permit and Ownable. permit (ERC20Permit.sol, lines 49-68) checks only the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover reports InvalidSignature (ECDSA.sol, lines 139-141) and recover reverts with "ECDSA: invalid signature" (line 27). approve (ERC20.sol, lines 136-139) sets the same allowance for the caller with no signature, so the act stays open by a direct call. An EIP-7702 delegation still recovers. The code has no pause switch, so the signed path is open. totalSupply is 0 and the contract holds no ETH at block 26,438,999. The owner, 0xeba5864d, has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit recovers with ECDSA only (ERC20Permit.sol, lines 64-65).
- Ruled out: a rated issue: ecrecover is called through Solidity with all gas forwarded (ECDSA.sol, line 139), and no party holds a signature the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no guard beyond its deadline, and the code has no paused() function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
