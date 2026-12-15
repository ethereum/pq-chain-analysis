---
id: dob-0085d2a9-signed-shortcut-lost
format: 2
title: DOB token holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses it, and direct delegate() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0085d2a95873fbc951e28a8ae1d2f26bc60670dd'
  name: DOB
  label: DeOrderBook
  code: verified
  code_url: https://etherscan.io/address/0x7eb61f3bc183b462c83056c1a3c263174b4ccde5#code
  proxy_of: '0x7eb61f3bc183b462c83056c1a3c263174b4ccde5'
  copies: 2
  family: 90f10e12a8e00f134c6e9730f3b38722
  upgradeable: 'yes'
  admin: '0x0320b0d7242206df920a6ab4bc81988ba4a2613c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate by a direct delegate() call once their accounts take real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x7eb61f3bc183b462c83056c1a3c263174b4ccde5'
  file: contracts/token/DOBToken.sol
  line: 374
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x7eb61f3bc183b462c83056c1a3c263174b4ccde5'
  file: contracts/token/DOBToken.sol
  lines:
  - 375
  - 378
  has: 'require(signatory != address(0), "DOB: delegateBySig: invalid signature");'
  says: an empty recovery reverts; otherwise the recovered holder's votes are delegated
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x7eb61f3bc183b462c83056c1a3c263174b4ccde5'
  file: contracts/token/DOBToken.sol
  lines:
  - 347
  - 349
  has: return _delegate(msg.sender, delegatee);
  says: delegate() does the same act for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x7eb61f3bc183b462c83056c1a3c263174b4ccde5'
  file: contracts/token/DOBToken.sol
  lines:
  - 361
  - 379
  has: 'require(block.timestamp <= expiry, "DOB: delegateBySig: signature expired");'
  says: the only guards are the signer, its nonce and the signature's own expiry; no pause or admin flag
  for:
  - what
- id: impl
  storage: '0x0085d2a95873fbc951e28a8ae1d2f26bc60670dd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007eb61f3bc183b462c83056c1a3c263174b4ccde5'
  says: the proxy runs the DOB implementation
  for:
  - what
- id: supply
  call: '0x0085d2a95873fbc951e28a8ae1d2f26bc60670dd'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the proxy is initialized and its supply minted
  for:
  - what
- id: proxyadmin
  storage: '0x0085d2a95873fbc951e28a8ae1d2f26bc60670dd'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000320b0d7242206df920a6ab4bc81988ba4a2613c'
  says: the proxy's EIP-1967 admin, the only account that can upgrade it
  for:
  - what
- id: upgrade
  source: '0x0085d2a95873fbc951e28a8ae1d2f26bc60670dd'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: only the proxy admin can replace the code
  for:
  - what
- id: sel
  selector: '0x7eb61f3bc183b462c83056c1a3c263174b4ccde5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: delegateBySig is compiled into the running implementation
  for:
  - notes
- id: adminowner
  call: '0x0320b0d7242206df920a6ab4bc81988ba4a2613c'
  fn: owner()(address)
  args: []
  is: '0xf861e4aa1d24a5b5b999ead4ba61f3241b95b9e6'
  says: the proxy admin has a non-zero owner, so an upgrade remains possible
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
- who: r-0085d2a9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running the DOB token; delegateBySig recovers the holder with ecrecover and delegate()
    is the direct twin, live with no pause; only the proxy admin can change it by an upgrade. PQ-19 migration notice,
    INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (DOBToken.sol 374-375), delegate() is the twin (347-349); the admin gates only setPendingAdmin and snapshot; supply 1e27"
  claims: "4017852cf585d676b91dfbb1b276f9cd4d93b2a77b94c0ce0778cc5312840e87"
related: []
---

## What happens

The DOB token lets a holder delegate its votes by an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses the signed path but keeps the direct call; an EIP-7702 delegation still works. The signed path is live with no pause; only a proxy upgrade could change it.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x7eb61f3bc183b462c83056c1a3c263174b4ccde5#code) recovers the signer with ecrecover and rejects a zero result; delegate() acts for the caller.

## Reviewer notes

### Mechanism

The proxy runs DOB (implementation slot). delegateBySig (DOBToken.sol 361-379) builds the EIP-712 digest, recovers the signer with ecrecover (374), requires it non-zero (375), consumes the signer's nonce (376), checks expiry (377) and delegates the signer's votes (378). Under EIP-8151 ecrecover returns nothing for a signer with real code, so line 375 reverts. delegate (347-349) does the same for msg.sender with no signature. No pause, phase or cap guards the path; DOB's admin gates only setPendingAdmin and snapshot. Only a proxy upgrade by the EIP-1967 admin 0x0320b0d7 (owner() 0xf861e4aa, non-zero) can change it. totalSupply is 1e27: initialized and in use.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation has one ecrecover and no isValidSignature or SignatureChecker.
- Ruled out: PQ-16/PQ-17: the recovered address is the acting holder itself, and delegate() is a direct twin, so PQ-19.
- Ruled out: a permit: ERC20Upgradeable here has no permit.
- Ruled out: not in use: this address is the proxy users call; its supply is minted (totalSupply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
