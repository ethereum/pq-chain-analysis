---
id: contract-39984d21-signer-upgrade-only
format: 2
title: This smart wallet's owner must upgrade it before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can sign an upgrade first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39984d21f2efb070898f953367ce890025a0b359'
  code: bytecode
  code_url: https://etherscan.io/address/0x39984d21f2efb070898f953367ce890025a0b359#code
  proxy_of: '0xeb12a4fe3c4c36210e8af9fdfbaf35de8fedc052'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa9b26c2ba2e3a3176134be88bf1f95d7c7304aed'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Sign a batch that upgrades the wallet to code that accepts the owner another way, or empty it, before moving
  the owner account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xeb12a4fe3c4c36210e8af9fdfbaf35de8fedc052'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 0x01 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xeb12a4fe3c4c36210e8af9fdfbaf35de8fedc052'
  has: 7f3c344650e40c6608a176dc19a4b7c111d92b7e4d03081787ac55837ca120d11b546001600160a01b03161461081257
  says: the recovered address must equal the owner held in slot 0x3c3446...d11b, else the call reverts
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: msg
  bytecode: '0xeb12a4fe3c4c36210e8af9fdfbaf35de8fedc052'
  has: 454344534157616c6c65743a206661696c656420746f20766572696679207369
  says: 'the revert text on a mismatch is ''ECDSAWallet: failed to verify si(gnature)'''
  for:
  - evidence-1
- id: self-only
  bytecode: '0xeb12a4fe3c4c36210e8af9fdfbaf35de8fedc052'
  has: 33301461044a57
  says: the upgrade path continues only when msg.sender is the wallet itself
  for:
  - action
  - justification
  - what
- id: upgrade-owner
  call: '0x39984d21f2efb070898f953367ce890025a0b359'
  fn: upgradeTo(address)
  args:
  - '0xeb12a4fe3c4c36210e8af9fdfbaf35de8fedc052'
  from: '0xa9b26c2ba2e3a3176134be88bf1f95d7c7304aed'
  reverts: true
  says: the owner cannot upgrade the wallet by a direct call
  for:
  - action
  - evidence-2
  - what
- id: direct
  call: '0x39984d21f2efb070898f953367ce890025a0b359'
  data: '0x72d87c8f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa9b26c2ba2e3a3176134be88bf1f95d7c7304aed'
  reverts_with: 'ECDSAWallet: failed to verify signature'
  says: 'a batch sent by the owner itself, signed by another key, is refused: the owner has no direct path'
  for:
  - evidence-2
  - what
- id: init-done
  call: '0x39984d21f2efb070898f953367ce890025a0b359'
  fn: __ECDSAWallet_init(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Initializable: contract is already initialized'
  says: the only function that sets the owner cannot run again
  for:
  - what
- id: owner-slot
  storage: '0x39984d21f2efb070898f953367ce890025a0b359'
  slot: '0x3c344650e40c6608a176dc19a4b7c111d92b7e4d03081787ac55837ca120d11b'
  is: '0x000000000000000000000000a9b26c2ba2e3a3176134be88bf1f95d7c7304aed'
  says: the owner is 0xa9b26c2b... and the batch nonce (high 96 bits) is 0
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: owner-eoa
  code: '0xa9b26c2ba2e3a3176134be88bf1f95d7c7304aed'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0xa9b26c2ba2e3a3176134be88bf1f95d7c7304aed'
  min: 91
  says: the owner key has sent transactions
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39984d21f2efb070898f953367ce890025a0b359'
  is: '0'
  says: the wallet holds no ETH at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-39984d21, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-1967 proxy wallet (unverified UUPS implementation 0xeb12a4fe, whose own row was removed
    as code never used alone): its batch function runs only on an EIP-712 ECDSA signature by the stored owner, even
    when the owner sends it, with no ERC-1271 path, no setter and no direct path; only a self-called upgrade, signed
    the same way, replaces the owner. The owner is a live EOA. Re-rated LOW to INFORMATIONAL (a migration notice:
    the owner must sign an upgrade before moving to real code). A candidate on bytecode. The refuter agreed with
    every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All node checks hold: the batch compares the recovery with the stored owner, owner direct batch and upgradeTo revert, initializer is spent, owner has no code"
  claims: "eec998a931fcd6cc525176b09e6a09ae7ce6ab06c25bedb7cd1e4e42b19d1b26"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends the batch itself; anyone may submit it (check direct: sent from the owner it fails only at the signature; the one caller comparison, self-only, guards upgrades), so the owner's own account, once it has real code, vouches for its signature first in the same transaction (cmp)."
related: []
---

## What happens

The wallet runs a batch of calls only on an ECDSA signature by its stored owner, even when the owner sends the batch. Only an upgrade, signed the same way, replaces the owner; if the owner's account takes real code, the wallet is stuck. An EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xeb12a4fe3c4c36210e8af9fdfbaf35de8fedc052#code) compares the recovered address with the owner and reverts on a mismatch.
- [The wallet](https://etherscan.io/address/0x39984d21f2efb070898f953367ce890025a0b359) refuses upgradeTo from its owner and a batch the owner sends with another key's signature.
- [At block 26,438,999](https://etherscan.io/address/0x39984d21f2efb070898f953367ce890025a0b359) the owner has no code, the wallet holds no ETH and has run no batch.

## Reviewer notes

### Mechanism

EIP-1967 proxy to the unverified implementation 0xeb12a4fe (an OpenZeppelin UUPS wallet; its revert strings name SmartWallet and ECDSAWallet). The batch function (selector 0x72d87c8f, calls (address,uint256,bytes)[] and a bytes argument that decodes to (uint256, bytes signature)) hashes the calls into an EIP-712 message with the wallet's nonce and chain id, recovers it with OpenZeppelin ECDSA (STATICCALL to 0x01 forwarding all gas, pc 0x17b4) and compares the result with the low 160 bits of slot 0x3c3446...d11b (pc 0x0e74), reverting 'ECDSAWallet: failed to verify signature'. There is no msg.sender branch: the owner sending a batch with another key's signature gets the same revert. On success it increments the nonce held in the high 96 bits of that slot (pc 0x0f12) and makes each call. The owner is written only by __ECDSAWallet_init, an initializer that already ran here. upgradeTo and upgradeToAndCall require msg.sender == address(this) (pc 0x0abd), so only a signed batch can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: the implementation has no isValidSignature selector (0x1626ba7e) and no code-size branch before the comparison.
- Ruled out: A direct call by the owner: a batch sent from the owner's address with another key's signature reverts with the signature error, and upgradeTo from the owner reverts.
- Ruled out: A fixed gas amount: the recovery forwards all remaining gas (GAS, STATICCALL), so nothing fails with nobody migrating.
- Ruled out: An unused implementation: this address is the initialized proxy (owner set, initializer refuses a second run); the implementation itself is not this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/: the owner sends the batch itself and its own account vouches first.
