---
id: contract-7b16491c-rotate-signer-before-migrating
format: 2
title: Paymaster's sponsor key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Sponsorship stops if the sponsor key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b16491c8d9eb30cb3a164469543cf34b4620862#code
  copies: 5
  family: 7a309a92695247e38753435a4f52b8da
  upgradeable: 'no'
  admin: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: no-vouch
action: Replace the sponsor key with setConfig before that key's account takes real code.
evidence_level: bytecode
checks:
- id: entry
  call: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the paymaster is bound to the ERC-4337 EntryPoint v0.7 address
  for:
  - what
- id: validate
  bytecode: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  has: 6308ead730
  says: the code dispatches validatePaymasterUserOp (0x08ead730)
  for:
  - what
- id: recover
  bytecode: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  has: 60015afa
  says: the only call to the precompile at address 1 (PUSH1 1, GAS, STATICCALL) forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  has: 6261642073706f6e736f7220736967
  says: the code carries the revert text 'bad sponsor sig'
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  fn: sponsorSigner()(address)
  is: '0x69dc8D81eC680BbA39864df78b71558be4a8f29a'
  says: the stored sponsor key is set to this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x69dc8d81ec680bba39864df78b71558be4a8f29a'
  is: empty
  says: the sponsor key's account has no code at the block
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the code
  for:
  - what
- id: setconfig
  bytecode: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  has: 63ed2ae9f1
  says: the code dispatches setConfig(address,address,bytes4) (0xed2ae9f1), which writes the sponsor key
  for:
  - action
  - justification
- id: ownerguard
  bytecode: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  has: 4f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572
  says: the code carries the Ownable 'caller is not the owner' check
  for:
  - action
  - justification
- id: owner
  call: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  fn: owner()(address)
  is: '0xc94695817bC7b36d150a1288C6eB35360d015e1F'
  says: the owner is this address
  for:
  - action
  - justification
- id: ownerlive
  nonce: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  min: 445
  says: the owner account has sent 445 transactions, so it is live
  for:
  - action
- id: deposit
  call: '0x7b16491c8d9eb30cb3a164469543cf34b4620862'
  fn: getDeposit()(uint256)
  is: 0
  says: the paymaster's EntryPoint deposit is zero at the block
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7b16491c, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: evidence-1 (loose wording, not wrong): when recovery fails the revert is ''ECDSA: invalid signature'',
    ''bad sponsor sig'' is only for a different recovered address; dormancy: the card could say that the only call
    in 90 days was setConfig and the paymaster holds no deposit, so it sponsors nothing now (a live owner could
    restart it); could-not-check whether it ever sponsored, no wide log scan allowed'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paymaster''s sponsor key must be replaced before its account takes real code. This ERC-4337 paymaster
    sponsors gas for user operations only when they carry a signature from its stored sponsor key. If that key''s
    account takes real code, the signature no longer recovers and requests are refused; an EIP-7702 delegation keeps
    working. At the block it holds no deposit. Replace the sponsor key with setConfig before that key''s account
    takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored sponsor key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "ec8276170a23bcae1e71eb76493f4607e50387e075644ea1bf1019856b21b091"
related: []
---

## What happens

This ERC-4337 paymaster sponsors gas for user operations only when they carry a signature from its stored sponsor key. If that key's account takes real code, the signature no longer recovers and requests are refused; no vouch can be set in the bundler's validation. At the block it holds no deposit.

## Evidence

- [The paymaster's code](https://etherscan.io/address/0x7b16491c8d9eb30cb3a164469543cf34b4620862#code) recovers the signature with the ECDSA precompile and reverts with "bad sponsor sig" otherwise.
- The [sponsor key](https://etherscan.io/address/0x69dc8d81ec680bba39864df78b71558be4a8f29a) is a plain account with no code at the block.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. validatePaymasterUserOp (0x08ead730) first requires the caller to be the EntryPoint v0.7, loads the sponsor key from storage slot 1, checks the user operation's call target and selector against slot 2 (allowedTarget, allowedSelector), takes a 65-byte signature from paymasterAndData and recovers it through one STATICCALL to the precompile at address 1 with all remaining gas (no fixed gas). The recovered address (zero when nothing is recovered) is compared with the stored key; a mismatch reverts with 'bad sponsor sig'. setConfig(address,address,bytes4) (0xed2ae9f1) calls the Ownable owner check and then writes slots 1 and 2, so the owner can install a new key. Under EIP-8151 a key whose account has real code recovers nothing, so validation reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent and the only STATICCALL besides the precompile one reads the EntryPoint deposit.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so there is no gas finding.
- Ruled out: key state: the sponsor key is set (slot 1) and has no code at the block; the owner is a live account (nonce 445) with no code.
- Ruled out: an unused copy: the address is configured and its only call in the last 90 days is the owner's setConfig; it holds no ETH and no EntryPoint deposit, so it is dormant at the block.
- Ruled out: four other addresses run the same code; their state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
