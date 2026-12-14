---
id: gang2-b73758fe-signed-shortcut-lost
format: 2
title: GANG permit and delegateBySig stop working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, by moving its account to real code; direct approve and delegate
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  name: Gang2
  code: verified
  code_url: https://etherscan.io/address/0xa1ca9d38d339edac593025bbcd5e2620c856780e#code
  proxy_of: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc1fc4475a3459096a88549ebe1b5e3a54f6f9604'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  from the account still work.
evidence_level: source
checks:
- id: proxy-code
  code: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  is: contract
  bytes: 2141
  says: this address runs 2,141 bytes of contract code at the block
  for:
  - notes
- id: impl-slot
  storage: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  says: the proxy names this implementation in its EIP-1967 slot
  for:
  - notes
- id: impl-code
  code: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  is: contract
  bytes: 12499
  says: the implementation holds 12,499 bytes of contract code at the block
  for:
  - notes
- id: permit-src
  source: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 62
  - 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the owner with ECDSA and requires the recovered address to equal it
  for:
  - evidence-1
  - justification
  - what
- id: delegate-src
  source: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 154
  has: _hashTypedDataV4(keccak256(abi.encode(_DELEGATION_TYPEHASH, delegatee, nonce, expiry)))
  says: delegateBySig recovers the signer with ECDSA and takes that signer's nonce
  for:
  - evidence-2
  - justification
  - what
