---
id: contract-86b1a2e2-voucher-voided-by-migration
format: 2
title: Rent channel vouchers stop paying a payee after the payer takes code
status: confirmed
severity: HIGH
justification: A payee holding a voucher loses it if the payer's account takes real code; the admin's key can announce an upgrade.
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
  says: the code checks s against the secp256k1 half-order and calls the ecrecover precompile with all its gas
  for: [what, evidence-1]
- id: settle-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: settle(address,uint256,bytes)
  says: the channels' code has settle(address,uint256,bytes)
  for: [what, evidence-2]
- id: close-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: close(address,uint256,bytes)
  says: and close(address,uint256,bytes)
  for: [what, justification]
- id: voucher-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: voucherDigest(address,uint256,uint256)
  says: the channels' code has voucherDigest(address,uint256,uint256)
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
  says: the proxy's EIP-1967 admin slot names 0x42166ee1
  for: [justification, action]
- id: key
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: the admin contract's key is 0x594aa03b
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
  says: the same call from 0x…dead reverts with 0x1e629b72
  for: [justification]
- id: delay
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: DELAY()(uint256)
  is: 43200
  says: the admin contract's DELAY() is 43200 seconds (12 hours)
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
  says: the admin contract's ended() returns false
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
  says: the channels' token() is 0xe1ee4f0b
  for: [what]
- id: refund-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: refund(address,address)
  says: the channels' code also has refund(address,address)
  for: [notes]
- id: claim-window
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  fn: CLAIM_WINDOW()(uint256)
  is: 604800
  says: CLAIM_WINDOW() is 604800 seconds (seven days)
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
  says: 'mint from 0x…dead reverts "DineToken: not minter"'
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
  says: 'the same voucher signed by another key is refused ("Rent: bad voucher")'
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
  says: 'the payer''s close call reverts "Rent: not open"'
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
  says: nor can 0x…dead
  for: [what, notes]
- id: no-shorten
  call: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  data: '0x0af6ce8500000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b18d6f0'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override: {"0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c": {"stateDiff": {"0xfc02702d20b28754ab59cde6fac8add49201edbf547b8479074797cda0a5d3da": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: bad expiry'
  says: 'the payer''s fund with an earlier expiry reverts "Rent: bad expiry"'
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
  says: with the stubbed expiry before the block time, 0x…dead's refund succeeds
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
  says: 'nor can 0x…dead ("DineToken: not setup")'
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
  says: the DINE token's EIP-1967 admin slot also names 0x42166ee1
  for: [notes]
- id: minter-admin
  storage: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: and so does the minter's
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
  says: the minter's setupEnded() is true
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
  says: 'the minter''s 0xd2e6b280 reverts "ValueStore: not pay book" for 0x…dead'
  for: [what, notes]
- id: fight-pay-book-only
  call: '0x77ecf412a27c1f0eebc4b83dd16848fdf675dbc7'
  data: '0x73a77dee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ValueStore: not pay book'
  says: so does its 0x73a77dee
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
  says: 'the pay book''s post 0xdc863289 from 0x…dead reverts "PayBook: deposit below 0.005 ETH"'
  for: [notes]
- id: first-credit
  tx: '0x751d936466a57d7bf551f8dbe81b09358cc8de933ce60d5d39267cd59b3a0b4e'
  to: '0xfb2e27e435c4b97561457c4b0b74bbea0682499d'
  ok: true
  says: a transaction to 0xfb2e27e4 in block 26,595,439, after the block, succeeded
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
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- who: "skylenet:T-01a26175-b6fd-7519-8dd3-1d0c1687ffc0, DeepSeek"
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
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stubbed settle, close, refund and expiry calls show the payee relies on the payer's voucher until expiry; all-gas recovery, no ERC-1271; only the payer could vouch"
  claims: "09ca6d9d19034b109b33d4f415ec3b9fab2b1f825eaed750cc4d4221e117f809"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R4: until expiry the payee's only claim is the payer's voucher (settle-pays, refund-early), which a migrated payer voids; only an upgrade the admin's live key can announce prevents it. Every check re-ran at the block."
  claims: "70b276de9296c940033a274ca5e0d486b5a1120e34ccdc9fc7b4775f1d81a128"
related: [contract-67586010-voucher-voided-by-migration]
---

## What happens

Rent's channels pay a payee on the payer's voucher, recovered with ecrecover. If the payer takes real code before expiry, the payee goes unpaid. No DINE exists yet. Neither amended rule helps: only the payer's own code could vouch, which the payee cannot force; warming changes only the price.

## Evidence

- [The channels](https://etherscan.io/address/0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10#code) recover the voucher signer with ecrecover and have no ERC-1271 selector.
- [settle](https://etherscan.io/address/0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10#code) succeeds with the payer's voucher on a stubbed funded channel and refuses the same voucher signed by another key.

## Reviewer notes

### Mechanism

The proxy 0x86b1a2e2's EIP-1967 slot names 0x082c2006, whose code carries the name DineRent and has settle, close, refund and voucherDigest. A payer's fund with an earlier expiry reverts "Rent: bad expiry". The payee calls settle or close with the payer's address, an amount and a voucher: on a stubbed funded channel both succeed with the payer's voucher, settle refuses the same voucher signed by another key ("Rent: bad voucher"), and the payer's own close reverts "Rent: not open". The code checks s and calls the ecrecover precompile with all its gas; no ERC-1271 selector appears. With the stubbed expiry past, settle reverts "Rent: expired" and refund from 0x…dead succeeds; before it, refund reverts "Rent: not expired" for the payer and for 0x…dead. So the payee relies on the voucher until expiry. The proxy's admin slot names 0x42166ee1, whose key 0x594aa03b (no code, nonce 0) can announce an upgrade of this proxy; its DELAY() is 12 hours, its code holds the upgradeToAndCall selector, and ended() is false.

Rated HIGH (R4, the owner, 2026-12-25): the payee loses the voucher without the update.

### Checks

- Header facts at block 26,590,000; row 429 of the post-snapshot proxy rows (#524).
- Later: by block 26,607,702 the minter's creditCount() was 18.
- Not covered: anything but the voucher path.
- Rating: PQ-15; an upgrade the admin's key can announce, but the payee loses the voucher without it, so HIGH under R4.

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
- 2026-12-11: checked by parithosh:01a257b2-5531 (task #1527): re-rated MEDIUM to LOW (step 2, a live key can upgrade); mechanism's proxy and admin corrected; dormant state added.
- 2026-12-11: checked by parithosh:01a25a43-beea (task #1856): refund only after expiry and close by the payee settled with stubbed calls, so PQ-15 and LOW stand; after the reader's rejection the expiry stubs moved before the block time, the dormant claim withdrawn and the minter's guards made a question; back to candidate.
- 2026-12-11: checked by parithosh:01a25b36-9d47 (task #1926): setMinter checked to refuse every caller but the setup role; the question narrowed to the hour-credit path.
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #1926): only the pay book credits hours, none by the block; LOW stands; question closed.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the payee loses the voucher without the update.

