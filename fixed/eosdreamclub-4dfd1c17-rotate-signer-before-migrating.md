---
id: eosdreamclub-4dfd1c17-rotate-signer-before-migrating
format: 2
title: Signed mint trusts a stored signer key that the owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed mint compares a recovered address with a stored signer that the owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  name: EOSDreamClub
  code: verified
  code_url: https://etherscan.io/address/0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d57bc86230751516bf6bd50091aef69ef75e7a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: mint-def
  source: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  file: contracts/EOSDreamClub.sol
  line: 68
  has: function mintWithSignerSigned(
  says: the signed mint function
  for:
  - evidence-1
  - what
- id: mint-body
  source: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  file: contracts/EOSDreamClub.sol
  lines:
  - 68
  - 88
  has: _safeMint(msg.sender, amount);
  says: the whole function mints to the caller after the signature requirement
  for:
  - what
- id: mint-signer
  source: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  file: contracts/EOSDreamClub.sol
  line: 83
  has: signerAddr
  says: the stored signer is the address the recovery is compared with
  for:
  - notes
- id: cmp
  source: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  file: contracts/EOSDreamClub.sol
  line: 45
  has: return signer == hash.recover(_signature);
  says: the recovered address is compared with the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: recover-call
  source: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - notes
- id: setter-def
  source: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  file: contracts/EOSDreamClub.sol
  line: 56
  has: function setSigner(address _signerAddr) public onlyOwner {
  says: setSigner carries the onlyOwner modifier
  for:
  - action
  - evidence-1
- id: setter
  source: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  file: contracts/EOSDreamClub.sol
  line: 49
  has: signerAddr = _signerAddr;
  says: the setter writes the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  fn: owner()(address)
  is: '0x8D57bc86230751516bf6bd50091AEF69Ef75e7A2'
  says: the owner address
  for:
  - action
  - justification
- id: owner-code
  code: '0x8d57bc86230751516bf6bd50091aef69ef75e7a2'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: signer
  call: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  fn: signerAddr()(address)
  is: '0x534C0c297A123bb09Fa6f5B341F74eB931aCe0f3'
  says: the current stored signer
  for:
  - what
- id: signer-code
  code: '0x534c0c297a123bb09fa6f5b341f74eb931ace0f3'
  is: empty
  says: the signer account has no code
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0x534c0c297a123bb09fa6f5b341f74eb931ace0f3'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: supply
  call: '0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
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
- who: r-0x4dfd1c17, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed mint compares a recovered address with a stored signer that the
    owner can replace. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 45, 56, 49, 68-88 read; signer 0x534c.. has no code and nonce 0; totalSupply 0; owner is an EOA. Rule 6: the card states what it reads (guards are only the supply cap and a caller-supplied period covered by the signature; no sale flag) and leaves whether the signer has issued signatures as a stated open question of a candidate."
  claims: "70e9636b4d84fd1fd4ef7bafa2a69d14d50d1234d8ff2766e56ec74d71d6c851"
related: []
---

## What happens

mintWithSignerSigned mints to its caller when the address recovered from the signature equals the stored signer. The signer account has no code and has sent no transaction. Total supply reads 0.

## Evidence

- [mintWithSignerSigned](https://etherscan.io/address/0x4dfd1c17e3fcaf12fa58ee3431b9b375c2b40c7c#code) compares the recovered address with the stored signer; setSigner carries the onlyOwner modifier.

## Reviewer notes

### Mechanism

mint-def and mint-body show the signed function; cmp compares hash.recover(_signature) with the signer argument and recover-call shows ecrecover; mint-signer passes signerAddr; setter-def and setter show the owner-only replacement; signer, signer-code and signer-nonce read the current signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The owner and the signer are separate reads: owner, owner-code.
- Ruled out: ERC-1271 is not asked in the whole signed function (mint-body).

### Questions

- The mint period (start, end) is a caller argument covered by the signature; whether the signer has issued any signature is not readable here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
