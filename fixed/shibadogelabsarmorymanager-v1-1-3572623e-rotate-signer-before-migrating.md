---
id: shibadogelabsarmorymanager-v1-1-3572623e-rotate-signer-before-migrating
format: 2
title: Armory sale signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Sales stop only if the signer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  name: ShibaDogeLabsArmoryManager_V1_1
  code: verified
  code_url: https://etherscan.io/address/0x8e427666f69ce2fee759525938c6dc884bca5c31#code
  proxy_of: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  copies: 2
  family: 9059094a5f4de1b0e20d82e3ea0ae999
  upgradeable: 'yes'
  admin: '0x2ff9e5170c6b4146f6bab3b416e56817a34b556c'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSignerAddress before the signer key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  line: 316
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: the quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  lines:
  - 317
  - 318
  has: receivedAddress == signerAddress);
  says: the recovered address must equal the stored signerAddress; there is no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  lines:
  - 221
  - 230
  has: '"Signature Invalid"'
  says: batchPurchaseCampaigns reverts unless the signature check passes
  for:
  - what
- id: mint
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  line: 199
  has: SHIBADOGEARMY.armoryMint(campaign.eftID, numBuy, msg.sender, data);
  says: a purchase mints the campaign's items to the buyer
  for:
  - what
- id: signer
  storage: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  slot: 203
  is: '0x0000000000000000000000005abef98fdd9a83b1c8c90224f86673959c19c701'
  says: the stored signerAddress is 0x5abef98f...c701
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x5abef98fdd9a83b1c8c90224f86673959c19c701'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: rotate
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  lines:
  - 327
  - 330
  has: signerAddress = newSigner;
  says: updateSignerAddress, onlyOwner, replaces the signer key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: owner()(address)
  is: '0x1b3324b415464b861c004d51872869a4483474e6'
  says: the owner is 0x1b3324b4...74e6
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x1b3324b415464b861c004d51872869a4483474e6'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x1b3324b415464b861c004d51872869a4483474e6'
  min: 765
  says: the owner key has sent transactions
  for:
  - notes
- id: window
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  lines:
  - 187
  - 189
  has: require(campaign.endTime > block.timestamp, "Campaign ended");
  says: a purchase needs an enabled campaign within its start and end time
  for:
  - what
