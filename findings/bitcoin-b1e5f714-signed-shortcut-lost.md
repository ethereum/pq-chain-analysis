---
id: bitcoin-b1e5f714-signed-shortcut-lost
format: 2
title: Permit approval by signature recovers the owner with ECDSA
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the signer with ECDSA and compares it with the owner; approve is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  name: Bitcoin
  code: verified
  code_url: https://etherscan.io/address/0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc#code
  copies: 3
  family: bf4684d2330e89016cfe75a70653ed04
  upgradeable: 'no'
  admin: '0xf56c6d79e3fbec27d2469c5ba2b7cc53aab79d7c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: btc.sol
  line: 9
  has: contract Bitcoin is ERC20, ERC20Permit, Pausable, Ownable {
  says: the contract declaration names the contract
  for:
  - name
- id: pheader
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 42
  has: function permit(
  says: the signed function is declared here
  for:
  - evidence-1
- id: pbody
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit function recovers the signer with the library's recover
  for:
  - evidence-1
  - justification
  - what
- id: pdeadline
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 51
  has: if (block.timestamp > deadline) {
  says: permit compares block.timestamp with the deadline argument
  for:
  - notes
- id: pnonce
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 55
  has: _useNonce(owner)
  says: the signed message carries the owner's nonce
  for:
  - notes
- id: pcmp
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: permit compares the recovered address with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: pact
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: permit approves for the owner
  for:
  - what
- id: ecr
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's tryRecover uses the ecrecover precompile
  for:
  - what
- id: rec
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 160
  - 164
  has: tryRecover(hash, v, r, s)
  says: the recover overload that permit calls goes through tryRecover
  for:
  - notes
- id: ahead
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is declared by the base token
  for:
  - evidence-2
  - justification
- id: aact
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 122
  has: _approve(owner, spender, value);
  says: approve approves for the caller
  for:
  - evidence-2
- id: acaller
  source: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 121
  has: address owner = _msgSender();
  says: approve takes the approving owner from _msgSender()
  for:
  - evidence-2
- id: no1271
  bytecode: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: paused
  call: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - notes
- id: supply
  call: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  fn: totalSupply()(uint256)
  is: 100000010000000
  says: total supply reads this value
  for:
  - notes
- id: nonce0
  call: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  fn: nonces(address)(uint256)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 0
  says: the throwaway owner's nonce reads 0
  for:
  - notes
- id: valid
  call: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - 1000
  - 18446744073709551616
  - 28
  - '0x90b16adabaaecda7c9b533659b8a039ee79b2e78109a223990112050fabbb375'
  - '0x4f022f9f303e660504c07e83c9d9ca2e50e4afc0af6f2c295ba823214c03d2e6'
  is: ''
  says: permit returns for a signature the throwaway owner made over these arguments
  for:
  - notes
- id: changed
  call: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a2'
  - 1000
  - 18446744073709551616
  - 28
  - '0x90b16adabaaecda7c9b533659b8a039ee79b2e78109a223990112050fabbb375'
  - '0x4f022f9f303e660504c07e83c9d9ca2e50e4afc0af6f2c295ba823214c03d2e6'
  reverts_with: '0x4b800e46'
  says: the same call with the spender changed reverts with ERC2612InvalidSigner's selector
  for:
  - notes
- id: other-key
  call: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - 1000
  - 18446744073709551616
  - 27
  - '0x735f60537d5a458adf95ff7fbd6e86b7ffd4ae45bac58631e54d8b028fb1d9b4'
  - '0x65602e8156d52bda47c6aeb484c94f715e0e5425a1f3f1d774f856ea4e24216f'
  reverts_with: '0x4b800e46'
  says: a signature by another key over the owner's message reverts with that selector
  for:
  - what
- id: other-key-stub
  call: '0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - 1000
  - 18446744073709551616
  - 27
  - '0x735f60537d5a458adf95ff7fbd6e86b7ffd4ae45bac58631e54d8b028fb1d9b4'
  - '0x65602e8156d52bda47c6aeb484c94f715e0e5425a1f3f1d774f856ea4e24216f'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: the same call reverts the same way when the owner address holds code that returns the ERC-1271 magic value
  for:
  - what
- id: stub-answers
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0x1626ba7e'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub code at the owner address returns the ERC-1271 magic value
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xb1e5f714, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the signer with ECDSA and compares it with the owner; approve
    is declared.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (ECDSA.sol:148) and compares signer != owner (ERC20Permit.sol:60); approve (ERC20.sol:120-122) is the msg.sender twin; no ERC-1271 selector in runtime."
  claims: "0921ca7e19c1ebffce34791aab858c15aed8053d688d493b22fb2db12e84be81"
related: []
---

## What happens

permit recovers the signer with ECDSA and reverts unless it equals the owner argument, then approves for the owner. The ERC-1271 selector is absent from the runtime code; an owner address holding code that returns the magic value does not make another key's signature pass.

## Evidence

- [permit](https://etherscan.io/address/0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc#code) recovers the signer with ECDSA and compares it with the owner argument.
- [approve](https://etherscan.io/address/0xb1e5f7146ada3944e40dc4a2df432d2cb979dcdc#code) is declared by the base token and approves for the caller.

## Reviewer notes

### Mechanism

permit (pheader, pbody) checks the deadline (pdeadline), uses the nonce (pnonce), recovers with ECDSA (ecr, rec), compares with the owner (pcmp) and approves (pact). approve (ahead, aact) is the direct twin. State read: paused, supply, nonce0, valid, changed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 branch: no1271, other-key, other-key-stub, stub-answers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
