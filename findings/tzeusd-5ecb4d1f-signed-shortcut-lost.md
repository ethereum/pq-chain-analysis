---
id: tzeusd-5ecb4d1f-signed-shortcut-lost
format: 2
title: tZEUSD holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its own account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  name: tZEUSD
  code: bytecode
  code_url: https://etherscan.io/address/0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant allowances with approve rather than permit before moving an account to real code; the permit path
  stops for accounts with real code.
evidence_level: bytecode
checks:
- id: name-ok
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: name()(string)
  is: Testbench ZEUS USD
  says: the token's name is Testbench ZEUS USD
  for:
  - what
- id: symbol-ok
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: symbol()(string)
  is: tZEUSD
  says: the token's symbol is tZEUSD
  for:
  - name
  - what
- id: decimals-ok
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: decimals()(uint8)
  is: 6
  says: the token has 6 decimals
  for:
  - notes
- id: supply-ok
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: totalSupply()(uint256)
  is: 4220003
  says: the token has a supply of 4220003 base units at this address, so it is in use here
  for:
  - evidence-3
  - what
- id: holder-balance
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d55ff35f78eeaf4ba0f07d5c64b4cc71584a969'
  is: 4220000
  says: one EOA holds 4220000 of the supply's 4220003 base units
  for:
  - evidence-3
  - what
- id: vault-ok
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: vault()(address)
  is: '0xd74bf4492a5317136eeebaeb84edf7d650a97477'
  says: vault() returns the vault at this address
  for:
  - evidence-3
  - what
- id: stable-ok
  call: '0xd74bf4492a5317136eeebaeb84edf7d650a97477'
  fn: stable()(address)
  is: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  says: the vault names this token as its stable
  for:
  - evidence-3
  - what
- id: code-contract
  code: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  is: contract
  bytes: 3190
  says: the address holds 3,190 bytes of its own contract code
  for:
  - notes
- id: impl-slot
  storage: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is no proxy'
  for:
  - notes
- id: permit-fn
  selector: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: approve(address,uint256)
  says: the code dispatches a direct approve
  for:
  - evidence-2
  - what
- id: typehash
  bytecode: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the digest is the standard EIP-2612 permit struct
  for:
  - evidence-1
- id: gas-fwd
  bytecode: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  has: '0x90855afa15'
  says: the recovery is called with all remaining gas, not a fixed small amount
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-ok
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x312312A09360B51E81Af13aF86BB67A0e266a7DB'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 27
  - '0x2f6a51afc9aa35f7bd8ef96c0fff4bbea8eb7af91ddf72970a284b55dd3c16b2'
  - '0x3b78efd4d291001787ec44c48f5738bde38b30d1fc965ce91f9d677047e66ad4'
  from: '0x0000000000000000000000000000000000001234'
  is: ''
  says: a valid permit signature for the account named in the call passes, sent from a third address
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong-owner
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000ABC12'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 27
  - '0x2f6a51afc9aa35f7bd8ef96c0fff4bbea8eb7af91ddf72970a284b55dd3c16b2'
  - '0x3b78efd4d291001787ec44c48f5738bde38b30d1fc965ce91f9d677047e66ad4'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: INVALID_SIGNER
  says: 'the same signature under another owner name reverts: the recovery must equal the owner named in the call'
  for:
  - evidence-1
  - what
- id: permit-no-recovery
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x312312A09360B51E81Af13aF86BB67A0e266a7DB'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: INVALID_SIGNER
  says: 'a recovery that returns no address reverts: the branch a signer with real code takes under EIP-8151'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x2d55ff35f78eeaf4ba0f07d5c64b4cc71584a969'
  is: true
  says: a holder grants the allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minted
  logs: '0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 25919281
  to: 25921280
  count: 8
  says: eight mints from the zero address in the token's first 2,000 blocks
  for:
  - notes
- id: vault-coredeployer
  bytecode: '0xd74bf4492a5317136eeebaeb84edf7d650a97477'
  has: '0xb590c2fa06f5b0fc2943b801b135395d6312475a'
  says: the vault's runtime code carries the CoreDeployer that made it
  for:
  - notes
