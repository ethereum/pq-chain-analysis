---
id: nameflickensresolver-1a801add-signer-key
format: 2
title: "Nameflick's ENS resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; no function here can bring a post-quantum check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  name: "NameflickENSResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4f9e155945009828f6d6b10bad350b5e1c128650"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and point no name at this one."
evidence_level: source
checks:
- id: "recover"
  source: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  file: "contracts/SignatureVerifier.sol"
  line: 49
  has: "address signer = ECDSA.recover("
  says: "the gateway's response signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "allow"
  source: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  file: "contracts/NameflickENSResolver.sol"
  line: 387
  has: "require(signers[signer], \"SignatureVerifier: Invalid sigature\");"
  says: "resolveWithProof accepts the answer only if the recovered address is in the signer list"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  file: "contracts/NameflickENSResolver.sol"
  line: 165
  has: "function addSigners(address[] memory _signers) external onlyOwner {"
  says: "the owner can add signers"
  for:
  - evidence-1
  - justification
  - action
- id: "remove"
  source: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  file: "contracts/NameflickENSResolver.sol"
  line: 176
  has: "function removeSigners(address[] memory _signers) external onlyOwner {"
  says: "the owner can remove signers"
  for:
  - evidence-1
- id: "url"
  call: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  fn: "urls(uint256)(string)"
  args: [0]
  is: "https://nameflick-beta.0xflick.com/{sender}/{data}"
  says: "the gateway URL clients are sent to"
  for:
  - what
- id: "owner"
  call: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  fn: "owner()(address)"
  is: "0x4f9e155945009828f6d6b10bad350b5e1c128650"
  says: "the owner who can edit the signer list"
  for:
  - justification
  - action
- id: "ownercode"
  code: "0x4f9e155945009828f6d6b10bad350b5e1c128650"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - notes
  - justification
- id: "ownernonce"
  nonce: "0x4f9e155945009828f6d6b10bad350b5e1c128650"
  min: 48
  says: "the owner account has sent transactions"
  for:
  - notes
  - justification
- id: "signer-added"
  logs: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  topic: "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7"
  from: 16756958
  to: 16756958
  has: "cbc456bce65a8d5c7c77b8a952fce051cfc2db8b"
  says: "the resolver added this signer at deployment"
  for:
  - notes
  - justification
- id: "signer-on"
  call: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  fn: "signers(address)(bool)"
  args: ["0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b"]
  is: true
  says: "it is a signer at the block"
  for:
  - notes
  - justification
- id: "signer-nocode"
  code: "0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b"
  is: "empty"
  says: "the signer has no code at the block"
  for:
  - notes
  - justification
- id: left-name
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x26e709a87af02bb3007b407b93ef3197adf6de187c3663111fa751b0d5f82717"]
  is: "0x231b0ee14048e9dccd1d247744d114a4eb5e8e63"
  says: "the only name whose record we saw point here uses another resolver at the block"
  for: [justification, action, notes]
- id: registrations
  logs: "0x1a801add97b35b17ba9968986ceacd2cd6e74834"
  topic: "0xc59b2f4446abb8fd6e33c8164c3e3c8704b0d0c96e8782cdf91c8b6d799e5710"
  from: 16756958
  to: 26700000
  count: 1
  has: "26e709a87af02bb3007b407b93ef3197adf6de187c3663111fa751b0d5f82717"
  says: "one contract was ever registered, by the owner of that same name"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires an ECDSA-recovered signer the contract stores; a codeless signer and the key that replaces it read at the block"
  claims: "33d99bc544b2ea4fc9fbc38bdfd6567f652c52dad9618fe727b24afdc92c4460"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at 26,700,000: listed-key ECDSA in resolveWithProof; one registerContract log ever (16,756,958 to 26,700,000), and that name now uses another resolver."
  claims: "1d1b9df9d5fafab8381473d02238938234846988614a33e2adfa106f2a4e3d72"
related:
- nameflickensresolver-1a801add-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code) recovers the gateway's ECDSA signature and requires the signer to be in the owner-managed list.

## Reviewer notes

### Mechanism

resolve and addr revert with OffchainLookup (EIP-3668) pointing clients at the stored gateway URL. The client then calls resolveWithProof, a view function: SignatureVerifier.verify (SignatureVerifier.sol lines 40-55) recovers the signer of the gateway's response with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 152), and resolveWithProof requires signers[signer] (NameflickENSResolver.sol line 387). addSigners and removeSigners (lines 165-181, onlyOwner) edit the list. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. No name uses it at the block. One did, node 0x26e709a8, from block 16,756,969 (the registry's NewResolver logs in blocks 9,380,000 to 26,700,000, Xatu). Its owner also made the contract's only registerContract call, at 16,757,025 (check registrations counts one from deployment to the block); the name has since moved to another resolver. Anyone can point a name here or register one, but no user can be listed, so it is rated by design (the census session, #2876, 2026-12-27). Not shown on chain: the attacker must deliver the false answer to the wallet that asks. The path is live at the block: its only guards are the answer expiry and the signer list, which holds a key without code, and the owner key that edits it has sent transactions.

### Checks

- eth_getCode at block 26,700,000: 12,972 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x4f9e155945009828f6d6b10bad350b5e1c128650
- Sourcify for 0x1a801add97b35b17ba9968986ceacd2cd6e74834: verified, name NameflickENSResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signer list and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and the check guards only name lookups).
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: no name uses it, so it is rated by design: no function here brings a post-quantum check); impact funds-loss, as the payment follows the answer.
