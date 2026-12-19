---
id: offchainresolver-0002df5c-rotate-signer-before-migrating
format: 2
title: Offchain resolver signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: The signer is matched by its recovered address; addSigner and removeSigner carry onlyOwner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0002df5cd440f8899344da52be33c4a970803668'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x0002df5cd440f8899344da52be33c4a970803668#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0041d5c452acf9064466ea6b199d312ad5acce55'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with addSigner and removeSigner before the signer account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  line: 64
  has: contract OffchainResolver is
  says: the contract is named OffchainResolver
  for:
  - name
- id: rp-head
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  line: 143
  has: function resolveWithProof(
  says: the function resolveWithProof is declared here
  for:
  - evidence-1
  - what
- id: rp-whole
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  lines:
  - 143
  - 148
  has: SignatureVerifier.verify(extraData, response)
  says: the whole body of resolveWithProof
  for:
  - notes
- id: recover
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  line: 32
  has: ECDSA.recover(makeSignatureHash(
  says: the signer is recovered with ECDSA
  for:
  - justification
  - what
- id: cmp
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  line: 146
  has: 'require(signers[signer], "SignatureVerifier: Invalid signer");'
  says: the recovered address must be a key in signers
  for:
  - evidence-1
  - justification
  - what
- id: map
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  line: 66
  has: mapping(address => bool) public signers;
  says: signers is a public mapping of address to bool
  for:
  - what
- id: ev
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  line: 68
  has: event SignerAdded(address indexed signer);
  says: SignerAdded is declared here
  for:
  - what
- id: add
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  line: 91
  has: function addSigner(address signer) external onlyOwner
  says: addSigner carries onlyOwner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x0002df5cd440f8899344da52be33c4a970803668'
  fn: owner()(address)
  is: '0x0041d5C452ACF9064466ea6B199d312Ad5acCe55'
  says: owner() reads this address
  for:
  - action
- id: rem
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  line: 103
  has: function removeSigner(address signer) external onlyOwner
  says: removeSigner carries onlyOwner
  for:
  - action
  - justification
  - what
- id: exp
  source: '0x0002df5cd440f8899344da52be33c4a970803668'
  file: src/OffchainResolver.sol
  line: 33
  has: require(expires >= block.timestamp
  says: line 33 compares expires with block.timestamp
  for:
  - notes
- id: logs
  logs: '0x0002df5cd440f8899344da52be33c4a970803668'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  from: 23068878
  to: 23068878
  has: 0000000000000000000000008ae87aeb012e084e4e86ee34349e4d2b53e7e03f
  says: a SignerAdded log in block 23,068,878 names 0x8ae87aeb012e084e4e86ee34349e4d2b53e7e03f
  for:
  - evidence-2
  - what
- id: sig-true
  call: '0x0002df5cd440f8899344da52be33c4a970803668'
  fn: signers(address)(bool)
  args:
  - '0x8ae87aeb012e084e4e86ee34349e4d2b53e7e03f'
  is: true
  says: signers reads true for that account
  for:
  - evidence-2
  - what
- id: sig-code
  code: '0x8ae87aeb012e084e4e86ee34349e4d2b53e7e03f'
  is: empty
  says: that account has no code
  for:
  - what
- id: sig-nonce
  nonce: '0x8ae87aeb012e084e4e86ee34349e4d2b53e7e03f'
  is: 0
  says: that account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0002df5c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: remark: action is empty though the owner 0x0041d5C452ACF9064466ea6B199d312Ad5acCe55 (a contract)
    can call addSigner/removeSigner; the card could say so'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is matched by its recovered address; addSigner and removeSigner
    carry onlyOwner. (candidate); the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: remark: action is empty though the owner 0x0041d5C452ACF9064466ea6B199d312Ad5acCe55 (a contract) can
    call addSigner/removeSigner; the card could say so.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof (OffchainResolver.sol:143-146) recovers via ECDSA and requires signers[signer]; signers reads true for a codeless nonce-0 account; setters onlyOwner; every sentence has its check."
  claims: "da56f7cae251cba8e59a7d6424c4ef8a3914bb3c338c7b147d45bf45a80d49ef"
related: []
---

## What happens

resolveWithProof recovers a response's signer with ECDSA and requires that address to be a key in the signers mapping. A SignerAdded log names an account that signers reads true; it has no code and has sent no transaction. addSigner and removeSigner carry onlyOwner.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x0002df5cd440f8899344da52be33c4a970803668#code) requires the recovered address to be a key in signers.
- [The SignerAdded log](https://etherscan.io/tx/0xd5aaf4ce45ce6b4ceadb1191ef8f595a5d1fd4bc44e4c7721d7c599d601c72be#eventlog) names the account that signers reads true.

## Reviewer notes

### Mechanism

Checks recover, cmp and rp-whole show the recovered address is looked up in signers. Checks add and rem show the setters' header lines. Checks logs, sig-true, sig-code and sig-nonce read one named account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Check exp shows line 33 compares the response's expires field with block.timestamp; rp-whole shows the whole function body of resolveWithProof.

### Questions

- Whether a given response passes the expires check and the signers lookup is a caller input, not read here.
- Who can call addSigner (what owner() is able to do) is not read here; only the onlyOwner header lines are.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
