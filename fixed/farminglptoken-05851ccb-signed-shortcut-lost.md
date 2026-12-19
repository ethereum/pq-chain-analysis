---
id: farminglptoken-05851ccb-signed-shortcut-lost
format: 2
title: FarmingLPToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05851ccbb39e3f9193d67b40b1f864293dc0f5dd'
  name: FarmingLPToken
  code: verified
  code_url: https://etherscan.io/address/0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f#code
  proxy_of: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  copies: 10
  family: aa639f80cbc552ee27d0a6d570f459d1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone-code
  code: '0x05851ccbb39e3f9193d67b40b1f864293dc0f5dd'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code
  for:
  - notes
- id: clone-target
  bytecode: '0x05851ccbb39e3f9193d67b40b1f864293dc0f5dd'
  has: 44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f
  says: the clone's runtime code names the implementation 0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f
  for:
  - notes
- id: contract-name
  source: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  file: contracts/FarmingLPToken.sol
  line: 18
  has: contract FarmingLPToken is BaseERC20, ReentrancyGuard, IFarmingLPToken {
  says: the verified contract is named FarmingLPToken
  for:
  - what
- id: permit-fn
  selector: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has the permit function
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  file: contracts/base/BaseERC20.sol
  lines:
  - 96
  - 115
  has: function permit(
  says: permit is defined at lines 96-115 of BaseERC20
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  file: contracts/base/BaseERC20.sol
  line: 111
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  file: contracts/base/BaseERC20.sol
  line: 112
  has: if (signer != owner) revert InvalidSignature();
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  file: contracts/base/BaseERC20.sol
  line: 114
  has: _approve(owner, spender, value);
  says: permit sets the allowance of the owner named in the call
  for:
  - notes
- id: ecrecover
  source: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: empty-recovery
  source: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is treated as an invalid signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  has: 20c13b0b
  absent: true
  says: the implementation's code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  fn: approve(address,uint256)
  says: the implementation's code has the approve function
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  file: contracts/base/BaseERC20.sol
  lines:
  - 154
  - 155
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x05851ccbb39e3f9193d67b40b1f864293dc0f5dd'
  fn: name()(string)
  is: Farming LP Token (Compound-Wrapped Ether)
  says: the clone is initialized with this token name
  for:
  - what
- id: shares
  call: '0x05851ccbb39e3f9193d67b40b1f864293dc0f5dd'
  fn: totalShares()(uint256)
  is: 2481694644152499032
  says: the token has shares outstanding at this block
  for:
  - what
- id: deposit-signed
  source: '0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f'
  file: contracts/FarmingLPToken.sol
  line: 182
  has: IUniswapV2Pair(lpToken).permit(msg.sender, address(this), amountLP, deadline, v, r, s);
  says: depositSigned forwards the caller's signature to the LP pair's permit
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
- who: r-05851ccb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: FarmingLPToken clone ERC-20 permit uses ecrecover against live EOA
    owner; approve and other direct owner calls remain open'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; permit uses ECDSA.recover and never asks the holder's account, approve is a direct call, token is initialized with shares outstanding; card matches verified source and the EIP-8151 rule."
  claims: "cf3a3a53d50a7d13d382f1ee467de4d471458603f0482b229679e86897d194cb"
related: []
---

## What happens

This FarmingLPToken lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: it is initialized and has shares outstanding at this block.

## Evidence

- [permit](https://etherscan.io/address/0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

FarmingLPToken runs at this address as an EIP-1167 clone delegating to 0x44d1c6b94b282c678c95b7f4b18de5a53ea4fa9f. BaseERC20.permit (contracts/base/BaseERC20.sol, lines 96-115) checks the deadline, builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 111), reverts InvalidSignature unless the recovered address equals the owner argument (line 112), then calls _approve(owner, spender, value) (line 114). ECDSA.tryRecover calls ecrecover (ECDSA.sol, line 152) and treats an empty answer as InvalidSignature (lines 153-155), so under EIP-8151 a holder whose account has real code cannot use permit. BaseERC20.approve (lines 154-155) sets _allowance[msg.sender][spender] directly. depositSigned (contracts/FarmingLPToken.sol, line 182) forwards the caller's signature to the LP pair's permit; that recovery is in the LP pair's code, not this contract's.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the implementation's bytecode holds neither isValidSignature selector, and permit's body makes no call to the holder's account.
- Ruled out: a fixed gas cap on the recovery: ecrecover is called with no gas limit at ECDSA.sol line 152, so the recovery receives all forwarded gas.
- Ruled out: another ECDSA recovery in this contract's code: BaseERC20.permit is the only one; depositSigned forwards the caller's signature to the LP pair's permit, which is the pair's code.
- Ruled out: an unused copy: the clone is initialized (name() is set) and totalShares() is 2,481,694,644,152,499,032 at the block.
- Ruled out: a later on-chain re-check of a signature another party relied on: permit is checked and used in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
