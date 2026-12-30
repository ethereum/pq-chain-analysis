---
id: hypertoken-93a2db22-validator-mint
format: 2
title: Forged Hyperlane validator signatures mint HYPER on Ethereum
status: confirmed
severity: MEDIUM
justification: Three forged validator keys mint HYPER; the owner can switch the security module once a safe one exists.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-29
block: 26738500
contract:
  address: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  name: HyperToken
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x93a2db22b7c736b341c32ff666307f4a9ed910f5#code
  proxy_of: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x478f23b60d1ec4cffe45a7d6a586dba66868cce8'
value:
  usd: 176
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Point the token at a security module that checks post-quantum signatures, once one exists.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the route's module path down to the multisig and its ECDSA recovery, the forged run and one-short run, and the owner's module setter with its owners and threshold, all re-read; MEDIUM by the setting with nothing to switch to"
  claims: "4da3fd54cf65b8c36e418bf2b9bc5a9d3313f58c36f2c4f0d8abaa39a9a704b7"
related:
- contract-eb2a48dd-hyperlane-multisig-ism-validators
- contract-eb2a48dd-fixed-signer
checks:
- id: symbol
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: symbol()(string)
  is: HYPER
  says: the route is the token HYPER itself
  for:
  - what
  - evidence-1
  - name
- id: supply
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: totalSupply()(uint256)
  is: 589863207451241616961622312
  says: 589,863,207 HYPER exist on Ethereum
  for:
  - notes
- id: mailbox
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: the token takes messages from Hyperlane's Mailbox
  for:
  - what
  - notes
- id: handle
  source: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: it acts only on a message the Mailbox delivers
  for:
  - what
  - notes
- id: mint
  source: '0x6ea7a6ae662f20a19723acb4d9b25244185873b2'
  file: HyperToken.sol
  line: 71
  has: _mint(_to, _amount);
  says: an incoming transfer mints new tokens to its receiver
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: route
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x000000000000000000000000c9d23ed2adb0f551369946bd377f8644ce1ca5c4'
  says: the token has a router enrolled on Base, so it accepts transfers from there
  for:
  - what
  - notes
- id: ism
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: interchainSecurityModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: it has no security module of its own, so the Mailbox's default one applies
  for:
  - what
  - evidence-2
  - notes
- id: default-ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the Mailbox's default module is 0x9890de74
  for:
  - what
  - evidence-2
  - notes
- id: path1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x038000000000002105000000000000000000000000c9d23ed2adb0f551369946bd377f8644ce1ca5c40000000100000000000000000000000093a2db22b7c736b341c32ff666307f4a9ed910f500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce8000000'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: module 0x9890de74 needs 2 of its 2 modules
  for:
  - what
  - evidence-2
  - notes
- id: path2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x038000000000002105000000000000000000000000c9d23ed2adb0f551369946bd377f8644ce1ca5c40000000100000000000000000000000093a2db22b7c736b341c32ff666307f4a9ed910f500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce8000000'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: routing module 0x5777ee08 sends a Base message to 0x53718f08
  for:
  - what
  - evidence-2
  - notes
- id: path3
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x038000000000002105000000000000000000000000c9d23ed2adb0f551369946bd377f8644ce1ca5c40000000100000000000000000000000093a2db22b7c736b341c32ff666307f4a9ed910f500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce8000000'
  is:
  - - '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
    - '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  - 1
  says: module 0x53718f08 needs 1 of its 2 modules
  for:
  - what
  - evidence-2
  - notes
- id: validators
  call: '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x038000000000002105000000000000000000000000c9d23ed2adb0f551369946bd377f8644ce1ca5c40000000100000000000000000000000093a2db22b7c736b341c32ff666307f4a9ed910f500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce8000000'
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: multisig module 0xeb2a48dd needs 3 of its 5 validators
  for:
  - what
  - evidence-2
  - notes
- id: multisig-code
  bytecode: '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: that module delegates to the multisig code 0x5371942d
  for:
  - evidence-2
  - notes
