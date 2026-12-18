---
id: flooreditions-eb3cc3ec-rotate-signer-before-migrating
format: 2
title: Floor Originals allowlist signer must be replaced before its account takes code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account takes real code, and the owner can then replace the
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  name: FloorEditions
  code: verified
  code_url: https://etherscan.io/address/0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2abe3fc24e45966d995a19d15621d8d5bbf2a180'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signing key with setSigningAddress before that account takes real code; an EIP-7702 delegation
  keeps signing.
evidence_level: executed
checks:
- id: compare
  source: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  file: contracts/floor_editions.sol
  lines:
  - 179
  - 180
  has: if (recoveredAddress != signingKey) revert InvalidSignature();
  says: the mint gate reverts unless the signature recovers to the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  fn: name()(string)
  is: Floor Originals
  says: the collection the gate protects is Floor Originals
  for:
  - what
- id: gate-open
  call: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  fn: whitelistIsActive()(bool)
  is: true
  says: the allowlist mint's switch is on at the block, so the signed path is live
  for:
  - justification
  - what
- id: signer-slot
  storage: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  slot: '0xf'
  is: '0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: the stored signing key at the block is the account the December 2022 mints recovered
  for:
  - notes
- id: signer-eoa
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the signing key's account holds no code today and signs as a plain key
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  min: 1
  says: the signing key is a live account that has sent transactions
  for:
  - notes
- id: probe-reject
  call: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  data: '0x11d44fb60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416944fdac87d3c8981b6f7933cbc761a030ff90ba82128792b199e57a0eab7aac788cfe3e749e21aebd3acd13b60307032dedc3178cb307455e390742939075511b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000d113'
  reverts_with: '0x8baa579f'
  says: at the block a signature from any other key over the same digest fails the mint gate's signer compare
  for:
  - evidence-1
  - what
- id: probe-accept
  call: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  data: '0x11d44fb60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000416944fdac87d3c8981b6f7933cbc761a030ff90ba82128792b199e57a0eab7aac788cfe3e749e21aebd3acd13b60307032dedc3178cb307455e390742939075511b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000d113'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x00000000000000000000000044a0e3366e2be9d04c2c2e7c3c9ac5b3407ebe83'
  says: 'with the key''s slot pointed at a test key, that key''s signature passes the gate: the compare runs against
    the stored slot'
  for:
  - notes
- id: owner
  call: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  fn: owner()(address)
  is: '0x2abe3fc24e45966d995a19d15621d8d5bbf2a180'
  says: the owner that can replace the stored key
  for:
  - what
- id: owner-nonce
  nonce: '0x2abe3fc24e45966d995a19d15621d8d5bbf2a180'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - notes
- id: operator
  call: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  data: '0x9010d07c97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b9290000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000391fd74d878489981015635959c7c970e13ad057'
  says: the operator role has a holder who can call the setter too
  for:
  - what
