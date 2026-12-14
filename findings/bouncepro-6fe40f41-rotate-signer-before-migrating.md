---
id: bouncepro-6fe40f41-rotate-signer-before-migrating
format: 2
title: Bounce pool KYC sign-ups by signature stop when the signer's account takes code
status: candidate
severity: INFORMATIONAL
justification: Signed self-registration stops when the signer's account takes real code; the governor can set a
  new key at any time.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  name: BouncePro
  project: bounce-finance
  code: bytecode
  code_url: https://etherscan.io/address/0x6fe40f415448d930166f9110d3bbe2146383bc66#code
  proxy_of: '0x4ceb65c4f5b70d2afef97ffdd6c3bc1337f64697'
  copies: 1
  upgradeable: 'yes'
  admin: '0x94ace08a344efa23ac118aa94a66a8d699e8a1a1'
value:
  usd: 2280
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Set a fresh KYC signer with setKycSigner when the account takes code; approved creators can also add addresses
  directly.
evidence_level: bytecode
checks:
- id: poolcount
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: getPoolCount()(uint256)
  is: 19
  says: nineteen pools are registered in this contract
  for:
  - what
- id: pool0
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '0'
  is:
  - 11
  - '0x14Fe1c6ADb626A8235b079d4ff66C6b0a3a2E68a'
  - '0x273A509D52D7d23E9987f65331C5f606921CeB43'
  - 0
  - 30000000000000000000
  - 6000000000000000
  - 1612413540
  - 1612420740
  - 900
  - true
  - true
  says: pool 0 required buyers on its KYC list and its buying closed on 4 February 2021
  for:
  - what
- id: pool1
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '1'
  is:
  - 12
  - '0xf71708C59be7e32B9FF2aa174F07311869C6bf0c'
  - '0xAd4f86a25bbc20FfB751f2FAC312A0B4d8F88c64'
  - 0
  - 1000000000000000000000000
  - 31250000000000000000
  - 1612531800
  - 1612535400
  - 3000
  - true
  - true
  says: pool 1 required buyers on its KYC list and its buying closed on 5 February 2021
  for:
  - what
- id: pool2
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '2'
  is:
  - 44
  - '0x843f54fBf268Dabe93F16E366433E16204944b1a'
  - '0x7DEE45dff03ec7137979586cA20a2F4917BAC9Fa'
  - 0
  - 17500000000000000000000
  - 30434782608695652352
  - 1614607200
  - 1614693600
  - 2580
  - true
  - false
  says: pool 2 did not require the KYC list and its buying closed on 2 March 2021
  for:
  - what
- id: pool3
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '3'
  is:
  - 44
  - '0x843f54fBf268Dabe93F16E366433E16204944b1a'
  - '0x7DEE45dff03ec7137979586cA20a2F4917BAC9Fa'
  - 0
  - 2500000000000000000000
  - 4385964912280701952
  - 1614607200
  - 1614693600
  - 2580
  - false
  - false
  says: pool 3 did not require the KYC list and its buying closed on 2 March 2021
  for:
  - what
- id: pool4
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '4'
  is:
  - 98
  - '0x1DB2bD3f3a1907275503fbeD5c78a2D6ecFc9986'
  - '0xbc4171f45EF0EF66E76F979dF021a34B46DCc81d'
  - 1248875146012964071876423320777688075155124985543
  - 500000000000000000000
  - 5000000000
  - 1616392800
  - 1616457600
  - 172800
  - false
  - false
  says: pool 4 did not require the KYC list and its buying closed on 23 March 2021
  for:
  - what
- id: pool5
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '5'
  is:
  - 98
  - '0x1DB2bD3f3a1907275503fbeD5c78a2D6ecFc9986'
  - '0xbc4171f45EF0EF66E76F979dF021a34B46DCc81d'
  - 1248875146012964071876423320777688075155124985543
  - 2500000000000000000000
  - 25000000000
  - 1616392800
  - 1616457600
  - 172800
  - true
  - false
  says: pool 5 did not require the KYC list and its buying closed on 23 March 2021
  for:
  - what
- id: pool6
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '6'
  is:
  - 88
  - '0x51cB513d8842169BF7d31230D0c0c1C91C2f2dd2'
  - '0x36E220b053f4639A61EffC07Ee0627F94B4A2FA9'
  - 0
  - 600000000000000000000000
  - 50003541917552492544
  - 1616418000
  - 1616421600
  - 14400
  - true
  - false
  says: pool 6 did not require the KYC list and its buying closed on 22 March 2021
  for:
  - what
