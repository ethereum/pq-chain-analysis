---
id: contract-67586010-voucher-voided-by-migration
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
  address: "0x67586010a38776a63f4c74fbbcd7098416a060f7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x67586010a38776a63f4c74fbbcd7098416a060f7#code
  proxy_of: "0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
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
  storage: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  says: the proxy's EIP-1967 slot names the channels 0x294af683
  for: [what]
- id: recover
  bytecode: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  has: '7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0841161493f579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15'
  says: the code calls ecrecover (precompile 1) with all gas, after checking s against the upper bound
  for: [what, evidence-1]
- id: settle-sel
  selector: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  fn: settle(address,uint256,bytes)
  says: the channels dispatch settle(address,uint256,bytes)
  for: [what, evidence-2]
- id: close-sel
  selector: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  fn: close(address,uint256,bytes)
  says: and close(address,uint256,bytes)
  for: [what, justification]
- id: voucher-sel
  selector: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  fn: voucherDigest(address,uint256,uint256)
  says: and voucherDigest(address,uint256,uint256)
  for: [what, evidence-1]
- id: no-1271
  bytecode: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  has: '1626ba7e'
  absent: true
  says: no ERC-1271 selector appears
  for: [what, justification]
- id: no-1271-shift
  bytecode: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  has: '630b135d3f60e11b'
  absent: true
  says: nor is that selector built by a shift
  for: [what]
- id: admin
  storage: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the proxy's EIP-1967 admin slot names 0x4841eb2b
  for: [justification, action]
- id: key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: the admin contract's key() is 0x594aa03b
  for: [justification, action]
- id: key-eoa
  code: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: empty
  says: that key has no code
  for: [justification]
- id: announce-key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000067586010a38776a63f4c74fbbcd7098416a060f70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000294af683647bf599c89ad8d53fe2bf0c50ebf7fd000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: '0xe59ff49be69c193618cdf84bd73dea7395078dd273b0038fb99b605f3b4963c9'
  says: the key can announce an upgrade of this proxy (announce, 0xecec5a55)
  for: [justification, action]
- id: announce-other
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000067586010a38776a63f4c74fbbcd7098416a060f70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000294af683647bf599c89ad8d53fe2bf0c50ebf7fd000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1e629b72'
  says: any other caller is refused with NotKey()
  for: [justification]
- id: delay
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: DELAY()(uint256)
  is: 43200
  says: the admin contract's DELAY() is 43,200 seconds (12 hours)
  for: [notes]
- id: upgrade-call
  bytecode: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  has: '278f7943'
  says: the admin contract's code holds 0x278f7943, upgradeToAndCall's selector 0x4f1ef286 shifted right by one bit
  for: [justification, notes]
- id: not-ended
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: ended()(bool)
  is: false
  says: the admin contract's ended() reads false
  for: [justification]
- id: name
  bytecode: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  has: '44696e6552656e74'
  says: the channels' code holds the text DineRent
  for: [what]
- id: token
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  fn: token()(address)
  is: '0x7277e20423d62b5bc0511c2546b168a80c0b4633'
  says: the channels' token() is 0x7277e204
  for: [what]
- id: refund-sel
  selector: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  fn: refund(address,address)
  says: the channels dispatch refund(address,address)
  for: [notes]
- id: claim-window
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  fn: CLAIM_WINDOW()(uint256)
  is: 604800
  says: CLAIM_WINDOW() is 604,800 seconds (seven days)
  for: [notes]
- id: supply
  call: '0x7277e20423d62b5bc0511c2546b168a80c0b4633'
  fn: totalSupply()(uint256)
  is: 0
  says: no DINE exists at the block
  for: [what]
- id: minter
  call: '0x7277e20423d62b5bc0511c2546b168a80c0b4633'
  fn: minter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no minter yet
  for: [what]
- id: mint-closed
  call: '0x7277e20423d62b5bc0511c2546b168a80c0b4633'
  fn: mint(address,uint256,uint256)()
  args: ['0x000000000000000000000000000000000000beef', 1, 0]
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'DineToken: setup not ended'
  says: 'a mint from 0xdead reverts "DineToken: setup not ended"'
  for: [what]
