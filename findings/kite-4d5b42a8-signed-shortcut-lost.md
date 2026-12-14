---
id: kite-4d5b42a8-signed-shortcut-lost
format: 2
title: 'Unminted Kite token: holders whose accounts take real code would lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code loses permit; approve stays, and the token has no supply yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  name: Kite
  code: verified
  code_url: https://etherscan.io/address/0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df#code
  proxy_of: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  copies: 2
  family: a06e01da7b249080994f51c746702c8c
  upgradeable: 'yes'
  admin: '0x44465d65a565a16c67eb6afae3b1a7e3b31fa0a3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If the owner mints, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: born-before
  code: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  at: 23447928
  is: empty
  says: no code at the token's address at block 23,447,928
  for:
  - notes
- id: born
  code: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  at: 23447929
  is: contract
  bytes: 1201
  says: the token's proxy holds its 1,201 bytes of code from block 23,447,929
  for:
  - notes
- id: impl-slot
  storage: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  says: the proxy runs the Kite implementation 0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df
  for:
  - notes
- id: admin-slot
  storage: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x44465d65a565a16c67eb6afae3b1a7e3b31fa0a3'
  says: the proxy's admin is the ProxyAdmin 0x44465d65a565a16c67eb6afae3b1a7e3b31fa0a3
  for:
  - notes
- id: name
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  fn: symbol()(string)
  is: KITE
  says: the token's symbol is KITE
  for:
  - what
- id: supply
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply is 0 at the block, so no account holds any KITE
  for:
  - evidence-2
  - justification
  - what
- id: minted-flag
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  fn: hasInitialMinted()(bool)
  is: false
  says: the one-time initial mint has not run
  for:
  - evidence-2
  - justification
  - what
- id: mint-src
  source: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  file: contracts/token/Kite.sol
  lines:
  - 82
  - 89
  has: _mint(msg.sender, MAX_SUPPLY);
  says: initialMint, owner-only and once, mints the maximum supply to the owner; it is the token's only call of
    _mint
  for:
  - evidence-2
  - what
- id: max-src
  source: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  file: contracts/token/Kite.sol
  line: 38
  has: uint256 public constant MAX_SUPPLY = 10_000_000_000 * (10 ** 18);
  says: the maximum supply is 10 billion tokens
  for:
  - what
- id: mint-ok
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  from: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  data: '0x9fc5ce2a'
  is: 0x
  says: initialMint called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: mint-guard
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  fn: initialMint()
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000001234'
  says: initialMint from any other account is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
  - what
- id: owner
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  fn: owner()(address)
  is: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  says: the token's owner is 0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8
  for:
  - evidence-2
  - what
- id: pending
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: safe-singleton
  storage: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  slot: '0x0'
  is: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  says: the owner is a Safe proxy running the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
  for:
  - what
- id: safe-version
  call: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner Safe is version 1.4.1
  for:
  - evidence-2
  - what
- id: safe-threshold
  call: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  fn: getThreshold()(uint256)
  is: '4'
  says: the Safe needs 4 signatures
  for:
  - what
- id: safe-owners
  call: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  fn: getOwners()(address[])
  is:
  - '0xc3694c24ac2f34ad4ea93b0f911756740d0dcc42'
  - '0x2370f182a2dee5642f86137fecfaa5ffa71b972e'
  - '0x482f2e0cbe0eed6b8dd373d18cd65e86c578b08d'
  - '0xa73ddb4c675cb756c0a1b1705ce983a66ee2e794'
  - '0xd7d6dced94957c1e2dfd8f4964df995897419fd2'
  - '0xb370e690bffe270d2f3877633cb36c8c1b4371d7'
  says: the Safe has 6 owners
  for:
  - what
- id: safe-nonce
  call: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  fn: nonce()(uint256)
  is: '50'
  says: the Safe has executed 50 transactions by the block
  for:
  - notes
- id: pa-owner
  call: '0x44465d65a565a16c67eb6afae3b1a7e3b31fa0a3'
  fn: owner()(address)
  is: '0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8'
  says: the ProxyAdmin is owned by the same Safe
  for:
  - notes
- id: pa-upgrade
  source: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 44
  has: 'proxy.upgradeToAndCall{value: msg.value}(implementation, data);'
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - notes
- id: paused
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: permit-src
  source: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and refuses any address but the named holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: recover-src
  source: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns zero is marked an invalid signature
  for:
  - what
- id: throw-src
  source: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts with ECDSAInvalidSignature
  for:
  - what
- id: approve-src
  source: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  data: '0xd505accf0000000000000000000000001aa5de34c4cae06475dd7f9cae0ee858d632782c000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b8fb80ead7014f6c0c81495345350c3264badcc0697452504217dbd605092e9ee1c437a9495e9084dd6506097a7aff56946ec367931e8dc74a5124f21780c5e29'
  is: 0x
  says: a permit that a fresh key signed for its own address is accepted at the block
  for:
  - evidence-1