- id: pool7
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '7'
  is:
  - 90
  - '0xE70F0f64C18a7660808041Bf16Ac39098f20D25c'
  - '0xe63d6B308BCe0F6193AeC6b7E6eBa005f41e36AB'
  - 0
  - 200000000000000000000000
  - 30003000300030001152
  - 1616506200
  - 1616509800
  - 653400
  - true
  - true
  says: pool 7 required buyers on its KYC list and its buying closed on 23 March 2021
  for:
  - what
- id: pool8
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '8'
  is:
  - 99
  - '0xE70F0f64C18a7660808041Bf16Ac39098f20D25c'
  - '0x5Eaa69B29f99C84Fe5dE8200340b4e9b4Ab38EaC'
  - 0
  - 280000000000000000000000
  - 35000000000000000000
  - 1618221600
  - 1618585200
  - 60
  - true
  - false
  says: pool 8 did not require the KYC list and its buying closed on 16 April 2021
  for:
  - what
- id: pool9
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '9'
  is:
  - 131
  - '0x51cB513d8842169BF7d31230D0c0c1C91C2f2dd2'
  - '0xd714d91A169127e11D8FAb3665d72E8b7ef9Dbe2'
  - 0
  - 200000000000000000000000
  - 4000000000000000000
  - 1619611200
  - 1619613900
  - 87300
  - true
  - false
  says: pool 9 did not require the KYC list and its buying closed on 28 April 2021
  for:
  - what
- id: pool10
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '10'
  is:
  - 133
  - '0x51cB513d8842169BF7d31230D0c0c1C91C2f2dd2'
  - '0xF55a93b613D172b86c2Ba3981a849DaE2aeCDE2f'
  - 0
  - 125000000000000000000000
  - 35714285714285715456
  - 1620295200
  - 1620381600
  - 172800
  - false
  - true
  says: pool 10 required buyers on its KYC list and its buying closed on 7 May 2021
  for:
  - what
- id: pool11
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '11'
  is:
  - 135
  - '0x9a48Bab61E39D2687073334F373a18F7FBbDcA35'
  - '0xEe9801669C6138E84bD50dEB500827b776777d28'
  - 0
  - 15000000000000000000000
  - 3750000000000000000
  - 1620820800
  - 1621000800
  - 900
  - true
  - false
  says: pool 11 did not require the KYC list and its buying closed on 14 May 2021
  for:
  - what
- id: pool12
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '12'
  is:
  - 135
  - '0x9a48Bab61E39D2687073334F373a18F7FBbDcA35'
  - '0xEe9801669C6138E84bD50dEB500827b776777d28'
  - 0
  - 35000000000000000000000
  - 8750000000000000000
  - 1620820800
  - 1621000800
  - 900
  - false
  - false
  says: pool 12 did not require the KYC list and its buying closed on 14 May 2021
  for:
  - what
- id: pool13
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '13'
  is:
  - 137
  - '0x7f1b0d196c65BB586c79fe1D30096825D5078f75'
  - '0xd81b71cBb89B2800CDb000AA277Dc1491dc923C3'
  - 0
  - 160000000000000000000000
  - 20000000000000000000
  - 1621864800
  - 1621915200
  - 16200
  - false
  - true
  says: pool 13 required buyers on its KYC list and its buying closed on 25 May 2021
  for:
  - what
- id: pool14
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '14'
  is:
  - 137
  - '0x7f1b0d196c65BB586c79fe1D30096825D5078f75'
  - '0xd81b71cBb89B2800CDb000AA277Dc1491dc923C3'
  - 0
  - 168000000000000000000000
  - 21000000000000000000
  - 1621864800
  - 1621915200
  - 16200
  - true
  - false
  says: pool 14 did not require the KYC list and its buying closed on 25 May 2021
  for:
  - what
- id: pool15
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '15'
  is:
  - 164
  - '0xE70F0f64C18a7660808041Bf16Ac39098f20D25c'
  - '0x865bB9A28041259b4baDAFD37799A288aAbbfC8c'
  - 0
  - 138888000000000000000000
  - 22222080000000000000
  - 1625569200
  - 1625572800
  - 3600
  - true
  - false
  says: pool 15 did not require the KYC list and its buying closed on 6 July 2021
  for:
  - what
