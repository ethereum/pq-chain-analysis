---
id: indextoken-8351cc2e-signed-shortcut-lost
format: 2
title: Remilia Index holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its own account to real code loses the signed approval; approve and transfer
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  name: IndexToken
  code: verified
  code_url: https://etherscan.io/address/0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2#code
  proxy_of: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  copies: 3
  family: 9238a19cb381b8d653538160412e9802
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to submit pending permits before moving their accounts to real code, and to use approve afterwards.
evidence_level: source
checks:
- id: proxy-code
  code: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  is: contract
  bytes: 44
  says: the address holds 44 bytes of code, a proxy rather than a token with its own logic
  for:
  - evidence-3
  - what
- id: proxy-target
  bytecode: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  has: 73a8f1e6a717583e1dc32c44ba5c04c9613c2023c2
  says: the proxy's code pushes 0xa8f1... as the address every call is delegated to
  for:
  - evidence-3
  - proxy_of
  - upgradeable
  - what
- id: proxy-tail
  bytecode: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  has: 5af43d3d93803e602a57fd5bf3
  says: the rest is Solady's clone runtime, which returns or reverts with the delegatecall's answer
  for:
  - evidence-3
- id: factory-impl
  call: '0x523154ee3a5cdbb1cec89fdd7f4b12f04adfb075'
  fn: implementation()(address)
  is: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  says: the factory names 0xa8f1... as the implementation it clones
  for:
  - evidence-3
  - proxy_of
  - what
- id: factory-clone
  source: '0x523154ee3a5cdbb1cec89fdd7f4b12f04adfb075'
  file: src/IndexFactory.sol
  line: 159
  has: index_ = LibClone.clone(implementation);
  says: the factory creates each index as a fixed clone of its implementation
  for:
  - notes
- id: token-factory
  call: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  fn: factory()(address)
  is: '0x523154ee3a5cdbb1cec89fdd7f4b12f04adfb075'
  says: the token's factory is 0x5231..., the only contract its initializer accepts
  for:
  - notes
- id: token-name
  call: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  fn: name()(string)
  is: Remilia Index
  says: the token at this address is named Remilia Index
  for:
  - what
- id: token-supply
  call: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  fn: totalSupply()(uint256)
  is: 24730904402484828333
  says: the index has shares issued at the block, so it is in use
  for:
  - notes
- id: token-assets
  call: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  fn: totalAssets()(uint256[])
  is:
  - 16246933426143616
  - 75375047617004319
  - 232235700304354471
  - 59235505428692695
  says: the index holds a basket of four collection tokens at the block
  for:
  - notes