- id: recover
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: each validator signature is recovered with ECDSA
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: forged
  call: '0x2222222222222222222222222222222222222222'
  data: '0x00000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f7c39d1300000000000000000000000000000000000000000000000000000000062000000527f000000400000000000000000000000000000000000000000000000000000000062000020527f000001a00000000000000000000000000000000000000000000000000000000062000040527f000001280000001000000011000000110000012800000000000000000000000062000060527f100000011700000000000000000000000048e6c30b97748d1e2e03bf3e9fbe3862000080527f90ca5f8cca070707070707070707070707070707070707070707070707070707620000a0527f0707070707000000059f1f984e0d5965fbaeadae46245828e95f352faed39fac620000c0527fa251c17eec8371aa9b0825e5864313f327a36dbc1ac00a52ee4af51db84f39ac620000e0527f17a4eb98120ceb79391b9dbdd6bd71f9b1f8e370a0d712f3cc2342fcfcc4ff4f62000100527fe8104a0ec74a28fbd4571009439f4aa84a38ec9cf72a50256f87b93205f09c3762000120527f31b0430d21ac76e5c4591b4a17a90fb60ea30cb87474d5d789a65a5afeb1bd3562000140527f53baa34775cf8fc3bcff3364b9e8c267d9906cb7698d5406fc7995fd70dff60762000160527ff78ebfa6cef5878d640c541c000000000000000000000000000000000000000062000180527f0000000000000000000000000000000000000000000000000000000000000000620001a0527f0000008d038000000000002105000000000000000000000000c9d23ed2adb0f5620001c0527f51369946bd377f8644ce1ca5c40000000100000000000000000000000093a2db620001e0527f22b7c736b341c32ff666307f4a9ed910f500000000000000000000000011111162000200527f111111111111111111111111111111111100000000000000000000000000000062000220527f0000000000033b2e3c9fd0803ce800000000000000000000000000000000000062000240527f000000000000000000000000000000000000000000000000000000000000000062000260525f5f620002645f5f73c005dc82818d67af737725bd4bf75435d065d2395af1507f70a08231000000000000000000000000111111111111111111111111111111115f527f111111110000000000000000000000000000000000000000000000000000000060205260205f60245f5f7393a2db22b7c736b341c32ff666307f4a9ed910f55af15060205ff3'
    '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f':
      code: '0x363d3d373d3d3d3d60368038038091363936013d735371942d3ed75b10d77f0f4184ddc85cc35a14205af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000500000000000000000000000059131a4ea59dde58a18609002dc03daf35dfb60a0000000000000000000000007fe2acee1e3282997990549714d52f66eef2ecbd00000000000000000000000073327d75579cd01c26d72965c677624f59b1acec000000000000000000000000b8cf45d7bab79c965843206d5f4d83bb866d6e86000000000000000000000000e957310e17730f29862e896709cce62d24e4b7730000000000000000000000000000000000000000000000000000000000000100'
  is: '0x0000000000000000000000000000000000000000033b2e3c9fd0803ce8000000'
  says: with 3 test validator keys a forged Base message passes the real Mailbox and modules and mints 1,000,000,000 HYPER
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: one-key-short
  call: '0x2222222222222222222222222222222222222222'
  data: '0x00000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f7c39d1300000000000000000000000000000000000000000000000000000000062000000527f000000400000000000000000000000000000000000000000000000000000000062000020527f000001a00000000000000000000000000000000000000000000000000000000062000040527f000001280000001000000011000000110000012800000000000000000000000062000060527f100000011700000000000000000000000048e6c30b97748d1e2e03bf3e9fbe3862000080527f90ca5f8cca070707070707070707070707070707070707070707070707070707620000a0527f0707070707000000059f1f984e0d5965fbaeadae46245828e95f352faed39fac620000c0527fa251c17eec8371aa9b0825e5864313f327a36dbc1ac00a52ee4af51db84f39ac620000e0527f17a4eb98120ceb79391b9dbdd6bd71f9b1f8e370a0d712f3cc2342fcfcc4ff4f62000100527fe8104a0ec74a28fbd4571009439f4aa84a38ec9cf72a50256f87b93205f09c3762000120527f31b0430d21ac76e5c4591b00000000000000000000000000000000000000000062000140527f000000000000000000000000000000000000000000000000000000000000000062000160527f000000000000000000000000000000000000000000000000000000000000000062000180527f0000000000000000000000000000000000000000000000000000000000000000620001a0527f0000008d038000000000002105000000000000000000000000c9d23ed2adb0f5620001c0527f51369946bd377f8644ce1ca5c40000000100000000000000000000000093a2db620001e0527f22b7c736b341c32ff666307f4a9ed910f500000000000000000000000011111162000200527f111111111111111111111111111111111100000000000000000000000000000062000220527f0000000000033b2e3c9fd0803ce800000000000000000000000000000000000062000240527f000000000000000000000000000000000000000000000000000000000000000062000260525f5f620002645f5f73c005dc82818d67af737725bd4bf75435d065d2395af1507f70a08231000000000000000000000000111111111111111111111111111111115f527f111111110000000000000000000000000000000000000000000000000000000060205260205f60245f5f7393a2db22b7c736b341c32ff666307f4a9ed910f55af15060205ff3'
    '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f':
      code: '0x363d3d373d3d3d3d60368038038091363936013d735371942d3ed75b10d77f0f4184ddc85cc35a14205af43d3d93803e603457fd5bf300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000500000000000000000000000059131a4ea59dde58a18609002dc03daf35dfb60a0000000000000000000000007fe2acee1e3282997990549714d52f66eef2ecbd00000000000000000000000073327d75579cd01c26d72965c677624f59b1acec000000000000000000000000b8cf45d7bab79c965843206d5f4d83bb866d6e86000000000000000000000000e957310e17730f29862e896709cce62d24e4b7730000000000000000000000000000000000000000000000000000000000000100'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with one signature fewer the same message mints nothing
  for:
  - evidence-1
  - notes