- id: edit
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  lines:
  - 137
  - 163
  has: function editArmoryCampaign(
  says: the owner can rewrite a campaign's times, supply and enabled flag
  for:
  - what
- id: edit-owner
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  line: 147
  has: ) external onlyOwner {
  says: editArmoryCampaign is owner-only
  for:
  - what
- id: count
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: numCampaigns()(uint256)
  is: 73
  says: 73 campaigns exist
  for:
  - what
- id: tokens
  call: '0x6adb2e268de2aa1abf6578e4a8119b960e02928f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3572623ee637f029c69e09b320f23c630c8a8120'
  is: '527782068388336258858194012198'
  says: the proxy holds ShibDoge tokens paid by buyers (unpriced)
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3572623ee637f029c69e09b320f23c630c8a8120'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: proceeds
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  lines:
  - 250
  - 253
  has: SHIBADOGETOKEN.transferFrom(msg.sender, address(this), cost)
  says: token payments for purchases stay in the contract
  for:
  - whose
- id: sweep
  source: '0x8e427666f69ce2fee759525938c6dc884bca5c31'
  file: contracts/ArmoryManager.sol
  lines:
  - 343
  - 347
  has: function withdrawTokens() external onlyOwner {
  says: the owner can withdraw the ShibDoge tokens without any signature
  for:
  - whose
- id: camp0
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 0
  is:
  - 4194330
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 183
  says: campaign 0 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp1
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 1
  is:
  - 10485766
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 60
  says: campaign 1 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp2
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 2
  is:
  - 10485768
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 104
  says: campaign 2 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp3
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 3
  is:
  - 10485771
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 60
  says: campaign 3 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp4
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 4
  is:
  - 10485776
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 16
  says: campaign 4 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp5
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 5
  is:
  - 10485781
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 104
  says: campaign 5 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp6
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 6
  is:
  - 1048584
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 49
  says: campaign 6 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp7
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 7
  is:
  - 1048588
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 29
  says: campaign 7 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp8
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 8
  is:
  - 1048592
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 24
  says: campaign 8 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp9
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 9
  is:
  - 1048598
  - 500
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690830000
  - 1690916400
  - true
  - 23
  says: campaign 9 ended at timestamp 1690916400 (August 2023), before the block
  for:
  - what
- id: camp10
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 10
  is:
  - 10485767
  - 20
  - 1
  - 270000000000000000
  - 12700000000000000000000000000
  - 1690835094
  - 1690851600
  - true
  - 9
  says: campaign 10 ended at timestamp 1690851600 (August 2023), before the block
  for:
  - what
- id: camp11
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 11
  is:
  - 11534339
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 24
  says: campaign 11 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp12
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 12
  is:
  - 2097156
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 54
  says: campaign 12 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp13
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 13
  is:
  - 2097162
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 40
  says: campaign 13 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp14
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 14
  is:
  - 2097168
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 35
  says: campaign 14 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp15
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 15
  is:
  - 3145730
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 20
  says: campaign 15 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp16
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 16
  is:
  - 3145732
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 25
  says: campaign 16 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp17
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 17
  is:
  - 3145734
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 24
  says: campaign 17 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp18
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 18
  is:
  - 4194318
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 31
  says: campaign 18 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp19
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 19
  is:
  - 4194320
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 23
  says: campaign 19 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp20
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 20
  is:
  - 4194322
  - 125
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1690916400
  - 1691002800
  - true
  - 33
  says: campaign 20 ended at timestamp 1691002800 (August 2023), before the block
  for:
  - what
- id: camp21
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 21
  is:
  - 4194324
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 17
  says: campaign 21 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp22
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 22
  is:
  - 4194330
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - false
  - 0
  says: campaign 22 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp23
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 23
  is:
  - 4194332
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 38
  says: campaign 23 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp24
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 24
  is:
  - 4194334
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 19
  says: campaign 24 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp25
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 25
  is:
  - 5242884
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 13
  says: campaign 25 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp26
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 26
  is:
  - 5242899
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 13
  says: campaign 26 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp27
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 27
  is:
  - 5242900
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 17
  says: campaign 27 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp28
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 28
  is:
  - 5242901
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 12
  says: campaign 28 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp29
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 29
  is:
  - 6291462
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 13
  says: campaign 29 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp30
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 30
  is:
  - 6291471
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 11
  says: campaign 30 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp31
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 31
  is:
  - 6291474
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691002800
  - 1691089200
  - true
  - 8
  says: campaign 31 ended at timestamp 1691089200 (August 2023), before the block
  for:
  - what
- id: camp32
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 32
  is:
  - 6291474
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - false
  - 0
  says: campaign 32 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp33
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 33
  is:
  - 6291477
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 17
  says: campaign 33 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp34
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 34
  is:
  - 6291480
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 11
  says: campaign 34 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp35
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 35
  is:
  - 7340034
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 10
  says: campaign 35 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp36
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 36
  is:
  - 7340038
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 11
  says: campaign 36 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp37
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 37
  is:
  - 7340042
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 7
  says: campaign 37 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp38
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 38
  is:
  - 7340049
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 6
  says: campaign 38 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp39
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 39
  is:
  - 8388615
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 42
  says: campaign 39 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp40
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 40
  is:
  - 8388619
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 16
  says: campaign 40 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp41
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 41
  is:
  - 8388620
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 19
  says: campaign 41 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp42
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 42
  is:
  - 8388626
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691089200
  - 1691175600
  - true
  - 17
  says: campaign 42 ended at timestamp 1691175600 (August 2023), before the block
  for:
  - what
- id: camp43
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 43
  is:
  - 9437195
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691175600
  - 1691262000
  - true
  - 57
  says: campaign 43 ended at timestamp 1691262000 (August 2023), before the block
  for:
  - what
- id: camp44
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 44
  is:
  - 9437196
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691175600
  - 1691262000
  - true
  - 50
  says: campaign 44 ended at timestamp 1691262000 (August 2023), before the block
  for:
  - what
- id: camp45
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 45
  is:
  - 9437197
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691175600
  - 1691262000
  - true
  - 51
  says: campaign 45 ended at timestamp 1691262000 (August 2023), before the block
  for:
  - what
- id: camp46
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 46
  is:
  - 9437198
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691175600
  - 1691262000
  - true
  - 48
  says: campaign 46 ended at timestamp 1691262000 (August 2023), before the block
  for:
  - what
- id: camp47
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 47
  is:
  - 9437199
  - 100
  - 1
  - 5500000000000000
  - 210000000000000000000000000
  - 1691175600
  - 1691262000
  - true
  - 55
  says: campaign 47 ended at timestamp 1691262000 (August 2023), before the block
  for:
  - what
- id: camp48
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 48
  is:
  - 10485772
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691434800
  - 1691521200
  - true
  - 8
  says: campaign 48 ended at timestamp 1691521200 (August 2023), before the block
  for:
  - what
- id: camp49
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 49
  is:
  - 4194308
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691434800
  - 1691521200
  - true
  - 11
  says: campaign 49 ended at timestamp 1691521200 (August 2023), before the block
  for:
  - what
- id: camp50
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 50
  is:
  - 9437202
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691434800
  - 1691521200
  - true
  - 4
  says: campaign 50 ended at timestamp 1691521200 (August 2023), before the block
  for:
  - what
- id: camp51
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 51
  is:
  - 3145731
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691434800
  - 1691521200
  - true
  - 8
  says: campaign 51 ended at timestamp 1691521200 (August 2023), before the block
  for:
  - what
- id: camp52
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 52
  is:
  - 3145735
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691434800
  - 1691521200
  - true
  - 4
  says: campaign 52 ended at timestamp 1691521200 (August 2023), before the block
  for:
  - what
- id: camp53
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 53
  is:
  - 10485774
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691521200
  - 1691607600
  - true
  - 6
  says: campaign 53 ended at timestamp 1691607600 (August 2023), before the block
  for:
  - what
- id: camp54
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 54
  is:
  - 1048583
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691521200
  - 1691607600
  - true
  - 5
  says: campaign 54 ended at timestamp 1691607600 (August 2023), before the block
  for:
  - what
- id: camp55
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 55
  is:
  - 2097166
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691521200
  - 1691607600
  - true
  - 4
  says: campaign 55 ended at timestamp 1691607600 (August 2023), before the block
  for:
  - what
- id: camp56
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 56
  is:
  - 8388612
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691521200
  - 1691607600
  - true
  - 4
  says: campaign 56 ended at timestamp 1691607600 (August 2023), before the block
  for:
  - what
- id: camp57
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 57
  is:
  - 4194311
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691521200
  - 1691607600
  - true
  - 4
  says: campaign 57 ended at timestamp 1691607600 (August 2023), before the block
  for:
  - what
- id: camp58
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 58
  is:
  - 1048589
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691607600
  - 1691694000
  - true
  - 4
  says: campaign 58 ended at timestamp 1691694000 (August 2023), before the block
  for:
  - what
- id: camp59
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 59
  is:
  - 11534343
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691607600
  - 1691694000
  - true
  - 7
  says: campaign 59 ended at timestamp 1691694000 (August 2023), before the block
  for:
  - what
- id: camp60
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 60
  is:
  - 4194314
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691607600
  - 1691694000
  - true
  - 6
  says: campaign 60 ended at timestamp 1691694000 (August 2023), before the block
  for:
  - what
- id: camp61
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 61
  is:
  - 2097164
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691607600
  - 1691694000
  - true
  - 4
  says: campaign 61 ended at timestamp 1691694000 (August 2023), before the block
  for:
  - what
- id: camp62
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 62
  is:
  - 10485782
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691607600
  - 1691694000
  - true
  - 14
  says: campaign 62 ended at timestamp 1691694000 (August 2023), before the block
  for:
  - what
- id: camp63
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 63
  is:
  - 5242889
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691694000
  - 1691780400
  - true
  - 2
  says: campaign 63 ended at timestamp 1691780400 (August 2023), before the block
  for:
  - what
- id: camp64
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 64
  is:
  - 6291476
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691694000
  - 1691780400
  - true
  - 5
  says: campaign 64 ended at timestamp 1691780400 (August 2023), before the block
  for:
  - what
- id: camp65
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 65
  is:
  - 7340046
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691694000
  - 1691780400
  - true
  - 4
  says: campaign 65 ended at timestamp 1691780400 (August 2023), before the block
  for:
  - what
- id: camp66
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 66
  is:
  - 8388623
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691694000
  - 1691780400
  - true
  - 4
  says: campaign 66 ended at timestamp 1691780400 (August 2023), before the block
  for:
  - what
- id: camp67
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 67
  is:
  - 4194313
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691694000
  - 1691780400
  - true
  - 9
  says: campaign 67 ended at timestamp 1691780400 (August 2023), before the block
  for:
  - what
- id: camp68
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 68
  is:
  - 1048590
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691780400
  - 1691866800
  - true
  - 3
  says: campaign 68 ended at timestamp 1691866800 (August 2023), before the block
  for:
  - what
- id: camp69
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 69
  is:
  - 4194325
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691780400
  - 1691866800
  - true
  - 10
  says: campaign 69 ended at timestamp 1691866800 (August 2023), before the block
  for:
  - what
- id: camp70
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 70
  is:
  - 5242894
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691780400
  - 1691866800
  - true
  - 2
  says: campaign 70 ended at timestamp 1691866800 (August 2023), before the block
  for:
  - what
- id: camp71
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 71
  is:
  - 9437203
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691780400
  - 1691866800
  - true
  - 7
  says: campaign 71 ended at timestamp 1691866800 (August 2023), before the block
  for:
  - what
- id: camp72
  call: '0x3572623ee637f029c69e09b320f23c630c8a8120'
  fn: armoryCampaigns(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256)
  args:
  - 72
  is:
  - 8388624
  - 50
  - 1
  - 55000000000000000
  - 2600000000000000000000000000
  - 1691780400
  - 1691866800
  - true
  - 4
  says: campaign 72 ended at timestamp 1691866800 (August 2023), before the block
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
- who: r-3572623e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ShibaDogeLabs ArmoryManager proxy: purchases need a quote signed by one stored ECDSA signer key
    (no ERC-1271 path); the owner, an account without code, can replace it with updateSignerAddress. A migration
    notice: LOW re-rated INFORMATIONAL, impact liveness, as the rubric gives a break that needs the key holder to
    migrate. All 73 campaigns have ended; the owner can reopen them, so the path is dormant, not closed, and the
    card says so. Holdings are unpriced ShibDoge sale proceeds (operator). The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: ECDSA.recover must equal stored signerAddress (ArmoryManager.sol:316-318, no ERC-1271); owner-only updateSignerAddress (327-330); campaigns ended but editArmoryCampaign (owner) reopens, so dormant, not closed."
  claims: "e7f1a72f28bb19532bc3c775750f034612c97745d8b841d6ad3e3bfb77b72bbd"
related: []
---

## What happens

This sale contract mints items only against a purchase quote signed by one stored signer key, checked with ECDSA. If that key's account takes real code, every purchase is refused; an EIP-7702 delegation keeps working. All 73 campaigns have ended; the owner can open them again.

## Evidence

- [_signatureValidation](https://etherscan.io/address/0x8e427666f69ce2fee759525938c6dc884bca5c31#code) recovers the quote's signer with ECDSA and accepts it only if it equals the stored signer address.
- [updateSignerAddress](https://etherscan.io/address/0x8e427666f69ce2fee759525938c6dc884bca5c31#code) lets the owner, an account without code, replace the signer key.

## Reviewer notes

### Mechanism

batchPurchaseCampaigns (lines 212-261) requires batchSignature, which hashes the buyer, campaigns, amounts, discount and validUntil and calls _signatureValidation (lines 310-319): ECDSA.recover of the eth-signed hash must equal signerAddress (slot 203, 0x5abef98f...c701, no code, nonce 0). Each campaign then mints through ShibaDogeArmy.armoryMint to the buyer; payment is ETH or ShibDoge tokens kept by the contract. updateSignerAddress (lines 327-330, onlyOwner) replaces the key; the owner 0x1b3324b4...74e6 is an EOA with 765+ transactions and also owns the ProxyAdmin. All 73 campaigns ended between 2023-08-01 and 2023-08-12; editArmoryCampaign (owner) can reset their times, so the signed path is dormant, not closed. The proxy holds about 5.3e20 ShibDoge (unpriced) and no ETH; withdrawTokens and withdrawEth let the owner take them out without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _signatureValidation has none (lines 310-319).
- Ruled out: a closed path: every campaign's end time has passed, but the live owner can reopen campaigns with editArmoryCampaign.
- Ruled out: a pause: Pausable is inherited but no function uses whenNotPaused, and paused() is false.
- Ruled out: funds locked: owner-only withdrawEth and withdrawTokens move what the contract holds without the signer.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which calls the precompile with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