- id: approve-src
  source: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 141
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: an allowance can be granted by a direct approve call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct-src
  source: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 133
  has: function delegate(address delegatee) public virtual override { _delegate(_msgSender(), delegatee);
  says: the same delegation can be made by a direct call from the account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecdsa-src
  source: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: both signed paths end in the ecrecover builtin, with all gas forwarded
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-ok
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4f37b317389048bb6a3ff2ac5f0e112462186223'
  - '0x1111111111111111111111111111111111111111'
  - 12345
  - 2000000000
  - 27
  - '0x8a238babcc7e2840888f3cf57f80c3ccd9b1293f9d1466768d393b420068f00a'
  - '0x45dc0352be98bb7f2013cde831d62a879e80b28c250836e9b39856b5e8b2c5e9'
  is: null
  says: a valid permit signature for the holder is accepted
  for:
  - evidence-1
  - what
- id: permit-std
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4f37b317389048bb6a3ff2ac5f0e112462186223'
  - '0x1111111111111111111111111111111111111111'
  - 12345
  - 2000000000
  - 27
  - '0x50d0170050b71bc6fb8e28099e86397abb3e875686a34a4a1bbc0279aeb24390'
  - '0x0f8cd05279641d4740233e2fa453eef0ee092857b368633f98c3d27af6dc4a9f'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature over the standard EIP-2612 struct is refused, so the token hashes its own struct
  for:
  - notes
- id: permit-code-owner
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4f37b317389048bb6a3ff2ac5f0e112462186223'
  - '0x1111111111111111111111111111111111111111'
  - 12345
  - 2000000000
  - 27
  - '0x8a238babcc7e2840888f3cf57f80c3ccd9b1293f9d1466768d393b420068f00a'
  - '0x45dc0352be98bb7f2013cde831d62a879e80b28c250836e9b39856b5e8b2c5e9'
  override:
    '0x4f37b317389048bb6a3ff2ac5f0e112462186223':
      code: '0x00'
  is: null
  says: the same permit is accepted today with code at the holder's account
  for:
  - evidence-3
  - what
- id: permit-wrong-owner
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x1111111111111111111111111111111111111111'
  - 12345
  - 2000000000
  - 27
  - '0x8a238babcc7e2840888f3cf57f80c3ccd9b1293f9d1466768d393b420068f00a'
  - '0x45dc0352be98bb7f2013cde831d62a879e80b28c250836e9b39856b5e8b2c5e9'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the recovered address is compared with the owner argument and a mismatch is refused
  for:
  - evidence-1
- id: permit-stub
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x1111111111111111111111111111111111111111'
  - 12345
  - 2000000000
  - 27
  - '0x8a238babcc7e2840888f3cf57f80c3ccd9b1293f9d1466768d393b420068f00a'
  - '0x45dc0352be98bb7f2013cde831d62a879e80b28c250836e9b39856b5e8b2c5e9'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x631626ba7e60e01b5f5260205ff3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit is refused even when the owner's code answers ERC-1271, so it never asks the account
  for:
  - evidence-1
- id: delegate-sig
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  - 2000000000
  - 27
  - '0x64890c8f2f6ba849f857386d76d233ca9eab885ae6ad0b892fa0e7b2528e72d8'
  - '0x13ba58ba78e02edc8654ab497923defad38a7a32c61ca50bd34dfaad795a38a3'
  is: null
  says: a valid delegation signature sets the signer's delegatee
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 777
  from: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  is: true
  says: an account that has code sets its own allowance by calling approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: delegate(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xa1ca9d38d339edac593025bbcd5e2620c856780e'
  is: null
  says: an account that has code delegates its votes by calling delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: proxy-name
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: name()(string)
  is: GANG
  says: the token behind the proxy is named GANG
  for:
  - what
- id: proxy-supply
  call: '0xb73758fe1dc58ac2a255a2950a3fdd84da656b84'
  fn: totalSupply()(uint256)
  is: 3991521729811859060093884
  says: the token has a supply of about 3.99 million GANG at the block
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b73758fe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: Reviewer notes (mechanism): only the permit type hash is zero (the standard Permit type hash is
    absent from the code and the accepted signature recovers to the owner only with typehash 0); the votes/delegation
    type hash is the standard constant e4832905... carried in the runtime code, and the zeroed values are the EIP-712
    name and version hashes. No reader-visible sentence depends on it.'
- who: reader-70, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GANG proxy 0xb73758fe (verified GANG implementation behind a proxy, admin a ProxyAdmin): permit and
    delegateBySig recover with ECDSA and never ask the account, while approve and delegate act on the caller and
    work from a code-bearing caller; neither ERC-1271 selector is present. Kept PQ-19, INFORMATIONAL: a holder whose
    account takes real code loses both signed shortcuts, nothing is locked. Fix: call approve and delegate directly
    after migrating. Correction from the refuter: only the permit type hash is zero (the token never initialized
    the permit or votes type hashes); the delegation type hash is the standard constant, and the zeroed values are
    the EIP-712 name and version hashes, which the card''s notes now say.'
- who: "reader-70"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation and admin slots, the source lines for permit, delegateBySig, approve and delegate, a permit accepted and refused under another owner, a permit refused with an ERC-1271 stub, approve and delegate from a code-bearing caller, both ERC-1271 selectors absent, the domain separator and the token's name and supply. PQ-19 INFORMATIONAL follows: only the signed shortcuts are lost, by the holder's own migration."
  claims: "325def79abaec5c0a7d058be16a25363e8c4e5844fdff3753b65d1c40644cd37"
related: []
---

## What happens

GANG lets a holder approve a spender with a signed permit and delegate votes with a signed delegation; both recover the signer with ECDSA and never ask the account. An account with real code loses both; approve and delegate called from the account still work, and an EIP-7702 delegation keeps them.

## Evidence

- [permit](https://etherscan.io/address/0xa1ca9d38d339edac593025bbcd5e2620c856780e#code) recovers the owner with ECDSA and reverts unless the recovered address is the owner argument; it has no ERC-1271 path.
- [delegateBySig](https://etherscan.io/address/0xa1ca9d38d339edac593025bbcd5e2620c856780e#code) recovers the signer the same way, takes that address's nonce, and delegates its votes.
- [approve](https://etherscan.io/address/0xa1ca9d38d339edac593025bbcd5e2620c856780e#code) and delegate act on the caller with no signature, and permit is accepted today with code at the holder's account.

## Reviewer notes

### Mechanism

Gang2 is the code the proxy runs. permit (draft-ERC20PermitUpgradeable.sol lines 47-66) hashes the permit struct with _PERMIT_TYPEHASH and the EIP-712 domain, recovers the signer with ECDSAUpgradeable.recover and requires it to equal the owner argument; recover calls ecrecover and reverts with 'ECDSA: invalid signature' when nothing comes back. delegateBySig (ERC20VotesUpgradeable.sol lines 139-155) recovers the signer the same way, requires the nonce argument to equal that signer's nonce, and delegates. approve (ERC20Upgradeable.sol line 141) and delegate (ERC20VotesUpgradeable.sol line 132) act on the caller with no signature, and neither signed function asks an account with code through ERC-1271. The token's initializer (Gang.sol lines 19-26) calls neither __ERC20Permit_init nor __ERC20Votes_init, so both type hashes are zero at the proxy and a signature over the standard EIP-2612 struct is refused (permit-std); a signature over the struct the token hashes is accepted. Under EIP-8151 the precompile returns nothing for a recovered account whose raw code is not a delegation indicator, so both signed paths fail for that holder; an account with a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: neither signed function asks the account, and a call whose owner answers ERC-1271 is refused (permit-stub).
- Ruled out: A fixed gas amount on the recovery: the source calls the ecrecover builtin, which forwards all gas (ECDSA line 169).
- Ruled out: A signature another party relies on and the contract checks later: both signatures are checked in the call that uses them and the token keeps none for a later check.
- Ruled out: An unused address: the proxy is the token in use, named GANG with a supply of 3,991,521.73 at the block (proxy-name, proxy-supply); the implementation 0xa1ca9d38 was never initialized on its own and is a row of its own.
- Ruled out: A non-standard permit is still a signed shortcut: a signature over the struct the token hashes is accepted (permit-ok) even though the standard EIP-2612 one is refused (permit-std).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
