---
id: indextoken-e5cab6e0-signed-shortcut-lost
format: 2
title: The OG Index holders lose permit if their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: a holder loses permit only by moving its account to real code, and approve stays open
  to it.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  name: IndexToken
  code: verified
  code_url: https://etherscan.io/address/0xe08a2a11181abf62b6f15717d17a9d0daf65573b#code
  proxy_of: '0xe08a2a11181abf62b6f15717d17a9d0daf65573b'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts move to real code.
evidence_level: source
checks:
- id: proxy-code
  code: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  is: contract
  bytes: 44
  says: the address holds 44 bytes of code, a proxy rather than a token with its own logic
  for:
  - evidence-3
- id: proxy-target
  bytecode: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  has: 73e08a2a11181abf62b6f15717d17a9d0daf65573b
  says: the proxy's code pushes 0xe08a2a11... as the address every call is delegated to
  for:
  - evidence-3
  - upgradeable
- id: proxy-tail
  bytecode: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  has: 5af43d3d93803e602a57fd5bf3
  says: the rest is the clone runtime, which returns or reverts with the delegatecall's answer
  for:
  - notes
- id: factory-impl
  call: '0x62c40aff6631c3f577ecd3c1efeb285cce48b2d6'
  fn: implementation()(address)
  is: '0xE08a2A11181abf62b6f15717D17a9d0daF65573B'
  says: the factory names 0xe08a2a11... as the implementation it clones
  for:
  - evidence-3
  - proxy_of
- id: token-name
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: name()(string)
  is: The OG Index
  says: the token at this address is named The OG Index
  for:
  - what
- id: token-supply
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares are outstanding at the block, so no holder exists yet
  for:
  - what
- id: token-assets
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: totalAssets()(uint256[])
  is:
  - 0
  - 0
  - 0
  says: the three components' basket is empty at the block
  for:
  - notes
- id: token-factory
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: factory()(address)
  is: '0x62c40aff6631c3f577ecd3c1efeb285cce48b2d6'
  says: the token's factory is 0x62c40aff, the only account its initializer and setters accept
  for:
  - notes
- id: token-creator
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: creator()(address)
  is: '0x498E93Bc04955fCBAC04BCF1a3BA792f01Dbaa96'
  says: the index names 0x498e93bc as its creator
  for:
  - notes
- id: mints-paused
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: mintsPaused()(bool)
  is: true
  says: the factory's mint pause is on at the block
  for:
  - what
- id: pause-setter
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: src/IndexToken.sol
  lines:
  - 246
  - 247
  has: if (msg.sender != factory) revert CallerIsNotFactory();
  says: only the factory may set the mint pause, so the pause can be lifted again
  for:
  - notes
- id: mint-paused-src
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: src/IndexToken.sol
  lines:
  - 1109
  - 1110
  has: if (mintsPaused) revert MintsPaused();
  says: the pause blocks every mint path; permit and approve are not mint paths
  for:
  - notes
- id: init-slot
  storage: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  slot: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf601132'
  is: 2
  says: the clone's setup slot holds initialized version 1, so initialize ran on this address
  for:
  - notes
