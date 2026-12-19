---
id: erc721stakingupgradeablev2-872b7762-rotate-signer-before-migrating
format: 2
title: NFT staking voucher signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: New stakes stop if the signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  name: ERC721StakingUpgradeableV2
  code: verified
  code_url: https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code
  proxy_of: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  copies: 2
  family: 8f1dd9f9b150507d493e20b1f2b6c835
  upgradeable: 'yes'
  admin: '0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress, from an owner account with no code or delegation, before the signer's
  account takes code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  lines:
  - 2987
  - 2992
  has: ECDSAUpgradeable.recover(
  says: the voucher is recovered with ECDSA from (v, r, s)
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  line: 2903
  has: signer == signerAddress,
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  lines:
  - 3286
  - 3288
  has: signerAddress = _signerAddress;
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: eoaonly
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  line: 2882
  has: if (AddressUpgradeable.isContract(msg.sender)) revert("no bots here");
  says: functions with addressVerify, setSignerAddress included, revert for a caller with code
  for:
  - action
- id: unstake
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  line: 3006
  has: if (stakedTokenInfo[tokenIds[i]].staker == msg.sender) {
  says: unstaking checks the caller, not a signature
  for:
  - what
- id: owner
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: owner()(address)
  is: '0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e'
  is: 91
  says: the owner key has sent transactions and is live
  for:
  - justification
- id: signer
  storage: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000139'
  is: '0x0000000000000000000000000f2751db14175474c6852b58766df5a87cf60944'
  says: the stored signer is 0x0f27...0944
  for:
  - what
- id: signercode
  code: '0x0f2751db14175474c6852b58766df5a87cf60944'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: open
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: openStake()(bool)
  is: true
  says: staking is open at the block
  for:
  - what
- id: end
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: stakingEndTime()(uint256)
  is: 1684252800
  says: the reward period ended on 2023-05-16
  for:
  - notes
- id: nftbal
  call: '0x85187e4d4681b06fa62338c54a61304057115a2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  is: 1138
  says: the contract holds 1,138 Gemesis NFTs
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-872b7762, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: ERC721StakingUpgradeableV2 stakeBatch needs an ECDSA voucher from the stored
    signer (no ERC-1271); the live owner can replace it with setSignerAddress from an account with no code or delegation
    (addressVerify). Reader applied the refuter''s objection on the action; refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stakeBatch requires an ECDSA voucher from signerAddress (lines 2903, 2987-2992), openStake is true, owner EOA can call setSignerAddress (3286); unstake needs no signature"
  claims: "d4b679a242f109c86e473412b0944b778bace2044fabe8eae20b92e0540f5b86"
related: []
---

## What happens

This staking contract takes Gemesis NFTs only with a voucher signed by one stored key; staking is open and it holds 1,138 NFTs. If that key's account takes real code, new stakes fail; an EIP-7702 delegation keeps working. Unstaking needs no signature.

## Evidence

- [stakeBatch](https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code) recovers the voucher with ECDSA and requires the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

stakeBatch (lines 2890-2928) builds an EIP-712 NFTStake voucher (token ids, multiplier, caller), recovers it with ECDSAUpgradeable.recover (v, r, s; lines 2985-2992) and requires the result to equal signerAddress (line 2903). It also needs openStake (true at the block) and a merkle proof. _stake is called only from stakeBatch. setSignerAddress (line 3286) is onlyOwner and addressVerify; the owner is an EOA with 91 transactions. The signer in storage slot 313 is 0x0f27...0944, an account without code that has sent no transaction. Unstaking (unstakeBatch, after stakingEndTime of 2023-05-16) and claimRewards check msg.sender directly, with no signature. Rewards stopped accruing at stakingEndTime, but stakeBatch checks only openStake.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verify uses ECDSA only (lines 2985-2992).
- Ruled out: a signature on the exit: unstakeBatch and claimRewards compare msg.sender with stored state (line 3006), so a migrating signer locks nothing.
- Ruled out: every owner and user function has addressVerify, which reverts for any caller with code (line 2882), EIP-7702 delegations included; this is not an EIP-8151 effect, but the owner must call setSignerAddress from an account without code, and stakers whose accounts take code cannot unstake. Upgrades (_authorizeUpgrade) are onlyOwner without that check.
- Ruled out: unused implementation: the proxy is initialized (slot 0 = 1), has an owner and holds 1,138 staked NFTs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