- id: setter-lines
  source: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  file: contracts/floor_editions.sol
  lines:
  - 160
  - 162
  has: function setSigningAddress(
  says: setSigningAddress replaces the stored key
  for:
  - action
  - evidence-3
- id: guard-lines
  source: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  file: contracts/mason/utils/Administrable.sol
  lines:
  - 25
  - 28
  has: modifier onlyOperatorsAndOwner()
  says: the setter is open only to the owner or an operator-role holder
  for:
  - action
  - evidence-3
- id: setter-guard
  call: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  data: '0x31beb605000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  from: '0x000000000000000000000000000000000000d113'
  reverts_with: '0xea8e4eb5'
  says: the setter refuses callers that are neither the owner nor an operator
  for:
  - evidence-3
- id: setter-owner
  call: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  data: '0x31beb605000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  from: '0x2abe3fc24e45966d995a19d15621d8d5bbf2a180'
  reverts: false
  says: the same rotation call from the owner passes, so the key can be replaced
  for:
  - action
  - justification
- id: airdrop
  source: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  file: contracts/floor_editions.sol
  lines:
  - 65
  - 69
  has: onlyOperatorsAndOwner
  says: the only other mint is reserved to the owner and operators, so users have no signature-free mint
  for:
  - notes
- id: supply
  call: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  fn: totalSupply()(uint256)
  is: 636
  says: 636 tokens of the collection are minted and held by their owners
  for:
  - notes
- id: mint-tx
  tx: '0x76d9c10e3ba4e78e850ff72ae959b74d55212abbba4dddd6948347b9bcc867d2'
  to: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  ok: true
  says: a real allowlist mint ran through this contract's signed mint and succeeded
  for:
  - evidence-2
- id: recent-tx
  tx: '0x5f12e97c3cfd0c5f63c5c04536360e02380382ca98c80c146094b8d1a4375e0f'
  to: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  ok: true
  says: a recent transaction changed an operator approval on this collection
  for:
  - notes
- id: erc1271
  bytecode: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 entry, so a key whose account holds code has no other way to pass
  for:
  - notes
- id: lib-ec
  source: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  file: contracts/mason/utils/ECDSA.sol
  lines:
  - 27
  - 29
  has: 0x01, // Address of `ecrecover`.
  says: the recovery calls the signature precompile directly
  for:
  - notes
- id: lib-gas
  source: '0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28'
  file: contracts/mason/utils/ECDSA.sol
  line: 28
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all remaining gas, so the change's higher recovery price does not break the call by
    itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb3cc3ec, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FloorEditions ''Floor Originals'' (verified source): the user mint gates on a signature that
    must recover to the stored signing key (slot 15, a codeless EOA), with no ERC-1271 selector in the runtime code;
    the key is replaceable by the live owner EOA (77 transactions) or the operator role via setSigningAddress. Re-rated
    LOW to INFORMATIONAL: PQ-17 migration notice — every allowlisted mint reverts once the key''s account takes
    real code, until the owner or operator rotates it; an EIP-7702 delegation keeps working. The path is live, not
    dormant: the whitelist switch is on, the key is set, and the refuter''s end-to-end probe (a mint eth_call with
    the signing slot pointed at a working keyless key) succeeded at the block. The last real signed mint was December
    2022 (stated); the recent transactions are operator-approval changes. Open question kept: who runs this collection
    and holds the signing key (no check can name them). 0 ETH held. Author and refuter agree (24 re-run checks including
    the slot-override proof); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check matches the source and node: gate compares against stored slot 0xf (probes), key codeless and live, setter open to owner/operator, whitelist on; no ERC-1271 or other mint path."
  claims: "92e43d9cbba92e30bdeb782f04660841878e6284c410c265f149e11fe6e14a76"
related: []
---

## What happens

The Floor Originals collection gates its user mint on a signature that recovers to a stored signing key. The gate is on and the key holds no code; once that account takes real code, allowlisted mints revert until the owner or an operator replaces the key. An EIP-7702 delegation keeps working.

## Evidence

- The [mint gate](https://etherscan.io/address/0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28#code) reverts unless the signature recovers to the stored signing key.
- A [signed mint](https://etherscan.io/tx/0x76d9c10e3ba4e78e850ff72ae959b74d55212abbba4dddd6948347b9bcc867d2) ran through this contract with a 65-byte signature and succeeded.
- [setSigningAddress](https://etherscan.io/address/0xeb3cc3ec20ccf0ff6f9d7bb06243b468588f7e28#code) replaces the key for the owner or an operator; other callers are refused.

## Reviewer notes

### Mechanism

mint(uint256,bytes) builds the EIP-712 digest over a fixed domain (name DiscountToken, version 1, chain id, this address) and the type Minter(wallet=msg.sender, count=edition), recovers the 65-byte signature with an ECDSA library that gives the precompile all remaining gas, and reverts InvalidSignature unless the recovered address equals the stored signingKey (slot 15, 0xd05f…9e4); a zero key disables the gate. The whitelist switch must be on (it is at the block), then the mint checks the edition's supply and the caller's per-wallet count. setSigningAddress, open to the owner or an OPERATOR_ROLE holder, replaces the key. At block 26,438,999 the key is 0xd05f…9e4 (no code, 10 outgoing transactions), the owner 0x2aBE…a180 is a live account, the operator role has one holder, and 636 tokens are minted. Probes: a test key's signature over the digest reverts InvalidSignature; with the key's slot pointed at the test key, its signature returns true; the setter refuses a stranger and passes for the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the recovery is a direct precompile call with no ERC-1271 branch, the runtime code holds no isValidSignature selector, and a foreign key's signature reverts.
- Ruled out: A fixed-gas break at activation: the recovery gives the precompile all remaining gas, so the change's higher recovery price does not fail the call by itself.
- Ruled out: A signature re-checked after others relied on it: the mint verifies the signature in the same call that mints; nothing stores it for later.
- Ruled out: A closed path: the whitelist switch is on and the key is set at the block, and with the key's slot pointed at a test key that key's signature passes the gate end to end.
- Ruled out: That nobody can rotate: the owner's rotation call passes at the block, the owner has sent 77 transactions, and the operator role's holder can call the setter too.
- Ruled out: A signature-free mint for users: the only other mint, airdrop, is owner-or-operator only, so a user cannot mint without the signature.
- Ruled out: Use: the recent transactions change operator approvals, not signed mints, and the signed mint's last run in the study's tables is December 2022; the notice stands because the gate is on and the key is set.
- Ruled out: Copies: the dossier lists no other address running this code.

### Questions

- The verified source and the chain do not name the team that runs this collection or holds the signing key; the action addresses whoever controls the owner account or the operator role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
