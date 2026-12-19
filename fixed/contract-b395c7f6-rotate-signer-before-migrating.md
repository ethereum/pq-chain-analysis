---
id: contract-b395c7f6-rotate-signer-before-migrating
format: 2
title: Quil Qat mint signer, its owner, must be rotated before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can first hand ownership to a key that
  can sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  name: wQUIL
  code: verified
  code_url: https://etherscan.io/address/0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3#code
  copies: 2
  family: de764465c1e85ca50f85699488455986
  admin: '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership with setOwner to an account without code, keep an EIP-7702 delegation, or sell only by mintTo
  before moving to real code.
evidence_level: source
checks:
- id: name
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: name()(string)
  is: Quil Qat
  says: the address is the Quil Qat token itself
  for:
  - what
- id: owner
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: owner()(address)
  is: '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
  says: the owner, who alone signs mint requests
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
  is: empty
  says: the owner has no code, so it can sign today
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
  min: 12
  says: 'the owner has sent transactions: a live key'
  for:
  - justification
- id: supply
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: totalSupply()(uint256)
  is: '99999999900000000'
  says: the supply equals the single mintTo, so the signed mint was never used
  for:
  - evidence-3
  - what
- id: mint-once
  tx: '0xbcdff0025db2f1d1219bb986f565727d051d8bcde98eabb2ffa437bedf8ce526'
  to: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  ok: true
  says: the mintTo that minted 99,999,999,900,000,000 base units to the owner
  for:
  - evidence-3
  - what
