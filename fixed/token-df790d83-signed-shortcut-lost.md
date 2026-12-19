---
id: token-df790d83-signed-shortcut-lost
format: 2
title: Harambe token's signed approvals stop for holders that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and delegations stop; approve and delegate still work and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77#code
  proxy_of: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  copies: 2
  family: e5f3860637d507b763b72abb0b7e6326
  upgradeable: 'yes'
  admin: '0xd33e436ce30dffa7c420f7ae0e8e42ec3f531056'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve and delegate directly, not permit or delegateBySig, from any holder account that takes real
  code.
evidence_level: executed
checks:
- id: permit-recover
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  line: 4765
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner named in the call
  lines:
  - 4766
  - 4767
  for:
  - evidence-1
  - what
- id: dbs-recover
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  line: 5826
  for:
  - evidence-1
  - what
- id: dbs-delegate
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: _delegate(signer, delegatee);
  says: delegateBySig moves the recovered signer's votes to the delegatee
  lines:
  - 5832
  - 5833
  for:
  - notes
- id: zero-recovery
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is an invalid signature, which recover turns into a revert
  lines:
  - 1714
  - 1716
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the token has a direct approve
  line: 702
  for:
  - evidence-2
- id: delegate-src
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: _delegate(account, delegatee);
  says: delegate moves the caller's own votes with no signature
  lines:
  - 5807
  - 5809
  for:
  - evidence-2
