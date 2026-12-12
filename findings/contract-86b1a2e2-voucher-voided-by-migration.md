---
id: contract-86b1a2e2-voucher-voided-by-migration
format: 2
title: Rent channel vouchers stop paying a payee after the payer takes code
status: confirmed
severity: LOW
justification: A payee holding a voucher loses it if the payer's account takes real code; the admin's key can upgrade first.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10#code
  proxy_of: "0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the channels to ask the voucher signer's account through ERC-1271, and settle open vouchers before migrating.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  says: the proxy's EIP-1967 slot names the channels 0x082c2006
  for: [what]
- id: recover
  bytecode: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  has: '7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0841161493f579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15'
  says: settle and close recover the voucher signer with ecrecover, s bound checked, full gas
  for: [what, evidence-1]
- id: settle-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: settle(address,uint256,bytes)
  says: the channels dispatch settle, which takes a signed voucher
  for: [what, evidence-2]
- id: close-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: close(address,uint256,bytes)
  says: and close, which also takes a signature
  for: [what, justification]
- id: voucher-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: voucherDigest(address,uint256,uint256)
  says: the voucher is an EIP-712 digest of the payee, the channel's epoch and the amount
  for: [what, evidence-1]
- id: no-1271
  bytecode: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  has: '1626ba7e'
  absent: true
  says: no ERC-1271 selector appears
  for: [what, justification]
- id: no-1271-shift
  bytecode: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  has: '630b135d3f60e11b'
  absent: true
  says: nor is that selector built by a shift
  for: [what]
- id: admin
  storage: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: the proxy's admin slot names 0x42166ee1, which can upgrade it
  for: [justification, action]
- id: key
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: the admin contract's key is 0x594aa03b, an account that has sent no transaction
  for: [justification, action]
- id: key-eoa
  code: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: empty
  says: that key has no code
  for: [justification]
- id: announce-key
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000086b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000082c20063b72a848cdddbbf7b5d47a2dd3df6afc000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: '0x46588e76fbdad89614e6f0c019d6ba3bbe95ab07e7f164120aaaf653adea7e9b'
  says: the key can announce an upgrade of this proxy (announce, 0xecec5a55)
  for: [justification, action]
- id: announce-other
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000086b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000082c20063b72a848cdddbbf7b5d47a2dd3df6afc000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1e629b72'
  says: any other caller is refused with NotKey()
  for: [justification]
- id: delay
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: DELAY()(uint256)
  is: 43200
  says: an announced upgrade waits 12 hours
  for: [notes]
- id: upgrade-call
  bytecode: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  has: '278f7943'
  says: the admin contract builds the proxy's upgradeToAndCall selector (0x278f7943 shifted left by one bit)
  for: [justification, notes]
- id: not-ended
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: ended()(bool)
  is: false
  says: the admin contract's upgrade right has not ended
  for: [justification]
- id: name
  bytecode: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  has: '44696e6552656e74'
  says: the channels' code carries the domain name DineRent
  for: [what]
- id: token
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  fn: token()(address)
  is: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  says: the channels hold the DINE token 0xe1ee4f0b
  for: [what]
- id: refund-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: refund(address,address)
  says: the channels also carry refund, the payer's exit
  for: [notes]
- id: claim-window
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  fn: CLAIM_WINDOW()(uint256)
  is: 604800
  says: a seven-day claim window
  for: [notes]
- id: supply
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: totalSupply()(uint256)
  is: 0
  says: no DINE exists at the block
  for: [what]
- id: minter
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: minter()(address)
  is: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  says: the token's minter is the contract 0x77ecf412
  for: [what]
- id: mint-minter-only
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: mint(address,uint256,uint256)()
  args: ['0x000000000000000000000000000000000000beef', 1, 0]
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'DineToken: not minter'
  says: only that minter can create DINE
  for: [what]
- id: settle-pays
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x1c8cbdc9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db800000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004149d301b104f3a973d19805615693e92897004716dc42344027e59b50b890822830242f093e02c9233aac07511d562b0446351bf5a7ef6fc415b0e01578189ccf1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  is: '0x'
  says: with a funded channel stubbed in, the payee's settle with the payer's voucher for 30 DINE succeeds
  for: [what, evidence-2]
- id: bad-signer
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x1c8cbdc9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410594766dbfbc6c6097a93317143ff170dfe717e7c4454d7e95f37480221730da32a711ddd3107cd6998867f9089bf784727d26893d56c14167e36ec194ca73c21c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: bad voucher'
  says: the same voucher signed by any key other than the payer's is refused
  for: [what, evidence-1]
- id: close-payee
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x579f5b62000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db800000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004149d301b104f3a973d19805615693e92897004716dc42344027e59b50b890822830242f093e02c9233aac07511d562b0446351bf5a7ef6fc415b0e01578189ccf1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  is: '0x'
  says: the payee closes the channel with the payer's voucher alone
  for: [what, notes]
