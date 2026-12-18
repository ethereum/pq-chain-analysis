---
id: shroomies-3ddbc1c5-rotate-signer-before-migrating
format: 2
title: Signed mint checks compare an ECDSA signer with the contract owner
status: candidate
severity: INFORMATIONAL
justification: The signed mint checks recover a signer with ECDSA and compare it with owner().
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ddbc1c5022f26e2cd86b780a79c7ec4ce9882ec'
  name: Shroomies
  code: verified
  code_url: https://etherscan.io/address/0x084459f418d5d11bb546fbdf648b9202bae2811e#code
  proxy_of: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x395312e3f0be772a82aecb72ef02aa5569037590'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 992
  has: contract Shroomies is Ownable, IERC2981, ERC721 {
  says: the contract is declared as Shroomies
  for:
  - name
- id: impl
  storage: '0x3ddbc1c5022f26e2cd86b780a79c7ec4ce9882ec'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000084459f418d5d11bb546fbdf648b9202bae2811e'
  says: the proxy's implementation slot holds the implementation
  for:
  - proxy_of
- id: admin
  storage: '0x3ddbc1c5022f26e2cd86b780a79c7ec4ce9882ec'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000395312e3f0be772a82aecb72ef02aa5569037590'
  says: the proxy's admin slot
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  source: '0x3ddbc1c5022f26e2cd86b780a79c7ec4ce9882ec'
  file: ShroomiesProxy.sol
  line: 410
  has: function upgradeTo(address _newImplementation) external onlyAdmin {
  says: the proxy declares upgradeTo with the onlyAdmin modifier
  for:
  - upgradeable
- id: wl1-header
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 1043
  has: function wl1Mint(bytes calldata sig, uint256 amount, uint nonce) external payable {
  says: wl1Mint is a signed mint function
  for:
  - what
- id: wl2-header
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 1057
  has: function wl2Mint(bytes calldata sig, uint256 amount, uint nonce) external {
  says: wl2Mint is a signed mint function
  for:
  - what
- id: wl1-call
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 1046
  has: require(_checkSig(hash, sig), "invalid or used sig/hash!");
  says: wl1Mint requires _checkSig to pass
  for:
  - what
- id: wl2-call
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 1060
  has: require(_checkSig(hash, sig), "invalid or used sig/hash!");
  says: wl2Mint requires _checkSig to pass
  for:
  - what
- id: check-header
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 1069
  has: function _checkSig(bytes32 hash, bytes memory _signature) private view returns(bool) {
  says: the signature check function _checkSig
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 1071
  has: return ECDSA.recover(
  says: _checkSig recovers the signer with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 1074
  has: ) == owner();
  says: the recovered address is compared with owner()
  for:
  - evidence-1
  - justification
  - what
- id: whole
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  lines:
  - 1069
  - 1075
  has: ) == owner();
  says: the whole _checkSig body is the used-hash test, the recovery and the comparison with owner()
  for:
  - evidence-1
  - justification
  - what
- id: owner-header
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 134
  has: function owner() public view virtual returns (address) {
  says: owner() is declared in the Ownable base
  for:
  - what
- id: transfer-header
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 161
  has: function transferOwnership(address newOwner) external virtual onlyOwner {
  says: transferOwnership is declared with the onlyOwner modifier
  for:
  - what
- id: owner
  call: '0x3ddbc1c5022f26e2cd86b780a79c7ec4ce9882ec'
  fn: owner()(address)
  is: '0x395312e3f0be772a82aecb72ef02aa5569037590'
  says: owner() through the proxy
  for:
  - what
- id: owner-code
  code: '0x395312e3f0be772a82aecb72ef02aa5569037590'
  is: empty
  says: the owner has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x395312e3f0be772a82aecb72ef02aa5569037590'
  min: 1
  says: the owner has sent transactions
  for:
  - what
- id: wl1-flag
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 995
  has: bool public wl1Enabled;
  says: wl1Enabled is a public flag
  for:
  - what
- id: wl2-flag
  source: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  file: Shroomies.sol
  line: 996
  has: bool public wl2Enabled;
  says: wl2Enabled is a public flag
  for:
  - what
- id: wl1-read
  call: '0x3ddbc1c5022f26e2cd86b780a79c7ec4ce9882ec'
  fn: wl1Enabled()(bool)
  is: true
  says: wl1Enabled reads true
  for:
  - what
- id: wl2-read
  call: '0x3ddbc1c5022f26e2cd86b780a79c7ec4ce9882ec'
  fn: wl2Enabled()(bool)
  is: true
  says: wl2Enabled reads true
  for:
  - what
- id: no-1271
  bytecode: '0x084459f418d5d11bb546fbdf648b9202bae2811e'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the implementation's runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x3ddbc1c5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed mint checks recover a signer with ECDSA and compare it with owner().
    (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wl1Mint/wl2Mint call _checkSig (Shroomies.sol:1046,1060), which recovers with ECDSA and compares with owner() (1071-1074); owner read, no code, nonce 88; flags read true."
  claims: "4938d2755d8ba119299ef6f007327e66f0454d0d6d6559111c32e530754ef42b"
related: []
---

## What happens

wl1Mint and wl2Mint require a signature that ECDSA recovers to owner(). The owner is an address with no code that has sent transactions. wl1Enabled and wl2Enabled read true. transferOwnership carries the onlyOwner modifier.

## Evidence

- [_checkSig](https://etherscan.io/address/0x084459f418d5d11bb546fbdf648b9202bae2811e#code) recovers the signer with ECDSA and compares it with owner().

## Reviewer notes

### Mechanism

wl1-call and wl2-call show both mint functions call _checkSig; ecdsa and compare show it recovers with ECDSA.recover and compares with owner(); whole shows the function body. owner, owner-code and owner-nonce read the current signer. no-1271 shows the final ERC-1271 selector is absent from the implementation's runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271 reads the implementation's runtime code for the final ERC-1271 selector; whole reads the full _checkSig body.

### Questions

- Whether wl1Mint and wl2Mint can complete was not read: the used-hash state, the supply count, the price and the caller's balance of the other collection are caller- or hash-dependent and were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