- id: src-msig
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  line: 50
  has: function mintWithSignature(
  says: the verified source has the signed mint
  for:
  - evidence-1
  - what
- id: src-ecrecover
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the code recovers the request's signer with ecrecover
  for:
  - evidence-1
  - what
- id: src-signer-owner
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  lines:
  - 75
  - 76
  has: return _signer == owner();
  says: a mint request's recovered signer must be the stored owner
  for:
  - evidence-2
  - what
- id: src-msig-pay
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  line: 62
  has: _collectPriceOnClaim(_req.primarySaleRecipient, _req.currency, _req.price);
  says: the signed mint collects the request's price in the same call
  for:
  - evidence-2
  - what
- id: src-pay-from-caller
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  line: 98
  has: CurrencyTransferLib.transferCurrency(_currency, msg.sender, saleRecipient, _price);
  says: the price is paid by the caller, a third party, to the sale recipient
  for:
  - evidence-2
  - what
- id: src-canmint-owner
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 49
  - 50
  has: require(_canMint(), "Not authorized to mint.");
  says: mintTo only mints for an allowed caller and takes no payment
  for:
  - action
- id: src-multicall
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/extension/Multicall.sol'
  lines:
  - 28
  - 30
  has: Address.functionDelegateCall(address(this), data[i]);
  says: the only delegatecall is to this contract itself
  for:
  - notes
- id: src-verify
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC20.sol'
  lines:
  - 27
  - 28
  has: success = !minted[_req.uid] && _canSignMintRequest(signer);
  says: verify recovers the request's signer and asks whether it may sign
  for:
  - what
- id: src-setowner
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/extension/Ownable.sol'
  lines:
  - 41
  - 45
  has: _setupOwner(_newOwner);
  says: setOwner installs a new owner when the caller may set it
  for:
  - action
  - justification
- id: src-cansetowner
  source: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 103
  - 104
  has: return msg.sender == owner();
  says: the owner as caller may set a new owner
  for:
  - justification
- id: setowner-owner
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  data: '0x13af40350000000000000000000000000000000000000000000000000000000000001234'
  from: '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
  is: 0x
  says: the owner can hand over ownership with setOwner at the block
  for:
  - action
  - justification
- id: mintto-owner
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  data: '0x449a52f800000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  from: '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
  is: 0x
  says: the owner can mint directly with mintTo at the block
  for:
  - action
- id: sel-setowner
  selector: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: setOwner(address)
  says: this code has setOwner
  for:
  - action
- id: code-q
  code: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  is: contract
  bytes: 11197
  says: this address's runtime code is 11,197 bytes
  for:
  - evidence-2
  - what
- id: code-w
  code: '0x8143182a775c54578c8b7b3ef77982498866945d'
  is: contract
  bytes: 11197
  says: the verified copy's runtime code is also 11,197 bytes
  for:
  - evidence-2
  - what
- id: rec-w
  bytecode: '0x8143182a775c54578c8b7b3ef77982498866945d'
  has: 602081039080840390855afa
  says: the verified copy has the same recovery call
  for:
  - evidence-2
  - what
- id: mint-log
  logs: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 20527996
  to: 20529995
  count: 1
  says: 'one mint just after creation: the whole supply'
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply-now
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: totalSupply()(uint256)
  at: 26538999
  is: '99999999900000000'
  says: the supply is unchanged at block 26,538,999
  for:
  - what
- id: owner-bal
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f'
  is: '97424915415509645'
  says: the owner 0xcf2d5f81 holds 974,249,154.16 QAT
  for:
  - what
- id: recent
  logs: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no QAT transfer in the 2,000 blocks to the block
  for:
  - what
- id: last-event
  logs: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 20599000
  to: 20600999
  count: 1
  says: one QAT transfer at block 20,599,754, the last event found
  for:
  - what
- id: last-tx
  tx: '0xc71ddd099838ff5b3848665bf99e6d9b3a72d6f981e9edad9e10ea04958a2256'
  to: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  ok: true
  says: a direct QAT transfer on 2024-08-24, the last event found
  for:
  - what
- id: h1
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d3a1ca84d9650abdf980eedf27185c0805764c4'
  is: '301469600097782'
  says: holder 0x9d3a1ca8 holds 3,014,696.00097782 QAT
  for:
  - what
- id: h2
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9bb063a541435f6a2de0e6d325319cb1428c677c'
  is: '258082413184109'
  says: holder 0x9bb063a5 holds 2,580,824.13184109 QAT
  for:
  - what
- id: h3
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7c4da71dec9066f60bb02dced688f4f96f5ed23f'
  is: '256611118324501'
  says: holder 0x7c4da71d holds 2,566,111.18324501 QAT
  for:
  - what
- id: h4
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d49ad9a9bc046c8cb69ba25f27a7fdcd3307ca6'
  is: '204447260086260'
  says: holder 0x9d49ad9a holds 2,044,472.6008626 QAT
  for:
  - what
- id: h5
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6707fe36f04e37fe71cb3fa533cd2ebb468bccec'
  is: '151476890232686'
  says: holder 0x6707fe36 holds 1,514,768.90232686 QAT
  for:
  - what
- id: h6
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f6a6b74f4a0fd501c8461251631acfdde0f27c0'
  is: '115223667702147'
  says: holder 0x4f6a6b74 holds 1,152,236.67702147 QAT
  for:
  - what
- id: h7
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf13176ece4ed8d9aa4c335cd4f247458d4863fe4'
  is: '111155846419625'
  says: holder 0xf13176ec holds 1,111,558.46419625 QAT
  for:
  - what
- id: h8
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54cced6cc1f774d18901da11e6fd79da4b4a2dec'
  is: '102258503702578'
  says: holder 0x54cced6c holds 1,022,585.03702578 QAT
  for:
  - what
- id: h9
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8bf69e5e12cf2a0fefd20e5fc6377e4714564808'
  is: '102130357040133'
  says: holder 0x8bf69e5e holds 1,021,303.57040133 QAT
  for:
  - what
- id: h10
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9c4e2ad312fae86b27b4691736e8fd4aeb38595e'
  is: '101694908245602'
  says: holder 0x9c4e2ad3 holds 1,016,949.08245602 QAT
  for:
  - what
- id: h11
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb6d411f8dcfd14f26f7f562c172895e85ab1707'
  is: '101062192298924'
  says: holder 0xeb6d411f holds 1,010,621.92298924 QAT
  for:
  - what
- id: h12
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e5b2e1d4c1ec3ef4286aa0926533305e77b1dec'
  is: '101005599830293'
  says: holder 0x8e5b2e1d holds 1,010,055.99830293 QAT
  for:
  - what
- id: h13
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x63a794b51f39a695a6f54d4e8c177bbb27ef89cf'
  is: '100816520786967'
  says: holder 0x63a794b5 holds 1,008,165.20786967 QAT
  for:
  - what
- id: h14
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d308e43976492929c21465e2dd7e5d6bd437fdf'
  is: '91372463849205'
  says: holder 0x0d308e43 holds 913,724.63849205 QAT
  for:
  - what
- id: h15
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe9f99c2bd0b48a1db04c353ce1c43c1412f1a283'
  is: '70984887703665'
  says: holder 0xe9f99c2b holds 709,848.87703665 QAT
  for:
  - what
- id: h16
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5d2a90684b70b28249d59c797dbe379aada6078a'
  is: '51017198774058'
  says: holder 0x5d2a9068 holds 510,171.98774058 QAT
  for:
  - what
- id: h17
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x883cf7f49a5202f332ee2c8226a5902ad79c2120'
  is: '50985252335942'
  says: holder 0x883cf7f4 holds 509,852.52335942 QAT
  for:
  - what
- id: h18
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0219ab3584db4b71fc90a8f861b86f2a384a7ec0'
  is: '50129064331066'
  says: holder 0x0219ab35 holds 501,290.64331066 QAT
  for:
  - what
- id: h19
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe6341db4c570b0e143292bf2656dcc2a23e3ce24'
  is: '30516568025921'
  says: holder 0xe6341db4 holds 305,165.68025921 QAT
  for:
  - what
- id: h20
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9aea3c962ffdf11c3ebab34d7b7c38cc71999699'
  is: '30277077410487'
  says: holder 0x9aea3c96 holds 302,770.77410487 QAT
  for:
  - what
- id: h21
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc3f859f0c9e05c4e8ea279189475048f338e4e1'
  is: '20359658254970'
  says: holder 0xcc3f859f holds 203,596.5825497 QAT
  for:
  - what
- id: h22
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4038a44b34dc6974b2d609715c00da7df845c4f9'
  is: '20356889519962'
  says: holder 0x4038a44b holds 203,568.89519962 QAT
  for:
  - what
- id: h23
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88aa96d07880aa833e67e152ff0cfa1a8ee41988'
  is: '20350743022756'
  says: holder 0x88aa96d0 holds 203,507.43022756 QAT
  for:
  - what
- id: h24
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96e1ef8f53c02c864968b2decf0e21d90cff412e'
  is: '20243880501832'
  says: holder 0x96e1ef8f holds 202,438.80501832 QAT
  for:
  - what
- id: h25
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa54df51afd6e6dec8e733ec66ec9c3c2484b5f71'
  is: '20175532132741'
  says: holder 0xa54df51a holds 201,755.32132741 QAT
  for:
  - what
- id: h26
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39e424f89de1d3fcb53bc508920ad004242ae2d6'
  is: '15178626791245'
  says: holder 0x39e424f8 holds 151,786.26791245 QAT
  for:
  - what
- id: h27
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbf85ea414b432d5a2d8fac0ec2c9fcc99602407c'
  is: '10176524827268'
  says: holder 0xbf85ea41 holds 101,765.24827268 QAT
  for:
  - what
- id: h28
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d6581468f04e5e55876a2660b5aeabc12e3efa0'
  is: '10089838005742'
  says: holder 0x9d658146 holds 100,898.38005742 QAT
  for:
  - what
- id: h29
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0233822aea77d99a060373e9eaf9a2a16d4e4762'
  is: '10088577833796'
  says: holder 0x0233822a holds 100,885.77833796 QAT
  for:
  - what
- id: h30
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3546265fe8f9f5af95f48f8163f54cade94aa2b'
  is: '10081008556470'
  says: holder 0xe3546265 holds 100,810.0855647 QAT
  for:
  - what
- id: h31
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x91005c6bab044b8faab35dcf8be7209adfc29483'
  is: '10074731509994'
  says: holder 0x91005c6b holds 100,747.31509994 QAT
  for:
  - what
- id: h32
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x137818fca031bf4c5c1607bc07cee9b4ee81a48e'
  is: '10073474166992'
  says: holder 0x137818fc holds 100,734.74166992 QAT
  for:
  - what
- id: h33
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f9879baef03a1eff4ed8c44926d9d5f64996321'
  is: '5066866065659'
  says: holder 0x4f9879ba holds 50,668.66065659 QAT
  for:
  - what
- id: h34
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa97f80c4a2dc66872eaea041bcb6b217c44518e2'
  is: '5060176780525'
  says: holder 0xa97f80c4 holds 50,601.76780525 QAT
  for:
  - what
- id: h35
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0f08780f08178cc21f3afa241d007746ba42410a'
  is: '4990566138432'
  says: holder 0x0f08780f holds 49,905.66138432 QAT
  for:
  - what
- id: h36
  call: '0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95632ba1b6a6b4fccfac5badb7a5282d754c7a9c'
  is: '20'
  says: holder 0x95632ba1, a Uniswap V3 pool, holds 20 base units
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b395c7f6-rot1b, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Quil Qat (QAT): mintWithSignature mints to a paying buyer only on a request ECDSA-signed by owner()
    0xcf2d...326f (no ERC-1271); the owner''s mintTo is not the same act (no payment). Dormant: never used; last
    transfer found 2024-08-24; 37 holders. The owner can setOwner. LOW -> INFORMATIONAL PQ-17, liveness, candidate.
    The author first removed it under the automation ruling; a refuter showed the paid mint is a different act;
    the author rewrote it as a dormant notice; the same refuter agreed.'
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok: the verified source recovers the mint request's signer with ecrecover and requires owner(), the owner is a live code-less key that can setOwner, and the signed mint was never used."
  claims: "4e6f0513e753b8634d96ba28748490e0a18111b45a7aa514100475cdd1a74849"
related: []
---

## What happens

QAT mints to a paying buyer only on a request its owner signed, recovered by ECDSA; no ERC-1271 path. If the owner's account takes real code, its requests stop counting; an EIP-7702 delegation still works. The signed mint was never used; 37 addresses hold QAT; last transfer found 2024-08-24.

## Evidence

- [Verified source](https://etherscan.io/address/0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3#code) has the signed mint and recovers with ecrecover; it holds no ERC-1271 selector.
- [Verified source](https://etherscan.io/address/0xb395c7f6e936e3d6ae96ab31e3f69ad37328ceb3#code): the signed mint takes the buyer's price in the same call and accepts only a request whose signer is the owner.
- [The only mint](https://etherscan.io/tx/0xbcdff0025db2f1d1219bb986f565727d051d8bcde98eabb2ffa437bedf8ce526) was the owner's mintTo of the whole supply on 2024-08-14.

## Reviewer notes

### Mechanism

Verified here (contracts/wQUIL.sol, a thin wrapper over the thirdweb ERC20SignatureMint stack, on Etherscan); the copy wQUIL 0x8143182a775c54578c8b7b3ef77982498866945d (verified on Sourcify) runs runtime code of the same 11,197 bytes, differing byte-wise only in immutables and the metadata hash; both are thirdweb ERC20SignatureMint tokens. mintWithSignature (ERC20SignatureMint lines 50-68) lets any caller submit a mint request: verify (SignatureMintERC20 lines 27-28) recovers its EIP-712 hash with ECDSA and accepts it only if the signer is owner() (lines 75-76) and the uid is unused; the call then collects the request's price from the caller to the sale recipient (lines 62, 85-99) and mints the quantity to req.to. mintTo (ERC20Base lines 49-50, 93-94) is the owner's own mint and takes no payment, so it cannot replace a buyer's paid mint. setOwner (Ownable lines 41-46) lets the owner hand ownership, and with it the signing role, to another account without a signature. If the owner's account takes real code, every request it signed, issued or not, stops recovering to it. The owner 0xcf2d5f810bbcebeed285920b08fa5f5c7c9d326f has no code and nonce 12; it holds 974,249,154.16 of the 999,999,999 QAT.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the operator-automation ruling: the signed mint collects a buyer's payment in the same call, which the owner's mintTo cannot do, so it is not the owner's own act automated.
- Ruled out: use of the signed mint: a scan of all this token's logs from its creation at block 20,527,996 to block 26,538,999 (2,000-block windows, not re-runnable as one check) found no TokensMintedWithSignature event and one mint, the owner's mintTo of the whole supply; the supply is unchanged at block 26,538,999.
- Ruled out: the permit, checked against each holder rather than the owner, is the separate card contract-b395c7f6-signed-shortcut-lost on this address.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor 0x20c13b0b; its only delegatecall is Multicall's call into this contract itself.
- Ruled out: the copy wQUIL 0x8143182a775c54578c8b7b3ef77982498866945d runs the same code; the reader has added it as its own row.
- Ruled out: the older format-1 card rated this LOW and counted the copy's value; a key holder that must move its own account to real code first makes it a migration notice (INFORMATIONAL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: the code re-read as verified source (Routescan); bytecode and selector checks replaced with source checks.
