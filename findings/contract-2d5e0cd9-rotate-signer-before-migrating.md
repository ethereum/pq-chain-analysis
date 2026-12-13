---
id: contract-2d5e0cd9-rotate-signer-before-migrating
format: 2
title: Relayed requests fail once the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The stored signer's key stops counting if its account takes real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf#code
  proxy_of: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  copies: 2
  family: 38c4c1e36ef916f431924a4777ee7e98
  upgradeable: 'yes'
  admin: '0xb9e239591e59d4bcf9b1736c84bbe180f3c1d2c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 369
impact: liveness
action: Replace the stored signer with setSigner before that key's account takes real code; only the owner can call
  it.
evidence_level: bytecode
checks:
- id: px-code
  code: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  is: contract
  bytes: 163
  says: this address is a 163-byte proxy contract at the block
  for:
  - notes
- id: impl-slot
  storage: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  says: the proxy's implementation slot holds 0x1b7a…b989
  for:
  - notes
- id: impl-code
  code: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  is: contract
  bytes: 6791
  says: the code behind the proxy is 6,791 bytes, unverified
  for:
  - notes
- id: signer
  call: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  fn: signer()(address)
  is: '0x0fb129a6fe01f37bdacb752cfaa4f13662608139'
  says: the one key the contract stores is 0x0fb1…8139
  for:
  - what
- id: signer-slot
  storage: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  slot: '0x01'
  is: '0x0fb129a6fe01f37bdacb752cfaa4f13662608139'
  says: slot 1 holds that key, the slot the recovery is compared with
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x0fb129a6fe01f37bdacb752cfaa4f13662608139'
  is: empty
  says: the stored key's account has no code at the block
  for:
  - evidence-2
  - what
- id: cmp-signer
  bytecode: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  has: 6001549091506001600160a01b03808316911614
  says: the recovered address is compared with slot 1, the stored key
  for:
  - evidence-1
  - justification
  - what
- id: ec-gas
  bytecode: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls the precompile with all gas, no fixed amount
  for:
  - evidence-1
  - what
- id: fwd-call
  bytecode: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  has: 91602083604481808b5af1
  says: the forward to the target is a CALL with all gas and the request's payload
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for a key with real code
  for:
  - notes
- id: setsigner-sel
  selector: '0x1b7a410ecc527a4ab97693efd7850fcf088db989'
  fn: setSigner(address)
  says: setSigner(address) is in the dispatcher
  for:
  - action
  - evidence-3
  - justification
- id: setsigner-owner
  call: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xb9e239591e59d4bcf9b1736c84bbe180f3c1d2c9'
  is: 0x
  says: the owner's setSigner call goes through, so it can replace the key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setsigner-other
  call: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-3
- id: owner
  call: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  fn: owner()(address)
  is: '0xb9e239591e59d4bcf9b1736c84bbe180f3c1d2c9'
  says: owner() is 0xb9e2…d2c9, the only account setSigner answers to
  for:
  - action
  - evidence-3
- id: tx
  tx: '0xe9e76acc161a6d028158d7d55646ae49993585fecbefe252c89b2451d2b6a879'
  to: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  ok: true
  says: a request signed by the stored key went through
  for:
  - evidence-2
  - what
- id: r-today
  replay: '0xe9e76acc161a6d028158d7d55646ae49993585fecbefe252c89b2451d2b6a879'
  run: today
  ok: true
  says: the replay reproduces the receipt today
  for:
  - evidence-2
- id: r-signer-code
  replay: '0xe9e76acc161a6d028158d7d55646ae49993585fecbefe252c89b2451d2b6a879'
  run: eip8151_signer_code
  ok: false
  says: with real code at the stored key the same request fails
  for:
  - evidence-2
  - justification
  - what
- id: used-sig
  call: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  fn: usedSignatures(bytes32)(bool)
  args:
  - '0x46e598cc0d572d206a6694fcf5d183b99239e00b1cecea247e89337f0f3002d4'
  is: true
  says: the contract recorded the stored key's signature as used, so its check accepted it
  for:
  - evidence-2
  - what
- id: refused
  call: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  data: '0x2a0b30130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000775f05a07400000000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000004cd00e387622c35bddb9b4c962c136462338bc3100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000ffffffff0000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004449290c1c000000000000000000000000a339870745598b61ee30e6df7ac38a6fb0c4442616884d7ecf44bec538baef965f845f4a2de3fbb21e4b18c4db6f63ce7d30a5b2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f76d2d91c779969df0683728d58120a9570a2360339d9f27f6168ce95eeec9ec64e56ee3e24d691dbaacc516cd9b0a7726f3d45ee90b50f828c2a1bd5731878e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a signature that recovers to another account is refused with InvalidSignature
  for:
  - evidence-1
  - what
- id: paused
  call: '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf'
  is: '0'
  says: this address holds no ETH at the block
  for:
  - notes
