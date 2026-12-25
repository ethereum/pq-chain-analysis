---
id: contract-82931035-rotate-signer-before-migrating
format: 2
title: LayerZero verifier's signer must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner or keeper can replace it with setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x829310352947cc868c910dd133038bd837ef0000'
  code: bytecode
  code_url: https://etherscan.io/address/0x829310352947cc868c910dd133038bd837ef0000#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2391829e20d0d268a12d2841f95204cf44eaa1e3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Add a new signer with setSigner and remove the old one before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x829310352947cc868c910dd133038bd837ef0000'
  has: 60015afa15
  says: the code calls the ecrecover precompile with all remaining gas and checks the call's success
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0x829310352947cc868c910dd133038bd837ef0000'
  has: 5f90815260016020526040902054610a5f9060ff16610e0756
  says: the recovered address is looked up in the slot-1 signer mapping and passed to the check that reverts when
    it is not listed
  for:
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x829310352947cc868c910dd133038bd837ef0000'
  has: 44564e3a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert reason ''DVN: invalid signature'''
  for:
  - evidence-1
  - what
- id: setter-slot
  bytecode: '0x829310352947cc868c910dd133038bd837ef0000'
  has: 5b8385526001825261090281604087209060ff801983541691151516179055
  says: setSigner writes the flag of an address in the same slot-1 signer mapping
  for:
  - action
  - evidence-1
  - justification
- id: setter-keeper
  call: '0x829310352947cc868c910dd133038bd837ef0000'
  data: '0x31cb6105000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x60d28f3b05f84aa7b01aa866b87f7414a4110000'
  is: 0x
  says: the keeper can call setSigner
  for:
  - action
  - justification
- id: setter-owner
  call: '0x829310352947cc868c910dd133038bd837ef0000'
  data: '0x31cb6105000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2391829e20d0d268a12d2841f95204cf44eaa1e3'
  is: 0x
  says: the owner can call setSigner
  for:
  - action
  - justification
- id: setter-other
  call: '0x829310352947cc868c910dd133038bd837ef0000'
  data: '0x31cb6105000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused
  for:
  - notes
- id: owner
  call: '0x829310352947cc868c910dd133038bd837ef0000'
  fn: owner()(address)
  is: '0x2391829e20d0d268a12d2841f95204cf44eaa1e3'
  says: the owner at the block
  for:
  - notes
- id: keeper
  storage: '0x829310352947cc868c910dd133038bd837ef0000'
  slot: 2
  is: '0x60d28f3b05f84aa7b01aa866b87f7414a4110000'
  says: the keeper at the block
  for:
  - notes
- id: owner-eoa
  code: '0x2391829e20d0d268a12d2841f95204cf44eaa1e3'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: keeper-live
  nonce: '0x60d28f3b05f84aa7b01aa866b87f7414a4110000'
  min: 900
  says: the keeper has sent transactions
  for:
  - notes
- id: signer-set
  call: '0x829310352947cc868c910dd133038bd837ef0000'
  fn: isValidSigner(address)(bool)
  args:
  - '0x935c568ecfc37cfb449c06f59a99671bcc720000'
  is: true
  says: 0x935c… is a listed signer
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x935c568ecfc37cfb449c06f59a99671bcc720000'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: uln
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000ffdf46706c5fc8e808b9132a7ae368e31d514f8200000000000000000000000000000000000000000000000000000000000076d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000829310352947cc868c910dd133038bd837ef00000000000000000000000000000000000000000000000000000000000000000000'
  says: ReceiveUln302's config for the Multipools OFT from eid 30416 has one required verifier, this address, and
    no optional ones
  for:
  - what
  - whose
- id: oapp
  call: '0xffdf46706c5fc8e808b9132a7ae368e31d514f82'
  fn: name()(string)
  is: Multipools
  says: the OFT that relies on this verifier is Multipools
  for:
  - notes
- id: tx
  tx: '0x11332bf0086fb0f106dec8cc71fc27be4c57678139ada99c5268b7e20e4455e1'
  to: '0x829310352947cc868c910dd133038bd837ef0000'
  ok: true
  says: a verification sent by the signer to this address succeeded
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x829310352947cc868c910dd133038bd837ef0000'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-82931035, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; LayerZero DVN recovers one stored ECDSA signer and is the only required
    verifier for Multipools from eid 30416; owner or keeper setSigner. Live. Bytecode, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode DVN recovers and looks up stored signer, setSigner by owner/keeper; sole required verifier for Multipools from eid 30416 (config read)"
  claims: "2d2019e172c9e1e6426b31010fe9889ae17fb21982595713310b71d862766e44"
related: [contract-82931035-dvn-signer-key]
---

## What happens

This verifier passes LayerZero messages to Ethereum on a stored signer's ECDSA signature; it is the sole required verifier for Multipools messages from one source chain. If the signer's account takes real code, those messages stall; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x829310352947cc868c910dd133038bd837ef0000#code) recovers the signer with ECDSA and reverts with "DVN: invalid signature" unless setSigner has listed it.
- [A verification](https://etherscan.io/tx/0x11332bf0086fb0f106dec8cc71fc27be4c57678139ada99c5268b7e20e4455e1) sent and signed by the listed signer succeeded.

## Reviewer notes

### Mechanism

Unverified code. Both verify entry points (0x2f11ec22 and 0xe4641b24) mark the message hash used (refusing one already used), recover the signer from an eth_sign-prefixed hash through the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), look the recovered address up in the mapping at storage slot 1, and revert with 'DVN: invalid signature' if it is not listed. On success they call ReceiveUln302 (0xc02ab410…) to verify the packet; 0x2f11ec22 also commits it on EndpointV2 (seen in the cited transaction's logs). setSigner(address,bool) (0x31cb6105) writes the same slot-1 mapping and is callable by the owner (0x2391…, an EOA) or the keeper (0x60d2…, an EOA); others revert with OwnableUnauthorizedAccount. The signer 0x935c… is listed, has no code and sends the verification transactions itself. ReceiveUln302's config for the Multipools OFT (0xffdf…) from source eid 30416 names this address as its only required verifier, with no optional ones.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: A fixed gas amount for the recovery: the precompile call forwards all remaining gas (60015afa), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: An unused implementation: the address is called directly (20 transactions in 90 days), is not a proxy, and the dossier lists no copies or proxies.
- Ruled out: A dead setter: setSigner succeeds in an eth_call from both the owner and the keeper at the block, and both are accounts without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
