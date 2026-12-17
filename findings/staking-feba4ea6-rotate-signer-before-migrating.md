---
id: staking-feba4ea6-rotate-signer-before-migrating
format: 2
title: Stake and unstake signatures are compared with a stored signer
status: candidate
severity: INFORMATIONAL
justification: The stored signer is compared with the recovered address, and setSigner replaces it; onlyAdmin guards
  the setter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfeba4ea622cdd1191290a37843922d87dd1132ca'
  name: Staking
  code: verified
  code_url: https://etherscan.io/address/0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c#code
  proxy_of: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8679f264482eac281ed029add2fbe3d949e1811a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setSigner with a new signer before the current signer's account takes real code.
evidence_level: source
checks:
- id: name-line
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: contracts/Staking.sol
  line: 14
  has: contract Staking is
  says: the declaration line names Staking
  for:
  - name
- id: stake-fn
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: contracts/Staking.sol
  line: 53
  has: function stake(
  says: header of stake
  for:
  - what
- id: unstake-fn
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: contracts/Staking.sol
  line: 63
  has: function unstake(
  says: header of unstake
  for:
  - what
- id: stake-verify
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: contracts/Staking.sol
  line: 88
  has: require(_verify(digest, signature_), "Invalid Signature");
  says: the staking modifier requires _verify to return true
  for:
  - evidence-1
  - what
- id: unstake-verify
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: contracts/Staking.sol
  line: 104
  has: require(_verify(digest, signature_), "Invalid Signature");
  says: the unstaking modifier requires _verify to return true
  for:
  - evidence-1
  - what
- id: verify-fn
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: '@chocolate-factory/contracts/signer/SignerUpgradeable.sol'
  line: 28
  has: function _verify(bytes32 digest, bytes calldata signature)
  says: header of _verify
  for:
  - notes
- id: recover
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: '@chocolate-factory/contracts/signer/SignerUpgradeable.sol'
  line: 33
  has: address recoveredSigner = digest.recover(signature);
  says: the signature is recovered to an address
  for:
  - what
- id: compare
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: '@chocolate-factory/contracts/signer/SignerUpgradeable.sol'
  line: 34
  has: return signer == recoveredSigner;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: contracts/Staking.sol
  line: 73
  has: function setSigner(address signer_) external onlyAdmin {
  says: setSigner carries the onlyAdmin modifier
  for:
  - action
  - justification
  - what
- id: assign
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: contracts/Staking.sol
  line: 74
  has: signer = signer_;
  says: setSigner writes the stored signer
  for:
  - action
- id: admin-mod
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: '@chocolate-factory/contracts/admin-manager/AdminManagerUpgradable.sol'
  line: 29
  has: require(isAdmin(msg.sender), "Not an admin");
  says: onlyAdmin requires the caller to be an admin
  for:
  - justification
  - what
- id: paused-mod
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: '@openzeppelin/contracts-upgradeable/security/PausableUpgradeable.sol'
  line: 49
  has: modifier whenNotPaused() {
  says: whenNotPaused is a modifier of the Pausable base
  for:
  - what
- id: stake-paused
  source: '0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  file: contracts/Staking.sol
  line: 53
  has: whenNotPaused
  says: stake carries whenNotPaused
  for:
  - what
- id: impl
  storage: '0xfeba4ea622cdd1191290a37843922d87dd1132ca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c'
  says: the proxy's EIP-1967 implementation slot holds the implementation address
  for:
  - notes
- id: signer
  call: '0xfeba4ea622cdd1191290a37843922d87dd1132ca'
  fn: signer()(address)
  is: '0x1791F92b7610fe8f3f7df42b35Dbe175fCee6C30'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x1791f92b7610fe8f3f7df42b35dbe175fcee6c30'
  is: empty
  says: the stored signer address holds no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x1791f92b7610fe8f3f7df42b35dbe175fcee6c30'
  is: 0
  says: the stored signer address has sent no transaction
  for:
  - evidence-2
  - what
- id: paused
  call: '0xfeba4ea622cdd1191290a37843922d87dd1132ca'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xfeba4ea6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: card says only stake carries whenNotPaused; unstake carries it too (understated, not wrong)'
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is compared with the recovered address, and setSigner
    replaces it; onlyAdmin guards the setter. (candidate); the refuter was agree, with these remarks the reader
    accepted as wording or stated limits: wording: card says only stake carries whenNotPaused; unstake carries it
    too (understated, not wrong).'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Staking.sol:88,104 require _verify, SignerUpgradeable.sol:34 compares signer==recovered; signer() has no code and nonce 0; paused() false; setSigner onlyAdmin (line 73)."
  claims: "c58b32df111edfdfc3199aa1f6e057b8d3419e9dcff237565544a59f19045d90"
related: []
---

## What happens

stake and unstake each require a signature whose recovered address equals the stored signer. The stored signer is an address with no code that has sent no transaction. paused() reads false and stake carries whenNotPaused; setSigner is guarded by onlyAdmin.

## Evidence

- [stake](https://etherscan.io/address/0x069eb1977fa5469bd36a1bed5e6aa6b72e3d5d2c#code) and unstake each run a check that compares the recovered address with the stored signer.
- [The signer getter](https://etherscan.io/address/0xfeba4ea622cdd1191290a37843922d87dd1132ca#readProxyContract) reads an address with no code and no sent transaction.

## Reviewer notes

### Mechanism

stake-fn and unstake-fn carry modifiers whose stake-verify and unstake-verify lines call _verify (verify-fn); recover and compare recover the address and compare it with the stored signer; setter and assign replace it behind admin-mod; impl ties the proxy to the implementation source; signer, signer-code, signer-nonce, paused read state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The expiry argument is the caller's, so whether a given signature stakes now is not read here.

### Questions

- The expiry is a caller argument compared with the block time; whether a valid signature stakes is not tested here.
- The NFT transfers inside stake and unstake depend on the nft contract's approvals; not read here.
- How an admin reaches setSigner is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
