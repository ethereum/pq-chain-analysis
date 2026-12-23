---
id: zklinktoken-a3060293-signed-shortcut-lost
format: 2
title: 'Unstarted ZkLinkToken: permit stops for accounts that take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops, and only for an account that takes real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa306029300fe7676ac5efb0683606ac161933218'
  name: ZkLinkToken
  code: verified
  code_url: https://etherscan.io/address/0xa306029300fe7676ac5efb0683606ac161933218#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code; the token
  is not started yet.
evidence_level: source
checks:
- id: code
  code: '0xa306029300fe7676ac5efb0683606ac161933218'
  is: contract
  bytes: 10272
  says: this address holds 10,272 bytes of token code
  for:
  - notes
- id: impl-slot
  storage: '0xa306029300fe7676ac5efb0683606ac161933218'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - upgradeable
- id: admin-slot
  storage: '0xa306029300fe7676ac5efb0683606ac161933218'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: init-slot
  storage: '0xa306029300fe7676ac5efb0683606ac161933218'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the Initializable flag in slot 0 is zero: this address was never initialized'
  for:
  - action
  - evidence-2
  - what
- id: name-empty
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: name()(string)
  is: ''
  says: the token name is empty at this address
  for:
  - action
  - evidence-2
  - what
- id: symbol-empty
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: symbol()(string)
  is: ''
  says: the token symbol is empty at this address
  for:
  - notes
- id: supply-zero
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: totalSupply()(uint256)
  is: 0
  says: 'no tokens exist: the total supply is zero'
  for:
  - evidence-2
  - what
- id: owner-zero
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no owner at this address
  for:
  - evidence-2
  - what
- id: cap-zero
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: cap()(uint256)
  is: 0
  says: 'the cap is zero: initialize has never run'
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa306029300fe7676ac5efb0683606ac161933218'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: init-open
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  data: '0x8129fc1c'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: initialize still succeeds from a plain address at the block
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a plain address can call approve directly at the block
  for:
  - action
  - justification
  - what