- id: settle-pays
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x1c8cbdc9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415d6c386b384d513204d493cfaa54b2bdbc9358053b9255a731440b2dff8288dd04b76e7482ae753d8dbc1511bc46aa6e7181a19fcfb4834d02fcffb0bc00d7891c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  is: '0x'
  says: with a funded channel stubbed in, the payee's settle with the payer's voucher for 30e18 units succeeds
  for: [what, evidence-2]
- id: bad-signer
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x1c8cbdc9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415ad9e95843f045bc7896e9fc0482197975b9727c126e3708e598d751e10c7cb26246f535b431183042aa7826faa8e9563c1a167c464987322abc4017c41c1e2c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: bad voucher'
  says: 'the same voucher signed by another key is refused ("Rent: bad voucher")'
  for: [what, evidence-1]
- id: close-payee
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x579f5b62000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415d6c386b384d513204d493cfaa54b2bdbc9358053b9255a731440b2dff8288dd04b76e7482ae753d8dbc1511bc46aa6e7181a19fcfb4834d02fcffb0bc00d7891c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  is: '0x'
  says: with the stubbed channel, the payee's close with the payer's voucher succeeds
  for: [what, notes]
- id: close-payer
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x579f5b6200000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415d6c386b384d513204d493cfaa54b2bdbc9358053b9255a731440b2dff8288dd04b76e7482ae753d8dbc1511bc46aa6e7181a19fcfb4834d02fcffb0bc00d7891c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: not open'
  says: 'close called by the payer, naming the payee as payer, reverts "Rent: not open"'
  for: [notes]
- id: refund-early
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x5e30b8a6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: not expired'
  says: before expiry the payer cannot take the deposit back with refund
  for: [what, justification]
- id: refund-early-any
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x5e30b8a6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x000000000000000000000000000000000000dead'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: not expired'
  says: nor can anyone else
  for: [what, notes]
- id: no-shorten
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x0af6ce8500000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b18d6f0'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: bad expiry'
  says: the payer cannot move the expiry earlier with fund
  for: [what, notes]
- id: settle-expired
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x1c8cbdc9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415d6c386b384d513204d493cfaa54b2bdbc9358053b9255a731440b2dff8288dd04b76e7482ae753d8dbc1511bc46aa6e7181a19fcfb4834d02fcffb0bc00d7891c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x000000006b0cc900000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: expired'
  says: with the stubbed expiry before the block time, the voucher no longer pays
  for: [notes]
- id: refund-after
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x5e30b8a6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x000000000000000000000000000000000000dead'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x000000006b0cc900000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  is: '0x'
  says: with the stubbed expiry before the block time, anyone can refund the deposit to the payer
  for: [notes]
- id: setup-role
  call: '0x7277e20423d62b5bc0511c2546b168a80c0b4633'
  fn: setup()(address)
  is: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  says: the DINE setup role is held by the contract 0x14f63914
  for: [what, notes]
- id: setup-owner
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  fn: owner()(address)
  is: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  says: that setup contract's owner is 0xcf1959eb
  for: [notes]
- id: owner-eoa
  code: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  is: empty
  says: the owner has no code
  for: [notes]
- id: owner-live
  nonce: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  is: 325
  says: and has sent 325 transactions
  for: [notes]
- id: set-minter
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  data: '0x44b3d8c80000000000000000000000007277e20423d62b5bc0511c2546b168a80c0b463300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000024fca3b5aa000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000'
  from: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  is: '0x'
  says: the owner's call to the setup contract (0x44b3d8c8) carrying the token's setMinter (0xfca3b5aa) succeeds
  for: [notes]
- id: set-minter-other
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  data: '0x44b3d8c80000000000000000000000007277e20423d62b5bc0511c2546b168a80c0b463300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000024fca3b5aa000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'DineSetup: not owner'
  says: nobody else can
  for: [notes]
- id: end-only-lock
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  data: '0x44b3d8c80000000000000000000000007277e20423d62b5bc0511c2546b168a80c0b4633000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000046e98b0ff00000000000000000000000000000000000000000000000000000000'
  from: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  reverts_with: 'DineSetup: only lock() ends setup'
  says: the owner cannot forward endSetup; only lock() ends the setup
  for: [what, notes]
- id: lock-closed
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  fn: lock()()
  from: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  reverts_with: 'DineSetup: first hour started'
  says: 'and lock() from the owner reverts "DineSetup: first hour started"'
  for: [what, notes]
- id: genesis
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  fn: GENESIS()(uint256)
  is: 1796637600
  says: GENESIS() is 1796637600
  for: [notes]
