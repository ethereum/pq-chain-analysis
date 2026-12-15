---
id: multistrategyvault-319121f8-signed-shortcut-lost
format: 2
title: vc-UNI-V2 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  name: MultiStrategyVault
  code: verified
  code_url: https://etherscan.io/address/0x319121f8f39669599221a883bb6d7d0feef0e69c#code
  copies: 2
  family: 2549249a360ca137244f19a86de599d8
  admin: '0x89ef67a2f5d5e37540a43bdb36bac44874470ba6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  file: src/vaults/MultiStrategyVault.sol
  line: 722
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  file: src/vaults/MultiStrategyVault.sol
  line: 746
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
- id: init
  storage: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: initialize() was called at this address
  for:
  - what
- id: owner
  call: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  fn: owner()(address)
  is: '0x89ef67a2f5d5e37540a43bdb36bac44874470ba6'
  says: the vault has its own owner
  for:
  - what
- id: paused
  call: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - what
- id: maxdep
  call: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: deposits are open without a limit
  for:
  - what
- id: supply
  call: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  fn: totalSupply()(uint256)
  is: '0'
  says: the vault has issued no shares
  for:
  - what
- id: symbol
  call: '0x319121f8f39669599221a883bb6d7d0feef0e69c'
  fn: symbol()(string)
  is: vc-UNI-V2
  says: the share token's symbol is vc-UNI-V2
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
- who: r-319121f8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, INFORMATIONAL (was LOW); MultiStrategyVault initialized at this address, permit
    recovers the owner with no ERC-1271 path, approve stays; not paused, no shares yet; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ecrecover and requires recoveredAddress == owner (MultiStrategyVault.sol:722,746); no 1271 selector; direct approve (ERC20Upgradeable.sol:155-157) remains; PQ-19 fits."
  claims: "a44c8f15d792fa84c19ab0ae79098043738fe5008116f4771c1686911e3cbd4c"
related: []
---

## What happens

This vc-UNI-V2 vault lets a share holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The vault is set up and open for deposits, but has issued no shares.

## Evidence

- [permit](https://etherscan.io/address/0x319121f8f39669599221a883bb6d7d0feef0e69c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x319121f8f39669599221a883bb6d7d0feef0e69c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (src/vaults/MultiStrategyVault.sol, line 708) checks only the deadline, builds the EIP-712 digest and recovers the signer with ecrecover (line 722); the recovered address must be nonzero and equal the holder (line 746) before the allowance is set (line 750). approve (ERC20Upgradeable.sol, lines 155-157) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The address is not a proxy and runs its own state: the constructor that would disable initializers is commented out (line 50), and initialize() was called here (Initializable flag 1, owner set, name VaultCraft Uniswap V2 Vault). At the block the vault is not paused, maxDeposit is unbounded, its strategy list holds one strategy, and totalSupply and totalAssets are 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an unused implementation: this address was initialized itself (Initializable flag 1, owner 0x89ef67a2f5d5e37540a43bdb36bac44874470ba6, its own asset and strategy), and is not a proxy; no proxy pointing here is known.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit compares the recovered address with the holder directly (line 746).
- Ruled out: a closed path: permit has no pause or other guard besides the deadline, and the vault is not paused and accepts deposits; it has issued no shares yet, so no holder uses permit today.
- Ruled out: project: the source's vault name says VaultCraft (line 127), but no team page or chain record read here shows who deployed or runs this vault, so no project is stated.
- Ruled out: another copy of this code: the row counts 2 addresses running it; the dossier names no other, so it is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
