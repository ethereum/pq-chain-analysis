---
id: offchainresolver-dedfa3eb-signer-key
format: 2
title: "curvy.name resolver accepts answers on a forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "A forged answer moves nothing here; the owner can replace the key by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  name: "OffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdedfa3eb7e41596f929dc6106de3b62151a5a664#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xab9e87c7e2ea8528956406b9a68d81f090990e8b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a resolver that checks a post-quantum gateway signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  file: "contracts/SignatureVerifier.sol"
  line: 29
  has: "address signer = ECDSA.recover(makeSignatureHash(sender, expires, extraData, result), sig);"
  says: "the gateway's answer is recovered with OpenZeppelin ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "cmp"
  source: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  file: "contracts/OffchainResolver.sol"
  lines: [65, 67]
  has: "signers[signer],"
  says: "resolveWithProof reverts unless the recovered address is marked in the signers mapping"
  for: [evidence-1, what, justification, action, notes]
- id: "lookup-src"
  source: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  file: "contracts/OffchainResolver.sol"
  lines: [47, 57]
  has: "revert OffchainLookup("
  says: "resolve always reverts with OffchainLookup, sending the client to the stored gateway URL"
  for: [what, notes]
- id: "sim-lookup"
  call: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  data: "0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000c056375727679046e616d6500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de324932522ffbc837613ba81f93e7ff4f7ce83ad022644ce9a3504f4ee47c4d7b00000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x556f1830000000000000000000000000dedfa3eb7e41596f929dc6106de3b62151a5a664"
  says: "resolve for curvy.name reverts with OffchainLookup, sending the client to the gateway"
  for: [what, notes]
- id: "url"
  call: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  fn: "url()(string)"
  is: "https://api.curvy.box/gateway/mainnet/{sender}/{data}.json"
  says: "the gateway URL is https://api.curvy.box/gateway/mainnet/{sender}/{data}.json"
  for: [what, notes]
- id: "ens-curvy"
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: "resolver(bytes32)(address)"
  args: ["0x324932522ffbc837613ba81f93e7ff4f7ce83ad022644ce9a3504f4ee47c4d7b"]
  is: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  says: "the ENS registry names this address as curvy.name's resolver"
  for: [what, notes]
- id: "no-1271-legacy"
  bytecode: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what, notes]
- id: "add"
  source: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  file: "contracts/OffchainResolver.sol"
  lines: [89, 94]
  has: "function setSigners(address[] calldata _signers) external onlyOwner {"
  says: "setSigners marks each address it is given as a signer; only the owner can call it"
  for: [evidence-2, what, justification, notes]
- id: "remove"
  source: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  file: "contracts/OffchainResolver.sol"
  lines: [101, 104]
  has: "function removeSigner(address _signer) external onlyOwner {"
  says: "removeSigner unmarks a signer; only the owner can call it"
  for: [evidence-2, justification, notes]
- id: "owner"
  call: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  fn: "owner()(address)"
  is: "0xab9e87c7e2ea8528956406b9a68d81f090990e8b"
  says: "the owner is 0xab9e…0e8b"
  for: [evidence-2, what, justification, notes]
- id: "set-by-owner"
  call: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  data: "0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0xab9e87c7e2ea8528956406b9a68d81f090990e8b"
  is: "0x"
  says: "setSigners goes through when the owner sends it"
  for: [evidence-2, what, justification, action, notes]
- id: "set-by-other"
  call: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  data: "0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7bdb0e98f7a9a51665cd6e180a33ed797aa1b9ce"
  reverts_with: "0x118cdaa7"
  says: "the same setSigners reverts with OwnableUnauthorizedAccount from another account"
  for: [evidence-2, what, justification, action, notes]
- id: "signer-set"
  logs: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  topic: "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7"
  from: 22466191
  to: 22466191
  has: "6e8a8fea74fdcdd83b9d0dbf46a64948e20fd012"
  says: "NewSigners at deployment, block 22,466,191, names 0x6e8a…d012"
  for: [evidence-3, notes]
- id: "signer"
  call: "0xdedfa3eb7e41596f929dc6106de3b62151a5a664"
  fn: "signers(address)(bool)"
  args: ["0x6e8a8fea74fdcdd83b9d0dbf46a64948e20fd012"]
  is: true
  says: "0x6e8a…d012 is a signer at the block"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: curvy.name resolver accepts answers on a forgeable ECDSA signature."
  claims: "3485402da1031b2da33572079d8127e067df24fbce6571bff755f0ea7c1639c7"
related:
- offchainresolver-dedfa3eb-rotate-signer-before-migrating
---

## What happens

This resolver for curvy.name accepts a gateway's answer that a stored key signed with ECDSA. A quantum attacker who derives that key can sign false answers, but must also get a wallet to fetch them instead of the gateway's. The contract holds nothing.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xdedfa3eb7e41596f929dc6106de3b62151a5a664#code) recovers the gateway's signature with ECDSA and reverts unless it is a stored signer.
- setSigners and removeSigner let the [owner](https://etherscan.io/address/0xab9e87c7e2ea8528956406b9a68d81f090990e8b), a key-held account, change the signers.
- The signer added at deployment, [0x6e8a…d012](https://etherscan.io/address/0x6e8a8fea74fdcdd83b9d0dbf46a64948e20fd012), is still a signer and has no code.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup to the stored URL; the client calls resolveWithProof (OffchainResolver.sol 63-69), where SignatureVerifier.verify recovers the signer with OpenZeppelin ECDSA, checks the expiry and requires signers[signer]. setSigners and removeSigner are the owner's. The signed path is live: a key is listed and resolveWithProof is open to any account. Rated LOW (exposure rubric): an auxiliary check through which nothing the contract holds can be taken.

### Checks

- eth_getCode at block 26,700,000: 8,298 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xab9e87c7e2ea8528956406b9a68d81f090990e8b
- Sourcify for 0xdedfa3eb7e41596f929dc6106de3b62151a5a664: verified, name OffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stored answer being changed: the resolver stores none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
