---
id: rtusd0-82dca22b-signed-shortcut-lost
format: 2
title: bUSD0 Redemption Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the gasless permit is lost once a holder's account takes real code; approve by a direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82dca22b48b14de38ccf83b03330120c4b8acfe9'
  name: RTUsd0
  project: usual
  code: verified
  code_url: https://etherscan.io/address/0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4#code
  proxy_of: '0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb5077be383cd3b13ee67d74ac0bdcc25727e2d2b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call instead of signing a permit once their accounts take real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile, with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: paused
  call: '0x82dca22b48b14de38ccf83b03330120c4b8acfe9'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: pausegate
  source: '0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PausableUpgradeable.sol
  line: 37
  has: whenNotPaused
  says: only balance updates check pause, not approvals
  for:
  - notes
- id: pauserole
  source: '0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4'
  file: src/token/RTUsd0.sol
  lines:
  - 107
  - 118
  has: onlyMatchingRole(PAUSING_CONTRACTS_ROLE)
  says: pause and unpause are gated by roles in the registry access contract
  for:
  - notes
- id: supply
  call: '0x82dca22b48b14de38ccf83b03330120c4b8acfe9'
  fn: totalSupply()(uint256)
  is: '790147113208710280660309'
  says: the supply is 790,147.11 tokens at 18 decimals, held by holders
  for:
  - evidence-3
  - whose
- id: decimals
  call: '0x82dca22b48b14de38ccf83b03330120c4b8acfe9'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals
  for:
  - evidence-3
- id: team
  source: '0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4'
  file: src/token/RTUsd0.sol
  line: 37
  has: Usual Tech team
  says: the verified source names the Usual team as its author
  for:
  - project
- id: adminowner
  call: '0xb5077be383cd3b13ee67d74ac0bdcc25727e2d2b'
  fn: owner()(address)
  is: '0xaaDa24358620d4638a2eE8788244c6F4b197Ca16'
  says: the ProxyAdmin is owned by a Safe
  for:
  - notes
- id: upgradefn
  selector: '0xb5077be383cd3b13ee67d74ac0bdcc25727e2d2b'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin has upgradeAndCall
  for:
  - notes
- id: threshold
  call: '0xaada24358620d4638a2ee8788244c6f4b197ca16'
  fn: getThreshold()(uint256)
  is: '8'
  says: the Safe that owns the ProxyAdmin needs 8 signatures
  for:
  - notes
- id: impllocked
  storage: '0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x000000000000000000000000000000000000000000000000ffffffffffffffff'
  says: the implementation's initializers are disabled
  for:
  - notes
- id: proxyinit
  storage: '0x82dca22b48b14de38ccf83b03330120c4b8acfe9'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-82dca22b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: bUSD0 Redemption Token proxy (EIP-1967, runs RTUsd0 0x35afced1, Usual): permit recovers the holder
    with ECDSA only (no ERC-1271 selector), and approve does the same act by a direct call. INFORMATIONAL PQ-19:
    a holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.
    Path live at the block: permit checks only the deadline and nonce, pause gates only transfers, and the token
    is not paused. Fix: an upgrade through ProxyAdmin 0xb5077be3, owned by the Safe 0xaada2435. Supply about 790,147
    tokens; the proxy holds $0. Refuter agreed; no corrections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover/ecrecover and no ERC-1271 (ERC20PermitUpgradeable.sol 66-71, ECDSA.sol 142); approve stays (155-158); paused() false, path stated live"
  claims: "96889f0a188d36a8df8ef4252d41579bb7bfef289fde81abfaaea34c5aabf5a9"
related: []
---

## What happens

This token lets a holder set a spender's allowance by a direct approve call or by a permit signature, which it recovers with ECDSA and compares with the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4#code) recovers the signature with ECDSA, requires it to match the owner, then sets the allowance.
- [approve](https://etherscan.io/address/0x35afced133786a3e57fd1fe4c4ce32e48a1d94c4#code) sets the same allowance for the caller with no signature.
- [The token](https://etherscan.io/address/0x82dca22b48b14de38ccf83b03330120c4b8acfe9#readProxyContract) is not paused and has a supply of about 790,147 tokens.

## Reviewer notes

### Mechanism

The proxy delegates to RTUsd0, an ERC-20 with OpenZeppelin's ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol 49-72) checks the deadline, uses the owner's nonce, recovers the EIP-712 hash with ECDSA.recover, which calls ecrecover (ECDSA.sol 142) with all remaining gas, and requires the result to equal owner before _approve. approve (ERC20Upgradeable.sol 155-158) sets the same allowance for msg.sender. Neither checks pause or the blacklist: only _update (RTUsd0.sol 138-152, ERC20PausableUpgradeable.sol 37) does, so spending an allowance via transferFrom needs the token unpaused; paused() is false at the block. pause() needs PAUSING_CONTRACTS_ROLE and unpause() UNPAUSING_CONTRACTS_ROLE in the registry access contract (RTUsd0.sol 107-118). The signed path is live at the block: its only guards are the deadline and the nonce, which no setter changes. The proxy can be upgraded through its ProxyAdmin 0xb5077be3 (upgradeAndCall), whose owner is the Safe 0xaada2435 with threshold 8.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the implementation's source has no isValidSignature, and ECDSA.recover only calls ecrecover (ECDSA.sol 142).
- Ruled out: a gas amount fixed in the code: ecrecover is the Solidity built-in, which forwards all gas, so nothing fails with nobody migrating.
- Ruled out: a closed path: paused() is false at the block, and permit and approve do not check pause anyway.
- Ruled out: the implementation 0x35afced1 used alone: its Initializable slot holds the max value (initializers disabled), while this proxy's holds 1 and carries the supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
