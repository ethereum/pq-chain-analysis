---
id: contract-67d9417c-rotate-signer-before-migrating
format: 2
title: Phanta Bear mint signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Minting is sold out; if the admin reopens it, a signer that moved to real code stops working until
  replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  code: bytecode
  code_url: https://etherscan.io/address/0x67d9417c9c3c250f61a83c7e8658dac487b56b09#code
  proxy_of: '0x3f15d92b2caaaacd865249ed0ff7aa413063ca41'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc5b30ee4b4e687adca5338ab3f2c3b7862908bf8'
value:
  usd: 1805
  basis: held
activity: {}
impact: liveness
action: Before reopening minting, check the mint signer's account has no real code, or replace it with setSigner.
evidence_level: bytecode
checks:
- id: signer
  storage: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  slot: '0x290c'
  is: '0x0000000000000000000000001a0e0df2c3a4c64183b286d1e8fb481c66213dca'
  says: the stored signer that both signed mint paths compare the recovered address with (getter 0xe18c7260)
  for:
  - evidence-1
  - what
- id: verify-msg
  bytecode: '0x3f15d92b2caaaacd865249ed0ff7aa413063ca41'
  has: 756e61626c6520746f20766572696679207369676e6174757265
  says: the implementation reverts with 'unable to verify signature' when the recovered address is not the stored
    signer
  for:
  - justification
  - what
- id: stock
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  data: '0x2ada8a3200000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: not enough stock
  says: 'the signed mint 0x2ada8a32 reverts for a quantity of 1 before it checks the signature: no stock left'
  for:
  - evidence-2
  - justification
  - what
- id: wl-stock
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  data: '0xb6a146df00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: not enough whitelist stock
  says: 'the signed whitelist mint 0xb6a146df reverts for a quantity of 1: whitelist stock is zero'
  for:
  - evidence-2
  - justification
  - what
- id: remaining
  storage: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  slot: '0x1f6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the remaining-supply counter (set to 9,999 by the initializer) is zero
  for:
  - notes
- id: wl-slot
  storage: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  slot: '0x2912'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the whitelist stock is zero
  for:
  - notes
- id: supply
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  fn: totalSupply()(uint256)
  is: '10000'
  says: all 10,000 tokens are minted
  for:
  - evidence-2
  - what
- id: initialized
  storage: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so the initializer that sets the supply counter cannot run again
  for:
  - notes
- id: upgrader-role
  storage: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  slot: '0x2907'
  is: '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  says: upgrades require the role keccak('UPGRADER_ROLE'), stored in slot 0x2907
  for:
  - notes
- id: owner-not-upgrader
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xc5b30ee4b4e687adca5338ab3f2c3b7862908bf8'
  is: 'false'
  says: the owner() address does not hold the upgrader role
  for:
  - notes
- id: owner-not-admin
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc5b30ee4b4e687adca5338ab3f2c3b7862908bf8'
  is: 'false'
  says: the owner() address does not hold DEFAULT_ADMIN_ROLE, which setSigner (0x6c19e783) requires
  for:
  - notes
- id: signer-nonce
  nonce: '0x1a0e0df2c3a4c64183b286d1e8fb481c66213dca'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: safe-admin
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5c76c2344f93b7b828845b926f0b3cdd32e32ad2'
  is: 'true'
  says: the Safe 0x5c76c234 holds DEFAULT_ADMIN_ROLE on the proxy
  for:
  - action
  - evidence-1
- id: safe-not-upgrader
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x5c76c2344f93b7b828845b926f0b3cdd32e32ad2'
  is: 'false'
  says: the Safe does not hold the upgrader role today
  for:
  - notes
- id: old-upgrader-1
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x91582cb98902b5d14bd89ba69c85bfef4613b448'
  is: 'false'
  says: an earlier upgrader 0x91582cb9 no longer holds the role
  for:
  - notes
- id: old-upgrader-2
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x30cf734803e6d473afbfbb80aba02f648749d4fe'
  is: 'false'
  says: an earlier upgrader 0x30cf7348 no longer holds the role
  for:
  - notes
- id: role-admin
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the upgrader role is administered by DEFAULT_ADMIN_ROLE, which the Safe holds
  for:
  - notes
- id: setsigner-safe
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x5c76c2344f93b7b828845b926f0b3cdd32e32ad2'
  is: 0x
  says: setSigner (0x6c19e783) succeeds when the admin Safe calls it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsigner-other
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: require admin permission
  says: setSigner reverts for an account without the admin role
  for:
  - what
- id: grant-upgrader-safe
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  data: '0x2f2ff15d189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e30000000000000000000000005c76c2344f93b7b828845b926f0b3cdd32e32ad2'
  from: '0x5c76c2344f93b7b828845b926f0b3cdd32e32ad2'
  is: 0x
  says: the Safe can grant itself the upgrader role
  for:
  - justification
  - what
- id: upgrade-needs-role
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  data: '0x3659cfe60000000000000000000000003f15d92b2caaaacd865249ed0ff7aa413063ca41'
  from: '0x5c76c2344f93b7b828845b926f0b3cdd32e32ad2'
  reverts_with: require upgrader permission
  says: upgradeTo reverts for the Safe until it grants itself the upgrader role
  for:
  - what
- id: safe-version
  call: '0x5c76c2344f93b7b828845b926f0b3cdd32e32ad2'
  fn: VERSION()(string)
  is: 1.3.0
  says: the admin is a Safe 1.3.0
  for:
  - notes