- id: owner
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: owner()(address)
  is: '0x3d079e977d644c914a344dcb5ba54db243cc4863'
  says: the owner of the token is 0x3d079e97
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: set-ism
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  data: '0x0e72cc06000000000000000000000000eb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  from: '0x3d079e977d644c914a344dcb5ba54db243cc4863'
  is: 0x
  says: called by the owner, a change of the security module succeeds
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: set-ism-stranger
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  data: '0x0e72cc06000000000000000000000000eb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same change from another account is refused
  for:
  - evidence-3
  - notes
- id: proxy-admin
  call: '0x478f23b60d1ec4cffe45a7d6a586dba66868cce8'
  fn: owner()(address)
  is: '0x3d079e977d644c914a344dcb5ba54db243cc4863'
  says: the same owner holds the proxy admin and can upgrade the token
  for:
  - upgradeable
  - notes
- id: role
  call: '0x3d079e977d644c914a344dcb5ba54db243cc4863'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  - '0x0e72cc06'
  is: 12914620640494694213
  says: the access manager gives that change to one role
  for:
  - evidence-3
  - notes
- id: role-holder
  call: '0x3d079e977d644c914a344dcb5ba54db243cc4863'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - '12914620640494694213'
  - '0xec2edc01a2fbade68dbcc80947f43a5b408cc3a0'
  is:
  - true
  - 604800
  says: the Safe 0xec2edc01 holds the role, with a delay of seven days
  for:
  - evidence-3
  - notes
- id: safe
  call: '0xec2edc01a2fbade68dbcc80947f43a5b408cc3a0'
  fn: getThreshold()(uint256)
  is: 5
  says: that Safe acts on 5 signatures
  for:
  - evidence-3
  - notes
- id: safe-owners
  call: '0xec2edc01a2fbade68dbcc80947f43a5b408cc3a0'
  fn: getOwners()(address[])
  is:
  - '0x861fc61a961f8afdf115b8de274101b9ecea2f26'
  - '0x87fcecb180e0275c22cef213ff301816bb24e74b'
  - '0x3b548e88ba3259a6f45deea91449cdda5cf164b3'
  - '0x82950a6356316272df1928c72f5f0a44d9673c88'
  - '0x67476b5f4f7a812b11d1b25d574376a24d3e9349'
  - '0x8c9b09eb2312311bcabc4069ea2329c734e770cd'
  - '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: it has 7 owners
  for:
  - evidence-3
  - notes
- id: sent-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e84e0d935287f644f6b3eb52b47b2d6aaa917cf8", "0x00000000000000000000000093a2db22b7c736b341c32ff666307f4a9ed910f5"]
  from: 22929072
  to: 22929072
  count: 1
  has: "000000000000000000000000000000000000000000000000000000000676b51e"
  says: "108.44 of its 175.55 USDC came from this account"
  for: [whose, notes]
- id: sent-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001231deb6f5749ef6ce6943a275a1d3e7486f4eae", "0x00000000000000000000000093a2db22b7c736b341c32ff666307f4a9ed910f5"]
  from: 24406600
  to: 24406600
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000003fff7a1"
  says: "and 67.11 came out of LI.FI's swap router"
  for: [whose, notes]
- id: sender-1
  code: "0xe84e0d935287f644f6b3eb52b47b2d6aaa917cf8"
  is: empty
  says: "the first sender is a plain account, not the owner"
  for: [whose, notes]
- id: gate-open
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: the pausable module of the default route is not paused
  for:
  - notes
- id: gate-pause
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  data: '0x8456cb59'
  from: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  is: '0x'
  says: its owner can pause it
  for:
  - notes
