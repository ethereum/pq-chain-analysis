---
id: contract-200d09ab-rotate-signer-before-migrating
format: 2
title: Attestation signer must rotate before moving its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  code: bytecode
  code_url: https://etherscan.io/address/0x200d09abf9041d6476b86f5116090415d9059ebf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x610d694c6388d3c7624da94e9b43072273f8a753'
value:
  usd: 12
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the attestation signer with updateResolver before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: tx
  tx: '0x9acd24948a8381704beda96d7d32c94c1037060115cbaca0902bb3ca81a3eb39'
  to: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  ok: true
  says: the last attestation call succeeded at block 26,383,075
  for:
  - what
- id: logs
  logs: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  topic: '0x4355611ca47e5a2d0b23fb82eb8b50afd23bc05950771500381f2d3d7d57f413'
  from: 26383075
  to: 26383075
  min: 1
  says: that call emitted one AttestationCreated event
  for:
  - what
- id: ecrecover
  bytecode: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  has: '0x6040830152606082015282805260015afa15610d3557'
  says: the recovery is a staticcall to 0x01 with all remaining gas, and a zero answer is turned into an error
  for:
  - evidence-1
  - what
- id: compare-slot1
  bytecode: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  has: '0x73ffffffffffffffffffffffffffffffffffffffff8060015416911603610c9857'
  says: the recovered address is compared with the address in storage slot 1
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: selector-update
  selector: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  fn: updateResolver(address)
  says: updateResolver(address) is in the dispatcher
  for:
  - action
  - evidence-2
  - justification
  - what
- id: store-slot1
  bytecode: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  has: '0x7fffffffffffffffffffffffff00000000000000000000000000000000000000006001541617600155'
  says: updateResolver masks the argument and writes it into storage slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  fn: owner()(address)
  is: '0x610d694c6388d3c7624da94e9b43072273f8a753'
  says: the owner is 0x610d694c6388d3c7624da94e9b43072273f8a753 at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0x610d694c6388d3c7624da94e9b43072273f8a753'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0x610d694c6388d3c7624da94e9b43072273f8a753'
  is: 17
  says: the owner has sent 17 transactions of its own
  for:
  - action
  - evidence-2
  - what
