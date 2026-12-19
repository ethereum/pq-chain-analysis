---
id: premiastakingproxy-f1bb8756-signed-shortcut-lost
format: 2
title: vxPREMIA holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1bb87563a122211d40d393ebf1c633c330377f9'
  name: PremiaStakingProxy
  project: premia
  label: 'Premia: xPREMIA Token'
  code: verified
  code_url: https://etherscan.io/address/0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6#code
  proxy_of: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  copies: 2
  family: 631f3723ce42b7b54a037d14efc9b3f0
  upgradeable: 'yes'
  admin: '0xc22fae86443aeed038a4ed887bba8f5035fd12f0'
value:
  usd: 8600
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xf1bb87563a122211d40d393ebf1c633c330377f9'
  slot: '0xec1bacb76164b9264bf407e47c681dddfa298268d816c359f3290c1efbd02ab2'
  is: '0x0000000000000000000000006cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  says: the proxy runs the VxPremia implementation at 0x6cc61ff5
  for:
  - proxy_of
  - upgradeable
  - what
- id: set-impl
  source: '0xf1bb87563a122211d40d393ebf1c633c330377f9'
  file: contracts/ProxyUpgradeableOwnable.sol
  lines:
  - 40
  - 41
  has: function setImplementation(address implementation) external onlyOwner {
  says: the owner can replace the implementation
  for:
  - upgradeable
- id: owner
  call: '0xf1bb87563a122211d40d393ebf1c633c330377f9'
  fn: owner()(address)
  is: '0xc22FAe86443aEed038A4ED887bbA8F5035FD12F0'
  says: the proxy's owner is set
  for:
  - upgradeable
- id: team
  source: '0xf1bb87563a122211d40d393ebf1c633c330377f9'
  file: contracts/ProxyUpgradeableOwnable.sol
  line: 2
  has: https://license.premia.legal
  says: the verified source carries Premia's license
  for:
  - project
- id: symbol
  call: '0xf1bb87563a122211d40d393ebf1c633c330377f9'
  fn: symbol()(string)
  is: vxPREMIA
  says: the token's symbol is vxPREMIA
  for:
  - what
- id: supply
  call: '0xf1bb87563a122211d40d393ebf1c633c330377f9'
  fn: totalSupply()(uint256)
  is: '725393109249593667517531'
  says: the token has holders at the block
  for:
  - notes
- id: permit-body
  source: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  file: '@solidstate/contracts/token/ERC20/permit/ERC20Permit.sol'
  lines:
  - 37
  - 46
  has: _permit(owner, spender, amount, deadline, v, r, s);
  says: permit calls _permit
  for:
  - what
- id: recover
  source: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  file: '@solidstate/contracts/token/ERC20/permit/ERC20PermitInternal.sol'
  line: 166
  has: address signer = hash.recover(v, r, s);
  says: _permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  file: '@solidstate/contracts/token/ERC20/permit/ERC20PermitInternal.sol'
  lines:
  - 168
  - 171
  has: if (signer != owner) revert ERC20Permit__InvalidSignature();
  says: the recovered address must be the holder before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  file: '@solidstate/contracts/token/ERC20/base/ERC20Base.sol'
  lines:
  - 41
  - 42
  has: return _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
- id: approve-fn
  selector: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: reward-token
  call: '0xf1bb87563a122211d40d393ebf1c633c330377f9'
  fn: getRewardToken()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the reward token is USDC
  for:
  - whose
- id: harvest
  source: '0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6'
  file: contracts/staking/PremiaStaking.sol
  lines:
  - 470
  - 472
  has: IERC20(REWARD_TOKEN).safeTransfer(msg.sender, amount);
  says: stakers harvest the USDC rewards the contract holds
  for:
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf1bb87563a122211d40d393ebf1c633c330377f9'
  is: '8595762046'
  says: the contract holds about 8,596 USDC of rewards
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f1bb8756, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL): the address is the vxPREMIA staking proxy running the
    VxPremia implementation at 0x6cc61ff5. permit recovers an ECDSA signer that must equal the holder, with no ERC-1271
    path, and a direct approve still sets the caller''s allowance. The refuter''s ERC-1271, setter and path-closed
    attempts all held.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20PermitInternal.sol:166-168), no 1271 in code; approve sets msg.sender's allowance directly (ERC20Base.sol:41-42)"
  claims: "d0785f2755c2f5ce7eaa5a9774d145d1483934d3b2fd9e61795dfb96b0613381"
related: []
---

## What happens

The vxPREMIA staking token lets a holder set an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6cc61ff5b01dc1904f280a11c8f5cd3c0a72dbb6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a Premia proxy (PremiaStakingProxy) that delegates to the implementation stored at slot keccak256('premia.contracts.storage.ProxyUpgradeableOwnable'), 0x6cc61ff5 at the block (VxPremia). The owner, a Safe at 0xc22fae86, can replace it with setImplementation (ProxyUpgradeableOwnable.sol, lines 40-41). permit (ERC20Permit.sol, line 37) calls _permit, which builds the EIP-712 digest, recovers the signer with ECDSA (ERC20PermitInternal.sol, line 166), requires it to equal the owner argument (line 168), bumps the nonce and sets the allowance. approve (ERC20Base.sol, lines 41-42) sets msg.sender's allowance directly. Transfers between holders revert (PremiaStaking._beforeTokenTransfer); an allowance is spent by sendFrom, which bridges the holder's stake. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and _permit has no such branch (lines 166-168).
- Ruled out: another signed function in this code: the only recovery in the verified source is the ECDSA library called by _permit; stakeWithPermit calls the PREMIA token's own permit, which is that token's check, not this contract's.
- Ruled out: an unused address: totalSupply at the block is about 725,393 vxPREMIA and the address holds USDC rewards.
- Ruled out: a rated issue: the recovery forwards all gas through Solidity's ecrecover, and no replay of this family is listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
