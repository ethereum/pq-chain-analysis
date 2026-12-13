---
id: contract-31f2d753-rotate-signer-before-migrating
format: 2
title: Brighter settlement signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the report signer's account takes real code, and the owner can replace the
  key before it does.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  project: brighter
  code: bytecode
  code_url: https://etherscan.io/address/0x31f2d75358d5782f5162b6a3f30ba332d366f112#code
  proxy_of: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  copies: 2
  family: e5a208ab428b36b7950a081258729077
  upgradeable: 'yes'
  admin: '0x686103772635b9930529b4525685b1b2898c392d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Replace the report signer with setReportSigner before that account takes real code.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  is: contract
  bytes: 163
  says: the address runs 163 bytes of its own ERC-1967 delegatecall code
  for:
  - notes
- id: impl-slot
  storage: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  says: the proxy's EIP-1967 implementation slot names 0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79
  for:
  - notes
- id: impl-code
  code: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  is: contract
  bytes: 14556
  says: the implementation the proxy delegatecalls runs 14,556 bytes of unverified code
  for:
  - evidence-1
- id: sel-settle
  selector: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  fn: settle(uint256,uint256,uint256,bytes)
  says: the running code dispatches settle(uint256,uint256,uint256,bytes)
  for:
  - notes
- id: ecdsa
  bytecode: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code carries the secp256k1 half-order constant of an ECDSA recovery
  for:
  - evidence-1
  - what
- id: ec-gas
  bytecode: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  has: 6020604051602081039080840390855afa
  says: the recovery call is given all remaining gas (GAS STATICCALL), not a fixed amount
  for:
  - notes
- id: compare
  bytecode: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  has: 600354601f8801839004830285018301909352
  says: the settle reads storage slot 3 before it recovers the signature
  for:
  - evidence-1
  - what
- id: mismatch
  bytecode: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  has: 6001600160a01b0316146112da576040516310c74b03
  says: the recovered address is compared and a failed compare reverts SignerMismatch (0x10c74b03)
  for:
  - evidence-1
  - what
- id: ecdsa-invalid
  bytecode: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  has: f645eedf
  says: a recovery that yields nothing reverts with ECDSAInvalidSignature (0xf645eedf)
  for:
  - notes
- id: no-1271
  bytecode: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: report-signer
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: reportSigner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the stored report signer is 0x686103772635b9930529b4525685b1b2898c392d
  for:
  - action
  - evidence-2
  - what
- id: signer-slot
  storage: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  slot: '0x3'
  is: '0x000000000000000000000000686103772635b9930529b4525685b1b2898c392d'
  says: storage slot 3 holds that account, the slot the settle compare reads
  for:
  - notes
- id: signer-slot-getter
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: reportSigner()(address)
  is: '0x00000000000000000000000000000000000000a1'
  override:
    '0x31f2d75358d5782f5162b6a3f30ba332d366f112':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000000000000000000000000000000000000000000000a1'
  says: 'reportSigner() follows slot 3: with slot 3 set to another address the getter returns it'
  for:
  - what
- id: owner
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: owner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the owner is the same account as the report signer
  for:
  - action
  - justification
- id: bot
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: botAddress()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the bot allowed to call settle is the same account
  for:
  - notes
- id: vault
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: vault()(address)
  is: '0x7941d677095e7ffc04987a50fdef01d931f94e53'
  says: the controller settles for the vault 0x7941d677095e7ffc04987a50fdef01d931f94e53
  for:
  - project
  - what
- id: vault-name
  call: '0x7941d677095e7ffc04987a50fdef01d931f94e53'
  fn: name()(string)
  is: Brighter Vault
  says: the vault's on-chain name is Brighter Vault, which names the Brighter project
  for:
  - project
  - what
- id: paused
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: paused()(bool)
  is: false
  says: the controller is not paused at the block
  for:
  - evidence-3
  - justification