- id: impl-src
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: src/IndexToken.sol
  line: 57
  has: contract IndexToken is ERC20, IIndexToken, Initializable, IUnlockCallback, ReentrancyGuard {
  says: the code that runs is IndexToken, which inherits Solady's ERC20
  for:
  - notes
- id: disable-init-src
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: src/IndexToken.sol
  line: 207
  has: _disableInitializers();
  says: the implementation's own constructor locks its initializers, so its own storage was never set up
  for:
  - notes
- id: permit-sel
  selector: '0xe08a2a11181abf62b6f15717d17a9d0daf65573b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code carries the EIP-2612 permit function
  for:
  - evidence-1
- id: permit-recover
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  lines:
  - 357
  - 359
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner named in the call; an empty answer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  lines:
  - 318
  - 319
  has: if gt(timestamp(), deadline) {
  says: the signer's own deadline is the only time limit on permit
  for:
  - notes
- id: permit-nonce
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 362
  has: sstore(nonceSlot, add(nonceValue, t))
  says: permit consumes the owner's nonce
  for:
  - notes
- id: permit-allow
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 366
  has: sstore(keccak256(0x2c, 0x34), value)
  says: a valid permit stores the spender's allowance
  for:
  - notes
- id: permit-live
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 1900000000
  - 28
  - '0xcb0c8aa599cc6222aabe7d5e4075ca8b933eaebefbe1aad8fbf6ac63d29e9932'
  - '0x495519dbffd6e8c3cc86c1c8e60eb1fe9bcf0c52d4c75c0b50b1954fa8fbf6d6'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: a permit signed at the block is accepted, so the signed path is live
  for:
  - what
- id: permit-relay
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 1900000000
  - 28
  - '0xcb0c8aa599cc6222aabe7d5e4075ca8b933eaebefbe1aad8fbf6ac63d29e9932'
  - '0x495519dbffd6e8c3cc86c1c8e60eb1fe9bcf0c52d4c75c0b50b1954fa8fbf6d6'
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: the same permit submitted by another account is accepted, so the sender need not be the signer
  for:
  - notes
- id: permit-mismatch
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 1900000000
  - 27
  - '0xcb0c8aa599cc6222aabe7d5e4075ca8b933eaebefbe1aad8fbf6ac63d29e9932'
  - '0x495519dbffd6e8c3cc86c1c8e60eb1fe9bcf0c52d4c75c0b50b1954fa8fbf6d6'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: '0xddafbaef'
  says: a signature whose recovery does not match the owner reverts as InvalidPermit, the answer code would leave
  for:
  - notes
- id: no1271a
  selector: '0xe08a2a11181abf62b6f15717d17a9d0daf65573b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 signature check
  for:
  - notes
- id: no1271b
  selector: '0xe08a2a11181abf62b6f15717d17a9d0daf65573b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - notes
- id: approve-call
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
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
  - what
- id: approve-src
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 172
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve acts for the caller and takes no signature
  for:
  - evidence-2
  - justification
  - what
- id: transfer-src
  source: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  file: lib/nftx-v4-protocol/lib/solady/src/tokens/ERC20.sol
  line: 193
  has: function transfer(address to, uint256 amount) public virtual returns (bool) {
  says: transfer moves the caller's own balance, not a signed allowance
  for:
  - evidence-2
- id: transfer-call
  call: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: transfer of the caller's own balance runs with no signature
  for:
  - evidence-2
- id: upg-impl-slot
  storage: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation slot, so no stored address decides the code that runs
  for:
  - upgradeable
- id: upg-admin-slot
  storage: '0xe5cab6e0ad5094754ce04473a9805f3ad298349b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: no EIP-1967 admin slot, so no upgrade admin is set
  for:
  - upgradeable
- id: no-upgrade-fn
  selector: '0xe08a2a11181abf62b6f15717d17a9d0daf65573b'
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
- id: factory-owner
  call: '0x62c40aff6631c3f577ecd3c1efeb285cce48b2d6'
  fn: owner()(address)
  is: '0x498e93bc04955fcbac04bcf1a3ba792f01dbaa96'
  says: the factory's owner is the index's creator, so the pause has a live hand behind it
  for:
  - notes
- id: creator-code
  code: '0x498e93bc04955fcbac04bcf1a3ba792f01dbaa96'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the creator's account holds an EIP-7702 delegation and so sends transactions as usual
  for:
  - notes
- id: twin-name
  call: '0xb7ef88fb4a737e138d4c67c77abfcf564811e787'
  fn: name()(string)
  is: The OG Index
  says: the product's live token carries the same name
  for:
  - notes
- id: twin-supply
  call: '0xb7ef88fb4a737e138d4c67c77abfcf564811e787'
  fn: totalSupply()(uint256)
  is: 1000000000001000
  says: the live token has shares outstanding at the block
  for:
  - notes
- id: twin-target
  bytecode: '0xb7ef88fb4a737e138d4c67c77abfcf564811e787'
  has: 73a8f1e6a717583e1dc32c44ba5c04c9613c2023c2
  says: the live token's proxy delegates to a different implementation, so it is another code family
  for:
  - notes
- id: twin-paused
  call: '0xb7ef88fb4a737e138d4c67c77abfcf564811e787'
  fn: mintsPaused()(bool)
  is: false
  says: the live token's mints are not paused
  for:
  - notes
- id: twin-creator
  call: '0xb7ef88fb4a737e138d4c67c77abfcf564811e787'
  fn: creator()(address)
  is: '0x498E93Bc04955fCBAC04BCF1a3BA792f01Dbaa96'
  says: the live token names the same creator as this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e5cab6e0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The OG Index (IndexToken) is a 44-byte EIP-1167 clone delegatecalling 0xe08a2a11, not an EIP-1967
    proxy, and is dormant at the block: supply 0, mints paused, 0 held. The card''s shape holds: permit recovers
    with the precompile against the owner argument with no ERC-1271 selector, direct approve and transfer keep working,
    so a holder whose account takes real code loses only the signed shortcut; PQ-19 migration notice at INFORMATIONAL,
    restartable (mints can resume), prospective holders only. Fix: holders moving to real code set allowances with
    approve. Refuter agreed (16 checks re-run, live permit and working approve re-executed).'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26438999: the 44-byte clone delegatecalls the factory-named IndexToken implementation, whose verified permit recovers with the ecrecover precompile and reverts unless the answer is the owner named (ERC20.sol 351/357-359) with all gas forwarded, no ERC-1271 selector anywhere, and approve/transfer act on the caller with no signature. The token has never started (supply 0, mints paused by the factory whose owner is a 7702-delegated creator), so it is dormant but restartable, exactly as the card states. PQ-19 migration notice at INFORMATIONAL follows."
  claims: "77a7ec4783dcf24e731f577ea41e1bea81bd6dae7e99945d1cd921f95fc3e343"
related: []
---

## What happens

This index token has never started: no shares are outstanding and mints are paused. Allowances come by an ECDSA-signed permit or by a direct approve; a signed permit is accepted. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe08a2a11181abf62b6f15717d17a9d0daf65573b#code) recovers the signer with ecrecover and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0xe08a2a11181abf62b6f15717d17a9d0daf65573b#code) sets the caller's allowance with no signature, and transfer moves the caller's own shares.
- Every call to this address runs [the implementation's code](https://etherscan.io/address/0xe08a2a11181abf62b6f15717d17a9d0daf65573b#code): its 44 bytes push that address and delegate to it.

## Reviewer notes

### Mechanism

This address holds 44 bytes: the clone runtime, which delegatecalls the 20-byte address embedded in it (0xe08a2a11181abf62b6f15717d17a9d0daf65573b) and returns or reverts with the answer. The factory (0x62C40afF6631C3f577ECd3c1eFEb285cCE48B2D6) names that address as its implementation, so its state is this address's own storage and its logic is IndexToken (src/IndexToken.sol 57), which inherits Solady's ERC20. permit (ERC20.sol 303-368) builds the EIP-712 digest from name(), version 1, chainid and address(), calls the ecrecover precompile with all remaining gas (351) and reverts unless the answer is the owner named in the call (357-359); success consumes the owner's nonce (362) and stores the allowance (366). approve (172) sets the caller's allowance and transfer (193) moves the caller's own shares, neither taking a signature, and nothing reaches ERC-1271. State at the block: the clone is initialized and named 'The OG Index', but totalSupply is 0, totalAssets is three zeros and the factory has paused mints; _checkMint reverts while the pause stands (IndexToken.sol 1110) and only the factory may set it (246-247). The factory's owner is the creator, an account with an EIP-7702 delegation, so the pause can be lifted and a first mint could start the index. The same creator's live 'The OG Index' is a clone of a different implementation (0xb7ef88fb, 0xa8f1e6a7) with shares outstanding and mints open; a different code family.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: neither isValidSignature selector is in the code (no1271a, no1271b).
- Ruled out: A fixed gas amount on the recovery: permit forwards all remaining gas to ecrecover (permit-recover).
- Ruled out: A signature another party already holds: a permit is checked in the call that uses it (permit-live).
- Ruled out: Unused or uninitialized: the clone answers name(), creator() and factory(), and its setup ran once (init-slot, token-name).
- Ruled out: The signed path closed or dormant: a permit signed at the block is accepted, by its owner or by any submitter (permit-live, permit-relay).
- Ruled out: A second live token at the implementation's own storage: its constructor calls _disableInitializers (disable-init-src).
- Ruled out: An upgrade path: the target is a constant in the code and no EIP-1967 slot or upgradeTo exists (upg-impl-slot, upg-admin-slot, no-upgrade-fn).
- Ruled out: The product moved on: the same creator's live token is a clone of another implementation, with shares and mints open (twin-target, twin-supply, twin-paused).
- Ruled out: A sender-gas-limits finding beside this notice: the dossier holds no replay of a call to this address.
- Ruled out: Copies: the row's family holds this address alone; every fact and read is its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
