---
id: gunipoolstatic-5780bb3a-signed-shortcut-lost
format: 2
title: G-UNI LP token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses the signed path; approve stays open, and no tokens exist
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  name: GUniPoolStatic
  code: verified
  code_url: https://etherscan.io/address/0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct approve call once their accounts take real code; permit stops
  for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call, with no ERC-1271 fallback
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 79
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which forwards all available gas
  for:
  - notes
- id: approve
  source: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 131
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  fn: symbol()(string)
  is: G-UNI
  says: the token's symbol is G-UNI
  for:
  - what
- id: supply
  call: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no owner is set: the initializer has not run'
  for:
  - evidence-2
  - what
- id: deployer
  call: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  fn: deployer()(address)
  is: '0x88215a2794ddc031439c72922ec8983bde831c78'
  says: the deployer allowed to initialize it
  for:
  - what
- id: deployer-nonce
  nonce: '0x88215a2794ddc031439c72922ec8983bde831c78'
  min: 884
  says: the deployer is an account that has sent transactions
  for:
  - what
- id: init-ok
  call: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  data: '0x8b6e052e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c00000000000000000000000088215a2794ddc031439c72922ec8983bde831c78'
  from: '0x88215a2794ddc031439c72922ec8983bde831c78'
  is: 0x
  says: initialize(0, 60, deployer) called by the deployer succeeds at the block
  for:
  - evidence-2
  - what
- id: init-other
  call: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  fn: initialize(int24,int24,address)()
  args:
  - 0
  - 60
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: only deployer
  says: anyone else calling initialize is refused
  for:
  - evidence-2
  - what
- id: mint-owner
  call: '0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0'
  fn: mint(uint256,address)(uint256,uint256,uint128)
  args:
  - 1
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: mint is open to the owner only, and no owner is set
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5780bb3a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: G-UNI pool token permit ECDSA-only, approve open; uninitialized, deployer (live
    EOA) can initialize; no proxy runs this code (Upgraded logs, delegatecalls, code search). LOW -> INFORMATIONAL.
    Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gunipoolstatic-5780bb3a-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "d1a1f6e4a2aa8bb3060c8b73b6cfd25002a62fc9ae1ca26d7cd526c50b7cab5d"
related: []
---

## What happens

This G-UNI LP token lets a holder approve a spender by ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. It was never initialized: no tokens exist; its deployer can still set it up.

## Evidence

- [permit](https://etherscan.io/address/0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.
- [Contract](https://etherscan.io/address/0x5780bb3a9f579dc181b5fe00d8f56224dd9e04a0#code): total supply and owner are zero; initialize is open to its deployer only, and mint to the owner only.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 40-61) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (Solidity ecrecover, all gas forwarded, ECDSA.sol line 79) and requires it to equal the owner, then sets the allowance. There is no ERC-1271 branch. ERC20.approve (lines 130-131) sets the same allowance for the caller with no signature. The contract is not a proxy and has no upgrade path; pool, tokens, deployer and Gelato are immutables. At block 26,438,999 totalSupply is 0, owner() is zero and the initializer has not run: initialize is guarded by initializer and require(msg.sender == deployer); an eth_call from the deployer (an EOA with nonce 884) succeeds, from another address it reverts with only deployer. mint is onlyOwner, so no tokens can exist until the deployer initializes it; permit itself still runs today and sets allowances on zero balances.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (draft-ERC20Permit.sol lines 40-61).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas (ECDSA.sol line 79).
- Ruled out: a closed path: the deployer, a live EOA, can still call initialize (eth_call succeeds at the block), so the token can still be put to use.
- Ruled out: funds at stake: totalSupply is 0 and the contract holds 0 of its token0 and token1 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
