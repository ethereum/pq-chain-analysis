---
id: contract-ccc1825c-rotate-signer-before-migrating
format: 2
title: Kagami mint pass signer must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the admin can replace the signer with setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccc1825cf04cae4d497b202d1434ec0f79ee535f'
  code: bytecode
  code_url: https://etherscan.io/address/0xccc1825cf04cae4d497b202d1434ec0f79ee535f#code
  proxy_of: '0x3724b94a4fd6e980e9972666bce85d6cab586756'
  copies: 1
  upgradeable: 'yes'
  admin: '0x09e4b1360245fefec758376dde5ea18d53787be8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code, if the pass mint is reopened.
evidence_level: bytecode
checks:
- id: name
  call: '0xccc1825cf04cae4d497b202d1434ec0f79ee535f'
  fn: name()(string)
  is: Kagami
  says: the token at this address is named Kagami
  for:
  - what
- id: call-verify
  bytecode: '0x3724b94a4fd6e980e9972666bce85d6cab586756'
  has: 5b6123de3385858080601f01602080910402602001604051908101604052809392919081815260200183838082843760009201919091525061333792505050565b151560000361240057604051635f23e90760e11b815260040160405180910390fd
  says: mintPass passes msg.sender and the signature to the verify routine and reverts when it returns false
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0x3724b94a4fd6e980e9972666bce85d6cab586756'
  has: 5b61022a546040516bffffffffffffffffffffffff19606085901b1660208201526000916001600160a01b031690613387906034016040516020818303038152906040528051906020012084613c07565b6001600160a01b031614939250505056
  says: the verify routine hashes the caller's address, recovers the signer and compares it by EQ with the address
    in slot 0x22a
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x3724b94a4fd6e980e9972666bce85d6cab586756'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xccc1825cf04cae4d497b202d1434ec0f79ee535f'
  slot: '0x22a'
  is: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  says: the stored signer is 0x76a0308a
  for:
  - what
- id: signer-code
  code: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  is: empty
  says: the signer is an account without code today
  for:
  - notes
- id: setsigner
  bytecode: '0x3724b94a4fd6e980e9972666bce85d6cab586756'
  has: 5b60006120e18133612c68565b5061022a80546001600160a01b0319166001600160a01b0392909216919091179055
  says: setSigner checks the caller's DEFAULT_ADMIN_ROLE and writes the new signer to slot 0x22a
  for:
  - action
  - justification
- id: setsigner-owner
  call: '0xccc1825cf04cae4d497b202d1434ec0f79ee535f'
  data: '0x6c19e78300000000000000000000000009e4b1360245fefec758376dde5ea18d53787be8'
  from: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  is: 0x
  says: setSigner called by the owner succeeds
  for:
  - action
  - justification
- id: admin-role
  call: '0xccc1825cf04cae4d497b202d1434ec0f79ee535f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  says: the owner holds DEFAULT_ADMIN_ROLE
  for:
  - justification
- id: admin-count
  call: '0xccc1825cf04cae4d497b202d1434ec0f79ee535f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the owner is the only admin
  for:
  - notes
- id: owner-live
  nonce: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  is: 404
  says: the admin is a key that has sent 404 transactions
  for:
  - notes
- id: maxmint
  bytecode: '0x3724b94a4fd6e980e9972666bce85d6cab586756'
  has: 6107656102285411156123265760405163c109f51160e01b815260040160405180910390fd
  says: mintPass reverts with MaxMinted when the counter in slot 0x228 is above 1893
  for:
  - evidence-2
  - what
- id: counter
  storage: '0xccc1825cf04cae4d497b202d1434ec0f79ee535f'
  slot: '0x228'
  is: 1894
  says: the pass counter is 1894, above the cap
  for:
  - evidence-2
  - what
- id: mint-reverts
  call: '0xccc1825cf04cae4d497b202d1434ec0f79ee535f'
  data: '0x79bfbed600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  reverts_with: '0xc109f511'
  says: a mintPass call reverts with MaxMinted (0xc109f511) at the block
  for:
  - evidence-2
  - what
