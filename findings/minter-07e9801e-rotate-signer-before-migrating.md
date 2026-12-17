---
id: minter-07e9801e-rotate-signer-before-migrating
format: 2
title: Minter signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: The signer is matched by its recovered address; changeSigner carries onlyOwner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  name: Minter
  code: verified
  code_url: https://etherscan.io/address/0x07e9801e48d74be5bc8577f2becd8b6e9bf49192#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbfa50979dcc96d526cf2f776c1da894dc74b2dcf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with changeSigner before the signer account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Minter.sol
  line: 14
  has: contract Minter is Ownable, VerifySignature {
  says: the contract is named Minter
  for:
  - name
- id: sigdecl
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Minter.sol
  line: 15
  has: address public signer;
  says: signer is a public address
  for:
  - justification
  - what
- id: mint-head
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Minter.sol
  line: 63
  has: function mint(
  says: the function mint is declared here
  for:
  - evidence-1
  - what
- id: mint-sig
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Minter.sol
  lines:
  - 71
  - 83
  has: '                signer,'
  says: mint passes signer to verifySig inside a require
  for:
  - evidence-1
  - what
- id: mint-act
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Minter.sol
  line: 87
  has: ethBlock.mint(_to, _blockNumber, _blockHash, _ipfsHash);
  says: mint calls ethBlock.mint
  for:
  - what
- id: upd-head
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Minter.sol
  line: 91
  has: function updateToken(
  says: the function updateToken is declared here
  for:
  - what
- id: upd-sig
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Minter.sol
  lines:
  - 99
  - 111
  has: '                signer,'
  says: updateToken passes signer to verifySig inside a require
  for:
  - what
- id: vs-head
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Signature.sol
  line: 41
  has: function verifySig(
  says: the function verifySig is declared here
  for:
  - notes
- id: cmp
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Signature.sol
  line: 62
  has: return ECDSA.recover(ethSignedMessageHash, signature) == _signer;
  says: the recovered address is compared with the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  file: contracts/Minter.sol
  line: 34
  has: function changeSigner(address _newSigner) public onlyOwner {
  says: changeSigner carries onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  fn: signer()(address)
  is: '0x900167b09b7341c8faB79058cd430eeb51d4F036'
  says: signer() reads this address
  for:
  - what
- id: sig-code
  code: '0x900167b09b7341c8fab79058cd430eeb51d4f036'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: sig-nonce
  nonce: '0x900167b09b7341c8fab79058cd430eeb51d4f036'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: owner
  call: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  fn: owner()(address)
  is: '0xbFA50979DcC96D526cf2f776c1Da894dC74B2DcF'
  says: owner() reads this address
  for:
  - action
  - what
- id: owner-code
  code: '0xbfa50979dcc96d526cf2f776c1da894dc74b2dcf'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: eb-addr
  call: '0x07e9801e48d74be5bc8577f2becd8b6e9bf49192'
  fn: ethBlock()(address)
  is: '0x01234567bac6fF94d7E4f0EE23119CF848F93245'
  says: ethBlock() reads this address
  for:
  - what
- id: eb-minter
  call: '0x01234567bac6ff94d7e4f0ee23119cf848f93245'
  fn: minter()(address)
  is: '0x07E9801e48d74bE5bc8577f2BEcd8B6e9bF49192'
  says: minter() of that contract reads the Minter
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
- who: r-0x07e9801e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is matched by its recovered address; changeSigner carries onlyOwner.
    (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint/updateToken pass stored signer to verifySig, which compares ECDSA.recover == _signer (Signature.sol:62); changeSigner is onlyOwner (Minter.sol:34); signer and owner read as codeless accounts."
  claims: "bb08caaee83b0ee0ae91d129a601a9f0d8789e6fb266618991ba9b6f5c60a91c"
related: []
---

## What happens

mint and updateToken require an ECDSA recovery to equal the stored signer. The signer reads an account with no code that has sent no transaction. changeSigner carries onlyOwner; owner() reads an account with no code. minter() of the ethBlock contract reads this contract.

## Evidence

- [mint](https://etherscan.io/address/0x07e9801e48d74be5bc8577f2becd8b6e9bf49192#code) passes the stored signer to the ECDSA comparison.
- [changeSigner](https://etherscan.io/address/0x07e9801e48d74be5bc8577f2becd8b6e9bf49192#code) replaces the signer and carries onlyOwner.

## Reviewer notes

### Mechanism

Checks mint-head, mint-sig, upd-head and upd-sig show both functions pass the stored signer to verifySig (check vs-head); check cmp shows the recovered address is compared with it. Check setter shows the setter header; owner and owner-code read its owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Check mint-act shows mint calls ethBlock.mint; checks eb-addr and eb-minter read that the ethBlock contract's minter() is this contract.

### Questions

- Whether a given signature, price or block number passes the require lines of mint and updateToken is a caller input, not read here.
- The body of the onlyOwner modifier is not read here; only the header line and owner() are.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
