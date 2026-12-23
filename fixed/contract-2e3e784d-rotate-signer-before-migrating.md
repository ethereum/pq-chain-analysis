---
id: contract-2e3e784d-rotate-signer-before-migrating
format: 2
title: Token claims stop if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the live owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e3e784dc7a57d920ce3470fb10e81906faf349c#code
  copies: 2
  family: 40bc3fc3e69a9a111337d6152a8af179
  upgradeable: 'no'
  admin: '0xbd4a41ba5ed4a21529b150dbb526c2748de8ff10'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner call setSignerAddress with a new key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  has: 5b6007549091506001600160a01b038083166101009092041614
  says: the recovered address is compared with the address stored in slot 7 (offset 1)
  for:
  - evidence-1
  - justification
  - what
- id: setsel
  selector: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  fn: setSignerAddress(address)
  says: the contract has a function to replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: setter
  bytecode: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  has: 5b6107c361238356
  says: setSignerAddress first runs the routine at 0x2383
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  has: 5b6003546001600160a01b03163314
  says: that routine requires the caller to equal the address in slot 3, the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  fn: owner()(address)
  is: '0xbd4a41ba5ed4a21529b150dbb526c2748de8ff10'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xbd4a41ba5ed4a21529b150dbb526c2748de8ff10'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xbd4a41ba5ed4a21529b150dbb526c2748de8ff10'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  fn: signerAddress()(address)
  is: '0x57f2969f27438bc1241837405fea7822d7851e76'
  says: the signer is this account
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x57f2969f27438bc1241837405fea7822d7851e76'
  is: empty
  says: the signer account has no code
  for:
  - evidence-1
- id: signernonce
  nonce: '0x57f2969f27438bc1241837405fea7822d7851e76'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-1
- id: paused
  call: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - evidence-1
- id: no1271a
  selector: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call
  for:
  - what
- id: no1271b
  selector: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call
  for:
  - what
- id: tx
  tx: '0x3172d88ec8e28e682b15c4ad190891569f5f6aae25f154de4194805538300d98'
  to: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  ok: true
  says: a call of the claim function succeeded
  for:
  - evidence-3
- id: mint
  logs: '0x2e3e784dc7a57d920ce3470fb10e81906faf349c'
  topic: '0xc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62'
  from: 25918685
  to: 25918685
  topics:
  - '0x000000000000000000000000b6919bbd4f932cf32295b5e33a9f8131cb38a5bb'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  count: 1
  says: 'one TransferSingle from the zero address to the caller in that block: a mint'
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2e3e784d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Token claims stop if the signer''s account takes real code. The contract mints ERC-1155 tokens to
    a caller who presents a voucher signed with ECDSA by its one stored signer key. If that signer''s account takes
    real code, claims fail until the owner sets a new key; an EIP-7702 delegation keeps working. Have the owner
    call setSignerAddress with a new key before the current signer''s account takes real code. INFORMATIONAL PQ-17
    (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The contract mints ERC-1155 tokens to a caller who presents a voucher signed with ECDSA by its one stored signer key. If that signer's account takes real code, claims fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x2e3e784dc7a57d920ce3470fb10e81906faf349c#code) recovers a signature with ecrecover and requires it to equal the signer stored in storage.
- [setSignerAddress](https://etherscan.io/address/0x2e3e784dc7a57d920ce3470fb10e81906faf349c#code) is owner-only and replaces that signer; the owner account has sent transactions and has no code.
- [A claim on 6 September 2026](https://etherscan.io/tx/0x3172d88ec8e28e682b15c4ad190891569f5f6aae25f154de4194805538300d98) succeeded and minted a token to its caller.

## Reviewer notes

### Mechanism

Selector 0x6eb83f1a (a claim function; its name is not known) checks the caller is not a contract or is tx.origin, runs the ERC-1155 token and nonce checks, hashes (typehash, caller, three arguments), recovers the signature with the OpenZeppelin ECDSA library (one STATICCALL, to precompile 1, all gas forwarded) and requires the result to equal the signer in storage slot 7 (offset 1; offset 0 is the paused flag), else reverts 'Invalid signature'. The same compare appears twice in the code, so a second function (a redeem, by the nonce getters) very likely uses it too; its selector is not named. setSignerAddress(address) (0x046dc166) runs the owner check (caller equals slot 3), refuses the zero address and writes slot 7. At the block the signer is an account with no code that never sent a transaction (nonce 0), the owner an account with no code and nonce 356, and the contract is not paused. Who holds either key is not known.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 path for a signer with code: the selectors of isValidSignature(bytes32,bytes) and isValidSignature(bytes,bytes) are absent and the code has one STATICCALL, to the precompile.
- Ruled out: setter closed: the owner is a live account with no code (nonce 356); in the disassembly setSignerAddress checks the owner and a nonzero address and then writes the slot, with no pause check seen.
- Ruled out: key unset: signerAddress() returns a nonzero account with no code; it has sent no transaction, so it is presumed live.
- Ruled out: a rated issue: nothing here fails with nobody migrating; ecrecover is given all gas (GAS before STATICCALL), so there is no fixed gas amount.
- Ruled out: signature held by another party: the voucher is checked in the same call that uses it, so not PQ-15.
- Ruled out: other selectors (redeem and getter functions) were not decoded; the dossier lists one more address with this code, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
