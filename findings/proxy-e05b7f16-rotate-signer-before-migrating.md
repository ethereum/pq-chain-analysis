---
id: proxy-e05b7f16-rotate-signer-before-migrating
format: 2
title: Commoners whitelist signatures fail once a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from a signer whose account takes real code fail; the admin can replace that signer with
  setAuth.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x8223e91eb9bf09e7305af1ad5d734674eb24996f#code
  proxy_of: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setAuth to replace any authorized signer before moving that signer's account to real code.
evidence_level: source
checks:
- id: impl
  call: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  fn: implementation()(address)
  is: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  says: implementation() returns the Commoners implementation 0x8223e91e
  for:
  - evidence-3
  - proxy_of
  - what
- id: delegate
  source: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  file: Proxy.sol
  lines:
  - 41
  - 50
  has: let result := delegatecall(gas(), implementation__, 0, calldatasize(), 0, 0)
  says: the proxy delegatecalls the implementation with the caller's calldata
  for:
  - evidence-3
  - what
- id: fallback
  source: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  file: Proxy.sol
  lines:
  - 79
  - 81
  has: fallback() external payable virtual { _delegate(_implementation()); }
  says: the fallback sends every other call to the implementation
  for:
  - evidence-3
  - what
- id: set-impl
  source: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  file: Proxy.sol
  lines:
  - 27
  - 30
  has: function setImplementation(address newImpl) public { require(msg.sender == admin); implementation_ = newImpl;
    }
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: admin
  call: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  fn: admin()(address)
  is: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  says: admin() is the account 0x77e4f140 at this block
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: admin-code
  code: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  is: empty
  says: the admin account holds no code
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: admin-nonce
  nonce: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  is: 340
  says: the admin account has sent 340 transactions
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: slot-admin
  storage: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  slot: '0x1'
  is: '0x00000000000000000000000077e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  says: slot 1 holds the admin address
  for:
  - notes
- id: erc721a-slots
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  lines:
  - 936
  - 937
  has: address implementation_; address public admin; //Lame requirement from opensea
  says: ERC721A declares implementation_ and admin in slots 0 and 1
  for:
  - notes
