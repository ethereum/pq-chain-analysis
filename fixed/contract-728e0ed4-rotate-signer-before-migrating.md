---
id: contract-728e0ed4-rotate-signer-before-migrating
format: 2
title: Attestation signers must rotate their keys before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a listed signer's account takes real code; the owner can replace that signer before it
  does.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  code: bytecode
  code_url: https://etherscan.io/address/0x728e0ed487e58083fdc57785d56ac7b3b14182b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6f8a0a77695a9dcda1589e2a86e9c3d1abb24ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace any listed signer with setSigner before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls address 1 (the ecrecover precompile) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  has: 6001600160a01b0381165f9081526005602052604090205490915060ff16
  says: an address is looked up in the mapping at storage slot 5 and its low byte must be set
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  fn: setSigner(address,bool)
  says: the contract has the function setSigner(address,bool)
  for:
  - action
  - evidence-2
  - justification
- id: setwrite
  bytecode: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  has: 5b6001600160a01b0382165f81815260056020908152604091829020805460ff1916851515908117909155
  says: an address's entry in the slot 5 mapping is set to the given true or false value
  for:
  - action
  - justification
- id: owneronly
  bytecode: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  has: 5b6002546001600160a01b03163314610c1b57
  says: the shared owner check compares the caller with the address in storage slot 2
  for:
  - action
  - evidence-2
  - justification
- id: owner
  storage: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  slot: '0x2'
  is: '0xa6f8a0a77695a9dcda1589e2a86e9c3d1abb24ca'
  says: storage slot 2 holds the owner, 0xa6f8…24ca
  for:
  - action
  - evidence-2
  - justification
- id: ownereoa
  code: '0xa6f8a0a77695a9dcda1589e2a86e9c3d1abb24ca'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0xa6f8a0a77695a9dcda1589e2a86e9c3d1abb24ca'
  min: 21
  says: the owner has sent at least 21 transactions
  for:
  - evidence-2
- id: empty
  call: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  fn: readingCount()(uint256)
  is: 0
  says: no reading has been recorded
  for:
  - what
- id: no1271a
  selector: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - notes
- id: no1271b
  selector: '0x728e0ed487e58083fdc57785d56ac7b3b14182b4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-728e0ed4, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: optional wording only: the card omits that the paired core contract''s settle path also depends
    on this signer check; not a falsehood'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Attestation signers must rotate their keys before their accounts take real code. Its record function
    accepts an attestation only when the ECDSA signature recovers to an address on a stored signer list. A listed
    signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Nothing has been
    recorded yet. Replace any listed signer with setSigner before that signer''s account moves to real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its record function accepts an attestation only when the ECDSA signature recovers to an address on a stored signer list. A listed signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Nothing has been recorded yet.

## Evidence

- [The contract's code](https://etherscan.io/address/0x728e0ed487e58083fdc57785d56ac7b3b14182b4#code) recovers the signature with the ecrecover precompile, then requires the address to be on the signer list.
- [The owner](https://etherscan.io/address/0xa6f8a0a77695a9dcda1589e2a86e9c3d1abb24ca) is an ordinary account that has sent 21 transactions; only it can call setSigner.

## Reviewer notes

### Mechanism

The code is unverified; this is read from the bytecode (a decompiler's output was only a lead). record(attestation, signature) (selector 0x6e5b95a4) first requires the caller to be the address in storage slot 4, then hashes the attestation as EIP-712 and recovers the signer with one STATICCALL to address 1 (ecrecover) forwarding all gas, then reads the signer mapping at storage slot 5 and reverts unless the entry is true. setSigner(address,bool) writes that mapping and requires the caller to be the owner in slot 2, an ordinary account at the block. The code has no other call and no ERC-1271 path. Which addresses are enabled signers is not shown by state (the mapping has no list); it is in SignerUpdated logs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the bytecode, and the only STATICCALL is the ecrecover one.
- Ruled out: a second way to record without a signature: record requires the caller to be the stored core address and then the signer-list entry; every storage write outside record is to the signer list, the ownership slots, the core address or the limits slot (read from the bytecode's SSTOREs), so no other function changes the reading counters.
- Ruled out: state at the block: nothing recorded yet (readingCount 0), isLive false; the owner can still enable signers, so the contract is dormant, not closed.
- Ruled out: owner and core are not signers at the block (signers(owner) and signers(core) are false); they are not the only possible signers.
- Ruled out: this address alone: one transaction in 90 days (setCore by the owner, block 26204817, not a signature path); no copies of this code.

### Questions

- Which addresses are enabled signers at the block? The mapping cannot be listed; read the logs of this address for topic0 0xfcaa24b1276bfa7dbf77797c0a984b9df924acbeaabd48cd2f1b0eca379b78fa (indexed signer, bool in data) and give the signers whose last entry is true, so each can be checked for code.
- Who holds the signer keys (the team, a device or a service)? Needed to address the action to the key holder; the code does not say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
