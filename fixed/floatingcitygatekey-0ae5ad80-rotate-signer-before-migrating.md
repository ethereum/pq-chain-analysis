---
id: floatingcitygatekey-0ae5ad80-rotate-signer-before-migrating
format: 2
title: The stored signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signature from the stored signer is refused once its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  name: FloatingCityGateKey
  code: verified
  code_url: https://etherscan.io/address/0x0ae5ad80841137a938bb98344156fffd5524ee6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73692176b179b44a9e7e4861eca5667ef1abdc55'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 33
  has: contract FloatingCityGateKey is ERC721, Ownable
  says: the contract is declared as FloatingCityGateKey
  for:
  - name
- id: decl
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 41
  has: address public signatureVerifier;
  says: signatureVerifier is declared
  for:
  - what
- id: mod-header
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 62
  has: modifier hasValidSignature(bytes memory _signature, bytes memory message) {
  says: the modifier hasValidSignature is declared
  for:
  - evidence-1
- id: mod-whole
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  lines:
  - 62
  - 67
  has: if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizableHash();
  says: the whole modifier body is the hash, the recovery and the comparison
  for:
  - evidence-1
  - justification
- id: compare
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 64
  has: if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizableHash();
  says: the recovered address is compared with signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: allow-header
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 85
  has: function allowListMint(bytes memory _signature)
  says: allowListMint is declared
  for:
  - what
- id: allow-mod
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 89
  has: hasValidSignature(_signature, abi.encodePacked(msg.sender))
  says: allowListMint is guarded by hasValidSignature
  for:
  - what
- id: allow-state
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 88
  has: validateClaimPeriodActive(MintState.ALLOWLIST)
  says: allowListMint requires the ALLOWLIST mint state
  for:
  - what
- id: pub-header
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 97
  has: function publicMint(bytes memory _signature)
  says: publicMint is declared
  for:
  - what
- id: pub-mod
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 101
  has: hasValidSignature(_signature, abi.encodePacked(msg.sender))
  says: publicMint is guarded by hasValidSignature
  for:
  - what
- id: pub-state
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 100
  has: validateClaimPeriodActive(MintState.PUBLIC)
  says: publicMint requires the PUBLIC mint state
  for:
  - what
- id: state-mod
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 70
  has: if(mintState != _mintState) revert IncorrectMintState();
  says: the mint state must equal the one required
  for:
  - what
- id: enum
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 49
  has: enum MintState{ PAUSED, ALLOWLIST, PUBLIC }
  says: the mint states in order
  for:
  - what
- id: max-decl
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 38
  has: uint256 public constant MAX_SUPPLY = 100;
  says: MAX_SUPPLY is declared
  for:
  - notes
- id: supply-guard
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 58
  has: if(totalSupply + _quantity > MAX_SUPPLY) revert ExceedsMaxSupply();
  says: the supply cap guard
  for:
  - what
- id: mint-supply
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 76
  has: underMaxSupply(1)
  says: the internal mint applies the supply cap guard
  for:
  - what
- id: set-header
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 148
  has: function setSignatureVerifier(address _signatureVerifier)
  says: setSignatureVerifier is declared
  for:
  - evidence-2
- id: set-guard
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  line: 150
  has: onlyOwner
  says: setSignatureVerifier is declared with onlyOwner
  for:
  - evidence-2
- id: set-whole
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: contracts/FloatingCityGateKey.sol
  lines:
  - 148
  - 153
  has: signatureVerifier = _signatureVerifier;
  says: the setter body assigns signatureVerifier
  for:
  - evidence-2
- id: owner-mod
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares owner() with the caller
  for:
  - evidence-2
- id: owner-mod-header
  source: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 42
  has: modifier onlyOwner() {
  says: the modifier onlyOwner is declared
  for:
  - evidence-2
- id: signer
  call: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  fn: signatureVerifier()(address)
  is: '0x4f7ae159ff99a18198c7249126d7f202c0650f6b'
  says: the stored signer
  for:
  - what
- id: signer-code
  code: '0x4f7ae159ff99a18198c7249126d7f202c0650f6b'
  is: empty
  says: the stored signer has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x4f7ae159ff99a18198c7249126d7f202c0650f6b'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: owner
  call: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  fn: owner()(address)
  is: '0x73692176b179b44a9e7e4861eca5667ef1abdc55'
  says: the owner read
  for:
  - evidence-2
- id: owner-code
  code: '0x73692176b179b44a9e7e4861eca5667ef1abdc55'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
- id: mint-state
  call: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  fn: mintState()(uint8)
  is: 1
  says: the mint state reads 1
  for:
  - what
- id: supply
  call: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  fn: totalSupply()(uint256)
  is: 78
  says: total supply reads 78
  for:
  - what
- id: max
  call: '0x0ae5ad80841137a938bb98344156fffd5524ee6d'
  fn: MAX_SUPPLY()(uint256)
  is: 100
  says: MAX_SUPPLY reads 100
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
- who: r-0x0ae5ad80, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: the justification ''refused once its account takes real code'' states an EIP-8151 effect
    that no check backs (standard line)'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signature from the stored signer is refused once its account takes real
    code. (candidate); the refuter was agree, with these remarks the reader accepted as wording or stated limits:
    wording: the justification ''refused once its account takes real code'' states an EIP-8151 effect that no check
    backs (standard line).'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Comparison at lines 62-67, both mint modifiers, signer without code or nonce, onlyOwner setter and the three plain reads are all checked; the unread wallet state is a stated question."
  claims: "83428ec1bea710b2ed941f5e47e9d91e07838c18515bddd58abf145a600d5cfb"
related: []
---

## What happens

allowListMint and publicMint compare the address recovered from a signature with signatureVerifier. That signer is an address with no code that has sent no transaction. mintState reads 1, totalSupply reads 78 and MAX_SUPPLY reads 100.

## Evidence

- [hasValidSignature](https://etherscan.io/address/0x0ae5ad80841137a938bb98344156fffd5524ee6d#code) compares the recovered address with signatureVerifier.
- [setSignatureVerifier](https://etherscan.io/address/0x0ae5ad80841137a938bb98344156fffd5524ee6d#code) is declared with the onlyOwner modifier, which compares owner() with the caller.

## Reviewer notes

### Mechanism

mod-whole and compare show the modifier recovers an address and compares it with signatureVerifier; allow-mod and pub-mod show both mint functions use it. signer, signer-code and signer-nonce read the current signer. set-whole and set-guard show the setter assigns it under onlyOwner; owner and owner-code read the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: mod-whole shows the modifier body is the hash, the recovery and the comparison.

### Questions

- Whether a given wallet can mint is not read: its entry in the minted mappings and the signature it is given are caller inputs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