- id: delegation-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns an address whose code is empty or an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d5e0cd9b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''the signed path breaks only if the signer''s account takes real code'' is false,
    since the same real request fails under EIP-8151 alone at 97,174 of 98,206 gas with nobody migrating; scope
    it to the signer key and leave the activation-day break to this address''s own PQ-18 sender-gas-limits card.;
    breaks-by-itself: the Reviewer notes should name that separate gas break (as the settled sister notices do),
    because the replay under EIP-8151 alone fails.; evidence-2: add the plain eip81 (the card was edited after this
    answer)'
- who: reader-62, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy 0x2d5e0cd9 to unverified implementation 0x1b7a..., read from bytecode: the relay forwards a
    signed request and requires the recovered address to equal the stored signer (slot 1), which setSigner replaces
    and only the owner 0xb9e2...d2c9 can call; no ERC-1271 path. PQ-17, INFORMATIONAL, candidate. The refuter''s
    objections are resolved: (1) the justification no longer says the signed path breaks only if the signer migrates;
    it says the stored signer''s key stops counting if its account takes real code, and the Reviewer notes and the
    separate sender-gas-limits card of this address carry the activation-day gas break (the plain EIP-8151 run reaches
    97,174 and fails on the sender''s limit, while the run with real code at the key stops earlier at 68,638 inside
    the signature check); (2) evidence-2 now gives both runs, so the code at the key is shown to be the cause.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified relay read from bytecode: one stored signer, replaceable by the owner through setSigner, no ERC-1271; the justification now scopes the migration loss to the signer key and evidence-2 gives both the plain EIP-8151 run (97,174, fails on the sender's limit) and the real-code run (68,638, inside the signature check). PQ-17 INFORMATIONAL, candidate."
  claims: "dc3008ce65c108916b9b670fe0c8849f8609f567af65a4f77ecf0b6080399c2a"
related: []
---

## What happens

This contract forwards a signed request's call to a target; it recovers the signer with ecrecover and requires it to equal the key it stores. If that key's account takes real code, every request it signs is refused until the owner replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x2d5e0cd9bfea95e89cef80fb39c050991ac19eaf#code) recovers the signer with ecrecover and reverts with InvalidSignature unless it equals the address in slot 1.
- A [signed request](https://etherscan.io/tx/0xe9e76acc161a6d028158d7d55646ae49993585fecbefe252c89b2451d2b6a879) went through; under the change alone it still runs, and with real code at the key it stops at 68,638, in the signature check.
- [The owner](https://etherscan.io/address/0xb9e239591e59d4bcf9b1736c84bbe180f3c1d2c9) alone can replace the stored key, through setSigner.

## Reviewer notes

### Mechanism

At block 26,438,999 this address is a 163-byte ERC-1967 proxy; its implementation slot holds 0x1b7a410ecc527a4ab97693efd7850fcf088db989 (6,791 bytes, unverified). The function with selector 0x2a0b3013 is the signed path: it requires the request's deadline to be in the future (error 0x0819bdcd), refuses a signature it has already used (mapping slot 2 keyed by the signature's hash, error 0x900bb2c9), hashes an EIP-191 digest over the chain id, this address, the caller and the request's fields, recovers the signer (STATICCALL to 0x01 with GAS at 0x1617, no fixed amount), and requires the result to equal slot 1, else reverts InvalidSignature 0x8baa579f (0x0abd-0x0ad0); then it forwards the call to the target with the request's value. setSigner(address) (selector 0x6c19e783, body 0x05f6) runs onlyOwner (0x0912), refuses the zero address (0xe6c4247b), writes slot 1 and emits SignerChanged. owner() is 0xb9e239591e59d4bcf9b1736c84bbe180f3c1d2c9, an account with no code and nonce 0, so it is presumed live; the stored signer 0x0fb129a6fe01f37bdacb752cfaa4f13662608139 also has no code and nonce 0. The code has no ERC-1271 call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed on the way to the recovery: the precompile is called with GAS (ec-gas), so no price is capped; the one relay that fails on its sender's gas limit is the separate sender-gas-limits card of this address, named here and not repeated.
- Ruled out: a fixed signer: slot 1 holds it (signer, signer-slot) and setSigner replaces it; the owner's call goes through and any other caller is refused (setsigner-sel, setsigner-owner, setsigner-other).
- Ruled out: an ERC-1271 path: no such selector is in the code (no-1271), so a signer whose account takes real code has no second way in.
- Ruled out: a signer that already has code: 0x0fb1…8139 is empty at the block (signer-code).
- Ruled out: another step of the same transaction checking the same signer: the transaction calls this address alone and the forward to the target carries no signature (tx); the run with real code at the signer fails at 68,638 gas, before the forward, while the plain run gets to 97,174 and fails on the gas limit.
- Ruled out: the other address that runs this code: this card's facts, state and use are this proxy's own.
- Ruled out: a dormant contract: not paused (paused), and the signed function was called 18 times in the study's two-week window.
- Ruled out: the signer being a set: signer() returns one address (signer).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
