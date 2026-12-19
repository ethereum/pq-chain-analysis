---
id: purdexkycmanager-670a5a97-signed-shortcut-lost
format: 2
title: PurDex KYC signed approvals stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; that account can still register users directly
  or set a new key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x670a5a977812735b630885fb6230cc0755311c02'
  name: PurDexKYCManager
  code: verified
  code_url: https://etherscan.io/address/0x961ba5038a8a80d2594b9db689a28916e7b386cd#code
  proxy_of: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  copies: 6
  family: 8effca96d6fe9ea7267adad27a9b952d
  upgradeable: 'yes'
  admin: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the signer's account takes real code, set another key with setKycSigner, or register users directly
  in the registry.
evidence_level: source
checks:
- id: entry
  source: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  file: contracts/kyc/PurDexKYCManager.sol
  line: 88
  has: function verifyWithSig(address user, uint16 country, uint256 deadline, bytes calldata signature) public {
  says: anyone can submit an approval for a user
  for:
  - evidence-1
  - what
- id: before
  source: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  file: contracts/kyc/PurDexKYCManager.sol
  line: 89
  has: if (block.timestamp > deadline) revert KYC__Expired();
  says: each approval has a deadline
  for:
  - what
- id: recover
  source: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  file: contracts/kyc/PurDexKYCManager.sol
  line: 95
  has: address recovered = digest.recover(signature);
  says: the approval is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  file: contracts/kyc/PurDexKYCManager.sol
  line: 96
  has: if (recovered != kycSigner) revert KYC__InvalidSigner();
  says: the recovered address must be the stored kycSigner
  for:
  - evidence-1
  - justification
  - what
- id: register
  source: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  file: contracts/kyc/PurDexKYCManager.sol
  lines:
  - 101
  - 104
  has: abi.encodeWithSignature("registerInvestor(address,uint16)", user, country)
  says: on success the manager registers the user in the identity registry
  for:
  - evidence-1
  - what
- id: setter
  source: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  file: contracts/kyc/PurDexKYCManager.sol
  lines:
  - 70
  - 74
  has: function setKycSigner(address _kycSigner) external onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - justification
- id: zero
  source: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is an InvalidSignature error
  for:
  - justification
  - what
- id: throw
  source: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 90
  has: _throwError(error);
  says: recover throws on any recovery error
  for:
  - what
- id: zero-revert
  source: '0x961ba5038a8a80d2594b9db689a28916e7b386cd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an InvalidSignature error reverts with this reason
  for:
  - justification
  - what
- id: owner
  call: '0x670a5a977812735b630885fb6230cc0755311c02'
  fn: owner()(address)
  is: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x670a5a977812735b630885fb6230cc0755311c02'
  fn: kycSigner()(address)
  is: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  says: the KYC signer is the owner's account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  is: 68
  says: the owner's account has sent transactions
  for:
  - action
- id: ownercode
  code: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  is: delegation
  target: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: registry
  call: '0x670a5a977812735b630885fb6230cc0755311c02'
  fn: identityRegistry()(address)
  is: '0x3820a7670f6eaf452ae08ffa8286f88c84cec307'
  says: the registry the manager writes to
  for:
  - what
- id: agent
  call: '0x3820a7670f6eaf452ae08ffa8286f88c84cec307'
  fn: kycAgents(address)(bool)
  args:
  - '0x670a5a977812735b630885fb6230cc0755311c02'
  is: 'true'
  says: the registry accepts this manager as a KYC agent
  for:
  - what
- id: regowner
  call: '0x3820a7670f6eaf452ae08ffa8286f88c84cec307'
  fn: owner()(address)
  is: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  says: the registry's owner is the same account as the signer
  for:
  - action
  - evidence-2
  - what
- id: direct
  call: '0x3820a7670f6eaf452ae08ffa8286f88c84cec307'
  data: '0x36bbd25000000000000000000000000000000000000000000000000000000000deadbeef0000000000000000000000000000000000000000000000000000000000000348'
  from: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  is: 0x
  says: the signer's account calls registerInvestor on the registry directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x3820a7670f6eaf452ae08ffa8286f88c84cec307'
  data: '0x36bbd25000000000000000000000000000000000000000000000000000000000deadbeef0000000000000000000000000000000000000000000000000000000000000348'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Not KYC agent
  says: another caller is refused
  for:
  - evidence-2
  - justification
  - what
- id: unverified
  call: '0x3820a7670f6eaf452ae08ffa8286f88c84cec307'
  fn: isVerified(address)(bool)
  args:
  - '0x00000000000000000000000000000000deadbeef'
  is: 'false'
  says: the probe user is not verified at the block
  for:
  - evidence-2
  - what
- id: sim-direct
  call: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  data: '0x00000000'
  override:
    '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7':
      code: '0x608060405234801561000f575f80fd5b505f3660605f733820a7670f6eaf452ae08ffa8286f88c84cec30790505f63deadbeef90508173ffffffffffffffffffffffffffffffffffffffff166336bbd250826103486040518363ffffffff1660e01b815260040161007192919061024b565b5f604051808303815f87803b158015610088575f80fd5b505af115801561009a573d5f803e3d5ffd5b505050508173ffffffffffffffffffffffffffffffffffffffff1663b9209e33826040518263ffffffff1660e01b81526004016100d79190610272565b602060405180830381865afa1580156100f2573d5f803e3d5ffd5b505050506040513d601f19601f8201168201806040525081019061011691906102c4565b8273ffffffffffffffffffffffffffffffffffffffff16637e42683b836040518263ffffffff1660e01b815260040161014f9190610272565b602060405180830381865afa15801561016a573d5f803e3d5ffd5b505050506040513d601f19601f8201168201806040525081019061018e9190610319565b60405160200161019f929190610362565b60405160208183030381529060405292505050915050805190602001f35b5f73ffffffffffffffffffffffffffffffffffffffff82169050919050565b5f6101e6826101bd565b9050919050565b6101f6816101dc565b82525050565b5f819050919050565b5f61ffff82169050919050565b5f819050919050565b5f61023561023061022b846101fc565b610212565b610205565b9050919050565b6102458161021b565b82525050565b5f60408201905061025e5f8301856101ed565b61026b602083018461023c565b9392505050565b5f6020820190506102855f8301846101ed565b92915050565b5f80fd5b5f8115159050919050565b6102a38161028f565b81146102ad575f80fd5b50565b5f815190506102be8161029a565b92915050565b5f602082840312156102d9576102d861028b565b5b5f6102e6848285016102b0565b91505092915050565b6102f881610205565b8114610302575f80fd5b50565b5f81519050610313816102ef565b92915050565b5f6020828403121561032e5761032d61028b565b5b5f61033b84828501610305565b91505092915050565b61034d8161028f565b82525050565b61035c81610205565b82525050565b5f6040820190506103755f830185610344565b6103826020830184610353565b939250505056fea2646970667358221220315d984b2980b526a2a1b7aded28f81ab1dd3a7acd4087037a2452199c7122d164736f6c63430008180033'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000348'
  says: a stand-in at the signer's address calls registerInvestor(user, 840), and the registry then reports the
    user verified with country 840
  for:
  - action
  - evidence-2
  - justification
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
- who: r-670a5a97, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Purdex KYC manager proxy 0x670a: verifyWithSig registers an investor only with an ECDSA approval
    from the stored kycSigner, which is the account that owns this contract and the identity registry 0x3820 (EIP-7702-delegated,
    not real code); that owner can call registry.registerInvestor directly and write the same record (registry bytecode:
    kycAgents[caller] || caller == owner). So PQ-17 -> PQ-19 (signed-shortcut-lost) per step 3. Live: kycSigner
    set and the registry lists this proxy as a KYC agent. LOW -> INFORMATIONAL, liveness. The refuter agreed. No
    corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks establish live ECDSA approvals, the signer-owner's surviving direct registration and key rotation; PQ-19 fits, and no duplicate is filed."
  claims: "d1114e0ecb6a31e67b34b2b220ec247bab88ad36ecffe909758c2545feafb6da"
related: []
---

## What happens

This manager marks a user verified in its identity registry on an approval signed by its one KYC signer key; the path is live. If that key's account takes real code, approvals fail; its EIP-7702 delegation keeps working, and as owner it still registers users directly.

## Evidence

- [verifyWithSig](https://etherscan.io/address/0x961ba5038a8a80d2594b9db689a28916e7b386cd#code) recovers the approval with ECDSA, requires kycSigner, then calls the registry's registerInvestor.
- The [registry](https://etherscan.io/address/0x3820a7670f6eaf452ae08ffa8286f88c84cec307) lets its owner, the signer's account, call registerInvestor directly; others get "Not KYC agent".

## Reviewer notes

### Mechanism

The proxy runs PurDexKYCManager. verifyWithSig (lines 88-107), callable by anyone, checks the deadline, builds an EIP-712 digest over user, country, deadline and the user's nonce, recovers it with OpenZeppelin ECDSA 4.9 (line 95) and requires the stored kycSigner (line 96); then it calls registerInvestor(user, country) on identityRegistry and requires success. Under EIP-8151 a signer with real code recovers to zero, tryRecover returns InvalidSignature (ECDSA lines 139-141) and recover reverts with "ECDSA: invalid signature" (lines 27, 90). At the block kycSigner and owner() are the same account 0x6ec3...85b7, which holds an EIP-7702 delegation (still recovers) and has sent 68 transactions. The registry 0x3820...c307 (unverified) lists this proxy as a KYC agent, and its owner() is the same account. That account calls the registry's registerInvestor directly: an eth_call from it succeeds, one from another address reverts with "Not KYC agent", and a stand-in at its address that calls registerInvestor(0x...dEaDbEeF, 840) then reads isVerified and investorCountry returns true and 840 (false before). So the act stays open by a direct call. The owner can also replace the key with setKycSigner (lines 70-74, onlyOwner) and register any address with country 0 through registerDexContract (lines 111-121).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifyWithSig only recovers with ECDSA (lines 95-96).
- Ruled out: a stored-key notice (rotate before migrating): the signer key's account also owns the registry and registers users there by direct call, so the act is not lost; the signed path is a shortcut.
- Ruled out: a signature another party relies on (rated): approvals carry a deadline (line 89), and the signer, as owner, can void all outstanding approvals with setKycSigner or register those users directly without migrating.
- Ruled out: path closed: kycSigner is set, the proxy is a KYC agent in the registry and no pause exists in the code; the path is live.
- Ruled out: unused implementation: the address is the proxy users call, initialized (owner and kycSigner set).
- Ruled out: breaks by itself: recovery uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the row names 6 copies, but the dossier lists none; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