- id: permit-wrong
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  data: '0xd505accf000000000000000000000000725e318e181d7e1bb26c0d77ddc58ff6ba463fd8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b8fb80ead7014f6c0c81495345350c3264badcc0697452504217dbd605092e9ee1c437a9495e9084dd6506097a7aff56946ec367931e8dc74a5124f21780c5e29'
  reverts_with: '0x4b800e46'
  says: the same signature naming another holder is refused with ERC2612InvalidSigner
  for:
  - evidence-1
- id: no1271
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b8fb80ead7014f6c0c81495345350c3264badcc0697452504217dbd605092e9ee1c437a9495e9084dd6506097a7aff56946ec367931e8dc74a5124f21780c5e29'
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
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1000'
  from: '0x1aa5de34c4cae06475dd7f9cae0ee858d632782c'
  is: true
  says: an account sets an allowance by a direct call to approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: impl-owner
  call: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's own owner is unset
  for:
  - notes
- id: impl-init
  call: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  fn: initialize(address)
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0xf92ee8a9'
  says: the implementation refuses initialize with InvalidInitialization
  for:
  - notes
- id: impl-ctor
  source: '0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df'
  file: contracts/token/Kite.sol
  lines:
  - 51
  - 53
  has: _disableInitializers();
  says: the implementation's constructor disables its initializers
  for:
  - notes
- id: init-closed
  call: '0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed'
  fn: initialize(address)
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0xf92ee8a9'
  says: 'initialize is refused on the proxy: it is already initialized'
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
- who: r-4d5b42a8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kite (KITE) token proxy 0x4d5b42a8 (deployed block 23,447,929) runs Kite impl 0xc7ebcb42, an
    OZ5 upgradeable ERC-20. permit recovers the signer with ECDSA.recover and requires it to equal the named holder;
    there is no ERC-1271 path. approve does the same thing by a direct call. Under EIP-8151 a holder with real code
    recovers to zero, so permit reverts with ECDSAInvalidSignature. At block 26,438,999 the token is dormant: totalSupply
    is 0, hasInitialMinted is false and it is not paused. The owner, a 4-of-6 Safe 1.4.1 (0x725e318e, nonce 50),
    can run initialMint (10B tokens), and a simulated call from it succeeds. The same Safe owns the ProxyAdmin.
    Rated INFORMATIONAL as a dormant signed-shortcut-lost notice. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish ECDSA-only permit, surviving approve, zero supply and an available owner mint; PQ-19 fits and no duplicate is filed."
  claims: "3c2d9bd1a6698be012b106682f40747387d3629a2c608d4b85b7f28a3d4ca65a"
related: []
---

## What happens

Kite (KITE) lets holders approve a spender by an ECDSA-signed permit or by calling approve. It has no supply; its owner, a 4-of-6 Safe, can still run a one-time mint of 10 billion tokens. Then a holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df#code) accepts only the named holder's ECDSA signature; approve sets the same allowance by direct call.
- [The token](https://etherscan.io/address/0x4d5b42a81f281fe3637c4b6457aa713c014ce3ed) has a supply of 0; only its owner Safe can run initialMint, and a call by the Safe succeeds.

## Reviewer notes

### Mechanism

The proxy (deployed at block 23,447,929) runs Kite, an OpenZeppelin 5 upgradeable ERC-20 with permit. permit checks the deadline, hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover, reverts ERC2612InvalidSigner unless it is the named holder, then sets the allowance. approve sets the same allowance for the caller by direct call. No path asks the holder through ERC-1271. Under EIP-8151 a holder with real code recovers to zero and the library reverts ECDSAInvalidSignature; an EIP-7702 delegation still recovers. State at block 26,438,999: totalSupply 0, hasInitialMinted false, not paused. initialMint, owner-only and once, is the only call of _mint and mints 10 billion tokens to the owner. The owner is a Safe 1.4.1 (4 of 6 owners, nonce 50) and a call of initialMint from it succeeds, so the token is dormant and its owner can start it. The same Safe owns the ProxyAdmin, which can upgrade the proxy. permit itself is callable today: a fresh key's permit passes.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: a holder whose code returns the magic value is still refused (no1271).
- Ruled out: a fixed gas amount: the library calls the ecrecover builtin, which forwards all gas (recover-src).
- Ruled out: a closed path: permit has no pause guard and the token is not paused; the Safe can mint (mint-ok, paused).
- Ruled out: the implementation 0xc7ebcb42a3a2a1bc235e7c346a11bbd32e7aa2df as its own card: its initializers are disabled and its owner is unset (impl-ctor, impl-init, impl-owner); this proxy is where the token lives.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
