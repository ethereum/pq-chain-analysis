---
id: eosdreamclub-5247f6af-rotate-signer-before-migrating
format: 2
title: Mint signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signer is compared with a recovered address; the owner's setSigner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  name: EOSDreamClub
  code: verified
  code_url: https://etherscan.io/address/0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d57bc86230751516bf6bd50091aef69ef75e7a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the signer with setSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  file: contracts/EOSDreamClub.sol
  has: contract EOSDreamClub is ERC721A, Ownable
  says: the contract declaration
  line: 9
  for:
  - name
- id: mint-header
  source: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  file: contracts/EOSDreamClub.sol
  has: function mintWithSignerSigned(
  says: the signed mint function header
  line: 68
  for:
  - what
- id: mint-body
  source: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  file: contracts/EOSDreamClub.sol
  has: _isSignedBySigner(
  says: the signed mint body calls the signer comparison
  lines:
  - 68
  - 89
  for:
  - evidence-1
  - what
- id: cmp-header
  source: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  file: contracts/EOSDreamClub.sol
  has: function _isSignedBySigner(
  says: the comparison helper header
  line: 40
  for:
  - notes
- id: cmp
  source: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  file: contracts/EOSDreamClub.sol
  has: return signer == hash.recover(_signature);
  says: the recovered address is compared with the signer passed in
  line: 45
  for:
  - evidence-1
  - justification
  - what
- id: signer-decl
  source: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  file: contracts/EOSDreamClub.sol
  has: address public signerAddr;
  says: the stored signer declaration
  line: 13
  for:
  - what
- id: setter
  source: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  file: contracts/EOSDreamClub.sol
  has: function setSigner(address _signerAddr) public onlyOwner {
  says: setSigner is guarded by onlyOwner
  line: 56
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-body
  source: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  file: contracts/EOSDreamClub.sol
  has: _setSigner(_signerAddr);
  says: setSigner calls the internal setter
  line: 57
  for:
  - action
- id: setter-write
  source: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  file: contracts/EOSDreamClub.sol
  has: signerAddr = _signerAddr;
  says: the internal setter writes the stored signer
  lines:
  - 48
  - 50
  for:
  - notes
- id: signer
  call: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  fn: signerAddr()(address)
  is: '0x534c0c297a123bb09fa6f5b341f74eb931ace0f3'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0x534c0c297a123bb09fa6f5b341f74eb931ace0f3'
  is: empty
  says: the stored signer holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x534c0c297a123bb09fa6f5b341f74eb931ace0f3'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: owner
  call: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  fn: owner()(address)
  is: '0x8d57bc86230751516bf6bd50091aef69ef75e7a2'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  fn: totalSupply()(uint256)
  is: 1545
  says: total supply at the block
  for:
  - what
- id: max
  call: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  fn: MAX_SUPPLY()(uint256)
  is: 10000
  says: the supply constant
  for:
  - what
- id: erc1271
  bytecode: '0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 entry selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5247f6af, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is compared with a recovered address; the owner''s setSigner
    can replace it. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignerSigned (line 68) checks signer == hash.recover(sig) (line 45), a plain ECDSA equality with no ERC-1271 branch; signer is a codeless nonce-0 address; setSigner is onlyOwner (line 56)."
  claims: "11ac6954c980344abf5afe8d8878b10df378ba168d86e464c3cf6c619b5a6958"
related: []
---

## What happens

mintWithSignerSigned mints when the signature recovers to signerAddr. The stored signer is an address with no code that has sent no transaction. setSigner is guarded by onlyOwner. Total supply reads 1545 and MAX_SUPPLY reads 10000.

## Evidence

- [mintWithSignerSigned](https://etherscan.io/address/0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed#code) compares the recovered address with the stored signer on line 45.
- [setSigner](https://etherscan.io/address/0x5247f6afc5b89a7bffd2c8f70c7158d888edf8ed#code) on line 56 is guarded by onlyOwner.

## Reviewer notes

### Mechanism

mint-header and mint-body: the signed mint calls the comparison helper (cmp-header); cmp compares its signer argument with the recovered address; signer-decl is the stored value, which setter, setter-body and setter-write replace for the owner (owner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: erc1271 reads the selector absent from the runtime code; cmp is a plain equality with the recovered address.

### Questions

- The mint window (start, end) and the caller's minted state are caller inputs and were not read, so whether a mint can run at the block is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
