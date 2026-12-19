---
id: contract-cd4e3003-signed-shortcut-lost
format: 2
title: Signed batch token dispensing stops for payers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: The same dispense runs by a direct call with no signature, so a payer with real code keeps that route.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd4e30033c18235a81e53a723119349a88368060'
  code: bytecode
  code_url: https://etherscan.io/address/0xcd4e30033c18235a81e53a723119349a88368060#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44d52ab39f8c9b4fd1df381e8203355877d61530'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have payers whose accounts take real code dispense by the direct call from the payer account.
evidence_level: bytecode
checks:
- id: code-self
  code: '0xcd4e30033c18235a81e53a723119349a88368060'
  is: contract
  bytes: 10677
  says: the address runs its own contract code and does not delegate
  for:
  - notes
- id: ec-all-gas
  bytecode: '0xcd4e30033c18235a81e53a723119349a88368060'
  has: 60015afa
  says: the recovery precompile is called with all remaining gas, not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xcd4e30033c18235a81e53a723119349a88368060'
  has: 638baa579f
  says: the code carries its invalid-signature revert marker
  for:
  - evidence-1
  - justification
  - what
- id: domain-const
  bytecode: '0xcd4e30033c18235a81e53a723119349a88368060'
  has: f11440708d0c3f64193d5ae71655c55a3f966d70c1e3180a13039d9014740859
  says: the code carries a fixed domain-separator constant
  for:
  - notes
- id: domain-live
  call: '0xcd4e30033c18235a81e53a723119349a88368060'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xf11440708d0c3f64193d5ae71655c55a3f966d70c1e3180a13039d9014740859'
  says: the domain the contract returns equals its code constant
  for:
  - evidence-1
  - what
- id: typehash-const
  bytecode: '0xcd4e30033c18235a81e53a723119349a88368060'
  has: 03913291248fc297b98342ec670fb201ddb0e69cbe992b2c3dec2ca2e69ce3bb
  says: the code carries the typed-message description beside the domain
  for:
  - evidence-1
  - what
- id: no-1271-final
  selector: '0xcd4e30033c18235a81e53a723119349a88368060'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - notes
- id: no-1271-legacy
  selector: '0xcd4e30033c18235a81e53a723119349a88368060'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - notes
- id: not-paused
  call: '0xcd4e30033c18235a81e53a723119349a88368060'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: owner-key
  call: '0xcd4e30033c18235a81e53a723119349a88368060'
  fn: owner()(address)
  is: '0x44d52aB39f8C9b4Fd1DF381E8203355877d61530'
  says: the owner address the contract exposes at the block
  for:
  - notes
- id: not-operator
  call: '0xcd4e30033c18235a81e53a723119349a88368060'
  fn: operators(address)(bool)
  args:
  - '0x44d52aB39f8C9b4Fd1DF381E8203355877d61530'
  is: false
  says: the owner is not recorded as an operator at the block
  for:
  - notes
- id: token-allowed
  call: '0xcd4e30033c18235a81e53a723119349a88368060'
  fn: allowedTokens(address)(bool)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: true
  says: the token this check names is approved at the block
  for:
  - action
  - what
- id: direct-pull
  call: '0xcd4e30033c18235a81e53a723119349a88368060'
  data: '0x29d35959000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x000000000000000000000000000000000000dea1'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0xdade44bdab2404f45fb360e8b6837e897c466f56213fde908d0003c48521de26': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0x55f23588d5f5863639e834622752494181b145b62d329d30fc300c7a519ab8f9': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: ''
  says: with the payer's token balance and approval supplied, the direct call completed and pulled the tokens from
    the payer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-caller-gate
  call: '0xcd4e30033c18235a81e53a723119349a88368060'
  data: '0x1d226cf2000000000000000000000000111111111111111111111111111111111111111100000000000000000000000034c8087be6f45015f28806c4be73792ae4eed1f200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001a0a4f7e8e46ec312e0ad16d49ce3e7f44775be93ac1dac424cfd44646f005e54c499cb8aa5a5f1d822ddbe811d4539376696ea9f74b44654034f12ac915448f2200000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dea1'
  reverts: true
  says: the signed call reverts for a caller recorded as no operator
  for:
  - what