- id: mint-src
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {
  says: holders of the minter role can mint
  line: 7290
  for:
  - what
- id: owner-src
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: return _owner;
  says: owner() only returns a stored address; no function checks it
  lines:
  - 7278
  - 7279
  for:
  - admin
- id: upgrade-src
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: onlyRole(UPGRADER_ROLE)
  says: upgrades need the upgrader role
  lines:
  - 7321
  - 7323
  for:
  - admin
- id: pause-src
  source: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  file: Token.sol
  has: whenNotPaused
  says: the pause guards token moves, not permit or delegation
  line: 7370
  for:
  - notes
- id: no-1271
  bytecode: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-ok
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000df790d83efcd293dec91e7188cc4e7b80f8f7f76000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000007bffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b9d0524970e98c88c9f5a0024cdc704f463946b94248551facf0cf8d6980888a749a532fbcd4cadbbce20f2c4276430931697121c8f5b4bb6992eaa9d3a89f46a00000000000000000000000000000000000000000000000000000000000000000000000000000000df790d83efcd293dec91e7188cc4e7b80f8f7f7600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d57000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007b'
  says: a permit signed by a test key for spender 0xbeef is accepted and the allowance reads back 123
  for:
  - evidence-1
  - what
- id: permit-ok-code
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000df790d83efcd293dec91e7188cc4e7b80f8f7f76000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000007bffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b9d0524970e98c88c9f5a0024cdc704f463946b94248551facf0cf8d6980888a749a532fbcd4cadbbce20f2c4276430931697121c8f5b4bb6992eaa9d3a89f46a00000000000000000000000000000000000000000000000000000000000000000000000000000000df790d83efcd293dec91e7188cc4e7b80f8f7f7600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x00'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d57000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007b'
  says: 'the same permit is accepted when the owner''s account holds code: the token never asks the account'
  for:
  - what
- id: permit-mismatch
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000007bffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b9d0524970e98c88c9f5a0024cdc704f463946b94248551facf0cf8d6980888a749a532fbcd4cadbbce20f2c4276430931697121c8f5b4bb6992eaa9d3a89f46a'
  reverts_with: '0x4b800e4600000000000000000000000030fdd3c19681517f3bdf0ee89d112579bef7eb32000000000000000000000000000000000000000000000000000000000000beef'
  says: the same signature with another owner named reverts with ERC2612InvalidSigner
  for:
  - notes
- id: permit-zero
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000007bffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a signature whose recovery returns zero makes permit revert with ECDSAInvalidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-ok
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba420000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000df790d83efcd293dec91e7188cc4e7b80f8f7f76000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c4c3cda520000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cb0ea102dc96b1f2a6042bab93c22b002bf19dd3f527a91306b0abc4296057ad90f22fdc54606d590e3421354b579a42f66734993b2f342fde31e320785e0878200000000000000000000000000000000000000000000000000000000000000000000000000000000df790d83efcd293dec91e7188cc4e7b80f8f7f7600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000024587cde1e0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d57000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000beef'
  says: a delegation signed by the test key is accepted and its delegate reads back 0xbeef
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '123'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a direct approve from the holder's own account succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-ok
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000df790d83efcd293dec91e7188cc4e7b80f8f7f76000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000245c19a95c000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000df790d83efcd293dec91e7188cc4e7b80f8f7f7600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000024587cde1e000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d57000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000beef'
  says: a direct delegate by the caller, with no signature, sets its delegate to 0xbeef
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: name()(string)
  is: Harambergine
  says: the token's name is Harambergine
  for:
  - what
- id: symbol
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: symbol()(string)
  is: Harambe
  says: the token's symbol is Harambe
  for:
  - what
- id: impl
  storage: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e753a12d268b8e0eb35ba1c39fb31037b95d7d77'
  says: the proxy runs the Token code at 0xe753
  for:
  - what
- id: paused
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: supply
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - what
- id: minter-t
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xd33e436ce30dffa7c420f7ae0e8e42ec3f531056'
  is: true
  says: 0xd33e holds the minter role
  for:
  - what
- id: upgrader-t
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xd33e436ce30dffa7c420f7ae0e8e42ec3f531056'
  is: true
  says: 0xd33e holds the upgrader role
  for:
  - admin
- id: upgrader-v
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xd8da6bf26964af9d7eed9e03e53415d37aa96045'
  is: false
  says: the address owner() returns holds no upgrader role
  for:
  - admin
- id: owner
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: owner()(address)
  is: '0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045'
  says: owner() returns 0xd8da
  for:
  - notes
- id: t-code
  code: '0xd33e436ce30dffa7c420f7ae0e8e42ec3f531056'
  is: empty
  says: 0xd33e is a plain account with no code
  for:
  - what
- id: t-nonce
  nonce: '0xd33e436ce30dffa7c420f7ae0e8e42ec3f531056'
  is: 91
  says: 0xd33e has sent 91 transactions
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
- id: self-bal
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  is: '0'
  says: the token holds none of its own tokens
  for:
  - notes
- id: treasury
  call: '0xdf790d83efcd293dec91e7188cc4e7b80f8f7f76'
  fn: treasury()(address)
  is: '0xd33e436CE30dffa7C420F7Ae0E8E42Ec3F531056'
  says: the token's treasury is 0xd33e, the account that holds the upgrader role
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-df790d83, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Harambe token (Harambergine), ERC1967 proxy 0xdf790d83 running Token at 0xe753 (OZ 5 upgradeable
    ERC20 Permit+Votes, Sourcify-verified). permit and delegateBySig recover the signer with ECDSA.recover; a zero
    recovery reverts, no ERC-1271 path. Executed calls at 26438999: test-key permit/delegation accepted, owner given
    code still accepted, r=0 reverts. approve and delegate work directly. Not paused; totalSupply 0, so dormant;
    0xd33e (EOA, nonce 91, treasury) holds minter and upgrader roles and can mint or upgrade. owner() is an unchecked
    stored address (0xd8da) with no upgrader role; admin restated as 0xd33e. Holds no ETH and none of its own token.
    INFORMATIONAL migration notice, signed shortcut lost. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block calls establish live ECDSA-only permit and delegation paths with surviving direct calls, matching PQ-19; no duplicate is listed."
  claims: "697fc1bfebbe78be02d798ec403125d171ca4a972e849d8a9df3543a2c94aeeb"
related: []
---

## What happens

This Harambe token lets holders approve by ECDSA-signed permit or by approve, and delegate votes by signature or directly. Holders whose accounts take real code lose only the signed paths; an EIP-7702 delegation keeps working. It has no supply; an account with the minter role can mint.

## Evidence

- [permit and delegateBySig](https://repo.sourcify.dev/1/0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77) recover the signer with ECDSA and revert on a zero recovery; a test key's permit and delegation were accepted in executed calls.
- [approve and delegate](https://repo.sourcify.dev/1/0xe753a12d268b8e0eb35ba1c39fb31037b95d7d77) act for the caller with no signature; executed calls set an allowance and a delegate.

## Reviewer notes

### Mechanism

The proxy runs the verified Token code (OpenZeppelin 5 upgradeable ERC20 with Permit and Votes). permit hashes the EIP-712 permit, recovers the signer with ECDSA.recover and reverts unless it equals the owner named in the call; delegateBySig recovers the signer the same way and moves that signer's votes. A zero result from ecrecover is InvalidSignature and recover reverts, so under EIP-8151 a holder whose account has real code cannot use either signed path. Executed calls at the block: a test key's permit and delegation are accepted; the same permit naming another owner reverts with ERC2612InvalidSigner; r = 0 reverts with ECDSAInvalidSignature; giving the owner code by override changes nothing today, so the token never asks the account. approve and delegate act for the caller with no signature. The pause guards only token moves (_update), and it is not paused. totalSupply is 0; 0xd33e, an account with no code and 91 transactions, holds the minter and upgrader roles, so it can mint and start the token. owner() returns a stored address (0xd8da) that no function checks and that holds no upgrader role.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and a permit is accepted unchanged when the owner's account is given code by override.
- Ruled out: a rated issue: recover forwards all gas to the precompile, and permit and delegateBySig use a signature in the same call that checks it.
- Ruled out: a closed path: permit's guards are the deadline and the owner's nonce, delegateBySig's the expiry and the signer's nonce, and fresh signatures are accepted at the block; the empty supply can be minted by 0xd33e, which holds the minter role.
- Ruled out: an unused implementation: this address is the proxy, initialized with its own name and roles; the implementation 0xe753 is the code it runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