- id: close-payer
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x579f5b6200000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000001a055690d9db800000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004149d301b104f3a973d19805615693e92897004716dc42344027e59b50b890822830242f093e02c9233aac07511d562b0446351bf5a7ef6fc415b0e01578189ccf1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: not open'
  says: the payer cannot close it, as close takes the caller as the payee
  for: [notes]
- id: refund-early
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x5e30b8a6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: not expired'
  says: before expiry the payer cannot take the deposit back with refund
  for: [what, justification]
- id: refund-early-any
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x5e30b8a6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x000000000000000000000000000000000000dead'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: not expired'
  says: nor can anyone else
  for: [what, notes]
- id: no-shorten
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x0af6ce8500000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b18d6f0'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: bad expiry'
  says: the payer cannot move the expiry earlier with fund
  for: [what, notes]
- id: settle-expired
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x1c8cbdc9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db800000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004149d301b104f3a973d19805615693e92897004716dc42344027e59b50b890822830242f093e02c9233aac07511d562b0446351bf5a7ef6fc415b0e01578189ccf1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x000000006b0cc900000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: expired'
  says: with the stubbed expiry before the block time, the voucher no longer pays
  for: [notes]
- id: refund-after
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x5e30b8a6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x000000000000000000000000000000000000dead'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x000000006b0cc900000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  is: '0x'
  says: with the stubbed expiry before the block time, anyone can refund the deposit to the payer
  for: [notes]
- id: setup-ended
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: setMinter(address)()
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x93b48d3299e5484fc5f73950dfeac25eeed0cbfe'
  reverts_with: 'DineToken: setup ended'
  says: the token's setup has ended, so even its setup role cannot change the minter
  for: [notes]
- id: set-minter-only
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: setMinter(address)()
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'DineToken: not setup'
  says: and no other caller may change the minter either
  for: [notes]
- id: setup-locked
  call: '0x93b48d3299e5484fc5f73950dfeac25eeed0cbfe'
  fn: locked()(bool)
  is: true
  says: the setup contract is locked
  for: [notes]
- id: setup-no-owner
  call: '0x93b48d3299e5484fc5f73950dfeac25eeed0cbfe'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: and has no owner
  for: [notes]
- id: token-admin
  storage: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: the DINE token is a proxy of the same admin 0x42166ee1
  for: [notes]
- id: minter-admin
  storage: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: and so is the minter
  for: [notes]
- id: minter-impl
  storage: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004f456314107c809d8fa50360846f5fa10ef14b59'
  says: the minter runs the code 0x4f456314
  for: [notes]
- id: minter-hour-guard
  bytecode: '0x4f456314107c809d8fa50360846f5fa10ef14b59'
  has: '56616c756553746f72653a20686f7572206e6f74206372656469746564'
  says: that code refuses an hour not credited (ValueStore hour not credited)
  for: [notes]
- id: minter-credits
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  fn: creditCount()(uint256)
  is: 0
  says: the minter has recorded no credit at the block
  for: [notes]
- id: minter-totals
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  fn: totals()(address)
  is: '0xe8f8071cee02ca9b8d74b8e75a425c5b7f8fba1e'
  says: its totals book is 0xe8f8071c
  for: [notes]
- id: key-nonce
  nonce: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: 0
  says: the admin contract's key has sent no transaction
  for: [notes]
- id: minter-setup-ended
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  fn: setupEnded()(bool)
  is: true
  says: the minter's setup has ended, so its wiring is fixed
  for: [notes]
- id: pay-book
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  fn: payBook()(address)
  is: '0xbf330faab9904e3edc6af3e6df68abe0b1d5437b'
  says: the minter's pay book is 0xbf330faa
  for: [what, notes]
- id: credit-pay-book-only
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  data: '0xd2e6b28000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ValueStore: not pay book'
  says: the hour credit 0xd2e6b280, which mints DINE, refuses any caller but the pay book
  for: [what, notes]
- id: fight-pay-book-only
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  data: '0x73a77dee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ValueStore: not pay book'
  says: so does the minter's other minting entry, 0x73a77dee
  for: [notes]
- id: credit-from-pay-book
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  data: '0xd2e6b28000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbf330faab9904e3edc6af3e6df68abe0b1d5437b'
  is: '0x'
  says: called by the pay book, the hour credit for hour 0 succeeds at the block
  for: [notes]
- id: pay-book-impl
  storage: '0xbf330faab9904e3edc6af3e6df68abe0b1d5437b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f3b8574085eaf941becaad0a1687fc196210155e'
  says: the pay book is a proxy of the code 0xf3b85740
  for: [notes]
- id: post-open
  call: '0xbf330faab9904e3edc6af3e6df68abe0b1d5437b'
  data: '0xdc86328900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'PayBook: deposit below 0.005 ETH'
  says: the pay book's post 0xdc863289 lets any caller past its setup guard and stops only at the 0.005 ETH deposit
  for: [notes]
