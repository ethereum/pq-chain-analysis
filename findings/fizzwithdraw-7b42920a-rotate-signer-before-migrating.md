---
id: fizzwithdraw-7b42920a-rotate-signer-before-migrating
format: 2
title: FizzWithdraw's signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code; the operator can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63'
  name: FizzWithdraw
  code: verified
  code_url: https://etherscan.io/address/0x66e2145803968f55cd055216f11055afbd38f7b6#code
  proxy_of: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with addSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  file: contracts/FizzWithdraw.sol
  line: 57
  has: address signer = ECDSA.recover(message, signature);
  says: each withdrawal signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: signer-set
  source: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  file: contracts/FizzWithdraw.sol
  line: 58
  has: require(signers.contains(signer), "invalid signature");
  says: the recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  file: contracts/FizzWithdraw.sol
  line: 59
  has: IERC20Upgradeable(token).safeTransfer(to, amount);
  says: withdraw transfers the token to the recipient
  for:
  - what
- id: token-list
  source: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  file: contracts/FizzWithdraw.sol
  line: 51
  has: require(tokens.contains(token), "unsupported token");
  says: only a token in the stored token list can be withdrawn
  for:
  - what
- id: rotate
  source: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  file: contracts/FizzWithdraw.sol
  lines:
  - 37
  - 40
  has: function addSigner(address signer, bool flag) external onlyRole(OPERATOR_ROLE)
  says: addSigner adds or removes a signer and only the operator role can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  file: contracts/FizzWithdraw.sol
  line: 20
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: only the admin role can upgrade the implementation
  for:
  - notes
- id: recover-zero
  source: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0))
  says: a recovery that yields no address is treated as an invalid signature
  for:
  - justification
  - what
- id: invalid-sig
  source: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the call
  for:
  - notes
- id: no-1271
  bytecode: '0x66e2145803968f55cd055216f11055afbd38f7b6'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode holds no ERC-1271 signature-check selector
  for:
  - evidence-1
  - what
- id: impl
  storage: '0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000066e2145803968f55cd055216f11055afbd38f7b6'
  says: the proxy's implementation slot points to FizzWithdraw 0x66e2145803968f55cd055216f11055afbd38f7b6
  for:
  - evidence-1
- id: locked
  call: '0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63'
  fn: initialize()()
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: the proxy's initializer is locked
  for:
  - notes
- id: signers
  call: '0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63'
  fn: getSigners()(address[])
  is:
  - '0x6400d8f0d547251451ceba39c859c96f64bfc018'
  says: the stored signer set holds one signer at the block
  for:
  - evidence-3
  - what
- id: tokens
  call: '0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63'
  fn: getTokens()(address[])
  is:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the stored token list holds USDT at the block
  for:
  - notes
- id: signer-code
  code: '0x6400d8f0d547251451ceba39c859c96f64bfc018'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: operator
  call: '0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x171da6ff912847d4191d67aaa457191bb6f8bb28'
  is: true
  says: 0x171da6ff912847d4191d67aaa457191bb6f8bb28 holds the operator role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x171da6ff912847d4191d67aaa457191bb6f8bb28'
  is: true
  says: 0x171da6ff912847d4191d67aaa457191bb6f8bb28 holds the admin role at the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63'
  is: 0
  says: the proxy holds no USDT at the block
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7b42920a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the proxy 0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63 runs FizzWithdraw
    0x66e2145803968f55cd055216f11055afbd38f7b6; withdraw (FizzWithdraw.sol 50-61) recovers the signer with ECDSA
    and requires signers.contains(signer); getSigners returns one signer 0x6400D8f0d547251451CeBA39C859c96f64BFc018
    with no code at the block; addSigner (37-40) is restricted to OPERATOR_ROLE, held at the block by 0x171da6ff912847d4191d67aaa457191bb6f8bb28,
    which also holds DEFAULT_ADMIN_ROLE. The proxy holds no USDT or ETH at the block. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: withdraw recovers with ECDSA and requires signers.contains (FizzWithdraw.sol:57-58); getSigners returns one code-less signer; addSigner is OPERATOR_ROLE-gated."
  claims: "85cdbfc28f54d91bfc633966727b05218d08d2159ab95778da6a89377c986491"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: withdraw recovers with ECDSA and requires signers.contains (FizzWithdraw.sol:57-58); getSigners returns one code-less signer; addSigner is OPERATOR_ROLE-gated."
  claims: "85cdbfc28f54d91bfc633966727b05218d08d2159ab95778da6a89377c986491"
related: []
---

## What happens

FizzWithdraw pays out a listed token when a stored signer signs the withdrawal with ECDSA. Its only signer is an account with no code at the block; an operator can replace it with addSigner. If that signer moves its account to real code first, its signatures stop counting and withdrawals fail.

## Evidence

- The [verified source](https://etherscan.io/address/0x66e2145803968f55cd055216f11055afbd38f7b6#code) recovers the signer with ECDSA and requires it in the stored signer set.
- [addSigner](https://etherscan.io/address/0x66e2145803968f55cd055216f11055afbd38f7b6#code) adds or removes a signer and is restricted to the operator role.
- At the block the [proxy](https://etherscan.io/address/0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63) has one signer with no code and holds no USDT or ETH.

## Reviewer notes

### Mechanism

The ERC-1967 proxy at this address runs FizzWithdraw 0x66e2145803968f55cd055216f11055afbd38f7b6; the implementation slot points to it and the initializer is locked. withdraw (FizzWithdraw.sol lines 50-61) checks that the token is in the stored token set, marks the orderId used, builds keccak256(abi.encodePacked(token, to, amount, orderId, deadline)), prefixes it with toEthSignedMessageHash, recovers the signer with ECDSA.recover and requires signers.contains(signer). getSigners returns one signer at the block, 0x6400D8f0d547251451CeBA39C859c96f64BFc018, an account with no code. addSigner (lines 37-40) adds or removes a signer and is restricted to OPERATOR_ROLE; 0x171da6ff912847d4191d67aaa457191bb6f8bb28 holds OPERATOR_ROLE and DEFAULT_ADMIN_ROLE at the block, and _authorizeUpgrade (line 20) is restricted to DEFAULT_ADMIN_ROLE. Under EIP-8151 ecrecover returns no address once the signer's account has real code; ECDSA.recover then reports an invalid signature (ECDSA.sol lines 139-142 and 26-27) and withdraw reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: withdraw calls ECDSA.recover on the signature bytes and never asks the signer's account (FizzWithdraw.sol lines 55-58), and the implementation bytecode holds no ERC-1271 selector; a signer with real code cannot sign here.
- Ruled out: The stored signer is an account with no code at the block (empty code, nonce 0, zero ETH balance), so it signs normally today.
- Ruled out: The signer is not fixed in the code: addSigner can replace the set and an account holding OPERATOR_ROLE at the block can call it; _authorizeUpgrade by DEFAULT_ADMIN_ROLE is a second way to change the code.
- Ruled out: The token list holds USDT at the block and the proxy holds no USDT and no ETH there; the claim is limited to those two assets.
- Ruled out: The implementation 0x66e2145803968f55cd055216f11055afbd38f7b6 is not used on its own; its proxy runs it: 0x7b42920aaca5a6d9b2a9fda555ae64cfc250de63. It is a separate row; this card covers the proxy alone.
- Ruled out: The dossier has no scan, use or replay leads for this row, so no replay is cited; the finding rests on verified source and state at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
