---
id: wbtc-2260fac5-custodian-keys
format: 2
title: WBTC mints on two of its custodian wallet's three keys
status: candidate
severity: LOW
justification: One known multisig can replace the custodian with one call, so the fix needs no protocol change.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-12
block: 26614000
contract:
  address: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  name: "WBTC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xca06411bd7a7296d7dbdd0050dfc846e95febeb7"
value:
  usd: 5609165030
  whose: users
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the custodian with a contract that verifies post-quantum signatures, using the 5-of-9 multisig that owns the member list.
evidence_level: source
primitive: ecrecover
checks:
- id: only-custodian
  source: '0xe5a5f138005e19a3e6d0fe68b039397eeef2322b'
  file: Factory.sol
  lines: [261, 264]
  has: require(controller.isCustodian(msg.sender), "sender not a custodian.");
  says: a mint is confirmed only by the members' custodian
  for: [what, evidence-1]
- id: confirm-mint
  source: '0xe5a5f138005e19a3e6d0fe68b039397eeef2322b'
  file: Factory.sol
  lines: [363, 370]
  has: require(controller.mint(request.requester, request.amount), "mint failed");
  says: the custodian's confirmation mints the merchant's request amount
  for: [what, evidence-1]
- id: members-custodian
  source: '0x3e8640574aa764763291ed733672d3a105107ac5'
  file: Members.sol
  lines: [312, 313]
  has: return (addr == custodian);
  says: the members list holds exactly one custodian address
  for: [what, evidence-1]