- id: impl-token
  source: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  file: src/IndexToken.sol
  line: 58
  has: contract IndexToken is ERC20, IIndexToken, Initializable, IUnlockCallback, ReentrancyGuard {
  says: the code that runs is IndexToken, which inherits Solady's ERC20
  for:
  - evidence-3
  - name
  - what
- id: permit-sel
  selector: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code carries the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer with ecrecover, forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  lines:
  - 357
  - 359
  has: if iszero(eq(mload(returndatasize()), owner)) { mstore(0x00, 0xddafbaef)
  says: permit reverts unless the recovered address is the owner named in the call; an empty answer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-allow
  source: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 366
  has: sstore(keccak256(0x2c, 0x34), value)
  says: a valid permit stores the spender's allowance
  for:
  - notes
- id: permit-deadline
  source: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  lines:
  - 318
  - 319
  has: if gt(timestamp(), deadline) { mstore(0x00, 0x1a15a3cc)
  says: permit refuses a deadline that has passed
  for:
  - notes
- id: permit-live
  call: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 1795969479
  - 27
  - '0x955da81e6505e085591374f4f3ad26d2e3860258fa529deeb8ecbc9e9025102f'
  - '0x02b7620d465771d8d87f347ab0520bffcd3302ffb50bfa9a2c2e784074daa950'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: a permit signed by an account without code is accepted at the block, so the path is live
  for:
  - what
- id: permit-relay
  call: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 1795969479
  - 27
  - '0x955da81e6505e085591374f4f3ad26d2e3860258fa529deeb8ecbc9e9025102f'
  - '0x02b7620d465771d8d87f347ab0520bffcd3302ffb50bfa9a2c2e784074daa950'
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: the same permit submitted by another account is accepted, so the sender need not be the signer
  for:
  - what
- id: approve-call
  call: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-src
  source: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 172
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve acts for the caller and takes no signature
  for:
  - evidence-2
- id: transfer-call
  call: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: transfer moves the caller's own shares with no signature
  for:
  - evidence-2
  - justification
  - what
- id: transfer-src
  source: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 193
  has: function transfer(address to, uint256 amount) public virtual returns (bool) {
  says: transfer moves the caller's own balance, not a signed allowance
  for:
  - evidence-2
- id: no1271a
  selector: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 signature check
  for:
  - notes
- id: no1271b
  selector: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - notes
- id: upg-impl-slot
  storage: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation slot, so no stored address decides the code that runs
  for:
  - upgradeable
- id: upg-admin-slot
  storage: '0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: no EIP-1967 admin slot, so no upgrade admin is set
  for:
  - upgradeable
- id: no-upgrade-fn
  selector: '0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - upgradeable
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address for an account with real code and still returns one for a 7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8351cc2e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The address is a 44-byte Solady clone of IndexToken (0xa8f1e6a7), and the clone is in use: name ''Remilia
    Index'', supply 24.73e18, a factory set, three calls in 90 days. The code that runs inherits Solady''s EIP-2612
    permit, which forwards all gas to ecrecover and requires the recovered address to equal the owner argument,
    with neither ERC-1271 selector present, while approve and transfer act for the caller. A holder whose account
    takes real code loses the signed approval and an EIP-7702 delegation keeps it: a migration notice, INFORMATIONAL
    under PQ-19, and the old row''s LOW was wrong. The card states the basket of four unpriced collection tokens
    rather than claiming the address holds nothing, and value.usd stays the registry''s ETH-and-priced-tokens figure.
    The refuter agreed on all parts and added its own valid-permit and mismatched-owner probes; the filing check
    accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless ecrecover's answer is the owner named in the call (ERC20.sol 351, 357-359); approve and transfer act for the caller, no ERC-1271 exists, and permit is live at the block."
  claims: "729401a2a62357287746e5e921ad978f56100554428498aef0b29effdf2dfd61"
related: []
---

## What happens

Remilia Index is a share token that takes EIP-2612 permits: a holder signs, anyone submits. Its 44 bytes delegate every call to one implementation contract. A holder whose account takes real code loses the permit; approve and transfer still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit](https://etherscan.io/address/0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2#code) recovers the signer with ecrecover and reverts unless it is the owner named in the call; an empty answer reverts.
- [approve](https://etherscan.io/address/0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2#code) sets the caller's allowance with no signature, and [transfer](https://etherscan.io/address/0x8351cc2ef7c442a61dee0d83decf1e91d1be2cdc#writeContract) moves the caller's shares.
- Every call to this address runs [the implementation's code](https://etherscan.io/address/0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2#code): its 44 bytes push that address and delegate to it.

## Reviewer notes

### Mechanism

This address holds 44 bytes: the runtime Solady's LibClone.clone deploys (LibClone.sol 186-190), which copies the calldata, delegatecalls the 20-byte address embedded in it (0xa8f1e6a717583e1dc32c44ba5c04c9613c2023c2) and returns or reverts with that answer. IndexFactory.createIndex (src/IndexFactory.sol 159) creates each index as such a fixed clone of its implementation and then calls initialize, so this token's state is this address's own storage and its logic is IndexToken (src/IndexToken.sol 58), which inherits Solady's ERC20. permit (ERC20.sol 303-368) builds the EIP-712 digest from name(), version 1, chainid and address(), calls the ecrecover precompile with all remaining gas (351) and reverts InvalidPermit unless the returned address equals the owner argument (357-359); a successful permit stores the allowance (366). approve (172) stores the caller's allowance and transfer (193) moves the caller's own shares, neither taking a signature, and no function reaches ERC-1271 (both selectors absent). Guards on permit: the deadline (318-319) and the per-owner nonce; nothing pauses it. The factory can pause mints, set the blend and the plan (IndexToken.sol 251, 272, 293, each requiring msg.sender == factory), and redemptions cannot be paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: both isValidSignature selectors are absent from the implementation's runtime code (no1271a, no1271b).
- Ruled out: a fixed gas amount on the recovery: permit forwards all remaining gas to ecrecover (permit-recover), so the higher price does not fail it.
- Ruled out: a signature another party already holds: a permit is checked in the call that uses it, so nobody relies on it between signing and use.
- Ruled out: the address being unused implementation or an uninitialized clone: no, it answers name() 'Remilia Index' and factory() 0x5231..., has a supply and holds four collection tokens (token-name, token-supply, token-factory, token-assets).
- Ruled out: the signed path being closed or dormant: a permit signed by a key without code is accepted at the block (permit-live).
- Ruled out: the implementation's own storage as a second live token: its constructor calls _disableInitializers (IndexToken.sol 212).
- Ruled out: an upgrade path: the target is a constant in the clone's code, both EIP-1967 slots are zero, and the implementation has no upgradeTo (proxy-target, upg-impl-slot, upg-admin-slot, no-upgrade-fn).
- Ruled out: copies: 3 addresses run this code (the row's family); this card's facts and state reads are this address's own.
- Ruled out: a sender-gas-limits finding: the dossier holds no replay of a transaction calling this address, so none is written.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
