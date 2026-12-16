---
id: blitz-9ae799e8-rotate-signer-before-migrating
format: 2
title: Blitz engagement claims stop when the signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: The claim works until the signer account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  name: Blitz
  code: verified
  code_url: https://etherscan.io/address/0x9ae799e88bacadbe798f1ee8040f6672b1470a29#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8ed7461a98259d03b1f7a2a2ce7000a54e78617'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Set a fresh signer key with setSigner before this account, which is also the contract's owner, takes real
  code.
evidence_level: source
checks:
- id: sig-site
  source: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  file: src/Blitz.sol
  lines:
  - 273
  - 277
  has: recoveredSigner == signerAddress
  says: the claim accepts a signature only when it recovers to the stored signing key
  for:
  - evidence-1
  - what
- id: claim-path
  source: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  file: src/Blitz.sol
  lines:
  - 152
  - 162
  has: BEG(begToken).transfer(msg.sender, _amount)
  says: the signed claim pays the caller Beg tokens from this contract's balance
  for:
  - what
- id: setter
  source: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  file: src/Blitz.sol
  lines:
  - 227
  - 228
  has: signerAddress = _signerAddress
  says: the owner-only setSigner replaces the stored signing key
  for:
  - action
  - evidence-2
  - justification
- id: signer-key
  storage: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  slot: '0x08'
  is: '0x000000000000000000000000a8ed7461a98259d03b1f7a2a2ce7000a54e78617'
  says: the stored signing key at the block is this address
  for:
  - action
  - evidence-2
- id: signer-slot-link
  bytecode: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  has: 600880546001600160a01b0319166001600160a01b0392909216919091179055
  says: the compiled setSigner writes the masked address into storage slot 8, tying the key to that slot
  for:
  - notes
- id: owner-key
  call: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  fn: owner()(address)
  is: '0xa8Ed7461a98259D03B1f7A2a2cE7000A54e78617'
  says: the contract's owner at the block is the same address as the stored signing key
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  code: '0xa8ed7461a98259d03b1f7a2a2ce7000a54e78617'
  is: empty
  says: the owner and signer account holds no code, so it signs as an ordinary account today
  for:
  - justification
- id: owner-active
  nonce: '0xa8ed7461a98259d03b1f7a2a2ce7000a54e78617'
  min: 1
  says: that account has sent transactions and is live
  for:
  - notes
- id: oz-recover
  source: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery library reverts when the precompile returns no address, which is what EIP-8151 does for real
    code
  for:
  - what
- id: eip-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change as pinned: ecrecover returns nothing when the recovered account has real code, and an EIP-7702
    delegation still recovers'
  for:
  - what
- id: beg-balance
  call: '0xbe6be64e9e5042b6e84e4c27956cce6353efa5f5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  is: 0
  says: the contract holds no Beg tokens at the block
  for:
  - what
- id: beg-token
  bytecode: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  has: 7f000000000000000000000000be6be64e9e5042b6e84e4c27956cce6353efa5f5
  says: the Beg token's address is fixed in the runtime code as the token the claim pays
  for:
  - what
- id: all-gas
  bytecode: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery call gives the precompile at 0x01 all remaining gas, not a fixed amount, so it does not fail
    on activation day
  for:
  - notes
- id: no-1271
  selector: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: no-proxy
  storage: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'no implementation slot: this address runs its own final code'
  for:
  - notes
- id: reward-rate
  call: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  fn: begPerBlitz()(uint256)
  is: 0
  says: the staking reward rate is zero at the block
  for:
  - notes
- id: supply-full
  call: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  fn: totalSupply()(uint256)
  is: 10000
  says: all 10,000 tokens of the fixed maximum are minted
  for:
  - notes
- id: guard-sim
  call: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  data: '0x243a90a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000413b130a662a685ceee335bae1c86d1bc08f93f70668c046fb6619a63b25455c3943008b82b15326b103f01e786552a07401b7af065e843cc8028dc405c963d1d31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x377cda713170b09bc00f53b79564833704048502'
  reverts_with: '0x8baa579f'
  says: a claim signed by a key other than the stored one reverts with the contract's InvalidSignature error
  for:
  - notes