- id: signer-code
  code: '0x686103772635b9930529b4525685b1b2898c392d'
  is: empty
  says: the report signer account holds no code at the block, so its signatures count today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x686103772635b9930529b4525685b1b2898c392d'
  is: 1070
  says: the report signer is a live account that has sent 1,070 transactions
  for:
  - notes
- id: rotate-guard
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: setReportSigner(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0x118cdaa7'
  says: a stranger's setReportSigner reverts OwnableUnauthorizedAccount, so only the owner can replace the signer
  for:
  - action
  - evidence-2
- id: rotate-ok
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: setReportSigner(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  is: 0x
  says: the owner's setReportSigner passes with no return data, so the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: setbot-guard
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: setBot(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0x118cdaa7'
  says: a stranger's setBot reverts OwnableUnauthorizedAccount; it sets the caller address, not the signed key
  for:
  - notes
- id: settle-mismatch
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: settle(uint256,uint256,uint256,bytes)()
  args:
  - 16938062000000000000
  - 2016261910000000000
  - 1794969479
  - '0x7934a9b9fdef7a0c23edd38592eeb6fdb5b1d94e94454a0d23d0570ee4a037030198d9b238976f35e42102e9f5d4a2432830492e626f6867b686d6e07636a5cf1c'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  reverts_with: '0x10c74b03'
  says: a well-formed signature from another key reverts SignerMismatch against the real report signer
  for:
  - evidence-1
  - what
- id: settle-pass
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: settle(uint256,uint256,uint256,bytes)()
  args:
  - 16938062000000000000
  - 2016261910000000000
  - 1794969479
  - '0x7934a9b9fdef7a0c23edd38592eeb6fdb5b1d94e94454a0d23d0570ee4a037030198d9b238976f35e42102e9f5d4a2432830492e626f6867b686d6e07636a5cf1c'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  override:
    '0x31f2d75358d5782f5162b6a3f30ba332d366f112':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: with slot 3 pointed at the signing key the same settle passes the compare and the whole call succeeds
  for:
  - evidence-1
  - justification
  - what
- id: settle-nosig
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: settle(uint256,uint256,uint256,bytes)()
  args:
  - 16938062000000000000
  - 2016261910000000000
  - 1794969479
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  reverts_with: '0xf645eedf'
  says: a signature that recovers nothing reverts ECDSAInvalidSignature, as an account with real code would give
  for:
  - what
- id: settle-caller
  call: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  fn: settle(uint256,uint256,uint256,bytes)()
  args:
  - 16938062000000000000
  - 2016261910000000000
  - 1794969479
  - '0x7934a9b9fdef7a0c23edd38592eeb6fdb5b1d94e94454a0d23d0570ee4a037030198d9b238976f35e42102e9f5d4a2432830492e626f6867b686d6e07636a5cf1c'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0xf0f76044'
  says: a stranger's settle reverts OnlyBotOrOwner, so the path is open to the bot and the owner only
  for:
  - notes
- id: tx-settle
  tx: '0x536e9059f93c3415af1ba1e0dc2a47f6f1aa16c519594110bb6ea6a589875232'
  to: '0x31f2d75358d5782f5162b6a3f30ba332d366f112'
  ok: true
  says: a settle call from the report signer account succeeded at block 25,974,957
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31f2d753, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0x31f2d753 (163-byte EIP-1967 proxy to an unverified 14,556-byte implementation, the settlement controller
    for the Brighter Vault 0x7941...): settle recovers with ECDSA over the chain id, this address, the vault''s
    epoch and its three arguments, and requires the recovered address to equal storage slot 3, the report signer
    (0x6861..., also owner and bot, code-less with 1,070 transactions), which setReportSigner replaces under an
    onlyOwner gate. Kept PQ-17, INFORMATIONAL, impact liveness, bytecode: the path is live (not paused, a real settle
    succeeded in October 2026) and there is no direct settlement path without the controller''s signature. Fix:
    setReportSigner with a replacement key before the signer''s account takes real code. The refuter agreed and
    showed the compare, the setter and the live settle.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation slot, the implementation's code, the report signer, owner and bot reads, the slot-3 storage, the signer's empty code and nonce, a settle refused for a stranger, a signature from another key refused and the same call accepted with slot 3 set to that key, the zero-recovery revert, the setter accepted for the owner and refused for a stranger, and the real settle transaction. PQ-17 INFORMATIONAL follows: a stored signer with an onlyOwner setter whose migration stops settlements."
  claims: "302497111471ad271fc1a3b25ef2581970783fb9190e3ed895eea01654deef5f"
related: []
---

## What happens

The controller settles the Brighter Vault from a report signed by its stored report signer. It recovers the signer with ECDSA and reverts unless it is that address. If the signer's account takes real code, its signature stops recovering and settle reverts; an EIP-7702 delegation still works.

## Evidence

- [The controller's code](https://etherscan.io/address/0x31f2d75358d5782f5162b6a3f30ba332d366f112#code) recovers the report signature with ECDSA and reverts unless it is the stored report signer.
- [0x6861…392d](https://etherscan.io/address/0x686103772635b9930529b4525685b1b2898c392d) is the report signer at the block and holds no code; only the owner can replace it.
- [A settle transaction](https://etherscan.io/tx/0x536e9059f93c3415af1ba1e0dc2a47f6f1aa16c519594110bb6ea6a589875232) from that account was accepted at block 25,974,957, so the signed path is live.

## Reviewer notes

### Mechanism

This proxy delegatecalls 0xa7251da1f8e0484cb6385ccf2c67bdd79955cc79, a 14,556-byte unverified implementation at its EIP-1967 slot. settle(uint256,uint256,uint256,bytes) (selector 0xe0c6067e) is open to the bot (slot 2) or the owner, and a report older or newer than block.timestamp by more than maxTimestampDiff (slot 17, 300 s) is refused. It hashes the chain id, this address, the vault's epoch (0x33 at the block, read from 0x7941d677) and the three arguments, recovers the 65-byte signature with ECDSA (all remaining gas to the precompile) and reverts SignerMismatch (0x10c74b03) unless the recovered address equals slot 3. Slot 3 is the report signer, 0x686103772635b9930529b4525685b1b2898c392d, which is also the owner and the bot, holds no code and has 1,070 transactions. setReportSigner writes slot 3 and is onlyOwner: a stranger gets OwnableUnauthorizedAccount, the owner's call passes. A signature settles only while slot 3 names its key: with slot 3 pointed at 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf the same settle call succeeds, against the real slot 3 it reverts SignerMismatch. A zero signature reverts ECDSAInvalidSignature (0xf645eedf), the failure a signer whose account has real code gives. No ERC-1271 selector is in the code. setBot writes slot 2, the caller allowed to settle; it signs nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer whose account has real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) nor the shifted form is in the implementation's runtime code, and the settle compares the recovered address only with slot 3.
- Ruled out: a fixed gas amount on the recovery: the precompile is given all remaining gas (GAS STATICCALL), so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: a signature another party already acted on and this contract re-checks later: the report signature is checked in the call that uses it, so this is a migration notice, not a signature re-check.
- Ruled out: a path closed for good: the contract is not paused at the block, and the settle call completes once slot 3 names the signing key.
- Ruled out: a dead key: the report signer holds no code and has 1,070 transactions at the block.
- Ruled out: the bot as the signed key: setBot writes slot 2, which the caller gate reads, and the only signature recovery compares with slot 3.
- Ruled out: another address running this code: 0x20813c53661c4101ffa9612cb512c10e0fc7b6ab runs the same 163-byte proxy code but its implementation slot names 0x407c0e1cc9ac2d61aff8fa62515f82dc795a2d7c, a different contract; this card is this proxy's own state.
- Ruled out: a sender-gas-limits issue: the study's record holds no replay of a transaction of this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
