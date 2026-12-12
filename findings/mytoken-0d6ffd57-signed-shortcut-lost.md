---
id: mytoken-0d6ffd57-signed-shortcut-lost
format: 2
title: UMACO Gold Token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop, for holders who move to real code; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x45d02a67db8a166dc2f0b8dbb7c46c804a3bdaa4#code
  proxy_of: '0x45d02a67db8a166dc2f0b8dbb7c46c804a3bdaa4'
  copies: 2
  family: e3e4d47b2007f1c2c79e041c408b35bf
  upgradeable: 'yes'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve, not permit, from any holder account that moves to real code, the admin's
  included.
evidence_level: source
checks:
- id: permit-recover
  source: '0x45d02a67db8a166dc2f0b8dbb7c46c804a3bdaa4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x45d02a67db8a166dc2f0b8dbb7c46c804a3bdaa4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: a zero recovery becomes InvalidSignature, which recover turns into the ECDSAInvalidSignature revert
  for:
  - justification
  - what
- id: approve
  source: '0x45d02a67db8a166dc2f0b8dbb7c46c804a3bdaa4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upgrade-role
  source: '0x45d02a67db8a166dc2f0b8dbb7c46c804a3bdaa4'
  file: src/erc20.sol
  lines:
  - 135
  - 139
  has: onlyRole(ADMIN_ROLE)
  says: upgrades are authorized by ADMIN_ROLE
  for:
  - notes
- id: token-name
  call: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  fn: name()(string)
  is: UMACO Gold Token
  says: the token's name is UMACO Gold Token
  for:
  - what
- id: supply
  call: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  fn: totalSupply()(uint256)
  is: '1982423000000000000000000'
  says: 1,982,423 tokens exist
  for:
  - evidence-2
  - what
  - whose
- id: admin-balance
  call: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff25623a42e617dc48b00f022c7382edea312e9d'
  is: '1982423000000000000000000'
  says: the admin holds the whole supply
  for:
  - evidence-2
  - what
  - whose
- id: admin-default-role
  call: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xff25623a42e617dc48b00f022c7382edea312e9d'
  is: 'true'
  says: 0xff25...2e9d also holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: pause-update
  source: '0x45d02a67db8a166dc2f0b8dbb7c46c804a3bdaa4'
  file: src/erc20.sol
  lines:
  - 143
  - 148
  has: override(ERC20Upgradeable, ERC20PausableUpgradeable)
  says: the pause hooks only _update, which moves balances, not approvals
  for:
  - notes
- id: admin-role
  call: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xff25623a42e617dc48b00f022c7382edea312e9d'
  is: 'true'
  says: 0xff25...2e9d holds ADMIN_ROLE
  for:
  - what
  - whose
- id: admin-eoa
  code: '0xff25623a42e617dc48b00f022c7382edea312e9d'
  is: empty
  says: the admin is an account with no code
  for:
  - what
- id: mint-tx
  tx: '0xb27c19b43b9e449a3130e44dba443a2ceaf209769f7c0e9442f1a93cdb53b570'
  to: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  ok: true
  says: the transaction that minted the supply to the admin succeeded
  for:
  - evidence-2
- id: mint-log
  logs: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000ff25623a42e617dc48b00f022c7382edea312e9d'
  from: 24763351
  to: 24763351
  count: 1
  has: 01a3cb5dbd44cb30fc0000
  says: in the mint's block 24,763,351 this token minted 1,982,423 tokens, the whole supply, to the admin 0xff25...2e9d
  for:
  - evidence-2
- id: not-paused
  call: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: initialized
  storage: '0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '1'
  says: the proxy has been initialized
  for:
  - notes
- id: admin-nonce-before
  nonce: '0xff25623a42e617dc48b00f022c7382edea312e9d'
  at: 24839485
  is: 17
  says: the admin had sent 17 transactions before block 24,839,486
  for:
  - notes
- id: admin-nonce-at
  nonce: '0xff25623a42e617dc48b00f022c7382edea312e9d'
  at: 24839486
  is: 18
  says: its 18th transaction is in block 24,839,486
  for:
  - notes
- id: admin-nonce
  nonce: '0xff25623a42e617dc48b00f022c7382edea312e9d'
  is: 18
  says: the admin has sent nothing since block 24,839,486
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
- who: r-0d6ffd57, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UMACO Gold Token proxy (MyToken): permit checks only ECDSA.recover against the named owner (no
    ERC-1271, no code-size branch), and a zero recovery reverts; approve stays open. Live: not paused. The admin
    EOA holds the whole supply of 1,982,423 tokens (whose = operator). LOW -> INFORMATIONAL PQ-19, liveness. The
    refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; pinned checks confirm the active proxy, unpaused state, admin holdings and roles, with no duplicate."
  claims: "3291a499d30efaf108ea63bc368ead206632423eef288591034841d04036b717"
related: []
---

## What happens

UMACO Gold Token lets holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Today its admin, a plain account, holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x0d6ffd5714fb1ac6ce2c322793f6ec61f063813b#code) accepts a signature only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.
- The [mint](https://etherscan.io/tx/0xb27c19b43b9e449a3130e44dba443a2ceaf209769f7c0e9442f1a93cdb53b570) sent the supply to the admin, which still holds all of it.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running MyToken at 0x45d0...daa4, initialized (initializable slot 1) as UMACO Gold Token. permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 digest, calls ECDSA.recover and requires the recovered address to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, and ECDSA.tryRecover maps a zero recovery to InvalidSignature, so recover reverts with ECDSAInvalidSignature() (ECDSA lines 190-192, 277). There is no ERC-1271 branch. approve (ERC20Upgradeable, lines 143-145) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. The token is not paused, and pausing gates transfers, not approvals. At the block totalSupply is 1,982,423 tokens and the admin 0xff25...2e9d, an account with no code, holds all of them; it holds ADMIN_ROLE and DEFAULT_ADMIN_ROLE, and ADMIN_ROLE alone authorizes upgrades (_authorizeUpgrade, lines 135-139). The admin's nonce went from 17 to 18 at block 24,839,486 and is still 18 at the block, so it has sent nothing since.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable lines 64-66).
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all remaining gas, and a permit is spent when submitted, so nothing breaks with nobody migrating.
- Ruled out: a closed path: the proxy is initialized, not paused, and has a holder with a balance, so permit is live.
- Ruled out: an unused implementation: this address is the proxy users call; the implementation's constructor disables its own initializers.
- Ruled out: users' money: the admin's balance equals totalSupply at the block, so no other account holds the token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
