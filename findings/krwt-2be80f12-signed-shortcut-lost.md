---
id: krwt-2be80f12-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code would lose this unminted token's permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code loses permit; approve stays, and the token has no supply yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  name: KRWT
  code: verified
  code_url: https://etherscan.io/address/0x7b406466ce42200392e7104d61767047924223bc#code
  proxy_of: '0x7b406466ce42200392e7104d61767047924223bc'
  copies: 7
  family: cfe0c56d6642bcce4773b2ca450ddf5a
  upgradeable: 'yes'
  admin: '0xd9201920683da062bf8d4c8e31ae42a3e92b0964'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If minting starts, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: born-before
  code: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  at: 23391253
  is: empty
  says: no code at the token's address at block 23,391,253
  for:
  - what
- id: born
  code: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  at: 23391254
  is: contract
  bytes: 796
  says: the token's proxy holds its 796 bytes of code from block 23,391,254
  for:
  - what
- id: create-tx
  tx: '0x705c2cddde8c991dffd7ba1469c88874e06bde1e2c892d530bb6c9b74a5b50d2'
  ok: true
  says: the owner's transaction in block 23,391,254 deployed the proxy and made 0x9feab70f3c4a944b97b7565bac4991df5b7a69ff
    its owner
  for:
  - notes
- id: supply
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply is 0 at the block, so no account holds any KRWT
  for:
  - evidence-2
  - justification
  - what
- id: minters-len
  storage: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  slot: '0xa'
  is: '0x0'
  says: 'the length of mintersArray (slot 10) is 0 at the block: addMinter has never run'
  for:
  - evidence-2
  - justification
  - what
- id: minter-none
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  fn: mintersArray(uint256)(address)
  args:
  - '0'
  reverts: true
  says: mintersArray has no first entry at the block
  for:
  - evidence-2
  - what
