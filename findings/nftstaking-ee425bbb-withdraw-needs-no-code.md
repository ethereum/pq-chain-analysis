---
id: nftstaking-ee425bbb-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their CAWS NFTs back'
status: confirmed
severity: INFORMATIONAL
justification: 'The calls that return a staked NFT refuse an account with code; some accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a"
  name: "NftStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 3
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
  source: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  file: NftStaking.sol
  line: 1445
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  file: NftStaking.sol
  line: 1228
  has: return account.code.length > 0;
  says: isContract reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  file: NftStaking.sol
  line: 1588
  has: function withdraw(uint256[] calldata tokenIds)
  says: withdraw, whose modifiers include noContractsAllowed
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  file: NftStaking.sol
  line: 1612
  has: function emergencyWithdraw(uint256[] calldata tokenIds) external noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: plain
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000943'
  from: '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d'
  is: 0x
  says: a staker without code can take a token back
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000943'
  from: '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d'
  override:
    '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x07ebeb4187493edbf794ea1816d14765cdc318e8'
  is: delegation
  says: a staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-stake
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  fn: depositsOf(address)(uint256[])
  args:
  - '0x07ebeb4187493edbf794ea1816d14765cdc318e8'
  is:
  - 1962
  - 1570
  - 1363
  - 1387
  - 1388
  - 57
  - 4885
  - 4886
  - 4887
  - 4888
  - 4889
  - 6534
  - 7841
  - 7840
  - 7839
  - 7922
  - 8067
  - 8068
  - 8975
  - 8974
  - 4260
  - 9817
  - 9820
  - 9866
  - 9867
  - 9920
  - 9921
  - 684
  - 1399
  says: 0x07ebeb41 has 29 tokens staked
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0xd1941b060000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000007aa'
  from: '0x07ebeb4187493edbf794ea1816d14765cdc318e8'
  reverts_with: No Contracts Allowed!
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0xd1941b060000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000007aa'
  from: '0x07ebeb4187493edbf794ea1816d14765cdc318e8'
  override:
    '0x07ebeb4187493edbf794ea1816d14765cdc318e8':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xd06cf9e1189feab09c844c597abc3767bc12608c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  is: 233
  says: the contract holds 233 CAWS tokens
  for:
  - whose
  - notes
- id: no-upgradeto
  selector: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  fn: upgrade(address,address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: no-impl-slot
  storage: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: f4-in-data
  bytecode: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  has: '00fdfea2646970667358221220cc81ebf4329f02385aa11b4e69988fc812a1e5'
  says: the metadata's IPFS hash holds the 0xf4 byte the scaffold read as a DELEGATECALL
  for:
  - upgradeable
  - notes

- id: head-code
  code: '0x07ebeb4187493edbf794ea1816d14765cdc318e8'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
- id: withdraw-short
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0x983d95ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000943'
  from: '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d'
  reverts: true
  says: 'withdraw of one NFT reverts today for 0x03ee3efc, which has no code'
  for:
  - notes
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  is: 1819299551182178
  says: 'the pool holds 0.00181930 WETH, the reward token'
  for:
  - notes
- id: withdraw-funded
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0x983d95ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000943'
  from: '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x7c8c34d92eaea045cef6affc3d62ddbfa70b833a47b263dd719fc1035e3f0123': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  is: 0x
  says: 'with 1,000 WETH in the pool, the same withdraw goes through'
  for:
  - notes
- id: withdraw-funded-coded
  call: '0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a'
  data: '0x983d95ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000943'
  from: '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x7c8c34d92eaea045cef6affc3d62ddbfa70b833a47b263dd719fc1035e3f0123': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
    '0x03ee3efcc86ed67862924ffa904e27fdb3081e6d':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: 'with that WETH, withdraw still refuses the account once it has code'
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the delegated staker's refusal and the 233 CAWS NFTs held re-run at the block; no other function returns a staked NFT."
  claims: "78fc4868fa7fcfa7c9b03bf73a55d78dc0bc3fd0ab6087e08f42813f48605363"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "8ae2981df519df92ef7c3b3f7ba8d0904351e3ed9bbe2070d3eea852006b6fba"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Read from the brief: every check reads as stated at the block. withdraw reverts for lack of WETH, pays once WETH is added, and refuses the staker once it has code. The rest of the card is unchanged."
  claims: "a72951dbd32866f42cf7c33e744a24a23edc5bf7f5cd00b01b8b0046dd226bfd"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 21 checks and the header facts re-ran ok at the card's block. The 12-23 correction since its last outside confirmation adds checks that show what the exit does today for an account with no code (it reverts only for lack of funds, or the other payout refuses code too), and the account census is History. Only the holder who moves its account to code loses, so INFORMATIONAL holds."
  claims: "a72951dbd32866f42cf7c33e744a24a23edc5bf7f5cd00b01b8b0046dd226bfd"
related: []
---

## What happens

This pool keeps CAWS NFTs that users stake and gives them back only to the staker itself. The calls that do so refuse an account that has code. A staker whose account moves to code can no longer get its NFTs back. Some stakers' accounts already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xee425bbbec5e9bf4a59a1c19efff522ad8b7a47a#code) refuse a caller that has code. No other function returns a staked NFT.
- [A staker](https://etherscan.io/address/0x07ebeb4187493edbf794ea1816d14765cdc318e8) with 29 NFTs in the pool already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry noContractsAllowed, which reads the caller's code size, and pay only the caller. The owner has no function that moves a staked NFT.

At the block, 108 accounts have 233 NFTs staked, and 8 of those accounts have code, with 40 NFTs. The pool holds 233. withdraw also pays rewards in WETH and reverts today because the pool holds only 0.00181930 WETH. Anyone can send it WETH; with enough of it, withdraw pays an account without code. emergencyWithdraw, which gives the rewards up, works today. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 8 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata's IPFS hash, not in code. The code has no upgrade selector, and the EIP-1967 implementation slot is empty.
- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x03ee3efc, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code. 0x07ebeb41 is refused as it is.
- Every account that ever sent the contract a transaction was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-23: #4825: withdraw was replayed with WETH in the pool: it is short of WETH, not broken; two sentences and four checks added.
- 2026-12-24: #5097: at 26,690,000, 108 accounts; at 26,699,774, 8 have EIP-7702 delegations: 0x07ebeb4187493edbf794ea1816d14765cdc318e8, 0x1098c4ae9a143f539f829d320eaa8189a15ce4d2, 0x365890450a328280bdaaf39967ee62fd465ece54, 0x69b2af334f3b377efb88a3fc97c789f7c62370dc, 0x6d31ddc5fba308b3f4678c5e377ae10dfec8c5e1, 0x8be38e600695c0760890686a2fc7aeca52175f5f, 0xb401953a18b321f7f6aec1229909997518404ddb, 0xf4f7f1bd0905efe61382de895ec3c1ed321b995b.
