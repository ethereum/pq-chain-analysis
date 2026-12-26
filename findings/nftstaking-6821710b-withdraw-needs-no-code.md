---
id: nftstaking-6821710b-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their NFTs back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with one already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6821710b0d6e9e10acfd8433ad023f874ed782f1"
  name: "NftStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6821710b0d6e9e10acfd8433ad023f874ed782f1#code
  proxy_of:
  copies: 3
  family: "0x34b5237920937043871dc851202acd5f278f7c781dea0c1ad4b5ae37ba383653"
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 180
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
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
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
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  file: NftStaking.sol
  line: 1228
  has: return account.code.length > 0;
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  file: NftStaking.sol
  line: 1591
  has: function withdraw(uint256[] calldata tokenIds) external whenNotPaused noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  file: NftStaking.sol
  line: 1615
  has: function emergencyWithdraw(uint256[] calldata tokenIds) external noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: owner-tokens
  source: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  file: NftStaking.sol
  line: 1636
  has: function withdrawTokens() external onlyOwner {
  says: the owner's withdrawTokens moves the reward token, not the NFTs
  for:
  - notes
- id: plain
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009'
  from: '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0'
  is: 0x
  says: an account without code can take its NFT back
  for: &id001
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009'
  from: '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0'
  override:
    '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: their-code
  code: '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000188'
  from: '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0xd1941b06000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000188'
  from: '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8'
  override:
    '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xcd60d912655281908ee557ce1add61e983385a03'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  is: 339
  says: the contract holds 339 WorldofDypians NFTs
  for:
  - whose
  - what
  - notes
- id: theirs
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: depositsOf(address)(uint256[])
  args:
  - '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8'
  is:
  - 392
  says: NFT 392 is recorded as that account's
  for:
  - evidence-2
  - notes
- id: owner-stake
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: owner()(address)
  is: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  says: the owner is 0x910090ea, the largest depositor
  for:
  - notes
- id: owner
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: owner()(address)
  args: []
  is: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  says: the owner is 0x910090ea
  for:
  - notes
- id: owner-code
  code: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: paused
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused
  for:
  - notes
- id: expiration
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: expiration()(uint256)
  args: []
  is: 19292594
  says: staking ended at block 19,292,594, so deposits are closed while withdrawals work
  for:
  - notes
- id: lockup
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: LOCKUP_TIME()(uint256)
  args: []
  is: 0
  says: the lock time is zero
  for:
  - notes
- id: nft-token
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: stakingDestinationAddress()(address)
  args: []
  is: '0xcd60d912655281908ee557ce1add61e983385a03'
  says: the staked NFT collection is 0xcd60d912
  for:
  - notes
- id: reward-token
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: erc20Address()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the reward token is WETH
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  is: 120030594785737992
  says: the contract holds 0.120031 WETH
  for:
  - notes
- id: reward-zero
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: calculateReward(address,uint256)(uint256)
  args:
  - '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0'
  - 9
  is: 0
  says: the reward for NFT 9 is zero at the block
  for:
  - notes
- id: plain-withdraw
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0x983d95ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009'
  from: '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0'
  is: 0x
  says: 0x09e62eb7, without code, can take its NFT back through withdraw
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded-withdraw
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  data: '0x983d95ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009'
  from: '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0'
  override:
    '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: withdraw is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: holder-1
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: depositsOf(address)(uint256[])
  args:
  - '0x09e62eb71e29e11a21e1f541750580e45d3ab7e0'
  is:
  - 9
  says: 0x09e62eb7 has NFT 9 staked
  for:
  - notes
- id: holder-2
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: depositsOf(address)(uint256[])
  args:
  - '0x92a76b0c8af74ffbcb7e5917469f68bf5a33fa0f'
  is:
  - 31
  - 30
  - 29
  - 28
  - 27
  - 26
  - 25
  - 24
  - 23
  - 22
  says: 0x92a76b0c has 10 NFTs staked
  for:
  - notes
- id: holder-3
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: depositsOf(address)(uint256[])
  args:
  - '0xb3293a48f0a52efe6413869af90a96f1f528bde8'
  is:
  - 576
  says: 0xb3293a48 has NFT 576 staked
  for:
  - notes
- id: owner-deposits
  call: '0x6821710b0d6e9e10acfd8433ad023f874ed782f1'
  fn: depositsOf(address)(uint256[])
  args:
  - '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  is:
  - 383
  - 382
  - 381
  - 380
  - 379
  - 378
  - 377
  - 376
  - 375
  - 374
  - 373
  - 372
  - 371
  - 370
  - 369
  - 368
  - 367
  - 366
  - 365
  - 364
  - 363
  - 362
  - 361
  - 360
  - 359
  - 358
  - 357
  - 356
  - 355
  - 354
  - 353
  - 352
  - 351
  - 350
  - 349
  - 348
  - 347
  - 346
  - 345
  - 344
  - 343
  - 342
  - 340
  - 339
  - 338
  - 337
  - 336
  - 335
  - 334
  - 333
  - 341
  - 332
  - 331
  - 330
  - 329
  - 328
  - 327
  - 326
  - 325
  - 324
  - 323
  - 322
  - 321
  - 320
  - 319
  - 318
  - 317
  - 316
  - 315
  - 314
  - 313
  - 312
  - 311
  - 310
  - 309
  - 308
  - 307
  - 306
  - 305
  - 304
  - 303
  - 302
  - 301
  - 300
  - 299
  - 298
  - 297
  - 296
  - 295
  - 294
  - 293
  - 292
  - 291
  - 290
  - 289
  - 288
  - 287
  - 286
  - 285
  - 284
  - 283
  - 282
  - 281
  - 280
  - 279
  - 278
  - 277
  - 276
  - 275
  - 274
  - 273
  - 272
  - 271
  - 270
  - 269
  - 268
  - 267
  - 266
  - 265
  - 264
  - 263
  - 262
  - 261
  - 260
  - 259
  - 258
  - 257
  - 256
  - 255
  - 254
  - 253
  - 252
  - 251
  - 250
  - 249
  - 248
  - 247
  - 246
  - 245
  - 244
  - 243
  - 242
  - 241
  - 240
  - 239
  - 238
  - 237
  - 236
  - 235
  - 234
  - 2
  - 6
  - 5
  - 3
  - 4
  - 7
  - 8
  - 34
  - 35
  - 39
  - 38
  - 37
  - 36
  - 40
  - 41
  - 42
  - 43
  - 47
  - 46
  - 45
  - 44
  - 48
  - 49
  - 50
  - 51
  - 55
  - 54
  - 53
  - 87
  - 56
  - 57
  - 58
  - 59
  - 63
  - 62
  - 61
  - 60
  - 64
  - 65
  - 66
  - 67
  - 71
  - 70
  - 69
  - 68
  - 72
  - 73
  - 74
  - 75
  - 79
  - 233
  - 232
  - 231
  - 230
  - 229
  - 228
  - 227
  - 226
  - 225
  - 224
  - 223
  - 222
  - 221
  - 220
  - 219
  - 218
  - 217
  - 216
  - 215
  - 214
  - 213
  - 212
  - 211
  - 210
  - 209
  - 208
  - 207
  - 206
  - 205
  - 204
  - 203
  - 202
  - 201
  - 200
  - 199
  - 198
  - 197
  - 196
  - 195
  - 194
  - 193
  - 192
  - 191
  - 190
  - 189
  - 188
  - 187
  - 186
  - 184
  - 185
  - 183
  - 182
  - 181
  - 180
  - 179
  - 178
  - 177
  - 176
  - 175
  - 174
  - 173
  - 172
  - 171
  - 170
  - 169
  - 168
  - 166
  - 167
  - 165
  - 164
  - 160
  - 161
  - 162
  - 163
  - 159
  - 158
  - 157
  - 156
  - 155
  - 154
  - 153
  - 152
  - 151
  - 150
  - 149
  - 148
  - 147
  - 146
  - 145
  - 144
  - 143
  - 142
  - 141
  - 140
  - 139
  - 138
  - 137
  - 136
  - 135
  - 134
  - 133
  - 132
  - 131
  - 130
  - 129
  - 128
  - 127
  - 126
  - 122
  - 123
  - 124
  - 125
  - 99
  - 100
  - 101
  - 98
  - 102
  - 80
  - 78
  - 77
  - 76
  - 81
  - 82
  - 83
  - 84
  - 88
  says: the owner has 326 NFTs staked
  for:
  - notes
  - evidence-2
- id: head-code
  code: '0xe42c37f8f382fe2f2e042b518c5e72d3247100e8'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, pause, expiration and lock, the deposit lists and the zero reward re-run at the block; the withdraw-reverts claim corrected."
  claims: "7da8ea70b0ee0b10a234c51de9d60a31e3c6ac5c739649a437bd5d9e8ed84cce"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, pause, expiration and lock, the deposit lists and the zero reward re-run at the block; the withdraw-reverts claim corrected."
  claims: "293dbb842d577bb7308bb55a284363cafd921079a75609a74b0510845acf1e99"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "eb9e7d66e33c60f51ae0b67e06ebb19aa968603e0099022515e19da48c6e885f"
related: []
---

## What happens

NftStaking holds 339 WorldofDypians NFTs for 5 accounts and gives an NFT back only to the account that staked it. That call refuses an account that has code. One account with a staked NFT already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x6821710b0d6e9e10acfd8433ad023f874ed782f1#code) refuse a caller that has code. No other function returns an NFT to its owner.
- [An account](https://etherscan.io/address/0xe42c37f8f382fe2f2e042b518c5e72d3247100e8) with a staked NFT already has code, a delegation. Its emergencyWithdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and send the NFT only to the caller. The owner's withdrawTokens moves the reward token, not the NFTs, and no function lets anyone else return them. withdraw also pays rewards; the reward for 0x09e62eb7's NFT is zero at the block, so withdraw and emergencyWithdraw both work.

At the block, 5 accounts have 339 NFTs staked, 326 of them the owner's (0x910090ea). One of the five has code, an EIP-7702 delegation. It can clear the delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x09e62eb7, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, pause, expiration, deposit lists and withdraw added; the withdraw-reverts claim corrected.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 5 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xe42c37f8f382fe2f2e042b518c5e72d3247100e8.