- id: contract-name
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  line: 1550
  has: contract Commoners is ERC721A {
  says: the implementation is the Commoners contract
  for:
  - what
- id: sale-guard
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  line: 1779
  has: require(saleStatus == 1, "wl is not active");
  says: whitelistMint only runs while saleStatus is 1
  for:
  - evidence-1
  - what
- id: whitelist
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  line: 1781
  has: require(isValidSignature(msg.sender, signature), "invalid signature");
  says: whitelistMint requires a signature that isValidSignature accepts
  for:
  - evidence-1
  - justification
  - what
- id: sig-check
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  lines:
  - 1790
  - 1794
  has: address signer_ = hash.toEthSignedMessageHash().recover(signature); return auth[signer_];
  says: isValidSignature recovers an ECDSA signer and checks the stored auth set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  lines:
  - 376
  - 379
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: recovery calls ecrecover and treats an empty result as an invalid signature
  for:
  - justification
  - what
- id: recover-revert
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  lines:
  - 305
  - 309
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered;
  says: ECDSA.recover reverts when recovery returns an invalid signature
  for:
  - justification
  - what
- id: throw-error
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  lines:
  - 229
  - 230
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: 'an empty recovery reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: auth-set
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  lines:
  - 1736
  - 1739
  has: function setAuth(address add, bool isAuth) external { require(msg.sender == admin); auth[add] = isAuth; }
  says: setAuth lets the admin add or remove any signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  lines:
  - 1639
  - 1642
  has: function initialize(address dogewood_, address treat_, address vrf_) public { require(msg.sender == admin,
    "not admin"); require(initialized == false, "already initialized"); initialized = true;
  says: initialize is admin-only and runs once
  for:
  - what
- id: init-auth
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  line: 1649
  has: auth[msg.sender] = true;
  says: initialize adds the admin to the signer set
  for:
  - what
- id: sale-set
  source: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  file: Commoners.sol
  lines:
  - 1696
  - 1699
  has: function setSaleStatus(uint8 status_) public { require(msg.sender == admin, "not admin"); saleStatus = status_;
    }
  says: the admin can change the sale status
  for:
  - what
- id: init-off
  call: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  fn: initialized()(bool)
  is: false
  says: the contract is not active at the block
  for:
  - evidence-3
  - what
- id: sale-off
  call: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  fn: saleStatus()(uint8)
  is: 0
  says: saleStatus is 0 at this block
  for:
  - evidence-3
  - what
- id: wl-off
  call: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  fn: whitelistMint(uint8,bytes)
  args:
  - 1
  - 0x
  reverts_with: wl is not active
  says: whitelistMint reverts with wl is not active at this block
  for:
  - evidence-3
  - what
- id: auth-admin
  call: '0xe05b7f16e5a8b5fbbf9998214616783909ee578e'
  fn: auth(address)(bool)
  args:
  - '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  is: false
  says: the admin is not in the stored signer set at this block
  for:
  - notes
- id: no-1271
  bytecode: '0x8223e91eb9bf09e7305af1ad5d734674eb24996f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is absent from the implementation code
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
- who: r-e05b7f16-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Commoners proxy 0xe05b7f16: 404-byte Proxy (Proxy.sol 41-50, 79-81) delegatecalls implementation()
    0x8223e91eb9bf09e7305af1ad5d734674eb24996f (slot 0); slot-1 admin() 0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9
    is an EOA (no code, nonce 340) and Commoners'' admin. whitelistMint (Commoners.sol 1778-1788) requires saleStatus
    1 and an ECDSA signature (empty recovery reverts) recovering into the stored auth set; setAuth is admin-only
    (admin call succeeds, non-admin reverts); initialize is admin-only and succeeds from the admin. At the block
    whitelist mint is not active (saleStatus 0, auth set empty, initializer flag 0) and whitelistMint reverts at
    the sale guard; 0 ETH. No ERC-1271 selector. Not active at the block, admin live: PQ-17 migration notice INFORMATIONAL
    fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: the 404-byte proxy (Proxy.sol 41-50, 79-81) delegatecalls implementation() 0x8223e91eb9bf09e7305af1ad5d734674eb24996f (slot 0) and its slot-1 admin() is 0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9 (EOA, no code, nonce 340), also Commoners' admin. whitelistMint (Commoners.sol 1778-1788) requires saleStatus 1 and a signature recovering with ECDSA (empty recovery reverts) to an address in the stored auth set; setAuth is admin-only and succeeds from the admin, a non-admin reverts; the admin can call initialize and set sale status. At the block the proxy is not active (saleStatus 0, whitelistMint reverts at the sale guard, no signer active); proxy holds 0 ETH. No ERC-1271 selector. PQ-17 migration notice INFORMATIONAL fits (not active at the block; admin can call initialize, setSaleStatus and setAuth); no other finding for this address."
  claims: "954bea77015f38267474f5682fba4292a93dc3b45770e11b709d241ee05a46c9"
related: []
---

## What happens

The proxy runs Commoners; whitelist mint checks signatures from stored signers. Not active at the block: whitelist mint is off; the admin can start minting and replace signers with setAuth. A signer whose account takes real code stops working until replaced; an EIP-7702 delegation still works.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x8223e91eb9bf09e7305af1ad5d734674eb24996f#code) requires saleStatus 1 and a signature that recovers to an address in the stored auth set.
- [setAuth](https://etherscan.io/address/0x8223e91eb9bf09e7305af1ad5d734674eb24996f#code) is admin-only and sets any address in the signer set; the admin account has no code and has sent transactions.
- The [proxy](https://etherscan.io/address/0xe05b7f16e5a8b5fbbf9998214616783909ee578e#code) delegates to Commoners; whitelist minting reverts at this block.

## Reviewer notes

### Mechanism

Proxy (Proxy.sol lines 41-50, 79-81) delegatecalls implementation() = 0x8223e91eb9bf09e7305af1ad5d734674eb24996f (slot 0). Commoners' ERC721A base declares implementation_ and admin in slots 0 and 1, so the proxy's slot 1 admin() = 0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9 (an EOA with no code, nonce 340) is also Commoners' admin. whitelistMint (Commoners.sol lines 1778-1788) requires saleStatus == 1 and isValidSignature(msg.sender, signature). isValidSignature (lines 1790-1794) hashes keccak256(abi.encodePacked("whitelist", user)) with the eth_sign prefix, recovers through OpenZeppelin ECDSA.recover (ecrecover at line 376; an empty recovery returns InvalidSignature at line 378 and _throwError reverts "ECDSA: invalid signature" at line 230) and returns auth[signer_]. setAuth (lines 1736-1739) is admin-only and writes auth. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so recover reverts and whitelistMint fails for that signer until the admin replaces it in auth. At this block initialized() is false, saleStatus() is 0 and auth[admin] is false; initialize (lines 1639-1649) is admin-only and sets auth[msg.sender] = true, and setSaleStatus(1) (lines 1696-1699) opens whitelistMint, so the live admin can reopen the path. No ERC-1271 path exists (0x1626ba7e absent from the runtime code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback: selector 0x1626ba7e is absent from the implementation runtime code, and isValidSignature compares the recovered address directly with auth[signer_].
- Ruled out: Not an unused implementation: this is a proxy with a live admin EOA (no code, nonce 340) running Commoners 0x8223e91e; that implementation was removed separately as not used on its own (its admin is address(0)).
- Ruled out: Path not closed for good: the contract is not active at the block (saleStatus() is 0 and whitelistMint reverts 'wl is not active'), but the admin EOA can call initialize (setting auth[admin] = true) and setSaleStatus(1).
- Ruled out: No second signed path: isValidSignature is called only from whitelistMint, and no other function recovers a signature.
- Ruled out: The unsigned publicMintInitial and publicMintFinal paths are separate sales that do not replace the whitelist signer; the recovered address is a stored signer in auth, not the caller.
- Ruled out: Not a rated finding: the signature is checked in the same call that uses it, so no other party acted on it before an on-chain check; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: No fixed gas amount to the precompile: the code uses Solidity's ecrecover inside ECDSA.recover, which forwards the remaining gas, and the dossier lists no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
