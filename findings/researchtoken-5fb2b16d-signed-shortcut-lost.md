---
id: researchtoken-5fb2b16d-signed-shortcut-lost
format: 2
title: SOOHDAO holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way is lost, and only by moving to real code; direct approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  name: ResearchToken
  code: verified
  code_url: https://etherscan.io/address/0x5fb2b16de0717c22170f3d11cd0542f13ed2604a#code
  copies: 7
  family: 1eb30dc7d040d4b7ba821175e63e099e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered signer is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 67
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-recover
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 183
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 160
  - 162
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-recovery
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 140
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: sel-permit
  selector: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - what
- id: sel-bysig
  selector: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: delegateBySig is in the runtime code
  for:
  - what
- id: sel-approve
  selector: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - what
- id: sel-delegate
  selector: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  fn: delegate(address)
  says: delegate is in the runtime code
  for:
  - what
- id: symbol
  call: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  fn: symbol()(string)
  is: SOOHDAO
  says: the deployed token's symbol is SOOHDAO, not the RDAO in the source
  for:
  - what
- id: src-symbol
  source: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  file: contracts/ResearcherToken.sol
  line: 7
  has: constructor() ERC20("ResearchToken", "RDAO") ERC20Permit("ResearchToken") {
  says: the verified source's constructor passes name ResearchToken and symbol RDAO
  for:
  - what
- id: name
  call: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  fn: name()(string)
  is: SOOH DAO Governance
  says: the deployed token's name is SOOH DAO Governance
  for:
  - what
- id: supply
  call: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 1,000,000 SOOHDAO exist
  for:
  - what
- id: bal-holder
  call: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a928db5442f6d04246c690fd7a96cb8fa19b60c'
  is: '1000000000000000000000000'
  says: 0x2a92...b60c holds the whole supply
  for:
  - what
- id: holder-code
  code: '0x2a928db5442f6d04246c690fd7a96cb8fa19b60c'
  is: empty
  says: the holder's account has no code at the block
  for:
  - what
- id: born-before
  code: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  at: 24232044
  is: empty
  says: no code at the address at block 24,232,044
  for:
  - what
- id: born
  code: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  at: 24232045
  is: contract
  bytes: 7950
  says: the address holds its code from block 24,232,045
  for:
  - what
- id: mint-log
  logs: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24232045
  to: 24232045
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000002a928db5442f6d04246c690fd7a96cb8fa19b60c'
  count: 1
  says: in its creation block the token minted to 0x2a92...b60c
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
- id: own-balance
  call: '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds none of its own SOOHDAO
  for:
  - notes
- id: priced-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no USDT
  for:
  - notes
- id: priced-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no USDC
  for:
  - notes
- id: priced-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no WETH
  for:
  - notes
- id: priced-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no stETH
  for:
  - notes
- id: priced-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no wstETH
  for:
  - notes
- id: priced-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no WBTC
  for:
  - notes
- id: priced-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no DAI
  for:
  - notes
- id: priced-usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no USDS
  for:
  - notes
- id: priced-usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no USDe
  for:
  - notes
- id: priced-susde
  call: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no sUSDe
  for:
  - notes
- id: priced-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no weETH
  for:
  - notes
- id: priced-cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no cbBTC
  for:
  - notes
- id: priced-susds
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no sUSDS
  for:
  - notes
- id: priced-sdai
  call: '0x83f20f44975d03b1b09e64809b757c47f942beea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no sDAI
  for:
  - notes
- id: priced-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no rETH
  for:
  - notes
- id: priced-cbeth
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no cbETH
  for:
  - notes
- id: priced-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no LINK
  for:
  - notes
- id: priced-pyusd
  call: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no PYUSD
  for:
  - notes
- id: priced-fdusd
  call: '0xc5f0f7b66764f6ec8c8dff7ba683102295e16409'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no FDUSD
  for:
  - notes
- id: priced-usd1
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no USD1
  for:
  - notes
- id: priced-usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no USDtb
  for:
  - notes
- id: priced-tbtc
  call: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no tBTC
  for:
  - notes
- id: priced-lbtc
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no LBTC
  for:
  - notes
- id: priced-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no UNI
  for:
  - notes
- id: priced-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no AAVE
  for:
  - notes
- id: priced-mkr
  call: '0x9f8f72aa9304c8b593d555f12ef6589cc3a579a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no MKR
  for:
  - notes
- id: priced-sky
  call: '0x56072c95faa701256059aa122697b133aded9279'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no SKY
  for:
  - notes
- id: priced-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no LDO
  for:
  - notes
- id: priced-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no SHIB
  for:
  - notes
- id: priced-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no CRV
  for:
  - notes
- id: priced-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no crvUSD
  for:
  - notes
- id: priced-gho
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no GHO
  for:
  - notes
- id: priced-frax
  call: '0x853d955acef822db058eb8505911ed77f175b99e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no FRAX
  for:
  - notes
- id: priced-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no LUSD
  for:
  - notes
- id: priced-tusd
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no TUSD
  for:
  - notes
- id: priced-usdp
  call: '0x8e870d67f660d95d5be530380d0ec0bd388289e1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no USDP
  for:
  - notes
- id: priced-ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no ezETH
  for:
  - notes
- id: priced-meth
  call: '0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no mETH
  for:
  - notes
- id: priced-paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no PAXG
  for:
  - notes
- id: priced-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no XAUt
  for:
  - notes
- id: priced-rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no RLUSD
  for:
  - notes
- id: priced-usd0
  call: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no USD0
  for:
  - notes
- id: priced-comp
  call: '0xc00e94cb662c3520282e6f5717214004a7f26888'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no COMP
  for:
  - notes
- id: priced-snx
  call: '0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no SNX
  for:
  - notes
- id: priced-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no 1INCH
  for:
  - notes
- id: priced-grt
  call: '0xc944e90c64b2c07662a292be6244bdf05cda44a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no GRT
  for:
  - notes
- id: priced-ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no APE
  for:
  - notes
- id: priced-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no ARB
  for:
  - notes
- id: priced-bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no BNB
  for:
  - notes
- id: priced-wlfi
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no WLFI
  for:
  - notes
- id: priced-rseth
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no rsETH
  for:
  - notes
- id: priced-apxusd
  call: '0x98a878b1cd98131b271883b390f68d2c90674665'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no apxUSD
  for:
  - notes
- id: priced-apyusd
  call: '0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no apyUSD
  for:
  - notes
- id: priced-usdf
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fb2b16de0717c22170f3d11cd0542f13ed2604a'
  is: '0'
  says: the address holds no USDf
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
- who: r-5fb2b16d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ResearchToken (SOOHDAO) 0x5fb2b16d is an OpenZeppelin 4.9 ERC20Votes token with permit. permit
    recovers the signer with ECDSA.recover and requires it to equal the holder before setting the allowance. delegateBySig
    recovers the signer and delegates that signer''s votes. If ecrecover returns zero, ECDSA reverts with ''invalid
    signature'', so a holder whose account takes real code loses both signed paths. An EIP-7702 delegation keeps
    working. The code has no ERC-1271 selector. Direct approve and delegate still work. There is no pause or owner
    switch; only the deadline and nonce guard these paths, so they are live. Code exists from block 24232045. 1,000,000
    SOOHDAO were minted in that block to 0x2a92...b60c, an account with no code, which holds the whole supply at
    block 26438999. The address holds $0, so whose is null. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost. A refuter
    objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks establish live ECDSA-only permit and delegateBySig paths with surviving direct calls, matching PQ-19; no duplicate is filed."
  claims: "0abd93317efedbd3e00c23bc8949eed18ca777aa0270e4eb3937a31787373925"
related: []
---

## What happens

The SOOHDAO token lets a holder approve a spender and delegate votes by ECDSA signature or by direct approve and delegate calls. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation keeps working. One account without code, minted to at creation, holds all SOOHDAO.

## Evidence

- [permit](https://etherscan.io/address/0x5fb2b16de0717c22170f3d11cd0542f13ed2604a#code) sets an allowance only when ECDSA recovery returns the holder; approve sets the caller's own allowance with no signature.
- [delegateBySig](https://etherscan.io/address/0x5fb2b16de0717c22170f3d11cd0542f13ed2604a#code) delegates the votes of the ECDSA-recovered signer; delegate does the same for the caller with no signature.

## Reviewer notes

### Mechanism

ResearchToken is an OpenZeppelin 4.9 ERC20Votes token with permit. Its verified source passes name "ResearchToken" and symbol "RDAO" (ResearcherToken.sol line 7), but this deployment reads name "SOOH DAO Governance" and symbol SOOHDAO at block 26,438,999; the card uses the on-chain symbol. permit (ERC20Permit, lines 49-68) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 64) and requires it to equal the holder (line 65) before setting the allowance (line 67). delegateBySig (ERC20Votes, lines 167-184) recovers the signer (line 176), consumes its nonce and delegates that signer's votes (line 183). Under EIP-8151 ecrecover returns zero for an account with real code; tryRecover reports a zero result as InvalidSignature (ECDSA lines 140-142) and _throwError reverts with "ECDSA: invalid signature" (lines 26-27), so neither function accepts such a holder's signature. Neither isValidSignature selector is in the runtime code. approve (ERC20, lines 136-140) and delegate (ERC20Votes, lines 160-162) do the same acts for the caller with no signature. The address was created in block 24,232,045, where the token minted 1,000,000 SOOHDAO to 0x2a928db5442f6d04246c690fd7a96cb8fa19b60c; that account has no code and holds the whole supply at block 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit and delegateBySig recover with ECDSA only.
- Ruled out: a rated issue: ECDSA.recover calls the precompile through ecrecover with all gas, and no other party holds a signature this token checks later.
- Ruled out: a closed path: permit and delegateBySig have no pause or switch; only the deadline and the per-holder nonce guard them.
- Ruled out: another signed function: the ResearchToken source adds only the constructor and the transfer, mint and burn hooks, none of which recovers a signature.
- Ruled out: value at stake at this address: at block 26,438,999 it holds no ETH, none of its own SOOHDAO and none of the 54 priced tokens, so it holds $0 and whose is null.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
