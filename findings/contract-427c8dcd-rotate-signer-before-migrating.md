---
id: contract-427c8dcd-rotate-signer-before-migrating
format: 2
title: Signatures by this contract's signers fail once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x427c8dcdc56d659bc922093221aac827af7242d6'
  code: bytecode
  code_url: https://etherscan.io/address/0x427c8dcdc56d659bc922093221aac827af7242d6#code
  proxy_of: '0x4090fff7b3e9557896439f877d96c320b7bf4481'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbc3407d0dfc05ff6bbe4aa53a3c48138a760a7d8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer key with addSigner and removeSigner before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0x4090fff7b3e9557896439f877d96c320b7bf4481'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x4090fff7b3e9557896439f877d96c320b7bf4481'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile at address 1, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: caller
  call: '0x427c8dcdc56d659bc922093221aac827af7242d6'
  fn: isCaller(address)(bool)
  args:
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  is: true
  says: Permit2 is an approved caller of isValidSignature
  for:
  - what
- id: signers
  call: '0x427c8dcdc56d659bc922093221aac827af7242d6'
  fn: signers()(address[])
  is:
  - '0x1CbDA894614D330D632035852c46C2238b05d56d'
  - '0x50A0bBa83cE18E28be4D09f086Ab3093FB6e55B7'
  - '0xfa3e7Ad068b340b09b8cD247fE8b7Da2EcE13bE3'
  says: the contract trusts three signers
  for:
  - what
- id: issigner
  call: '0x427c8dcdc56d659bc922093221aac827af7242d6'
  fn: isSigner(address)(bool)
  args:
  - '0x1CbDA894614D330D632035852c46C2238b05d56d'
  is: true
  says: a listed signer is accepted as a signer
  for:
  - what
- id: unpaused
  storage: '0x427c8dcdc56d659bc922093221aac827af7242d6'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pause flag that isValidSignature reads is clear
  for:
  - what
- id: s1
  code: '0x1cbda894614d330d632035852c46c2238b05d56d'
  is: empty
  says: the first signer's account has no code
  for:
  - what
- id: s2
  code: '0x50a0bba83ce18e28be4d09f086ab3093fb6e55b7'
  is: empty
  says: the second signer's account has no code
  for:
  - what
- id: s3
  code: '0xfa3e7ad068b340b09b8cd247fe8b7da2ece13be3'
  is: empty
  says: the third signer's account has no code
  for:
  - what
- id: addsigner
  selector: '0x4090fff7b3e9557896439f877d96c320b7bf4481'
  fn: addSigner(address)
  says: the code has addSigner, which the owner calls to add a signer
  for:
  - action
  - evidence-2
  - justification
- id: removesigner
  selector: '0x4090fff7b3e9557896439f877d96c320b7bf4481'
  fn: removeSigner(address)
  says: the code has removeSigner, which the owner calls to remove a signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x427c8dcdc56d659bc922093221aac827af7242d6'
  fn: owner()(address)
  is: '0xbC3407d0DFC05ff6bbe4aa53A3c48138A760a7D8'
  says: the owner that manages the signers
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0xbc3407d0dfc05ff6bbe4aa53a3c48138a760a7d8'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-427c8dcd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy whose unverified implementation answers ERC-1271 isValidSignature by ECDSA-recovering
    one of three stored signers, never asking a signer''s own account; the owner, a 3-of-6 Safe, can replace signers
    with addSigner and removeSigner (another caller gets Unauthorized). A PQ-17 migration notice, INFORMATIONAL
    (added at LOW); a candidate on bytecode evidence. The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass: ERC-1271 with ECDSA, Permit2 approved, three codeless signers, unpaused; eth_call shows add/removeSigner succeed from the owner Safe and revert Unauthorized otherwise"
  claims: "bc6c62a53f81edffd89d0be4cd9fea3d7fd6257d1257cb09f4b02f029036355b"
related: []
---

## What happens

Approved callers such as Permit2 ask this contract through ERC-1271 if a signature is valid; it recovers the signer with ECDSA and checks it against its list of three signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x4090fff7b3e9557896439f877d96c320b7bf4481#code) answers ERC-1271 isValidSignature and recovers the signer with ECDSA.
- The [owner](https://etherscan.io/address/0xbc3407d0dfc05ff6bbe4aa53a3c48138a760a7d8), a Safe that needs 3 signatures, can add and remove signers.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code 0x4090…4481. Its isValidSignature(bytes32,bytes) (selector 0x1626ba7e), read from a decompiler and the disassembly, returns the failure value when the pause flag (slot 7) is set or msg.sender is not in the callers set; otherwise it recovers the signer with OpenZeppelin ECDSA (the only STATICCALL to the precompile at address 1, all gas forwarded, low-s and length checks) and returns the magic value when the recovered address is in the signers mapping. addSigner (0xeb12d61e) and removeSigner (0x0e316ab7) are owner-only and edit that set. At block 26,438,999 the pause flag is clear, Permit2 is an approved caller, the three signers are accounts without code and with nonce 0, and the owner is a Safe 1.4.1 with threshold 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the implementation has four STATICCALLs (two balanceOf, proxiableUUID, the precompile at address 1) and 0x1626ba7e appears once, in its own dispatcher.
- Ruled out: a closed path: the pause flag in slot 7 is clear and the owner Safe is live, so signatures are checked today.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS before STATICCALL), so nothing breaks under the change by itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
