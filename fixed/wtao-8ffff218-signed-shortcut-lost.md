---
id: wtao-8ffff218-signed-shortcut-lost
format: 2
title: Wrapped TAO holders whose accounts take real code lose permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: approve still sets the same allowance, and no tokens are locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ffff2186934410c56c46dbe18f99ab94d388fa0'
  name: WTAO
  code: verified
  code_url: https://etherscan.io/address/0x8ffff2186934410c56c46dbe18f99ab94d388fa0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x8ffff2186934410c56c46dbe18f99ab94d388fa0'
  file: WTAO.sol
  line: 2149
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: permit-owner
  source: '0x8ffff2186934410c56c46dbe18f99ab94d388fa0'
  file: WTAO.sol
  lines:
  - 2150
  - 2155
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner, then approves for the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x8ffff2186934410c56c46dbe18f99ab94d388fa0'
  file: WTAO.sol
  lines:
  - 438
  - 442
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  selector: '0x8ffff2186934410c56c46dbe18f99ab94d388fa0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer's code through ERC-1271
  for:
  - evidence-1
  - what
- id: supply
  call: '0x8ffff2186934410c56c46dbe18f99ab94d388fa0'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wTAO exists at the block
  for:
  - evidence-3
  - what
- id: not-paused
  call: '0x8ffff2186934410c56c46dbe18f99ab94d388fa0'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: minter
  call: '0x8ffff2186934410c56c46dbe18f99ab94d388fa0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xbaee152907be2030f3c69955c80d7a0cc7511753'
  is: 'true'
  says: 0xbaee...1753 holds the minter role at the block
  for:
  - notes
- id: minter-eoa
  code: '0xbaee152907be2030f3c69955c80d7a0cc7511753'
  is: empty
  says: the minter is an account with no code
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
- who: r-8ffff218, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WTAO, an ERC-20 token with an ECDSA-only permit; no supply yet, but a live account can mint. PQ-19,
    INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. Zero supply and the minter are read."
  claims: "f5956454f1fcb06efc0ba2650916871706f26e8018ee7ad6881a2d799180ef0b"
related: []
---

## What happens

Wrapped TAO lets a holder set an allowance by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its supply is zero at this block, and it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x8ffff2186934410c56c46dbe18f99ab94d388fa0#code) recovers the signer with ECDSA and requires it to be the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x8ffff2186934410c56c46dbe18f99ab94d388fa0#code) sets the caller's own allowance with no signature.
- [totalSupply](https://etherscan.io/address/0x8ffff2186934410c56c46dbe18f99ab94d388fa0#readContract) is zero at this block: no holder has a balance yet.

## Reviewer notes

### Mechanism

WTAO is OpenZeppelin ERC20 with ERC20Permit, Burnable, Pausable and AccessControl. permit (WTAO.sol lines 2132-2155) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (line 2149, which calls ecrecover at line 901) and reverts unless it equals owner, then calls _approve. Under EIP-8151 an owner whose account has real code recovers to nothing, so permit reverts for it. approve (lines 438-442) sets the same allowance for msg.sender with no signature, so the holder keeps the act. Nothing else in the contract recovers a signature. At block 26,438,999 totalSupply is 0 and paused() is false; the address 0xbaee152907be2030f3c69955c80d7a0cc7511753 (an account with no code, nonce 2), which deployed the contract, holds DEFAULT_ADMIN_ROLE, MINTER_ROLE and PAUSER_ROLE, so minting can start at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and permit calls only ECDSA.recover (lines 2149-2152).
- Ruled out: a proxy or upgrade path: no upgradeTo selector; the scaffold found no proxy slots.
- Ruled out: a rated issue: the recovery goes through ecrecover with all gas forwarded (ECDSA library), no fixed gas amount; no other party's held signature is re-checked later.
- Ruled out: the role holders: their keys are used by direct calls (mint, burnFromBridge, pause), never by signature, so their migration changes nothing here. hasRole was read only for 0xbaee...1753; other role holders, if any, need RoleGranted logs over the contract's life, which the gateway does not serve in one range.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
