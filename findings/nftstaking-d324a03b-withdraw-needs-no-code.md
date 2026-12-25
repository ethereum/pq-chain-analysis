---
id: nftstaking-d324a03b-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their CAWS and WOD NFTs back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a staker moves its account to code; then the only calls that return its NFTs refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd324a03bf17eee8d34a8843d094a76ff8f561e38"
  name: "NftStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd324a03bf17eee8d34a8843d094a76ff8f561e38#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 184
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  file: NftStaking.sol
  line: 1446
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  file: NftStaking.sol
  line: 1228
  has: return account.code.length > 0;
  says: isContract reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  file: NftStaking.sol
  line: 1616
  has: function withdraw(uint256[] calldata tokenIds, uint256[] calldata tokenIdsWoD) external whenNotPaused noContractsAllowed nonReentrant() {
  says: withdraw is one exit; it carries noContractsAllowed
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  file: NftStaking.sol
  line: 1653
  has: function emergencyWithdraw(uint256[] calldata tokenIds, uint256[] calldata tokenIdsWoD) external noContractsAllowed nonReentrant() {
  says: emergencyWithdraw is the other exit; it carries noContractsAllowed
  for:
  - what
  - evidence-1
- id: stake
  call: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  fn: depositsOf(address)(uint256[])
  args:
  - '0xe0d7030a317bc24ca8fcbd6e2e07a3eee40f8959'
  is:
  - 1949
  - 1948
  - 1947
  - 1946
  - 1945
  - 1944
  - 1943
  - 1942
  - 1941
  - 1940
  - 1939
  - 1938
  - 1937
  - 1936
  - 1935
  says: 0xe0d7030a has 15 CAWS tokens staked
  for:
  - evidence-2
  - notes
- id: plain
  call: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  data: '0x12a0715a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000079d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000274'
  from: '0xe0d7030a317bc24ca8fcbd6e2e07a3eee40f8959'
  is: 0x
  says: a staker without code can take a CAWS and a WOD token back
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  data: '0x12a0715a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000079d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000274'
  from: '0xe0d7030a317bc24ca8fcbd6e2e07a3eee40f8959'
  override:
    '0xe0d7030a317bc24ca8fcbd6e2e07a3eee40f8959':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xd06cf9e1189feab09c844c597abc3767bc12608c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  is: 23
  says: the contract holds 23 CAWS tokens
  for:
  - evidence-2
  - whose
  - notes
- id: held-wod
  call: '0xcd60d912655281908ee557ce1add61e983385a03'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  is: 23
  says: the contract holds 23 WOD tokens
  for:
  - evidence-2
  - whose
  - notes
- id: stake-wod
  call: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  fn: 'depositsOfWoD(address)(uint256[])'
  args:
  - '0xe0d7030a317bc24ca8fcbd6e2e07a3eee40f8959'
  is:
  - 628
  - 627
  - 626
  - 625
  - 624
  - 623
  - 622
  - 621
  - 620
  - 619
  - 618
  - 617
  - 616
  - 615
  - 614
  says: '0xe0d7030a has 15 WOD tokens staked'
  for:
  - evidence-2
  - notes
- id: withdraw-fails
  call: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  data: '0x81c197ed000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000079d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000274'
  from: '0xe0d7030a317bc24ca8fcbd6e2e07a3eee40f8959'
  reverts: true
  says: 'withdraw reverts for 0xe0d7030a while its reward is unpaid'
  for:
  - notes
- id: withdraw-reward
  source: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  file: 'NftStaking.sol'
  line: 1578
  has: 'require(IERC20(erc20Address).transfer(msg.sender, reward), "Could not transfer Reward Token!");'
  says: 'withdraw pays the reward token in updateAccount'
  for:
  - notes
- id: owner-reward
  source: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  file: 'NftStaking.sol'
  line: 1687
  has: 'function withdrawTokens() external onlyOwner {'
  says: 'the owner can withdraw only the reward token, not staked NFTs'
  for:
  - notes
- id: owner-reward-token
  source: '0xd324a03bf17eee8d34a8843d094a76ff8f561e38'
  file: 'NftStaking.sol'
  line: 1688
  has: 'uint256 tokenSupply = IERC20(erc20Address).balanceOf(address(this));'
  says: 'withdrawTokens moves the reward token only'
  for:
  - notes
- id: holder-1
  code: '0xe0d7030a317bc24ca8fcbd6e2e07a3eee40f8959'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-2
  code: '0x65c3d0f9438644945df5bf321c9f0fcf333302b8'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-3
  code: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-4
  code: '0x0048869eb21f9d5a9a9fd11db907894526ca77c0'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-5
  code: '0x43a5737914574d10a9e6628d890f3a5b5c9c5e6b'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-6
  code: '0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-7
  code: '0xadd785b5127235bdc2309ce370fbd02107f59849'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and emergencyWithdraw carry noContractsAllowed reading account.code.length, pay only the caller, and revert with 'No Contracts Allowed!' once the caller has code; a no-code staker takes a CAWS and a WOD token back today. The pool holds 23 CAWS and 23 WOD tokens for 7 stakers with no code, 0xe0d7030a has 15 of each staked, and the owner's withdrawTokens moves only the reward token. No other card covers this address."
  claims: "e277c655c35d045c71c5e806ca7f7972df09c9fbac6667510fb6580f3dc70867"
related: []
---

## What happens

This pool keeps pairs of CAWS and WOD NFTs that users stake and gives them back only to the staker itself. The calls that do so refuse an account that has code. A staker whose account moves to code can no longer get its NFTs back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xd324a03bf17eee8d34a8843d094a76ff8f561e38#code) refuse any caller that has code. No other function returns a staked NFT.
- [The contract](https://etherscan.io/address/0xd324a03bf17eee8d34a8843d094a76ff8f561e38#code) holds 23 CAWS and 23 WOD tokens. 0xe0d7030a has 15 of each staked and can take them out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry noContractsAllowed, which reads the caller's code size, and pay only the caller. The owner can take out the reward token (withdrawTokens) but has no function that moves a staked NFT.

At the block, 7 accounts have 23 CAWS and 23 WOD tokens staked; none of them has code. withdraw also pays rewards and fails for three of the four stakers tried; emergencyWithdraw, which gives rewards up, works for all four. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xe0d7030a, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; none has code at 26,699,774.