- id: upgrade-owner
  call: '0xccc1825cf04cae4d497b202d1434ec0f79ee535f'
  data: '0x3659cfe60000000000000000000000003724b94a4fd6e980e9972666bce85d6cab586756'
  from: '0x09e4b1360245fefec758376dde5ea18d53787be8'
  is: 0x
  says: the owner can upgrade the proxy (upgradeTo succeeds in a call)
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ccc1825c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kagami proxy (unverified implementation 0x3724b94a): mintPass mints only with the stored signer''s
    ECDSA signature over the buyer, no ERC-1271; the admin (live owner key) can replace the signer with setSigner.
    The mint is dormant: every call reverts (MaxMinted at 1894 of 1893, or Sanctioned first for a sanctioned caller),
    and only an admin upgrade could reopen it. INFORMATIONAL PQ-17, candidate from bytecode. Refuter agreed; no
    corrections.'
- who: "reader-61"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPass ECDSA-recovers the caller hash and compares it to signer slot 0x22a (bytecode checks); setSigner is admin-gated and callable by the live owner; counter 1894 > cap 1893 makes it dormant"
  claims: "72c5c52fa442df58488959c3913f8a6edccfa16a955c969f6845fdc76b8756b4"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: mintPass verifies the caller's ECDSA signature against the slot-0x22a signer with no ERC-1271 path, and the sole admin (nonce 404) can setSigner"
  claims: "72c5c52fa442df58488959c3913f8a6edccfa16a955c969f6845fdc76b8756b4"
related: []
---

## What happens

This Kagami NFT contract mints a pass only when a stored signer key has signed the buyer's address (ECDSA). If that signer's account takes real code, no pass can be minted; an EIP-7702 delegation keeps working. The mint has reached its cap, so it is dormant unless the admin upgrades the contract.

## Evidence

- [mintPass](https://etherscan.io/address/0x3724b94a4fd6e980e9972666bce85d6cab586756#code) recovers the signer of the buyer's address with ECDSA and compares it with the stored signer, with no ERC-1271 path.
- [The proxy](https://etherscan.io/address/0xccc1825cf04cae4d497b202d1434ec0f79ee535f#code) rejects every mintPass call with MaxMinted: the pass counter is above its cap.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, UUPS) runs unverified code at 0x3724b94a. mintPass(bytes) (selector 0x79bfbed6, body at pc 0x21f2) is nonReentrant, asks the Chainalysis oracle (slot 0x22b) that the caller is not sanctioned, requires the counter in slot 0x228 to be at most 1893 (0x765, else MaxMinted 0xc109f511), a price (slot 0x22d), a signer (slot 0x22a) and a payment token (slot 0x22c, APE) to be set, then calls pc 0x3337: keccak256(abi.encodePacked(msg.sender)), the eth_sign prefix (pc 0x3c07) and OpenZeppelin ECDSA.recover (STATICCALL to precompile 1 with all gas, pc 0x463b); the result must equal slot 0x22a. It then takes the price in APE, mints the counter's token id and marks the caller. setSigner (pc 0x20d5) writes slot 0x22a after a DEFAULT_ADMIN_ROLE check; the only member of that role is the owner EOA 0x09e4b136 (nonce 404). The signer 0x76a0308a is an EOA with no code and nonce 0. At the block the counter is 1894, above the cap, and no function in this code writes the counter except initialize (already run) and mintPass, so the signed mint is dormant; the admin can still upgrade (upgradeTo from the owner succeeds in a call).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: the recovered address is compared with slot 0x22a by EQ only (pc 0x3387-0x3391).
- Ruled out: a second signed path: the verify routine (pc 0x3337) and the eth_sign hash routine (pc 0x3c07) are each jumped to from one place only; redeemKagamis and the setters use no signature.
- Ruled out: a path closed for good: the cap has no setter, but the proxy is upgradeable by a live admin, so the mint can be reopened by an upgrade.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL at pc 0x463a).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
