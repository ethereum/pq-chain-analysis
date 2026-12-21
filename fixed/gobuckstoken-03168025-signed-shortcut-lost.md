---
id: gobuckstoken-03168025-signed-shortcut-lost
format: 2
title: GoBucks permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03168025af98ef150696646ea433f08c9821769f'
  name: GoBucksToken
  project: bitgo
  code: verified
  code_url: https://etherscan.io/address/0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef#code
  proxy_of: '0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef'
  copies: 2
  family: c0cc48ec7d9472a3202feb2ed13fca71
  upgradeable: 'yes'
  admin: '0xdd605befd312a5fd54819c3de390776705a0cec5'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders directly, not by permit, from any holder account before it takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 67
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: zero-recovery
  source: '0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - what
- id: approve
  source: '0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bitgo
  source: '0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef'
  file: contracts/GoBucksToken.sol
  line: 12
  has: BitGo's internal reward token
  says: the verified source calls GoBucks BitGo's internal reward token
  for:
  - project
  - what
- id: name
  call: '0x03168025af98ef150696646ea433f08c9821769f'
  fn: name()(string)
  is: GoBucks Reward
  says: the token is named GoBucks Reward
  for:
  - what
- id: supply
  call: '0x03168025af98ef150696646ea433f08c9821769f'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: 100 billion tokens exist
  for:
  - what
  - whose
- id: bal-wallet
  call: '0x03168025af98ef150696646ea433f08c9821769f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x14c73ce0ff00668dc0f6e56485ff8c7b9da6599e'
  is: '99750000000000000000000000000'
  says: 0x14c7...599e holds 99.75 billion tokens, 99.75% of the supply
  for:
  - what
  - whose
- id: bal-vault
  call: '0x03168025af98ef150696646ea433f08c9821769f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96678e9b74795fd5d046e8e258bdf5a117975d28'
  is: '250000000000000000000000000'
  says: 0x9667...5d28 holds the other 250 million tokens
  for:
  - whose
- id: owner
  call: '0x03168025af98ef150696646ea433f08c9821769f'
  fn: owner()(address)
  is: '0xDd605BEfd312a5fd54819C3de390776705a0cEc5'
  says: the token's owner is 0xdd60...cec5
  for:
  - what
  - whose
- id: parent
  call: '0xdd605befd312a5fd54819c3de390776705a0cec5'
  fn: parentAddress()(address)
  is: '0x14c73Ce0FF00668dC0f6E56485fF8C7B9DA6599E'
  says: the owner is a forwarder whose parent is 0x14c7...599e
  for:
  - what
  - whose
- id: vault-owner
  call: '0x96678e9b74795fd5d046e8e258bdf5a117975d28'
  fn: owner()(address)
  is: '0xDd605BEfd312a5fd54819C3de390776705a0cEc5'
  says: the other holder is owned by the token's owner
  for:
  - whose
- id: wallet-code
  code: '0x14c73ce0ff00668dc0f6e56485ff8c7b9da6599e'
  is: empty
  says: the main holder has no code at the block
  for:
  - notes
- id: permit-nonce-wallet
  call: '0x03168025af98ef150696646ea433f08c9821769f'
  fn: nonces(address)(uint256)
  args:
  - '0x14c73ce0ff00668dc0f6e56485ff8c7b9da6599e'
  is: '0'
  says: the main holder has never had a permit accepted
  for:
  - what
- id: permit-nonce-vault
  call: '0x03168025af98ef150696646ea433f08c9821769f'
  fn: nonces(address)(uint256)
  args:
  - '0x96678e9b74795fd5d046e8e258bdf5a117975d28'
  is: '0'
  says: the other holder has never had a permit accepted
  for:
  - notes
- id: allowance
  call: '0x03168025af98ef150696646ea433f08c9821769f'
  fn: allowance(address,address)(uint256)
  args:
  - '0x14c73ce0ff00668dc0f6e56485ff8c7b9da6599e'
  - '0x96678e9b74795fd5d046e8e258bdf5a117975d28'
  is: '750000000000000000000000000'
  says: 0x14c7 allows 0x9667 to pull 750 million more tokens
  for:
  - notes