- id: upgrade-revert
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: upgradeTo(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Function must be called through delegatecall
  says: 'upgradeTo reverts on a direct call: the code cannot be upgraded here'
  for:
  - upgradeable
- id: permit-valid
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  data: '0xd505accf000000000000000000000000bc6a2621c99befe5ae58ee6715c6ab409691fd300000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c8d153a9fb784e29350d1dc79b6a4331eec5a9db98ad293ad45fc9b1d317abeab2e21912e753f91ab0f9bb0d12eb8fbaa359d27cc85efc7c540576e4e27f8bba9'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a valid permit signed by a fresh key succeeds at the block
  for:
  - evidence-3
  - what
- id: permit-wrong
  call: '0xa306029300fe7676ac5efb0683606ac161933218'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c8d153a9fb784e29350d1dc79b6a4331eec5a9db98ad293ad45fc9b1d317abeab2e21912e753f91ab0f9bb0d12eb8fbaa359d27cc85efc7c540576e4e27f8bba9'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit for another holder reverts with invalid signature
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve selector
  for:
  - evidence-1
  - what
- id: init-fn
  selector: '0xa306029300fe7676ac5efb0683606ac161933218'
  fn: initialize()
  says: the runtime code has the initialize selector
  for:
  - what
- id: no-1271
  bytecode: '0xa306029300fe7676ac5efb0683606ac161933218'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xa306029300fe7676ac5efb0683606ac161933218'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: permit-fn-src
  source: '0xa306029300fe7676ac5efb0683606ac161933218'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 56
  has: function permit(
  says: permit is defined in the token's permit extension
  for:
  - notes
- id: permit-guards
  source: '0xa306029300fe7676ac5efb0683606ac161933218'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 67
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit checks only the caller's deadline before recovering the signer
  for:
  - notes
- id: recover
  source: '0xa306029300fe7676ac5efb0683606ac161933218'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa306029300fe7676ac5efb0683606ac161933218'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xa306029300fe7676ac5efb0683606ac161933218'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a matching permit sets the holder's allowance
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xa306029300fe7676ac5efb0683606ac161933218'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: a zero recovery is treated as an invalid signature
  for:
  - justification
  - what
- id: recover-revert
  source: '0xa306029300fe7676ac5efb0683606ac161933218'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 151
  - 154
  has: _throwError(error);
  says: recover reverts when the recovery is invalid
  for:
  - what
- id: approve-body
  source: '0xa306029300fe7676ac5efb0683606ac161933218'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-src
  source: '0xa306029300fe7676ac5efb0683606ac161933218'
  file: contracts/dev-contracts/ZkLinkToken.sol
  line: 18
  has: function initialize() external initializer {
  says: initialize is external and guarded only by the initializer modifier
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
- who: r-a3060293, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs a ZkLinkToken implementation that was never initialized: slot 0 is zero, name
    and supply are zero, owner is zero, and initialize() succeeds from an arbitrary caller, so the token is dormant
    and can still be started here (upgradeTo reverts on a direct call, so it is not a usable proxy). Its permit
    recovers the signer with ECDSA and requires it to equal the holder, with no ERC-1271 selector in the runtime
    code; approve sets the caller''s own allowance by a direct call. A holder whose account takes real code loses
    permit; an EIP-7702 delegation keeps working. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced);
    the card states the dormancy. The ZKL token in use is a different proxy running a different implementation,
    already carded separately. The fix is a notice: use approve directly once the account takes real code. The refuter
    agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: the token is uninitialized with an open initialize, permit recovers with ECDSA and requires the holder with no ERC-1271 path, and approve acts directly."
  claims: "015e06a3cc8afbc1c255c92b70d2ed6b2fd011cf59077a4786605ea865951b3f"
related: []
---

## What happens

This ZkLinkToken lets a holder approve a spender by an ECDSA-signed permit or a direct approve call. It was never initialized: no name, supply or owner, and anyone can still initialize it. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xa306029300fe7676ac5efb0683606ac161933218#code) recovers the signer with ECDSA and requires it to equal the holder; [approve](https://etherscan.io/address/0xa306029300fe7676ac5efb0683606ac161933218#code) sets the caller's allowance without a signature.
- The [contract](https://etherscan.io/address/0xa306029300fe7676ac5efb0683606ac161933218#readContract) was never initialized: name is empty, supply is 0, owner is zero; anyone can still call initialize.
- [A valid permit](https://etherscan.io/address/0xa306029300fe7676ac5efb0683606ac161933218#code) signed with a fresh key succeeds at the block; a wrong holder reverts, and the contract has no ERC-1271 path.

## Reviewer notes

### Mechanism

ZkLinkToken at this address is a UUPS implementation contract deployed directly, not a proxy: its EIP-1967 implementation and admin slots are zero, and upgradeTo reverts 'Function must be called through delegatecall' on a direct call. permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the caller's deadline (line 65), builds the EIP-712 digest with the holder's next nonce (line 67), recovers the signer with ECDSAUpgradeable.recover (line 71), requires it to equal the holder named in the call (line 72) and sets the allowance (line 74). ECDSAUpgradeable.tryRecover calls ecrecover (line 139) and reports a zero address as InvalidSignature (lines 140-141), which recover turns into a revert (line 153). Neither ERC-1271 selector is in the runtime code. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance without a signature. At block 26,438,999 the Initializable flag in slot 0 is zero, name and symbol are empty, totalSupply is 0, owner() is zero, cap() is 0 and the address holds no ETH. initialize (ZkLinkToken.sol, lines 18-24) is external with only the initializer modifier, and an eth_call from a plain address succeeds, so anyone can set this token up at this address. A permit signed by a fresh key succeeds at the block; a wrong holder reverts 'ERC20Permit: invalid signature'. Under EIP-8151 ecrecover returns nothing for an account with real code, so that holder's permit reverts; an EIP-7702 delegation still recovers and approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code, and permit calls no other contract.
- Ruled out: a fixed gas amount on the recovery: ECDSAUpgradeable.recover calls the ecrecover builtin with all remaining gas (ECDSAUpgradeable.sol line 139); nothing here fails on activation day.
- Ruled out: a signature checked later after another party relied on it: permit checks and uses the signature in the same call; no stored signature is rechecked.
- Ruled out: a closed or dead signed path: a permit signed with a fresh key succeeds at the block, and initialize is still open to any caller.
- Ruled out: no direct path: approve exists and a direct approve call succeeds at the block.
- Ruled out: an unused implementation behind a proxy: the address is not a proxy, the row records one copy, and the study's tables list no other copy; this is the deployment itself, and initialize starts the token at this address, so it is dormant here rather than closed.
- Ruled out: proxies, clones or dependents in use: the study's runner table lists no proxy, clone, delegate or 7702 runner for this code; no other address runs this code (row copies 1).
- Ruled out: ETH at stake: the address holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