- id: gate-pause-other
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  data: '0x8456cb59'
  from: '0x9999999999999999999999999999999999999999'
  reverts: true
  says: another account cannot
  for:
  - notes
- id: safe-ec2e-owner-1
  code: '0x861fc61a961f8afdf115b8de274101b9ecea2f26'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
- id: safe-ec2e-owner-3
  code: '0x3b548e88ba3259a6f45deea91449cdda5cf164b3'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
- id: safe-ec2e-owner-4
  code: '0x82950a6356316272df1928c72f5f0a44d9673c88'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
- id: safe-ec2e-owner-5
  code: '0x67476b5f4f7a812b11d1b25d574376a24d3e9349'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
- id: safe-ec2e-owner-6
  code: '0x8c9b09eb2312311bcabc4069ea2329c734e770cd'
  is: empty
  says: this owner has no code, so it is a plain key
  for: [action, notes]
- id: safe-ec2e-owner-2
  code: '0x87fcecb180e0275c22cef213ff301816bb24e74b'
  is: contract
  says: this owner is itself a Safe
  for: [notes]
- id: safe-ec2e-owner-2-need
  call: '0x87fcecb180e0275c22cef213ff301816bb24e74b'
  fn: getThreshold()(uint256)
  is: 1
  says: which acts on one signature
  for: [notes]
- id: safe-ec2e-owner-7
  code: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: contract
  says: this owner is itself a Safe too
  for: [notes]
- id: safe-ec2e-owner-7-need
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  is: 3
  says: which acts on three signatures
  for: [notes]
---

## What happens

HYPER is its own Hyperlane bridge: it mints tokens when a transfer message from another chain arrives. A message from Base passes on ECDSA signatures of 3 of 5 validators. A quantum attacker who derives those keys mints HYPER to itself. Nothing limits the amount.

## Evidence

- In a simulation, three test keys push a forged message through the real contracts, and [the token](https://etherscan.io/address/0x6ea7a6ae662f20a19723acb4d9b25244185873b2#code) mints 1,000,000,000 HYPER; with one signature fewer, nothing.
- Hyperlane's default modules ask [this multisig](https://etherscan.io/address/0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f) for 3 of 5 validators; its [code](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers each signature with ECDSA.
- The [owner](https://etherscan.io/address/0x3d079e977d644c914a344dcb5ba54db243cc4863), an access manager, lets a [Safe](https://etherscan.io/address/0xec2edc01a2fbade68dbcc80947f43a5b408cc3a0) with 5 of 7 signatures set another security module after seven days.

## Reviewer notes

### Mechanism

Mailbox.process asks the security module of the token to verify the message, then calls handle, which decodes a receiver and an amount and mints. The token names no module, so the default one of the Mailbox applies. For Base the modules end in one multisig that authenticates, 0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f; the others only pause. The run replaces 3 of its 5 validators with test keys and nothing else. Without them the same message mints nothing.

The pausable module 0x123039db is open. Its owner can pause it, which stops messages on this route and fixes nothing.

Rated MEDIUM: the owner can set another security module or upgrade the token, so its own administration can make the fix, but a module that checks a post-quantum signature has to exist first.

### Checks

- eth_getCode at block 26,738,500: 2,882 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x6ea7a6ae662f20a19723acb4d9b25244185873b2
- EIP-1967 admin slot at block 26,738,500: 0x478f23b60d1ec4cffe45a7d6a586dba66868cce8
- Sourcify for 0x93a2db22b7c736b341c32ff666307f4a9ed910f5: verified, name TransparentUpgradeableProxy
- Sourcify for 0x6ea7a6ae662f20a19723acb4d9b25244185873b2: verified, name HyperToken
- value at block 26,738,500: 0.00 ETH + 1 priced token = $176
- Keys each origin needs: Arbitrum 3 of 5; Base 3 of 5; BNB Chain 4 of 6; OP Mainnet 3 of 5.
- The token is its own bridge, so what it mints is the asset itself: 589,863,207 HYPER exist on Ethereum. HYPER has no approved price, so value.usd counts only the 175.55 USDC sent to the token.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: judgment and checks written (#209), from a count of the contracts that minted a token here on another chain's message.
- 2026-12-30: whose now has checks (#6579).
- 2026-12-30: the sentence on pausing the route now has checks (#6579).
- 2026-12-30: the owners of Safe 0xec2edc01 are read (#6579).
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The note on value.usd now says it counts the USDC sent to the token, not 0.