- id: accept-sim
  call: '0x9ae799e88bacadbe798f1ee8040f6672b1470a29'
  data: '0x243a90a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000413b130a662a685ceee335bae1c86d1bc08f93f70668c046fb6619a63b25455c3943008b82b15326b103f01e786552a07401b7af065e843cc8028dc405c963d1d31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x377cda713170b09bc00f53b79564833704048502'
  override:
    '0x9ae799e88bacadbe798f1ee8040f6672b1470a29':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x000000000000000000000000377cda713170b09bc00f53b79564833704048502'
  is: ''
  says: with the stored key pointed at the test signer, the same claim runs to completion today
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ae799e8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Blitz engagement claims (verified source): isValidSignature recovers the claim signature with
    solady ECDSA.recover and requires it to equal the stored signerAddress (Blitz.sol 268-278) — the signer and
    the owner are the same live plain EOA (nonce 165), so the rotation must happen before that one account migrates,
    since it is also the account that would call setSigner afterwards. Re-rated LOW to INFORMATIONAL: PQ-17 migration
    notice — claims stop counting once that account takes real code (ECDSA.recover then reverts ECDSAInvalidSignature
    on the pinned change; an EIP-7702 delegation keeps working), until the owner sets a new signer; nothing breaks
    on activation day and nothing is locked. Correcting the old placement: the recovery forwards all remaining gas
    (no fixed-gas PQ-14 break; ruled out from the runtime byte pattern). No engagement claim on record (the study''s
    traces hold no recovery; the 90-day calls were a user''s approval multicall; 0 Beg, reward rate 0, sale fully
    minted) — kept as the card''s question needing a whole-history log scan. Author and refuter agree (21 re-run
    checks, the refuter re-running both executed simulations verbatim); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match source and node: one stored signer key (slot 8 = owner), owner-only setSigner, OZ recover reverts when ecrecover returns empty; path live at block; no duplicate."
  claims: "a49e9e453982b15c884aa8849be26b41ed0366842fed1c7e5afdd49c677e0370"
related: []
---

## What happens

Blitz pays Beg tokens to a caller whose nonce and a stored signing key's signature check out. It holds no Beg at the block, so nothing pays out today. Once the signer account takes real code, its signature stops counting and every claim reverts. An EIP-7702 delegation keeps counting here.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x9ae799e88bacadbe798f1ee8040f6672b1470a29#code) recovers the signature with ECDSA and accepts only one stored signing key.
- [setSigner](https://etherscan.io/address/0x9ae799e88bacadbe798f1ee8040f6672b1470a29#code) replaces the stored key; the key and this contract's owner are the same address.

## Reviewer notes

### Mechanism

claimEngagement (lines 152-162) requires nonces[msg.sender] == nonce, then isValidSignature (lines 273-277): the hash of (user, amount, nonce, this address) behind the EIP-191 prefix, recovered with OpenZeppelin ECDSA.recover, accepted only if the recovered address equals the stored signerAddress. That key is private storage slot 8: the compiled setSigner writes the masked address there, and a simulated call with slot 8 pointed at a test address accepted that key's signature while the same call without the override reverted with the contract's InvalidSignature error. Slot 8 and owner() hold the same address, so the signing key is the contract's owner: an account with no code that has sent transactions. setSigner (lines 227-228, onlyOwner) is the only writer of the key; there is no ERC-1271 selector and no EIP-1967 implementation slot, so no upgrade can rewrite the check. The recovery is the code's only call to the precompile at 0x01 and forwards all remaining gas, so nothing fails on EIP-8151's activation day. Under EIP-8151 an account with real code stops recovering: the precompile returns nothing, OpenZeppelin's recover reverts (its lines 142-144), and every claim reverts until the owner installs a different key; an EIP-7702 delegation still recovers. The claim pays Beg from the contract's balance, zero at the block; the reward rate is 0 and all 10,000 tokens are minted. No claim transaction is on record; the last 90 days' calls were approvals.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the precompile call, which would fail for everyone on activation day: the code forwards all remaining gas to the recovery, so nothing fails until the signer migrates.
- Ruled out: An ERC-1271 path or code-size branch for a signer with code: the only comparison is the recovered address against the stored key, and the ERC-1271 selector is absent.
- Ruled out: A signature another party already holds and the contract re-checks later: the claim checks the signature in the same call that pays, so this stays a notice.
- Ruled out: A real claim to replay: the study's traces hold no recovery for this code, so two simulated calls at the block show the guard instead.
- Ruled out: Other copies or proxies: the code family is this address alone, and the EIP-1967 implementation slot is empty.
- Ruled out: The path being closed for good: the sale ending does not gate the claim, and anyone can fund it by sending Beg; the stored key is live (no code).
- Ruled out: A second way to authorize a claim without the signer: no function pays Beg to a caller except this claim and the owner's rescue sweep, which pays the owner.

### Questions

- Whether anyone ever called the engagement claim needs a log scan over the whole history, which the gateway refuses an agent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