- id: pool16
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '16'
  is:
  - 184
  - '0x7f1b0d196c65BB586c79fe1D30096825D5078f75'
  - '0x1a57367C6194199e5D9aEa1cE027431682dfB411'
  - 1248875146012964071876423320777688075155124985543
  - 2000000000000000000000000
  - 40000000000
  - 1632218400
  - 1632391200
  - 86400
  - true
  - false
  says: pool 16 did not require the KYC list and its buying closed on 23 September 2021
  for:
  - what
- id: pool17
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '17'
  is:
  - 197
  - '0x6880dAC539D79a498676E206c4c7aCab2308751E'
  - '0x274E7Eb07B485CFdE53d02270555213447570aC6'
  - 1248875146012964071876423320777688075155124985543
  - 100000000000000000000000
  - 30003000000
  - 1635940800
  - 1636027200
  - 2592000
  - false
  - false
  says: pool 17 did not require the KYC list and its buying closed on 4 November 2021
  for:
  - what
- id: pool18
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: pools(uint256)(uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - '18'
  is:
  - 197
  - '0x6880dAC539D79a498676E206c4c7aCab2308751E'
  - '0x274E7Eb07B485CFdE53d02270555213447570aC6'
  - 1248875146012964071876423320777688075155124985543
  - 200000000000000000000000
  - 60006000000
  - 1635940800
  - 1636027200
  - 2592000
  - true
  - false
  says: pool 18 did not require the KYC list and its buying closed on 4 November 2021
  for:
  - what
- id: govaddr
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: governor()(address)
  is: '0x80ce7d884042b750652027ba35f80f2f3cfffe5d'
  says: the stored governor is 0x80ce7d884042b750652027ba35f80f2f3cfffe5d
  for:
  - action
  - what
- id: govsafe
  storage: '0x80ce7d884042b750652027ba35f80f2f3cfffe5d'
  slot: '0'
  is: '0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b'
  says: 'the governor is a Safe proxy: its slot 0 names the Safe master copy 0xff51a5898e281db6dfc7855790607438df2ca44b'
  for:
  - notes
- id: kycaddr
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: kycSigner()(address)
  is: '0xb18d48937c44c28620f3ae2f02c87e811b392501'
  says: the stored KYC signer is 0xb18d48937c44c28620f3ae2f02c87e811b392501
  for:
  - evidence-3
  - what
- id: kyceoa
  code: '0xb18d48937c44c28620f3ae2f02c87e811b392501'
  is: empty
  says: the signer account holds no code at the block
  for:
  - evidence-3
- id: kycnonce
  nonce: '0xb18d48937c44c28620f3ae2f02c87e811b392501'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: kycslotcmp
  bytecode: '0x4ceb65c4f5b70d2afef97ffdd6c3bc1337f64697'
  has: '0x6043546001600160a01b03908116911614'
  says: in the deployed code the recovered address is compared with the value read from the signer storage slot
    (PUSH1 0x43, SLOAD in this fragment)
  for:
  - evidence-1
  - justification
  - what
- id: regksel
  selector: '0x4ceb65c4f5b70d2afef97ffdd6c3bc1337f64697'
  fn: registerKyc(bytes)
  says: registerKyc(bytes) is in the deployed code
  for:
  - notes
- id: regwrong
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  data: '0xd8ab734c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041c7afadc61c468832e12cb8987b8dec2d702cb0c23d6b411aec715a3ea7e55024343e4d4432e08105555aac5f770fb48cb4b80c2c2eeb51cebb69675109db497f1b'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: invalid signature
  says: a registration carrying a valid signature from a key other than the stored signer reverts with 'invalid
    signature'
  for:
  - evidence-1
  - what
- id: setkycgov
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: setKycSigner(address)
  args:
  - '0x0000000000000000000000000000000000000009'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: invalid governor
  says: storing a signer key from any caller but the governor reverts with 'invalid governor'
  for:
  - action
  - justification
  - what
- id: creator1
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: creator(address)(bool)
  args:
  - '0x14fe1c6adb626a8235b079d4ff66c6b0a3a2e68a'
  is: true
  says: an approved pool creator from the deployment is still registered
  for:
  - what
- id: creator2
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: creator(address)(bool)
  args:
  - '0xdfff7b40e289c8da3f0c5b163acdac1b6d8b24ee'
  is: true
  says: a second approved pool creator is still registered
  for:
  - notes
- id: creator3
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: creator(address)(bool)
  args:
  - '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  is: true
  says: a third approved pool creator is still registered
  for:
  - notes
- id: signercreator
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  fn: creator(address)(bool)
  args:
  - '0xb18d48937c44c28620f3ae2f02c87e811b392501'
  is: false
  says: the signer account is not an approved creator, so it cannot add users to the KYC list by a direct call
  for:
  - notes
- id: safeowners
  call: '0x80ce7d884042b750652027ba35f80f2f3cfffe5d'
  fn: getOwners()(address[])
  is:
  - '0x38b1bcc257434e9e5d55371449372ce3e74fec81'
  - '0x5d55de629586547be37a7786faa24c4b81f5f083'
  - '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  says: the governor Safe has three owners, one of them the deployer who is also an approved creator here
  for:
  - notes
- id: safethreshold
  call: '0x80ce7d884042b750652027ba35f80f2f3cfffe5d'
  fn: getThreshold()(uint256)
  is: 2
  says: the governor Safe's threshold is two of its three owners
  for:
  - notes
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  is: 2282000000
  says: the contract holds 2,282 USDT
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: tokbal
  call: '0x36e220b053f4639a61effc07ee0627f94b4a2fa9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  is: 172854258299999993528263
  says: the contract also holds unsold sale tokens of closed pools; this sell-token balance is one of them
  for:
  - notes
- id: refsource
  ref: https://github.com/0xdivi-code/bounce-kyc/blob/e3fe53a57c645ac40ce524e71e66d4b601b2e4a4/src/web3/abi/BouncePro.json
  says: the Bounce KYC app's copy of this contract's source matches the deployed code and names this KYC signer
    in its initialize comment
  for:
  - name
- id: refpools
  ref: https://github.com/0xdivi-code/bounce-kyc/blob/e3fe53a57c645ac40ce524e71e66d4b601b2e4a4/src/web3/abi/BouncePro.json
  says: the same source shows the KYC gate on swap, create gated on an approved creator, and claims returning tokens
    to beneficiaries and buyers
  for:
  - what
  - whose
- id: refflow
  ref: https://github.com/0xdivi-code/bounce-kyc/blob/e3fe53a57c645ac40ce524e71e66d4b601b2e4a4/src/pages/Kyc/Step3.jsx
  says: Bounce's KYC app sends the signature from its account.bounce.finance service to registerKyc on this contract
  for:
  - evidence-2
  - project
  - what
- id: refaddr
  ref: https://github.com/0xdivi-code/bounce-kyc/blob/e3fe53a57c645ac40ce524e71e66d4b601b2e4a4/src/web3/address.js
  says: the app names this proxy as its BouncePro contract on Ethereum mainnet (BOUNCE_PRO, chain 1)
  for:
  - name
  - project
- id: adkyccreator
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  data: '0x88fd825b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009'
  from: '0x14fe1c6adb626a8235b079d4ff66c6b0a3a2e68a'
  is: 0x
  says: a still-registered creator adds a KYC address by direct call, no signature
  for:
  - action
  - what
- id: adkycuser
  call: '0x6fe40f415448d930166f9110d3bbe2146383bc66'
  data: '0x88fd825b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: invalid creator
  says: 'a buyer cannot add himself: the direct path is creator-only'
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
- who: r-6fe40f41, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the KYC list has a second writer with no signature - addKycList(address[]) gated only
    on an approved creator (three still registered; an eth_call from 0x14fe1c6a... succeeds at the block) - so the
    stored signer key''s signature is the self-service route, not the only filler, and the card should say so.;
    title: the key need not rotate for the KYC gate to keep working - the gate outlives the key via addKycList and
    setKycSigner does not depend on the old key - so only signed self-registratio (the card was edited after this
    answer)'
- who: reader-30, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bounce''s BouncePro sale-pool proxy (implementation 0x4ceb65c4, unverified; card from the bytecode
    plus the Bounce KYC app source at a pinned commit that names this signer and proxy): registerKyc recovers an
    ECDSA signature and compares it with the stored kycSigner (an EOA that never transacted) to add the caller to
    a pool''s KYC list; setKycSigner replaces it, governor-only (a live 2-of-3 Safe). All nineteen pools closed
    in 2021 and swaps need no signature, but approved creators can create new pools that require the list, so the
    path is not closed. The refuter objected on two points and both are corrections I made to the draft: (1) the
    KYC list has a signature-free second filler, addKycList(address[]), creator-only and writing the same list,
    which what-2 now names beside the signed route (the probe from registered creator 0x14fe1c6a succeeds; a stranger
    reverts ''invalid creator''); (2) the title and action dropped the ''rotate before'' framing: the gate outlives
    the key, the governor can set a new signer before or after, and creators can fill the list without the key at
    all. Impact stays liveness; whose is mixed (2,282 USDT held, about 2,140 matching the pools'' unclaimed fee
    counters). Migration notice, PQ-17, INFORMATIONAL down from the study''s LOW. Corrections: those two points,
    which I re-checked against the code and the chain before editing.'
- who: "reader-30"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The corrected draft names the creator's signature-free addKycList beside the signed route; the recover-and-compare bytecode checks re-ran at the block and the governor Safe is live."
  claims: "e35b30ab9c28fa71a46eb5c9bade133acc145648e129424b7100e058169b372f"
related: []
---

## What happens

The contract ran Bounce's sale pools; all nineteen closed in 2021; new pools remain possible. A pool can require buyers on a KYC list; a stored key's signature fills it, and creators can add addresses directly. If that account takes code, signed sign-ups fail until the governor stores a new key.

## Evidence

- [The deployed code](https://etherscan.io/address/0x6fe40f415448d930166f9110d3bbe2146383bc66#code) recovers the KYC service's signature and compares it with the signer key it stores.
- [Bounce's KYC app](https://github.com/0xdivi-code/bounce-kyc/blob/e3fe53a57c645ac40ce524e71e66d4b601b2e4a4/src/pages/Kyc/Step3.jsx) fetches the signature from its account.bounce.finance service and calls registerKyc on this contract.
- [The stored signer key](https://etherscan.io/address/0xb18d48937c44c28620f3ae2f02c87e811b392501) is 0xb18d48937c44c28620f3ae2f02c87e811b392501, an account with no code.

## Reviewer notes

### Mechanism

registerKyc(bytes) (implementation 0x4ceb65c4f5b70d2afef97ffdd6c3bc1337f64697, unverified; body at code offset 0x204a) hashes keccak256(abi.encode(msg.sender)), prefixes it the EIP-191 way (the 'Ethereum Signed Message' constant sits at 0x3ddf), recovers through OpenZeppelin's ECDSA (65-byte length, s-range and v checks; the staticcall passes all gas, at 0x3265) and requires the recovered address to equal the stored kycSigner (slot 0x43; the compare is the fragment at 0x208d), then sets kyclist[msg.sender] = true and emits KycAdded. setKycSigner (0x1334) requires caller == governor (slot 0x33) and writes slot 0x43. swap (0x2113) requires the pool open and not closed, then, when the pool's enableKycList flag is set, kyclist[msg.sender], else 'sender not in KYC list'; the enableWhiteList flag gates the per-pool whitelist the same way. create (0x163c) requires creator[msg.sender] (slot 0x42) and pushes the pool with the flags its creator chose, so the KYC gate can return on a new pool. The only recover call site in the code is registerKyc. addKycList(address[]) (selector 0x88fd825b, caller must be in the creator map at slot 0x42) writes the same kyclist entries with no signature; a probe from the registered creator 0x14fe1c6adb626a8235b079d4ff66c6b0a3a2e68a succeeds and a stranger's reverts 'invalid creator'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the recovered address is compared only with the stored key; the code never asks an account for a valid-signature verdict, and the matching app source shows none.
- Ruled out: An EIP-7702 delegation on the signer account keeps working: the precompile still recovers a delegated account; only real code on it stops the recovery.
- Ruled out: Not a fixed-gas case: the recovery staticcall forwards all its gas, and swap recovers no signature at all, so no sender gas limit applies.
- Ruled out: The KYC list has a second entry path: an approved creator can add addresses directly with addKycList, no signature; three approved creators remain registered, and the signer account itself is not one of them.
- Ruled out: No pool's swap is reachable today (all closeAt values are in 2021), but a new pool created by an approved creator can require the KYC list again, so the contract is not unaffected.
- Ruled out: The implementation alone (0x4ceb65c4f5b70d2afef97ffdd6c3bc1337f64697) runs uninitialized at its own address (no governor, signer or pools) and was removed as not affected there; this card is the live proxy's.
- Ruled out: The governor is live: it is a Safe proxy with three owners and a threshold of two (slot 0 names the singleton), and the signer account has never sent a transaction, so both keys are treated as live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