- id: flush
  tx: '0x61009aabffbedb7e2d14bb6f0f1a1941396d28b423957767b2f0f8e74825d1de'
  to: '0xdd605befd312a5fd54819c3de390776705a0cec5'
  ok: true
  says: the owner forwarder flushed the minted supply to its parent
  for:
  - notes
- id: wallet-nonce-before
  nonce: '0x14c73ce0ff00668dc0f6e56485ff8c7b9da6599e'
  is: 7
  at: 24861306
  says: 0x14c7 had sent 7 transactions before block 24,861,307
  for:
  - notes
- id: wallet-nonce-at
  nonce: '0x14c73ce0ff00668dc0f6e56485ff8c7b9da6599e'
  is: 8
  at: 24861307
  says: 0x14c7 sent its eighth transaction in block 24,861,307
  for:
  - notes
- id: wallet-nonce-now
  nonce: '0x14c73ce0ff00668dc0f6e56485ff8c7b9da6599e'
  is: 8
  says: 0x14c7 has sent nothing since block 24,861,307
  for:
  - notes
- id: mint-log
  logs: '0x03168025af98ef150696646ea433f08c9821769f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24758611
  to: 24758611
  count: 1
  has: dd605befd312a5fd54819c3de390776705a0cec5
  says: the deployment mints the supply to the owner forwarder 0xdd60...cec5
  for:
  - notes
- id: flush-log
  logs: '0x03168025af98ef150696646ea433f08c9821769f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24827286
  to: 24827286
  count: 1
  has: 14c73ce0ff00668dc0f6e56485ff8c7b9da6599e
  says: the forwarder's flush moves the supply to 0x14c7...599e
  for:
  - notes
- id: permit-guards
  source: '0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 55
  - 60
  has: if (block.timestamp > deadline) {
  says: permit's only guards before the recovery are the deadline and the owner's nonce
  for:
  - notes
- id: initialized
  storage: '0x03168025af98ef150696646ea433f08c9821769f'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's Initializable state records initialize as done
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
- who: r-03168025, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GoBucks token (BitGo''s internal reward token, per the verified source): permit is ECDSA only
    (no ERC-1271); approve stays open; no pause, so live. The operator''s own accounts hold everything: parent wallet
    0x14c7 (no code) 99.75%, vault 0x9667 owned by the token owner 0.25%; neither ever used permit (nonces 0) (whose
    = operator). LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish a live ECDSA-only permit beside direct approve, matching PQ-19; header and holder claims pass, and no duplicate is listed."
  claims: "d58c55853ceb5f2a0ca8cf7f69be59e90ad10bbd7667a2c1835956bd7cf93808"
related: []
---

## What happens

BitGo's GoBucks token lets holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The wallet behind its owner holds 99.75% of the supply and has never used permit.

## Evidence

- [permit](https://etherscan.io/address/0x7e6a5b26ed8e9031eb258d8a6cde7d35364482ef#code) sets an allowance only when ECDSA recovery returns the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs GoBucksToken. permit (ERC20PermitUpgradeable, lines 47-70) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover turns a zero recovery into InvalidSignature and recover reverts with ECDSAInvalidSignature() (ECDSA lines 190-192, 202-206, 276-277). There is no ERC-1271 branch. approve (ERC20Upgradeable, lines 143-147) sets the caller's allowance without a signature, so the act stays open by a direct call. permit has no pause or other guard besides the deadline and the nonce, so the path is live. At the block totalSupply is 100 billion tokens: 0x14c7...599e, an account with no code, holds 99.75 billion and a contract at 0x9667...5d28, whose owner is the token's owner, holds 250 million with an allowance of 750 million from 0x14c7. The token's owner 0xdd60...cec5 is a forwarder whose parentAddress is 0x14c7; it received the whole mint and flushed it to 0x14c7. Both holders' permit nonces are 0. 0x14c7 has sent no transaction since block 24,861,307 (nonce 7 before it, 8 at it and at the block).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit recovers with ECDSA only (ERC20PermitUpgradeable lines 64-67).
- Ruled out: a rated issue: the recovery forwards all gas through the precompile, and nobody holds a permit the token checks later; nothing breaks with nobody migrating.
- Ruled out: an unused implementation: this address is the proxy; it is initialized, its owner is set and the supply is minted.
- Ruled out: a closed path: permit has no pause or switch; only the deadline and the per-owner nonce guard it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
