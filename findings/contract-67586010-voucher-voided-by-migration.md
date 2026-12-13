---
id: contract-67586010-voucher-voided-by-migration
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
  says: settle and close recover the voucher signer with ecrecover, s bound checked, full gas
  for: [what, evidence-1]
- id: settle-sel
  selector: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  fn: settle(address,uint256,bytes)
  says: the channels dispatch settle, which takes a signed voucher
  for: [what, evidence-2]
- id: close-sel
  selector: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  fn: close(address,uint256,bytes)
  says: and close, which also takes a signature
  for: [what, justification]
- id: voucher-sel
  selector: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  fn: voucherDigest(address,uint256,uint256)
  says: the voucher is an EIP-712 digest of the payee, the channel's epoch and the amount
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
  says: the proxy's admin slot names 0x4841eb2b, which can upgrade it
  for: [justification, action]
- id: key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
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
  says: an announced upgrade waits 12 hours
  for: [notes]
- id: upgrade-call
  bytecode: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  has: '278f7943'
  says: the admin contract builds the proxy's upgradeToAndCall selector (0x278f7943 shifted left by one bit)
  for: [justification, notes]
- id: not-ended
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: ended()(bool)
  is: false
  says: the admin contract's upgrade right has not ended
  for: [justification]
- id: name
  bytecode: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  has: '44696e6552656e74'
  says: the channels' code carries the domain name DineRent
  for: [what]
- id: token
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  fn: token()(address)
  is: '0x7277e20423d62b5bc0511c2546b168a80c0b4633'
  says: the channels hold the DINE token 0x7277e204
  for: [what]
- id: refund-sel
  selector: '0x294af683647bf599c89ad8d53fe2bf0c50ebf7fd'
  fn: refund(address,address)
  says: the channels also carry refund, the payer's exit
  for: [notes]
- id: claim-window
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  fn: CLAIM_WINDOW()(uint256)
  is: 604800
  says: a seven-day claim window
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
  says: minting has not opened
  for: [what]
- id: settle-pays
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x1c8cbdc9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415d6c386b384d513204d493cfaa54b2bdbc9358053b9255a731440b2dff8288dd04b76e7482ae753d8dbc1511bc46aa6e7181a19fcfb4834d02fcffb0bc00d7891c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  is: '0x'
  says: with a funded channel stubbed in, the payee's settle with the payer's voucher for 30 DINE succeeds
  for: [what, evidence-2]
- id: bad-signer
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x1c8cbdc9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415ad9e95843f045bc7896e9fc0482197975b9727c126e3708e598d751e10c7cb26246f535b431183042aa7826faa8e9563c1a167c464987322abc4017c41c1e2c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: bad voucher'
  says: the same voucher signed by any key other than the payer's is refused
  for: [what, evidence-1]
- id: close-payee
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x579f5b62000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415d6c386b384d513204d493cfaa54b2bdbc9358053b9255a731440b2dff8288dd04b76e7482ae753d8dbc1511bc46aa6e7181a19fcfb4834d02fcffb0bc00d7891c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  is: '0x'
  says: the payee closes the channel with the payer's voucher alone
  for: [what, notes]
- id: close-payer
  call: '0x67586010a38776a63f4c74fbbcd7098416a060f7'
  data: '0x579f5b6200000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000001a055690d9db80000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415d6c386b384d513204d493cfaa54b2bdbc9358053b9255a731440b2dff8288dd04b76e7482ae753d8dbc1511bc46aa6e7181a19fcfb4834d02fcffb0bc00d7891c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override: {"0x67586010a38776a63f4c74fbbcd7098416a060f7": {"stateDiff": {"0xe9cc95245655a6c5ffa3affe3df5335bfed68b51f4f2a880dc25c187ee421147": "0x00000000713fb300000000000000000000000000000000056bc75e2d63100000"}}, "0x7277e20423d62b5bc0511c2546b168a80c0b4633": {"stateDiff": {"0x8dfcbd79edc14e3667799bd8e3f26cf1538e7dc9b483cc8c424e49ade8834624": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000"}}}
  reverts_with: 'Rent: not open'
  says: the payer cannot close it, as close takes the caller as the payee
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
  says: the owner can have the setup contract call the token's setMinter (0x44b3d8c8 forwards a call to a part)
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
  says: and lock() is refused once the first hour has started
  for: [what, notes]