- id: signed-entry-gate
  call: '0xcd4e30033c18235a81e53a723119349a88368060'
  data: '0x1d226cf2000000000000000000000000111111111111111111111111111111111111111100000000000000000000000034c8087be6f45015f28806c4be73792ae4eed1f200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001a0a4f7e8e46ec312e0ad16d49ce3e7f44775be93ac1dac424cfd44646f005e54c499cb8aa5a5f1d822ddbe811d4539376696ea9f74b44654034f12ac915448f2200000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dea1'
  override:
    '0xcd4e30033c18235a81e53a723119349a88368060':
      stateDiff:
        '0xe12adc50338ad4eb721532875bde16b7a14981c1f2ec24c9b5b735811c9de9d7': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x9132ccd6'
  says: with the operator flag supplied, the same call fails later at a per-payer entry
  for:
  - what
- id: setfee-tx
  tx: '0xbbd91b5c3864c1962766676da882a824944aedbb0375c0e47a3c8419f45dbf6d'
  to: '0xcd4e30033c18235a81e53a723119349a88368060'
  ok: true
  says: a transaction to the contract succeeded
  for:
  - evidence-3
- id: setfee-log
  logs: '0xcd4e30033c18235a81e53a723119349a88368060'
  topic: '0x3b264b41df2d1cc074ed8005353693a2a77be4f7406e682a5c320f830c562541'
  from: 26071858
  to: 26071858
  has: b0d607318faf7445de81137550f5d07e879c2604
  says: that transaction's event records the fee receiver being replaced
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd4e3003, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — the direct dispense executed from a code-carrying caller (state-override-funded)
    proves the alternative path, both ERC-1271 selectors absent, unpaused with a live owner; the refuter showed
    the author''s synthetic signed payload was ABI-misaligned and replaced its evidence with a disassembly (all-gas
    ecrecover, EQ-compare, no CALLER in the verification path), which the card''s mechanism section carries; operator-role
    usability stays a question.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks re-ran clean at the block: the executed direct dispense from a code-carrying caller (state-override funded) proves the alternative path, both ERC-1271 selectors are absent so coded payers have no second verification route, the cited real transaction shows the contract at work, and the contract is unpaused with a live owner read."
  claims: "27ac759f2567e9ab7e867d1c098bf0607411e96d9a46b6be47dc3afd9c143758"
related: []
---

## What happens

The contract dispenses an approved token from a payer to recipients. A payer can send it directly, or an operator can submit a call the payer signed for the contract to verify. Real code in the payer's account stops that verification; the direct call and an EIP-7702 delegation still work.

## Evidence

- [The contract's code](https://etherscan.io/address/0xcd4e30033c18235a81e53a723119349a88368060) verifies a payer's EIP-712 signature against the payer the call names and reverts on a mismatch.
- An [executed direct call](https://etherscan.io/address/0xcd4e30033c18235a81e53a723119349a88368060) with the payer's token balance and approval supplied completed, pulling from the payer with no signature.
- A [recent transaction](https://etherscan.io/tx/0xbbd91b5c3864c1962766676da882a824944aedbb0375c0e47a3c8419f45dbf6d) to the contract replaced the fee receiver it charges.

## Reviewer notes

### Mechanism

The direct call names a token, the recipient and amount lists, and a fee in basis points; its caller is the payer, and no signature is read. The signed call carries the same data plus a payer, a deadline and a signature: its caller must be recorded as an operator, the deadline must hold, a per-payer entry must exist, and the token must be approved; then the contract builds the typed message over a fixed domain, recovers a signer with the precompile, and requires that signer to equal the payer named in the call, bumping a counter it keeps for the payer. Both routes join in one body that pulls the token from the payer to the recipients with the token's standard transferFrom and pays a fee to a stored receiver. A recovered zero or a mismatch reverts with the contract's own invalid-signature error; the precompile call forwards all remaining gas, so the recovery is not given a fixed small amount. One revert marker in the compiled code sits one bit off its normal value, so error-name lookups find nothing. Under the change, a payer whose account holds real code recovers to nothing, so the signed route reverts there; the direct route reads no signature and still runs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A contract-signature route that would keep coded payers working: neither ERC-1271 selector appears in the runtime code.
- Ruled out: A fixed small recovery gas amount that fails by itself: the precompile call forwards all remaining gas.
- Ruled out: An upgrade that could swap the verification: the address runs its own code, is no proxy and does not delegate.

### Questions

- Which addresses hold the operator role the signed call requires is not established: the role sits in a mapping a call cannot list, the owner is not recorded as one, and only the contract's event logs would show grants.
- The signed call also requires a per-payer entry, checked before the signature: what that entry is and who creates it is not established, because a call for a payer without one reverts first.
- Which tokens are approved beyond the one shown approved at the block is not established.
- Whether any signed dispense has ever been submitted is not established; a recent transaction changed the fee receiver, an owner setting.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