- id: first-credit
  tx: '0x751d936466a57d7bf551f8dbe81b09358cc8de933ce60d5d39267cd59b3a0b4e'
  to: '0xfb2e27e435c4b97561457c4b0b74bbea0682499d'
  ok: true
  says: the first hours were credited in a transaction to 0xfb2e27e4 in block 26,595,439, after the block
  for: [notes]
- id: credits-later
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  fn: creditCount()(uint256)
  at: 26607702
  is: 18
  says: by block 26,607,702 the minter had recorded 18 credits
  for: [notes]
- id: minter-impl-later
  storage: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  at: 26607702
  is: '0x0000000000000000000000004f456314107c809d8fa50360846f5fa10ef14b59'
  says: on the same code 0x4f456314 as at the block
  for: [notes]
sources:
- who: "skylenet:T-01a26175-b6fd-7519-8dd3-1d0c1687ffc0"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5531, claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show settle and close recover the voucher signer with ecrecover, no 1271; the admin's key (live, no code) can announce an upgrade; DINE supply 0 shows the path dormant."
  claims: "71222f9e3435cf935bec611f6cd498e26df0f378ff76e72d475fa9d6bc2bf87e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover-only settle/close (recover, no-1271), payee-only close and no refund or earlier expiry before expiry (stubbed calls) settle it; it says DINE has no supply and liveness is open"
  claims: "6a67ecbca040ac7769f4a8e85032ee5319f81e5bf002b822e4b26cd0eac5fcfa"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover-only settle/close (recover, no-1271), payee-only close and no refund before expiry (stubbed calls); minting only via the pay book (guards) with no credit at the block"
  claims: "9b513535d7fd600b969ee8225315f0b54086c20c59e2e9ae13fb09ba8cc7d084"
related: [contract-67586010-voucher-voided-by-migration]
---

## What happens

Rent's channels pay a payee on the payer's signed voucher; settle and close check it with ecrecover only. The payer cannot reclaim the deposit before expiry, so if its account takes real code first, the payee goes unpaid. No DINE exists at the block; only the pay book can credit hours that mint it.

## Evidence

- [The channels](https://etherscan.io/address/0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10#code) recover the voucher signer with ecrecover in settle and close, and never call ERC-1271.
- [settle](https://etherscan.io/address/0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10#code) pays against a signed voucher whose digest voucherDigest builds.

## Reviewer notes

### Mechanism

The proxy 0x86b1a2e2 delegatecalls 0x082c2006. A payer funds a channel to a payee with fund (0x0af6ce85): a DINE deposit and an expiry it cannot bring forward. The payee calls settle (0x1c8cbdc9) or close (0x579f5b62) with the payer's address, an amount and a voucher; both rebuild the EIP-712 digest of (payee, channel epoch, amount), recover it with ecrecover and require the payer. Both refuse once the expiry has passed; refund (0x5e30b8a6) then returns the deposit to the payer, called by anyone, and refuses before. So the payee relies on the voucher until expiry, and only a migrating payer can void it in that time. No branch reads the signer's code size or calls ERC-1271. The proxy's admin 0x42166ee1 is a contract whose key 0x594aa03b (no code, no transaction sent) announces an upgrade; after a 12-hour delay its carryOut calls the proxy's upgradeToAndCall, and the right has not ended.

### Checks

- Header facts at block 26,590,000; row 429 of the post-snapshot proxy rows (#524).
- Channel paths: calls at the block with a funded channel stubbed in.
- State: the channels hold DINE 0xe1ee4f0b, with no supply at the block. Only the minter 0x77ecf412 can mint, and setMinter refuses every caller (setup contract 0x93b48d32 locked, no owner). The minter's setup has ended and its pay book is 0xbf330faa. Its two minting entries, hour credit 0xd2e6b280 and fight costs 0x73a77dee, refuse every other caller (the totals book 0xe8f8071c too); from the pay book the credit succeeds. The pay book's post takes any caller to its 0.005 ETH deposit check. No hour was credited by the block: open but dormant.
- Later blocks (at, and one transaction): the first hours were credited in block 26,595,439, and by block 26,607,702 the minter had recorded 18 credits on the same code.
- Not covered: fund signatures, bills and receipts; this card is about vouchers.
- Rating: PQ-15; the payer cannot take the deposit back before expiry, and the live upgrade path makes it LOW; the key is presumed live.

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
- 2026-12-11: checked by parithosh:01a257b2-5531 (task #1527): re-rated MEDIUM to LOW (step 2, a live key can upgrade); mechanism's proxy and admin corrected; dormant state added.
- 2026-12-11: checked by parithosh:01a25a43-beea (task #1856): refund only after expiry and close by the payee settled with stubbed calls, so PQ-15 and LOW stand; after the reader's rejection the expiry stubs moved before the block time, the dormant claim withdrawn and the minter's guards made a question; back to candidate.
- 2026-12-11: checked by parithosh:01a25b36-9d47 (task #1926): setMinter checked to refuse every caller but the setup role; the question narrowed to the hour-credit path.
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #1926): only the pay book credits hours, none by the block; LOW stands; question closed.