- id: genesis
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  fn: GENESIS()(uint256)
  is: 1796637600
  says: the first hour started at 1796637600, before the block's time
  for: [notes]
- id: token-admin
  storage: '0x7277e20423d62b5bc0511c2546b168a80c0b4633'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the DINE token is a proxy with the same admin 0x4841eb2b
  for: [what, notes]
- id: setup-admin
  storage: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: and so is the setup contract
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
  claims: "a8f5b263959f029ffb0325fa24d5ff8be59cf3acb0e5eecf68771ebeb25132b6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stubbed-channel calls show settle/close pay only on the payer's ecrecover voucher, refund waits for expiry (stubs 1796000000 before block time 1796782943); dormant, mint needs an upgrade"
  claims: "a5e18cc3cc876cfa1863d999673e20655fedb2219fa96253d102b229e1c2db85"
related: []
---

## What happens

Rent's channels pay a payee against a voucher the payer signs; settle and close recover it with ecrecover. The payer cannot take the deposit back before expiry. If the payer's account takes real code first, the voucher fails and the payee is not paid. Dormant: no DINE exists or can be minted yet.

## Evidence

- [The channels](https://etherscan.io/address/0x67586010a38776a63f4c74fbbcd7098416a060f7#code) recover the voucher signer with ecrecover in settle and close, and never call ERC-1271.
- [settle](https://etherscan.io/address/0x67586010a38776a63f4c74fbbcd7098416a060f7#code) pays against a signed voucher whose digest voucherDigest builds.

## Reviewer notes

### Mechanism

The proxy 0x67586010 delegatecalls 0x294af683 (EIP-1967 slot). A payer funds a channel to a payee with fund (0x0af6ce85): a DINE deposit and an expiry, which the payer cannot bring forward. The payee calls settle (0x1c8cbdc9) or close (0x579f5b62) with the payer's address, an amount and a 65-byte voucher; both rebuild the EIP-712 digest of (payee, channel epoch, amount), the one voucherDigest (0x820cf183) returns, recover it with ecrecover and require the payer. close also returns the rest to the payer. Both refuse once the expiry has passed; refund (0x5e30b8a6) then returns the deposit to the payer, called by anyone, and refuses before. So the payee relies on the voucher until expiry, and only a payer that migrates can void it in that time. No branch reads the signer's code size or calls ERC-1271. The proxy's admin 0x4841eb2b is a contract whose key 0x594aa03b (no code, no transaction sent) announces an upgrade (announce, 0xecec5a55); after a 12-hour delay carryOut (0x71c69668) calls the proxy's upgradeToAndCall. Its right has not ended.

### Checks

- Header facts at block 26,590,000; row 457 of the post-snapshot proxy rows (#524), family 0x960196c8.
- Channel paths: run as calls at the block with one funded channel stubbed into storage; the same paths also ran as real transactions on a local fork.
- Upgrade path: announce from the key returns the announcement id, any other caller gets NotKey(); carryOut without an announcement reverts "Repair: not announced" (read, not a check).
- State: DINE 0x7277e204 has no supply and no minter; minting reverts "setup not ended". The setup role is the contract 0x14f63914, whose owner 0xcf1959eb (no code, 325 transactions) can set the minter through it, but the setup ends only by its lock(), which is refused since the first hour started. Both are proxies of the admin 0x4841eb2b, whose key can upgrade them. The channels log no event but their deployment (XATU, not a check).
- Not covered: other signatures the contract checks (fund signatures, bills and receipts in claims); this card is about vouchers.
- Rating: PQ-15, as the payer cannot take the deposit back before expiry; a live upgrade path makes it LOW (AGENTS.md, protocol-change rubric); the key has sent no transaction and is presumed live.

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
- 2026-12-11: checked by parithosh:01a257b2-5531 (task #1527): re-rated MEDIUM to LOW (step 2, a live key can upgrade); mechanism's proxy and admin corrected; dormant state added.
- 2026-12-11: checked by parithosh:01a25a43-beea (task #1856): refund only after expiry and close by the payee settled with stubbed calls, so PQ-15 and LOW stand; the DINE setup holder and why minting cannot open without an upgrade added; voucher digest fields corrected.
- 2026-12-11: parithosh:01a25a43-beea (task #1856): after-expiry stubs moved to 1796000000, before the block time.
