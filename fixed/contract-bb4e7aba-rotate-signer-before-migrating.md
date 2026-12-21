---
id: contract-bb4e7aba-rotate-signer-before-migrating
format: 2
title: Signing key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Calls need the authorizer's signature; the owner can swap that key before its account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setAuthorizer with a new key before the authorizer's account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  has: 5b6001546001600160a01b0316610b5582858561106d565b6001600160a01b031614610b7c57604051638baa579f60e01b815260040160405180910390fd5b
  says: the signer recovered from the signature must equal the stored value in slot 1, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  has: 5b604080515f808252602082018084528a905260ff841692820192909252606081018590526080810184905260019060a0016020604051602081039080840390855afa15
  says: the signature is recovered with the ecrecover precompile (address 1) and all remaining gas
  for:
  - evidence-1
  - what
- id: zero
  bytecode: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  has: fd5b5050604051601f1901519150506001600160a01b03811661119657604051638baa579f60e01b815260040160405180910390fd
  says: a zero (empty) recovery result reverts
  for:
  - evidence-1
  - what
- id: auth
  storage: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  slot: '0x1'
  is: '0xb9c060fae32112777b04f452964803643cdcf56e'
  says: the stored authorizer is this account
  for:
  - justification
  - what
- id: authcode
  code: '0xb9c060fae32112777b04f452964803643cdcf56e'
  is: empty
  says: the authorizer account has no code at the block
  for:
  - what
- id: owner
  storage: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  slot: '0x0'
  is: '0x5aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
  says: the owner is this account
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x5aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: setauth
  bytecode: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  has: 5b5f546001600160a01b031633146103f057604051635fc483c560e01b815260040160405180910390fd5b6001600160a01b0381166104175760405163d92e233d60e01b815260040160405180910390fd5b6001546040516001600160a01b038084169216907fd33a2de0a3cd6d4bc7adaf5b27ad1cae45d5bc621c76795836207895f853e279905f90a3600180546001600160a01b0319166001600160a01b039290921691909117905556
  says: an owner-only function rejects the zero address and writes the new value into slot 1, the authorizer
  for:
  - action
  - justification
  - what
- id: disp
  bytecode: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  has: 63058a628f146100fe57806316c38b3c1461011f5780633644e5151461013e5780633e6998af14610184575b5f80fd5b348015610109575f80fd5b5061011d610118366004611315565b6103c656
  says: selector 0x058a628f (setAuthorizer(address)) jumps to that owner-only function
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: caller
  bytecode: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  has: 5b6001600160a01b0316336001600160a01b0316146106bb57604051638eb5b89160e01b815260040160405180910390fd
  says: the call reverts unless its address argument is the caller
  for:
  - notes
- id: tf
  bytecode: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  has: 5b6001600160a01b038316903060608601356111a156
  says: the amount is pulled from that address into this contract with transferFrom
  for:
  - notes
- id: tx
  tx: '0x8feb78b697382476cc75806a3b0ce485b7480de87c39346f941ce535851ccfea'
  to: '0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0'
  ok: true
  says: a call to this contract on 13 Sep 2026 succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bb4e7aba, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signing key must be rotated before its account moves to real code. A call needs a signature that
    recovers to the stored authorizer, an account with no code today. If that account takes real code, the recovery
    fails and calls revert; an EIP-7702 delegation keeps working. The owner can set a new authorizer with setAuthorizer.
    Call setAuthorizer with a new key before the authorizer''s account moves to real code. INFORMATIONAL PQ-17 (candidate),
    kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows whose money
    it is).'
related: []
---

## What happens

A call needs a signature that recovers to the stored authorizer, an account with no code today. If that account takes real code, the recovery fails and calls revert; an EIP-7702 delegation keeps working. The owner can set a new authorizer with setAuthorizer.

## Evidence

- [Bytecode](https://etherscan.io/address/0xbb4e7aba7dee38312fff4d8a7b292c3c32ba32e0#code) compares the recovered signer with the stored authorizer and reverts if they differ or nothing is recovered.
- [A call on 13 Sep 2026](https://etherscan.io/tx/0x8feb78b697382476cc75806a3b0ce485b7480de87c39346f941ce535851ccfea) to this contract succeeded.

## Reviewer notes

### Mechanism

The entry function (selector 0xa64f0a79, unverified code read from bytecode) builds a typed-data digest, rejects a digest already used, then ecrecovers the 65-byte signature (low-s, v 27/28; the precompile gets all gas, no fixed amount) and requires the result to equal storage slot 1 (authorizer()). A zero recovery reverts, which is what EIP-8151 returns for an account with real code. setAuthorizer(address) (0x058a628f) is owner-only (slot 0), rejects the zero address and writes slot 1. The caller must also equal the 'from' argument; USDT is pulled from that caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector in the code, and the only STATICCALLs are balanceOf, allowance and the ecrecover precompile.
- Ruled out: Direct path: the only non-owner entry function needs the signature; the other external functions are owner-gated or views.
- Ruled out: Fixed gas: the ecrecover call forwards all gas (GAS opcode), so no gas amount is fixed.
- Ruled out: Key state: the authorizer has no code and has sent no transaction (nonce 0); the owner is an account with no code and nonce 4. paused() is false.
- Ruled out: Users' own accounts: the caller is msg.sender, never recovered, so a user moving to real code is not affected.
- Ruled out: Copies/dependents: none in the dossier; no replay listed.

### Questions

- Who holds the authorizer key, and which team runs this contract? Neither source nor chain shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
