---
id: stakenft-d9b1f7f6-signed-shortcut-lost
format: 2
title: sADAO holders whose accounts take real code lose signed delegation and permit
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder that moves to real code still delegates and approves by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9b1f7f65f322a5f27dceb5abacbd77833be85cf'
  name: StakeNFT
  code: verified
  code_url: https://etherscan.io/address/0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e#code
  proxy_of: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa2155bbbc2f1fe64bbdce3cfb78840b895c9376b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sADAO holders to call delegate and approve directly once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: permit-eq
  source: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 72
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit sets the allowance only when the recovered address is the owner
  for:
  - evidence-2
  - justification
  - what
- id: dbs-recover
  source: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 182
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: dbs-delegate
  source: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 189
  has: _delegate(signer, delegatee);
  says: delegateBySig moves the recovered signer's votes
  for:
  - evidence-1
  - what
- id: delegate
  source: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 166
  - 167
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s);
  says: recover uses the ecrecover precompile and rejects a zero result
  for:
  - what
- id: nontransfer
  source: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  file: contracts/NFT/stake.sol
  lines:
  - 422
  - 426
  has: revert("Non-transferable token");
  says: every sADAO transfer that is not a mint or a burn reverts
  for:
  - what
- id: deposit-acct
  source: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  file: contracts/NFT/stake.sol
  lines:
  - 238
  - 245
  has: userAmount[userAddress] = userAmount[userAddress].add(userTokenBalance);
  says: a deposit pulls the holder's ADAO in and credits it to that holder in totalStaked and userAmount
  for:
  - whose
- id: sel-permit
  selector: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has permit
  for:
  - what
- id: sel-dbs
  selector: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has delegateBySig
  for:
  - what
- id: sel-delegate
  selector: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  fn: delegate(address)
  says: the code that runs has delegate
  for:
  - action
  - what
- id: sel-approve
  selector: '0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e'
  fn: approve(address,uint256)
  says: the code that runs has approve
  for:
  - action
  - what
- id: supply
  call: '0xd9b1f7f65f322a5f27dceb5abacbd77833be85cf'
  fn: totalSupply()(uint256)
  is: '3000000000000000000'
  says: 'sADAO has holders at the block: 3 tokens are out'
  for:
  - what
- id: erc20
  call: '0xd9b1f7f65f322a5f27dceb5abacbd77833be85cf'
  fn: ERC20_TOKEN()(address)
  is: '0x4ce9975a510d9b02ecca7541bc94c5530c1b1929'
  says: the staked token is 0x4ce9975a
  for:
  - what
- id: adao-symbol
  call: '0x4ce9975a510d9b02ecca7541bc94c5530c1b1929'
  fn: symbol()(string)
  is: ADAO
  says: the staked token's symbol is ADAO
  for:
  - what
- id: staked
  call: '0xd9b1f7f65f322a5f27dceb5abacbd77833be85cf'
  fn: totalStaked()(uint256)
  is: '17013635148548096560087514299'
  says: holders have staked about 17.0 billion ADAO
  for:
  - whose
- id: adao-balance
  call: '0x4ce9975a510d9b02ecca7541bc94c5530c1b1929'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd9b1f7f65f322a5f27dceb5abacbd77833be85cf'
  is: '17013635158548096560087514299'
  says: the proxy holds the staked ADAO plus a small reward balance
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d9b1f7f6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: sADAO proxy running StakeNFT 0x5569f8df: permit and delegateBySig ECDSA-only, delegate
    and approve open; whose users (staked ADAO). PQ-19 INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stakenft-d9b1f7f6-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "24377e74e8ea7a0626081cb2c2679dcc6a198fdf4c9c27b35cde75fc68eaed40"
related: []
---

## What happens

sADAO is a staking receipt for ADAO that cannot be transferred. Holders can give its votes to a delegate, or set an allowance, with an ECDSA signature. A holder whose account takes real code loses both signed paths; delegate and approve still work, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e#code) recovers the signer with ECDSA and moves that signer's votes; delegate does the same for the caller.
- [permit](https://etherscan.io/address/0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e#code) requires the recovered address to be the owner; approve sets the same allowance by a direct call.

## Reviewer notes

### Mechanism

The proxy runs StakeNFT, which inherits OpenZeppelin ERC20PermitUpgradeable and ERC20VotesUpgradeable. permit (ERC20PermitUpgradeable lines 56-75) checks the deadline, recovers the signer with ECDSAUpgradeable.recover over the EIP-712 hash with the owner's nonce, requires it to equal owner and sets the allowance. delegateBySig (ERC20VotesUpgradeable lines 173-190) checks the expiry, recovers the signer, requires the nonce to match and moves the signer's votes. tryRecover calls ecrecover and reverts on a zero result (lines 139-141), so under EIP-8151 an account with real code cannot use either path. There is no pause flag or role on either path. delegate (line 166) and approve (ERC20Upgradeable line 141) do the same for the caller. _beforeTokenTransfer (stake.sol lines 417-427) reverts every transfer that is not a mint or a burn, so an allowance moves no sADAO. Deposits come only from the sale contract (line 223) and stake the holder's ADAO.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call only ECDSAUpgradeable.recover (lines 71 and 182).
- Ruled out: a gas amount fixed in code: recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: the implementation 0x5569f8df83cfc1bae14b4a5c5e18e318cd6afb9e itself: it is uninitialized and was removed as not in use; this proxy is the address in use (totalSupply 3e18 at the block).
- Ruled out: a rated finding: nothing here checks a signature another party already acted on; a signed delegation or permit is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