- id: token-admin
  storage: '0x7277e20423d62b5bc0511c2546b168a80c0b4633'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the DINE token's EIP-1967 admin slot names the same 0x4841eb2b
  for: [what, notes]
- id: setup-admin
  storage: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: and so is the setup contract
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
  claims: "a8f5b263959f029ffb0325fa24d5ff8be59cf3acb0e5eecf68771ebeb25132b6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stubbed-channel calls show settle/close pay only on the payer's ecrecover voucher, refund waits for expiry (stubs 1796000000 before block time 1796782943); dormant, mint needs an upgrade"
  claims: "a5e18cc3cc876cfa1863d999673e20655fedb2219fa96253d102b229e1c2db85"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle-pays, bad-signer and recover (ecrecover, all gas) show the payee relies on the payer's voucher; refund-early and no-shorten bar an early exit; eip-amended: only the payer vouches"
  claims: "4df6302d6b3b5398379b6181e106c56315d30bd8e1f4d3ef0a2087c1671be62c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R4: until expiry the payee's only claim is the payer's voucher (settle-pays, refund-early), which a migrated payer voids; only an upgrade the admin's live key can announce prevents it. Every check re-ran at the block."
  claims: "51d51f3e98e75b0c512f55ad38bc819d175debe6e50bb854f86d49145c489a10"
related: []
---

## What happens

Rent's channels let a payee settle on the payer's voucher, checked by ecrecover. If the payer takes real code before expiry, the payee goes unpaid. Dormant: no DINE yet. Neither amended rule helps: only the payer's own code could vouch, which the payee cannot force; warming changes only the price.

## Evidence

- [The channels](https://etherscan.io/address/0x67586010a38776a63f4c74fbbcd7098416a060f7#code) recover a signer with ecrecover, refuse another key's voucher, and hold no ERC-1271 selector.
- [settle](https://etherscan.io/address/0x67586010a38776a63f4c74fbbcd7098416a060f7#code) succeeds for the payee with the payer's voucher on a stubbed funded channel.

## Reviewer notes

### Mechanism

The proxy 0x67586010's EIP-1967 slot names 0x294af683, whose code holds the text DineRent and dispatches settle (0x1c8cbdc9), close (0x579f5b62), voucherDigest (0x820cf183) and refund (0x5e30b8a6). It calls ecrecover with all gas after an s bound check, and holds no ERC-1271 selector, as a literal or built by a shift. On one funded channel stubbed into storage: the payee's settle and close with the payer's voucher succeed; settle with a voucher signed by another key reverts "Rent: bad voucher"; close called by the payer reverts "Rent: not open"; fund (0x0af6ce85) from the payer with an earlier expiry reverts "Rent: bad expiry"; refund reverts "Rent: not expired" for the payer and for anyone. With the stubbed expiry before the block time, settle reverts "Rent: expired" and refund from anyone succeeds. So the payee relies on the voucher until expiry. The proxy's EIP-1967 admin slot names 0x4841eb2b, whose key() is 0x594aa03b (no code); announce (0xecec5a55) of an upgrade of this proxy from the key returns an id; DELAY() is 43,200 s; ended() is false; its code holds 0x278f7943, upgradeToAndCall's selector shifted right by one bit.

Rated HIGH (R4, the owner, 2026-12-25): the payee loses the voucher without the update.

### Checks

- Header facts at block 26,590,000.
- Channel paths: run as calls at the block with one funded channel stubbed into storage.
- Upgrade path: announce from the key returns an id; from 0xdead it reverts with NotKey() (0x1e629b72).
- Rating: PQ-15; an upgrade the admin's key can announce, but the payee loses the voucher without it, so HIGH under R4; a key is presumed live unless shown otherwise.

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
- 2026-12-11: checked by parithosh:01a257b2-5531 (task #1527): re-rated MEDIUM to LOW (step 2, a live key can upgrade); mechanism's proxy and admin corrected; dormant state added.
- 2026-12-11: checked by parithosh:01a25a43-beea (task #1856): refund only after expiry and close by the payee settled with stubbed calls, so PQ-15 and LOW stand; the DINE setup holder and why minting cannot open without an upgrade added; voucher digest fields corrected.
- 2026-12-11: parithosh:01a25a43-beea (task #1856): after-expiry stubs moved to 1796000000, before the block time.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the payee loses the voucher without the update.