- id: safe-threshold
  call: '0x5c76c2344f93b7b828845b926f0b3cdd32e32ad2'
  fn: getThreshold()(uint256)
  is: '2'
  says: two of its owners must sign
  for:
  - evidence-1
- id: safe-nonce
  call: '0x5c76c2344f93b7b828845b926f0b3cdd32e32ad2'
  fn: nonce()(uint256)
  is: '8'
  says: the Safe has executed 8 transactions
  for:
  - notes
- id: safe-owner-1
  nonce: '0x6f63d5a49ce816e0c8fad2223fa38fd439ec920b'
  is: 488
  says: a Safe owner is an active account
  for:
  - notes
- id: safe-owner-2
  nonce: '0xc625e0e0acca221a2fb9ddc855df17c8c3134dbf'
  is: 347
  says: a second Safe owner is an active account
  for:
  - notes
- id: no-1271
  bytecode: '0x3f15d92b2caaaacd865249ed0ff7aa413063ca41'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector, so a signer with code is not asked another
    way
  for:
  - what
- id: name
  call: '0x67d9417c9c3c250f61a83c7e8658dac487b56b09'
  fn: name()(string)
  is: Phanta Bear
  says: the token's name on chain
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
- who: r-67d9417c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Phanta Bear, a UUPS proxy over the unverified implementation 0x3f15d92b. Its two signed mints
    compare one ecrecover result with the stored signer 0x1a0e3dca (slot 0x290c, no code, never sent a transaction).
    Only setSigner writes that slot, and it needs DEFAULT_ADMIN_ROLE. Dormant: both mints are sold out, and the
    stock counter is written only by the initializer and goes down by one per mint. Reopening takes an upgrade.
    Reader''s log read (RoleGranted and RoleRevoked over the proxy''s life, answered in feedback.md): UPGRADER_ROLE
    was granted only to 0x91582cb9 and 0x30cf7348, and revoked from both. DEFAULT_ADMIN_ROLE is held by a live 2-of-3
    Safe 1.3.0, 0x5c76c234 (nonce 8, owners with no code), which administers the upgrader role (getRoleAdmin 0x00).
    So it can grant itself the upgrade right and can rotate the signer. Re-rated LOW -> INFORMATIONAL PQ-17, dormant.
    The header admin stays the tool''s owner() 0xc5b3, which holds neither role: review.submit accepts only a check
    whose result is the address, and no getter returns a role holder. The Safe is in the Reviewer notes with hasRole
    and getRoleAdmin checks. Bytecode evidence, so a candidate. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Both signed mints compare the recovered address with stored slot 0x290c (signer, verify-msg); the Safe can setSigner and grant itself UPGRADER_ROLE, so the sold-out path is dormant; no 1271 path."
  claims: "6ab5d91706d8f0b2f95bf3fa322b466c61ae2dcf5fb054864dd9908f3e652c58"
related: []
---

## What happens

Phanta Bear's two signed mints accept a mint only when the recovered address equals a stored signer, which the admin Safe can replace. Both are sold out: all 10,000 tokens exist. The Safe could reopen minting by upgrading; a signer whose account has real code would then be refused.

## Evidence

- The [token proxy](https://etherscan.io/address/0x67d9417c9c3c250f61a83c7e8658dac487b56b09#readProxyContract) stores the mint signer; its admin, a 2-of-3 Safe, can replace it with setSigner.
- The [implementation](https://etherscan.io/address/0x3f15d92b2caaaacd865249ed0ff7aa413063ca41#code) refuses a mint of one token for lack of stock: all 10,000 tokens are minted.

## Reviewer notes

### Mechanism

Unverified implementation, read from bytecode. Both signed mints (0x2ada8a32 with a used-signature map; 0xb6a146df payable whitelist mint with a deadline) hash the arguments with the chain id, add the eth_sign prefix, recover with the ecrecover precompile (all gas forwarded) and revert 'unable to verify signature' unless the result equals the signer in slot 0x290c. setSigner (0x6c19e783) requires DEFAULT_ADMIN_ROLE and writes slot 0x290c. Before the signature, each mint checks stock: remaining supply (slot 0x1f6) and whitelist stock (slot 0x2912, whose setter is capped by slot 0x1f6). The only constant-slot writes to 0x1f6 are the initializer's 9,999 (already run) and a decrement by one per mint, so the stock cannot rise in this code. Only an upgrade reopens minting: upgradeTo requires UPGRADER_ROLE, which no one the role logs name holds today, but its role admin is DEFAULT_ADMIN_ROLE, held by a live Safe 1.3.0 (2 of 3, nonce 8, owners without code and with hundreds of transactions), which can grant it. So the path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: the stock counters cannot rise in the current code, but the admin Safe can grant itself UPGRADER_ROLE and upgrade (grant-upgrader-safe, role-admin), so a live key can reopen minting.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation (no-1271).
- Ruled out: key unset or already code: the stored signer 0x1a0e0df2 is set and has never sent a transaction, so it is presumed live (signer, signer-nonce).
- Ruled out: the scaffold's admin fact is owner() 0xc5b30ee4, which holds neither the admin nor the upgrader role; the party that can rotate the signer and grant upgrades is the Safe 0x5c76c234 (owner-not-admin, owner-not-upgrader, safe-admin).
- Ruled out: a quantity of zero passes the stock checks and reaches the signature check, but mints nothing.
- Ruled out: breaks by itself: the recovery forwards all gas, so the new recovery price does not break it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
