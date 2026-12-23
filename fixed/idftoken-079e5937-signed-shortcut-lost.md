---
id: idftoken-079e5937-signed-shortcut-lost
format: 2
title: IDF token holders moving to real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses only gasless delegation; delegate stays open, so this is a
  notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x079e59379246e8f012edff8180d394245a8fcd33'
  name: IdfToken
  code: verified
  code_url: https://etherscan.io/address/0xec3ac374897d72654b85afc53064a32dbe478dc3#code
  proxy_of: '0xec3ac374897d72654b85afc53064a32dbe478dc3'
  copies: 2
  family: ded096d77e7f0849a0036ffa9663aa73
  upgradeable: 'yes'
  admin: '0xe6b5c8277488530a0ed057c74cf0c2fc2e783470'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to delegate by calling delegate; delegateBySig will not accept
  their signatures.
evidence_level: source
checks:
- id: recover
  source: '0xec3ac374897d72654b85afc53064a32dbe478dc3'
  file: IdfToken.sol
  line: 225
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with the ecrecover builtin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-guards
  source: '0xec3ac374897d72654b85afc53064a32dbe478dc3'
  file: IdfToken.sol
  lines:
  - 221
  - 228
  has: 'function delegateBySig(address delegatee, uint nonce, uint expiry, uint8 v, bytes32 r, bytes32 s) public
    { bytes32 domainSeparator = keccak256(abi.encode(DOMAIN_TYPEHASH, keccak256(bytes(name)), getChainId(), address(this)));
    bytes32 structHash = keccak256(abi.encode(DELEGATION_TYPEHASH, delegatee, nonce, expiry)); bytes32 digest =
    keccak256(abi.encodePacked("\x19\x01", domainSeparator, structHash)); address signatory = ecrecover(digest,
    v, r, s); require(signatory != address(0), "delegateBySig: invalid signature"); require(nonce == nonces[signatory]++,
    "delegateBySig: invalid nonce"); require(now <= expiry, "delegateBySig: signature expired");'
  says: the only checks on the signed path are a non-zero signer, its next nonce and the deadline the signature
    carries
  for:
  - what
- id: sig-delegates
  source: '0xec3ac374897d72654b85afc53064a32dbe478dc3'
  file: IdfToken.sol
  line: 229
  has: return _delegate(signatory, delegatee);
  says: a valid signature delegates the signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xec3ac374897d72654b85afc53064a32dbe478dc3'
  file: IdfToken.sol
  lines:
  - 208
  - 210
  has: function delegate(address delegatee) public { return _delegate(msg.sender, delegatee); }
  says: delegate does the same act for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-body
  source: '0xec3ac374897d72654b85afc53064a32dbe478dc3'
  file: IdfToken.sol
  lines:
  - 283
  - 291
  has: function _delegate(address delegator, address delegatee) internal { address currentDelegate = delegates[delegator];
    uint96 delegatorBalance = balances[delegator]; delegates[delegator] = delegatee; emit DelegateChanged(delegator,
    currentDelegate, delegatee); _moveDelegates(currentDelegate, delegatee, delegatorBalance); }
  says: _delegate has no pause, flag or role check
  for:
  - what
- id: upgrade
  source: '0x079e59379246e8f012edff8180d394245a8fcd33'
  file: AdminUpgradeabilityProxy.sol
  line: 265
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the implementation
  for:
  - evidence-2
- id: impl
  storage: '0x079e59379246e8f012edff8180d394245a8fcd33'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ec3ac374897d72654b85afc53064a32dbe478dc3'
  says: the proxy runs the IdfToken code at the block
  for:
  - evidence-2
  - what
- id: admin
  storage: '0x079e59379246e8f012edff8180d394245a8fcd33'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000e6b5c8277488530a0ed057c74cf0c2fc2e783470'
  says: the proxy has a non-zero admin who can upgrade it
  for:
  - evidence-2
- id: impl-code
  code: '0xec3ac374897d72654b85afc53064a32dbe478dc3'
  is: contract
  says: the implementation holds code
  for:
  - evidence-1
- id: no1271
  bytecode: '0xec3ac374897d72654b85afc53064a32dbe478dc3'
  has: 1626ba7e
  absent: true
  says: the token code never asks a holder through ERC-1271
  for:
  - what
- id: no-permit
  selector: '0xec3ac374897d72654b85afc53064a32dbe478dc3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the token has no permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-079e5937, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running the IDF token: delegateBySig recovers with ecrecover only, delegate the twin, live;
    the proxy admin can upgrade. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed;
    no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (225) and delegates the signer, delegate direct (208-210); implementation slot read; no pause"
  claims: "3ce7ea4f25df61193a4c7936c9c7fecf95fa7411b3e27892a95af7a2c22ea5e4"
related: []
---

## What happens

This IDF token lets a holder delegate its votes by calling delegate, or by an ECDSA signature through delegateBySig, live at the block, with no pause or flag. A holder whose account takes real code loses only the signed path; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xec3ac374897d72654b85afc53064a32dbe478dc3#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.
- The [proxy](https://etherscan.io/address/0x079e59379246e8f012edff8180d394245a8fcd33#code) runs this token code, and its admin can upgrade it.

## Reviewer notes

### Mechanism

The proxy delegates every call to IdfToken (EIP-1967 implementation slot). delegateBySig (lines 221-230) builds an EIP-712 digest, recovers the signer with the ecrecover builtin (line 225, all gas forwarded), requires a non-zero signer, the signer's next nonce and an unexpired deadline (lines 226-228), then calls _delegate(signatory, delegatee). delegate (lines 208-210) calls the same _delegate for msg.sender. _delegate, _moveDelegates and _writeCheckpoint (lines 283-333) have no pause, flag or cap. The proxy admin can replace the code with upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: none in the source, and the ERC-1271 selector is absent from the implementation's bytecode in both forms.
- Ruled out: a gas amount fixed in the code: the ecrecover builtin forwards all gas (line 225).
- Ruled out: a stored or fixed signer: the recovered address is the delegator itself, compared with nothing stored (lines 225-229).
- Ruled out: a permit: the token has no permit function (selector absent); approve is the only way to set an allowance.
- Ruled out: a later re-check of a signature someone relied on: the signature is used in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