- id: ref-eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change the study pins: a recovery returns nothing for an account with real code, and an EIP-7702 delegation
    still recovers'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5ecb4d1f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: tZEUSD (ZStable-family ERC20 with EIP-2612 permit) has no verified source anywhere, so the card stays
    a candidate on bytecode evidence: the refuter and my read of the 3,190-byte runtime agree the sole STATICCALL
    is permit''s ecrecover and no ERC-1271 selector exists, so under EIP-8151 a holder whose account takes real
    code loses permit while approve survives; PQ-19 migration notice at INFORMATIONAL. Supply 4.22M sits with one
    live EOA (no code), the address holds 0, the EIP-1967 slot is empty and there is no DELEGATECALL, so this is
    the token in use, not dead implementation code. Fix: holders grant by approve before moving an account to real
    code; token immutable, no admin. Kept at the author''s evidence level (bytecode) and status (candidate); refuter
    agreed.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's claims are each backed by re-run checks at block 26438999 on the 3,190-byte runtime: permit's only precompile call recovers with all remaining gas and reverts INVALID_SIGNER unless the recovery equals the owner argument (permit-ok, permit-wrong-owner, permit-no-recovery), neither ERC-1271 selector is present, approve writes the caller's allowance ungated, and the supply of 4,220,003 base units sits with one EOA while the vault stable() names this token. The address runs its own code (no proxy slots). PQ-19 migration notice at INFORMATIONAL follows."
  claims: "cdd01efd64d53a8a414d25d8b922b89a86f336251c707482b1bb5ef02e2014c8"
related: []
---

## What happens

The tZEUSD token lets a holder grant an allowance with an EIP-2612 permit or by approving directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still recovers. Its supply sits at one holder, and its vault names it stable.

## Evidence

- [permit](https://etherscan.io/address/0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710#code) recovers the signer with all gas left and reverts INVALID_SIGNER unless the recovery equals the owner named in the call.
- [approve](https://etherscan.io/address/0x5ecb4d1f5c0f58a072b545bac5dbfec0797fc710#code) grants the same allowance from the holder's account with no signature.
- [stable](https://etherscan.io/address/0xd74bf4492a5317136eeebaeb84edf7d650a97477#code) on the vault that vault() names returns this token, and one EOA holds nearly the whole supply.

## Reviewer notes

### Mechanism

permit (0xd505accf) checks the deadline against the block timestamp (reverts PERMIT_DEADLINE_EXPIRED), consumes the owner's nonce (mapping at slot 5, incremented unchecked), hashes the standard EIP-2612 permit struct (typehash 0x6e71edae...) with the cached domain separator (0x9fb2d01d..., returned while the chain id is 1) and calls the signature precompile with all remaining gas. It reverts INVALID_SIGNER when the recovery yields no address or one other than the owner argument; on a match it writes the owner's allowance for the spender and emits Approval. approve (0x095ea7b3) writes the allowance from the caller with no signature and no gate. The recovery is the runtime's only call to a precompile, and permit is the only function that takes v, r, s; neither ERC-1271 isValidSignature selector is in the code. The token is a solmate-style ERC20 with 6 decimals and 4,220,003 base units, of which one EOA holds 4,220,000. vault() returns 0xd74bf4492a5317136eeebaeb84edf7d650a97477, whose stable() returns this token and whose runtime code carries CoreDeployer 0xb590c2fa06f5b0fc2943b801b135395d6312475a. The address is no proxy: the EIP-1967 implementation and admin slots are empty, and it answers the ERC20 calls with its own 3,190 bytes of code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The row's proxy story: the EIP-1967 implementation and admin slots are empty and the address answers the ERC20 calls with its own code, so the implementation settled not-affected at its own address is not behind this one.
- Ruled out: A fixed recovery gas (the fixed-gas-recovery shape): the recovery call is given all remaining gas, not a constant below 6,100.
- Ruled out: An ERC-1271 path that would still serve accounts with code: neither isValidSignature selector is in the code, and the probes show the comparison is against the owner argument.
- Ruled out: An unused or retired address: the token has a supply here, one EOA holds nearly all of it, and its vault names it stable.
- Ruled out: A second signed path: permit is the only function that takes v, r, s, and the recovery is the code's only call to a precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