- id: rotate-owner
  call: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  fn: updateResolver(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x610d694c6388d3c7624da94e9b43072273f8a753'
  is: 0x
  says: updateResolver called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  fn: updateResolver(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: updateResolver from any other caller reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - what
- id: slot1
  storage: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  slot: 1
  is: '0x0000000000000000000000003f36c7e2b1ceded68de83e49619b65bc7aa74668'
  says: storage slot 1 holds 0x3f36c7e2b1ceded68de83e49619b65bc7aa74668 at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3f36c7e2b1ceded68de83e49619b65bc7aa74668'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-3
  - justification
- id: signer-nonce
  nonce: '0x3f36c7e2b1ceded68de83e49619b65bc7aa74668'
  is: 0
  says: the signer has sent no transaction of its own
  for:
  - evidence-3
- id: real-signature
  call: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  data: '0x73c0089400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000340000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000006ad5b8fb000000000000000000000000000000000000000000000000000000006e981ffb3700aa7e6c9fb045e276fec37ce40461f914c4d469b9c8fd48050512c585ae38000000000000000000000000b19cb0321f176d5e6d5d9cdedcacee48e0be17d200000000000000000000000019a567b3b212a5b35ba0e3b600fbed5c2ee9083d000000000000000000000000b1c4c1e1cdd5cf69e27a3a08c8f51145c2e12c6a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000705f04425195000000000000000000000000000000000000000000000000000000000000002063356461616131303231383234336337613631363630396534343530323338360000000000000000000000000000000000000000000000000000000000000020643861653964623730386538343038356237643637333131653936646365373800000000000000000000000000000000000000000000000000000000000000414fc70a1dcf8aaf842c03484e3fddd739f0f151643e332f9ddae8c98d8ea105270cbe8de16312a8e8d16fe2f846ce0c6c478343cd5b804ab7af7b4ede136b89a21c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041efe5d3fee28ebcf2cf35b96a46054dd8aa19d3ad36853f73f3bf007922a31f143e8c18105b9c91656f2f6bda63133f66f6c311e3077395f69284d22a5720d0351b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041acc600308d314fc57bd4856b723f5a3ff9c90d558650f755b206858c245f9cc64841efb111b79ff0518d8b5eee37f815eb84183baa78f23176b690784b2906271c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f36c7e2b1ceded68de83e49619b65bc7aa74668'
  says: the signature carried by a real attestation recovers to the stored signer
  for:
  - evidence-1
  - what
- id: other-signer
  call: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  data: '0x460620b300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a67c4d7de6efac751185aed4ce1977d8b53e1cb41955dc745c0d57b9b5cf25bb4d0a946450517e705bbf889535e32125313ac166a50152f12964333ecc2f5b601c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x815e1d64'
  says: an attestation signed by another key is refused with InvalidSigner
  for:
  - evidence-1
  - what
- id: zero-recovery
  call: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  data: '0x73c0089400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers no address is refused with ECDSAInvalidSignature
  for:
  - what
- id: withdraw-owner
  call: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  data: '0x3ccfd60b'
  from: '0x610d694c6388d3c7624da94e9b43072273f8a753'
  is: 0x
  says: the owner can withdraw the whole ETH balance
  for:
  - whose
- id: withdraw-other
  call: '0x200d09abf9041d6476b86f5116090415d9059ebf'
  data: '0x3ccfd60b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: no other caller can withdraw that balance
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-200d09ab, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The attestation registry accepts an attestation only when the ECDSA signature recovers the signer
    in storage slot 1 (0x3f36c7e2...), not the attestation''s own attester field; updateResolver is owner-only (owner
    0x610d694c..., a live EOA) and writes that slot. INFORMATIONAL, PQ-17: nothing fails unless that signer''s account
    takes real code, and the owner can replace it first. Candidate: the code is unverified and the card rests on
    bytecode and calls. The ecrecover output word is zeroed before the call, so an empty answer reverts ECDSAInvalidSignature
    and the call forwards all gas. Who holds the signer key is an open question in the notes. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime code recovers with ecrecover and requires the result to equal the signer in storage slot 1; updateResolver is owner-only and writes that slot, and the owner is a live account without code. The signer at the block has no code. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code."
  claims: "b6139907b8d6333d424aaa960e357451cc51aa367e0cbd5fd58206434d8f6eaa"
related: []
---

## What happens

The contract stores attestations that one ECDSA signer has approved. It accepts one only if the signature recovers to the signer it keeps in storage. The owner replaces that signer with updateResolver. If the signer's account takes real code, attestation calls revert until a new signer is set.

## Evidence

- The [runtime code](https://etherscan.io/address/0x200d09abf9041d6476b86f5116090415d9059ebf#code) recovers with ecrecover and requires the result to equal the stored signer; an account with real code is refused, an EIP-7702 delegation is not.
- [updateResolver](https://etherscan.io/address/0x200d09abf9041d6476b86f5116090415d9059ebf#code) writes that signer, and only the owner can call it; the owner is a live account without code.
- The signer at the block is [0x3f36…4668](https://etherscan.io/address/0x3f36c7e2b1ceded68de83e49619b65bc7aa74668), an account with no code.

## Reviewer notes

### Mechanism

attest (selector 0x460620b3) takes an attestation and a signature. It hashes keccak256(abi.encode(attestation, address(this), block.chainid)), prefixes that as an eth-signed message and recovers with OpenZeppelin's tryRecover: a staticcall to 0x01 with all remaining gas, whose zero answer becomes an error. The recovered address must equal storage slot 1, else InvalidSigner (0x815e1d64). The attestation is then written to the mapping at slot 2 under (msg.sender, keccak256 of the second string in it) and logged as AttestationCreated. verifySignature (0x73c00894) runs the same recovery and returns the address. updateResolver (0xe6fe39ed) is onlyOwner and writes slot 1; the owner is 0x610d694c..., an EOA with nonce 17. There is no ERC-1271 branch and no test of the signer's code. Under EIP-8151 an account with real code recovers as nothing, tryRecover returns InvalidSignature (0xf645eedf) and both functions revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a signer with real code: neither isValidSignature selector is in the code, and the disassembly has no EXTCODESIZE, EXTCODEHASH, DELEGATECALL or CALLCODE.
- Ruled out: A direct path that stores an attestation without the signature: attest runs the recovery whatever the caller, and its only uses of msg.sender are the mapping key and the refund of excess value.
- Ruled out: A gas amount fixed in the code: the recovery staticcall forwards all remaining gas, so nothing fails on activation day; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: A signature another party relied on before the check: it is checked in the same call that stores the attestation, so this is a notice, not a rated finding.
- Ruled out: An address not in use: the last attestation call succeeded at block 26,383,075 and emitted AttestationCreated, and 4 calls reached the contract in the 90 days to the block.
- Ruled out: An owner who cannot act: owner() is 0x610d694c..., an EOA with nonce 17, and updateResolver called from it succeeds.

### Questions

- Who holds the signer key 0x3f36c7e2...: the chain shows only that it signs attestations and has never sent a transaction, so whether the owner controls it cannot be read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