- id: set-custodian
  source: '0x3e8640574aa764763291ed733672d3a105107ac5'
  file: Members.sol
  line: 284
  has: function setCustodian(address _custodian) external onlyOwner returns (bool) {
  says: the members' owner names the custodian with one call
  for: [what, action, justification]
- id: controller-mint
  source: '0xca06411bd7a7296d7dbdd0050dfc846e95febeb7'
  file: Controller.sol
  lines: [767, 770]
  has: function mint(address to, uint amount) external onlyFactory returns (bool) {
  says: the controller mints only for the factory, which passes the custodian's confirmation
  for: [what]
- id: token-mint
  source: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  file: WBTC.sol
  lines: [371, 377]
  has: hasMintPermission
  says: the token's mint is open only to its owner and only while minting is not finished
  for: [what, justification]
- id: wallet-two
  source: '0xb0f42d187145911c2ad1755831aded125619bd27'
  file: WalletSimple.sol
  line: 9
  has: 2 signatures are required to move funds
  says: the custodian wallet needs two signatures for every spend
  for: [what, evidence-2]
- id: wallet-recover
  source: '0xb0f42d187145911c2ad1755831aded125619bd27'
  file: WalletSimple.sol
  line: 265
  has: return ecrecover(operationHash, v, r, s);
  says: the wallet recovers its second signer with ECDSA
  for: [what, evidence-2]
- id: custodian
  call: '0x3e8640574aa764763291ed733672d3a105107ac5'
  fn: custodian()(address)
  is: '0xb0f42d187145911c2ad1755831aded125619bd27'
  says: the custodian is 0xb0f42d18, a WalletSimple
  for: [what, evidence-1]
- id: signer-0
  call: '0xb0f42d187145911c2ad1755831aded125619bd27'
  fn: signers(uint256)(address)
  args: ['0']
  is: '0x8775ed5a9f67f90a017afb46980bfdae423dd41c'
  says: the wallet's first signer is 0x8775ed5a
  for: [evidence-2]
- id: signer-1
  call: '0xb0f42d187145911c2ad1755831aded125619bd27'
  fn: signers(uint256)(address)
  args: ['1']
  is: '0x42ff8ce0f79b69993893cef89412a4c48b7d29af'
  says: the wallet's second signer is 0x42ff8ce0
  for: [evidence-2]
- id: signer-2
  call: '0xb0f42d187145911c2ad1755831aded125619bd27'
  fn: signers(uint256)(address)
  args: ['2']
  is: '0x7ae2ccba98e20daa6f6271cdf97a79c0274856f7'
  says: the wallet's third signer is 0x7ae2ccba
  for: [evidence-2]
- id: signer-2-key
  nonce: '0x7ae2ccba98e20daa6f6271cdf97a79c0274856f7'
  min: 1
  says: the third signer has sent transactions, so its public key is on chain
  for: [notes]
- id: members-owner
  call: '0x3e8640574aa764763291ed733672d3a105107ac5'
  fn: owner()(address)
  is: '0x4dbbbfb0e68be9d8f5a377a4654604a62e851e80'
  says: the members' owner is the 0x4dbbbfb0 multisig
  for: [action, justification]
- id: dao-threshold
  call: '0x4dbbbfb0e68be9d8f5a377a4654604a62e851e80'
  fn: required()(uint256)
  is: '5'
  says: setting a new custodian takes five of the multisig's nine owners
  for: [action, justification]
- id: dao-owners
  call: '0x4dbbbfb0e68be9d8f5a377a4654604a62e851e80'
  fn: getOwners()(address[])
  is: ['0xfdf28bf25779ed4ca74e958d54653260af604c20', '0xb0f42d187145911c2ad1755831aded125619bd27', '0xd5d4ab76e8f22a0fdcef8f483cc794a74a1a928e', '0xb9062896ec3a615a4e4444df183f0531a77218ae', '0xddd5105b94a647eea6776b5a63e37d81eae3566f', '0x926314b7c2d36871eaf60afa3d7e8ffc0f4f9a80', '0x51c44979ea04256f678552be65faf67f808b3ec0', '0x0940c5bcaae6e9fbd22e869c2a3cd7a21604ed8d', '0x5dcb2cc68f4b975e1e2b77e723126a9f560f08e8']
  says: the multisig has nine owners, so five of them set the custodian
  for: [action, justification]
- id: paused
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: paused()(bool)
  is: false
  says: the token is not paused, so a confirmation would mint today
  for: [what, justification]
- id: supply
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: totalSupply()(uint256)
  is: '11748112297102'
  says: 117,481.12297102 WBTC are outstanding, the supply a forged mint dilutes
  for: [evidence-3, what]
- id: decimals
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: decimals()(uint8)
  is: '8'
  says: the token has 8 decimals, so the raw supply is 117,481.12297102 tokens
  for: [notes, evidence-3]
- id: symbol
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: symbol()(string)
  is: 'WBTC'
  says: the token's on-chain symbol is WBTC
  for: [what, evidence-3]
- id: minting-open
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: mintingFinished()(bool)
  is: false
  says: the token's minting is not finished, so a confirmed request still mints
  for: [what, justification]
- id: controller-owner-threshold
  call: '0x972eed35781f09987a5c40f761f6a24623c570de'
  fn: required()(uint256)
  is: '6'
  says: the controller's owner multisig needs six owner approvals
  for: [notes]
- id: controller-owner
  call: '0xca06411bd7a7296d7dbdd0050dfc846e95febeb7'
  fn: owner()(address)
  is: '0x972eed35781f09987a5c40f761f6a24623c570de'
  says: the controller's owner is the 0x972eed35 multisig
  for: [notes]
- id: token-owner
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: owner()(address)
  is: '0xca06411bd7a7296d7dbdd0050dfc846e95febeb7'
  says: the token's owner, the only address that may mint, is the controller
  for: [what, notes]
- id: controller-factory
  call: '0xca06411bd7a7296d7dbdd0050dfc846e95febeb7'
  fn: factory()(address)
  is: '0xe5a5f138005e19a3e6d0fe68b039397eeef2322b'
  says: the controller mints for this factory
  for: [what, evidence-1, notes]
- id: controller-members
  call: '0xca06411bd7a7296d7dbdd0050dfc846e95febeb7'
  fn: members()(address)
  is: '0x3e8640574aa764763291ed733672d3a105107ac5'
  says: the controller's members list is this contract
  for: [what, evidence-1, notes]
- id: factory-controller
  call: '0xe5a5f138005e19a3e6d0fe68b039397eeef2322b'
  fn: controller()(address)
  is: '0xca06411bd7a7296d7dbdd0050dfc846e95febeb7'
  says: the factory mints through this controller
  for: [what, notes]
- id: signer-0-code
  code: '0x8775ed5a9f67f90a017afb46980bfdae423dd41c'
  is: empty
  says: the first signer is a plain account, not a contract
  for: [evidence-2]
- id: signer-1-code
  code: '0x42ff8ce0f79b69993893cef89412a4c48b7d29af'
  is: empty
  says: the second signer is a plain account, not a contract
  for: [evidence-2]
- id: signer-2-code
  code: '0x7ae2ccba98e20daa6f6271cdf97a79c0274856f7'
  is: empty
  says: the third signer is a plain account, not a contract
  for: [evidence-2]
- id: sell-supply
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0x2260fac5e5542a773aa44fbcfedf7c193bc2c599", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", 3000, "11748112297102", 0]
  is: "14048224380312620481909"
  says: "Uniswap v3's pool 0xcbcdf9626bc03e24f779434178a73a0b4bad62ed would pay 14,048 WETH for as many WBTC as exist"
  for: [evidence-3, notes]
- id: only-merchant
  call: "0x3e8640574aa764763291ed733672d3a105107ac5"
  fn: "isMerchant(address)(bool)"
  args: ["0x6056e8e8e5db30ffa9d721e3d73b3d558011fda9"]
  is: true
  says: "this merchant is a plain account on the member list, which also names the custodian"
  for: [what, notes]
- id: merchant-plain
  code: "0x6056e8e8e5db30ffa9d721e3d73b3d558011fda9"
  is: empty
  says: "a merchant whose key alone can make a mint request"
  for: [what, notes]
- id: merchant-asks
  source: "0xe5a5f138005e19a3e6d0fe68b039397eeef2322b"
  file: Factory.sol
  line: 311
  has: "onlyMerchant"
  says: "only a merchant can make the request the custodian confirms"
  for: [what, notes]
- id: sets-custodian
  call: "0x3e8640574aa764763291ed733672d3a105107ac5"
  data: "0x403f3731000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0x4dbbbfb0e68be9d8f5a377a4654604a62e851e80"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the 5-of-9 multisig can name another custodian"
  for: [what, justification, action]
sources:
- who: "skylenet:T-01a26a97-2c6f-7080-a150-76f0457e366f, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Factory.sol 261-264 and 363-370 gate mints on Members.isCustodian; the custodian() call is the 2-of-3 ecrecover WalletSimple; setCustodian is onlyOwner with the 5-of-9 owner read."
  claims: "97e35fcf547a7817159ed3f79bd7fe3b931dda3e673f05c9bbd8985b74392d42"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The factory confirms only a merchant's pending request, so a forger needs a merchant's key too; the multisig can name a new custodian. LOW stands."
  claims: "8d82db6b905c472ba48dea44d963e7f372cecdc100e239128382170c44c78580"
related: []
---

## What happens

WBTC mints when a merchant asks and the custodian confirms; the custodian is a wallet needing two of its three signers. A quantum attacker forging two of those keys and one merchant's key mints WBTC no BTC backs. A 5-of-9 multisig can name a new custodian with one call.

## Evidence

- [confirmMintRequest](https://etherscan.io/address/0xe5a5f138005e19a3e6d0fe68b039397eeef2322b#code) mints only for the custodian, and the members list holds one custodian address.
- [The custodian](https://etherscan.io/address/0xb0f42d187145911c2ad1755831aded125619bd27#code) is a WalletSimple that needs two signatures, recovered with ECDSA; its three signers are plain accounts.
- [WBTC](https://etherscan.io/token/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599) has 117,481.12 tokens outstanding, which the value counts. For that many forged ones, Uniswap's [largest WETH pool](https://etherscan.io/address/0xcbcdf9626bc03e24f779434178a73a0b4bad62ed) would pay 14,048 WETH.

## Reviewer notes

### Mechanism

WBTC at 0x2260fac5 is a plain ERC20 (WBTC.sol) whose `mint` (lines 371-377) requires `msg.sender == owner` and `mintingFinished` false; its owner is the Controller at 0xca06411b. `Controller.mint` (Controller.sol 767-770) is `onlyFactory` and calls the token's mint; its factory is 0xe5a5f138. The Factory's `confirmMintRequest` (Factory.sol 363-370) is `onlyCustodian` and mints the merchant's request. The custodian is defined by the Members contract at 0x3e864057: one `custodian` address (line 272), and `isCustodian` is `addr == custodian` (lines 312-313), set by the members' owner with `setCustodian` (line 284).

At the block the custodian is 0xb0f42d18, a WalletSimple with three signers that needs two signatures for every spend (WalletSimple.sol line 9) and recovers the second with `ecrecover` (line 265). Its signers are 0x8775ed5a, 0x42ff8ce0 and 0x7ae2ccba; all three are plain accounts and the last has sent transactions, so its key is on chain. The members' owner is 0x4dbbbfb0, a multisig that needs 5 of its 9 owners, so a new custodian is one call by one known multisig.

The Controller's owner is 0x972eed35, a multisig needing six owner approvals; the token's minting is not finished and it is not paused, so the custodian is the live mint gate.

### Checks

Read at block 26,614,000: the verified source of the token (WBTC.sol), the Controller, the Factory, the Members contract and the custodian (WalletSimple.sol), `custodian()`, `signers(0..2)`, one signer's nonce, `owner()`, `required()` and `getOwners()` on the members' multisig, `paused()`, `totalSupply()`, `decimals()`, `symbol()`, `mintingFinished()` and the controller's owner.  The token's owner, the controller's `factory()` and `members()` and the factory's `controller()` are read by calls.

- What a forger can sell: Lending markets, Uniswap v4 and other venues aren't counted.
- The custodian confirms only a pending request, and only a merchant can make one; the mint goes to that merchant. On a fork at block 26,700,000 the old custodian is refused once the multisig names another.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26614000; judgment written from the verified source and the reads above.
- 2026-12-12: #2148: MEDIUM to LOW (rubric step 3, ruling on #1838: one known multisig replaces the custodian with one setting); project emptied (no check names a team); signer code checks added; price figure dropped.
- 2026-12-12: #2148: after a rejection (unproven), added calls for the token's owner, the controller's factory and members, and the factory's controller; deleted the unbacked 'ruled out' sentence.
- 2026-12-26: the merchant's part and a pool quote added (#5330); rating and value unchanged.

### Questions

- Do all three custodian signers still hold their keys, and is the wallet the one BitGo operates for WBTC? The chain names the signers but not their operator.