- id: add-src
  source: '0x7b406466ce42200392e7104d61767047924223bc'
  file: src/KRWT.sol
  lines:
  - 98
  - 103
  has: function addMinter(address minterAddress) public onlyOwner {
  says: addMinter is owner-only, sets the minter flag and pushes the address onto mintersArray
  for:
  - evidence-2
  - what
- id: push-src
  source: '0x7b406466ce42200392e7104d61767047924223bc'
  file: src/KRWT.sol
  line: 103
  has: mintersArray.push(minterAddress);
  says: every added minter is pushed onto mintersArray
  for:
  - what
- id: remove-src
  source: '0x7b406466ce42200392e7104d61767047924223bc'
  file: src/KRWT.sol
  line: 120
  has: mintersArray[i] = address(0); // This will leave a null in the array and keep the indices the same
  says: removeMinter zeroes the entry and never shortens the array
  for:
  - what
- id: mint-src
  source: '0x7b406466ce42200392e7104d61767047924223bc'
  file: src/KRWT.sol
  lines:
  - 90
  - 91
  has: super._mint(mintAddress, mintAmount);
  says: minterMint, open only to minters, is the token's only call of _mint
  for:
  - what
- id: mint-guard
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  fn: minterMint(address,uint256)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: Only minters
  says: a mint by an account that is not a minter is refused
  for:
  - what
- id: owner
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  fn: owner()(address)
  is: '0x9feab70f3c4a944b97b7565bac4991df5b7a69ff'
  says: the token's owner is 0x9feab70f3c4a944b97b7565bac4991df5b7a69ff
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x9feab70f3c4a944b97b7565bac4991df5b7a69ff'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is a key-held account with an EIP-7702 delegation, not real code
  for:
  - what
- id: owner-nonce
  nonce: '0x9feab70f3c4a944b97b7565bac4991df5b7a69ff'
  is: 814
  says: the owner has sent 814 transactions by the block
  for:
  - what
- id: add-ok
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  from: '0x9feab70f3c4a944b97b7565bac4991df5b7a69ff'
  is: 0x
  says: a call to addMinter from the owner succeeds at the block
  data: '0x983b2d560000000000000000000000000000000000000000000000000000000000001234'
  for:
  - action
  - evidence-2
  - what
- id: add-guard
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  fn: addMinter(address)
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000001234'
  says: addMinter from any other account is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: init-closed
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  data: '0x906571470000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015400000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: Already initialized
  says: 'initialize is refused at the block: the token already has an owner'
  for:
  - notes
- id: permit-src
  source: '0x7b406466ce42200392e7104d61767047924223bc'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, refuses any address but the named holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-refuse
  source: '0x7b406466ce42200392e7104d61767047924223bc'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 63
  has: revert ERC2612InvalidSigner(signer, owner);
  says: a recovered address other than the named holder reverts ERC2612InvalidSigner
  for:
  - what
- id: recover-src
  source: '0x7b406466ce42200392e7104d61767047924223bc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns zero is marked an invalid signature
  for:
  - what
- id: throw-src
  source: '0x7b406466ce42200392e7104d61767047924223bc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts with ECDSAInvalidSignature
  for:
  - what
- id: approve-src
  source: '0x7b406466ce42200392e7104d61767047924223bc'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bbedc001ca1c18a4858732603f87eca65214a9f331b7725a50baf97f31de6beb16fd495be668b2c1035ee6ab5903cc7ba4cab5ff24fe450496011d15c86cda883'
  is: 0x
  says: a permit that a fresh key signed for its own address is accepted at the block
  for:
  - what
- id: permit-wrong
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  data: '0xd505accf0000000000000000000000009feab70f3c4a944b97b7565bac4991df5b7a69ff000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bbedc001ca1c18a4858732603f87eca65214a9f331b7725a50baf97f31de6beb16fd495be668b2c1035ee6ab5903cc7ba4cab5ff24fe450496011d15c86cda883'
  reverts_with: '0x4b800e46'
  says: the same signature naming another holder is refused with ERC2612InvalidSigner
  for:
  - evidence-1
- id: no1271
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bbedc001ca1c18a4858732603f87eca65214a9f331b7725a50baf97f31de6beb16fd495be668b2c1035ee6ab5903cc7ba4cab5ff24fe450496011d15c86cda883'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code returns the ERC-1271 magic value to every call is still refused: permit never asks
    it'
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1000'
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: true
  says: an account sets an allowance by a direct call to approve
  for:
  - action
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: impl-slot
  storage: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7b406466ce42200392e7104d61767047924223bc'
  says: the proxy runs the KRWT implementation 0x7b406466ce42200392e7104d61767047924223bc
  for:
  - notes
- id: admin-slot
  storage: '0x2be80f128a2374598f6111de2b8da13a0d7e0ea7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xd9201920683da062bf8d4c8e31ae42a3e92b0964'
  says: the proxy's admin is the ProxyAdmin 0xd9201920683da062bf8d4c8e31ae42a3e92b0964
  for:
  - notes
- id: pa-owner
  call: '0xd9201920683da062bf8d4c8e31ae42a3e92b0964'
  fn: owner()(address)
  is: '0x56398b89d53e8731bca8c1b06886cfb14bd6b654'
  says: the ProxyAdmin is owned by the Safe 0x56398b89d53e8731bca8c1b06886cfb14bd6b654
  for:
  - notes
- id: pa-upgrade
  selector: '0xd9201920683da062bf8d4c8e31ae42a3e92b0964'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin has upgradeAndCall
  for:
  - notes
- id: safe-threshold
  call: '0x56398b89d53e8731bca8c1b06886cfb14bd6b654'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 signatures
  for:
  - notes
- id: safe-owners
  call: '0x56398b89d53e8731bca8c1b06886cfb14bd6b654'
  fn: getOwners()(address[])
  is:
  - '0x0bfda3970a72557a5c785c90b0d85aad092d5a3a'
  - '0xcbc616d595d38483e6adc45c7e426f44bf230928'
  - '0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e'
  - '0x9feab70f3c4a944b97b7565bac4991df5b7a69ff'
  - '0xc8de9f45601da8c76158b8caf3e56e8a037f2228'
  says: the Safe has 5 owners, among them the token's owner
  for:
  - notes
- id: impl-owner
  call: '0x7b406466ce42200392e7104d61767047924223bc'
  fn: owner()(address)
  is: '0x56398b89d53e8731bca8c1b06886cfb14bd6b654'
  says: the implementation's own owner is the Safe
  for:
  - notes
- id: impl-supply
  call: '0x7b406466ce42200392e7104d61767047924223bc'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation's own supply is 0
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
- who: r-2be80f12, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KRWT proxy (implementation 0x7b40): permit is ECDSA only (ERC20Permit.sol 61-66), and a zero
    recovery reverts; approve stays open. Dormant: supply 0 and the minter list empty; the owner (7702-delegated,
    814 txs) can addMinter. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit/approve code and pinned-block checks support PQ-19: permit is dormant with zero supply, the live owner can enable minting, and no duplicate is filed."
  claims: "5eefd57b5dd2ac88a96fccf8b7cf715d4683f19b97a1369ec7eba3d5c21b6f26"
related: []
---

## What happens

KRWT lets holders approve a spender by permit signature or by direct call. Deployed at block 23,391,254, it has no minter and no supply at the block; its live owner can add one. Then a holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://eth.blockscout.com/address/0x7b406466ce42200392e7104d61767047924223bc?tab=contract) accepts only the named holder's ECDSA signature; approve sets the same allowance by direct call.
- [The token](https://eth.blockscout.com/address/0x2be80f128a2374598f6111de2b8da13a0d7e0ea7) has a supply of 0 and an empty minter list; only its owner can add a minter, and a call by the owner succeeds.

## Reviewer notes

### Mechanism

permit hashes the EIP-712 permit, recovers the signer with ECDSA.recover, reverts ERC2612InvalidSigner unless it is the named holder, then sets the allowance; approve sets the same allowance for the caller by direct call. No path asks the holder through ERC-1271. Under EIP-8151 a holder with real code recovers to zero and the library reverts ECDSAInvalidSignature; an EIP-7702 delegation still recovers. State at block 26,438,999: supply 0 and mintersArray length 0. addMinter always pushes and removeMinter never shortens the array, so the current code holds no minter record at all, and minterMint, open only to minters, is the only call of _mint. The token was deployed at block 23,391,254. permit itself is callable (a fresh key's permit passes), but with no holders it moves nothing: the signed path is dormant. The owner 0x9feab70f (an account with an EIP-7702 delegation, 814 transactions) can add a minter, and initialize is refused because an owner is set. The proxy's admin is a ProxyAdmin owned by a 3-of-5 Safe that includes the token's owner, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: a holder whose code returns the magic value is still refused (no1271).
- Ruled out: another signed function: ERC20Permit.permit is the only caller of ECDSA.recover in the source (permit-src).
- Ruled out: a fixed gas amount: the library calls the ecrecover builtin, which forwards all gas (recover-src).
- Ruled out: the implementation 0x7b406466ce42200392e7104d61767047924223bc as its own card: its constructor set the Safe as owner (impl-owner) and its supply is 0 (impl-supply); this proxy is where the token lives.
- Ruled out: a later mainnet deployment of the same token: none of the KRWT tokens a Blockscout name search lists (0x0411b465, 0xcdebfbcc, 0x97fee0d5, 0xd77f340e, 0xbcfa7356, 0x6c7c57e4, 0xf0068b80 and others) runs this implementation behind an EIP-1967 proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
