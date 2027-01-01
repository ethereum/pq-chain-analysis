---
id: safe-0a0e559b-morpho-vault-owner-keys
format: 2
title: "Five forged keys can lend away the deposits of six Morpho vaults"
status: confirmed
severity: MEDIUM
justification: "Five forged keys take over the vaults and, days later, the cash in them; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 81716911
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so five owners approve them
  for: [action, justification]
- id: threshold
  call: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  fn: "getOwners()(address[])"
  is: ["0xc04f9610694a9e07e0d6a361bec53abeadf9cf9e", "0x005398827d00c2951ffb52bd91164ef402bcf105", "0x2e8c25a6f7f7f34666b998813abf97d8b617f111", "0x5571a6fef340a9d26f1428684b9e893ea84b46ac", "0x32e5cb1a68761a0cff88d4baa21e398422b5166e", "0x21c1e5be991bf1544ca9759a601f66dc60083f7d", "0x9a86713145f38cd688969c0ecc87b314b23254b2", "0x394e6ef80c6f4ad14a891a3987d8bd1387afa0b1", "0x86bd534a95fb2cc36d526ba149464c4477315c32"]
  says: "the nine owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xc04f9610694a9e07e0d6a361bec53abeadf9cf9e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x005398827d00c2951ffb52bd91164ef402bcf105"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x2e8c25a6f7f7f34666b998813abf97d8b617f111"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x5571a6fef340a9d26f1428684b9e893ea84b46ac"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x32e5cb1a68761a0cff88d4baa21e398422b5166e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x21c1e5be991bf1544ca9759a601f66dc60083f7d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x9a86713145f38cd688969c0ecc87b314b23254b2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x394e6ef80c6f4ad14a891a3987d8bd1387afa0b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-9
  code: "0x86bd534a95fb2cc36d526ba149464c4477315c32"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  fn: "nonce()(uint256)"
  is: 145
  says: "the Safe has run 145 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-1
  call: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  fn: "owner()(address)"
  is: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  says: "this Safe owns the vault 'Steakhouse USDT'"
  for: [what, evidence-2, justification]
- id: vault-1-holds
  call: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  fn: "totalAssets()(uint256)"
  is: 64269218036958
  says: "0xbeef047a counts deposits of 64,269,218 USDT"
  for: [what, notes]
- id: vault-1-wait
  call: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  fn: "timelock()(uint256)"
  is: 604800
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-1-guardian
  call: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  fn: "guardian()(address)"
  is: "0xaec761545fd135db6d04d27c92bcb3951668c67f"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-2
  call: "0xbeef01735c132ada46aa9aa4c54623caa92a64cb"
  fn: "owner()(address)"
  is: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  says: "this Safe owns the vault 'Steakhouse USDC'"
  for: [what, evidence-2, justification]
- id: vault-2-holds
  call: "0xbeef01735c132ada46aa9aa4c54623caa92a64cb"
  fn: "totalAssets()(uint256)"
  is: 52480916565430
  says: "0xbeef0173 counts deposits of 52,480,916 USDC"
  for: [what, notes]
- id: vault-2-wait
  call: "0xbeef01735c132ada46aa9aa4c54623caa92a64cb"
  fn: "timelock()(uint256)"
  is: 604800
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-2-guardian
  call: "0xbeef01735c132ada46aa9aa4c54623caa92a64cb"
  fn: "guardian()(address)"
  is: "0xaa0500198b4425dfc4e272fbe42c8e64e21fc03d"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-3
  call: "0xa0804346780b4c2e3be118ac957d1db82f9d7484"
  fn: "owner()(address)"
  is: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  says: "this Safe owns the vault 'Smokehouse USDT'"
  for: [what, evidence-2, justification]
- id: vault-3-holds
  call: "0xa0804346780b4c2e3be118ac957d1db82f9d7484"
  fn: "totalAssets()(uint256)"
  is: 18939017223346
  says: "0xa0804346 counts deposits of 18,939,017 USDT"
  for: [what, notes]
- id: vault-3-wait
  call: "0xa0804346780b4c2e3be118ac957d1db82f9d7484"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-3-guardian
  call: "0xa0804346780b4c2e3be118ac957d1db82f9d7484"
  fn: "guardian()(address)"
  is: "0x4fcd92bf530abdeb5eb7413a63a8eb8f5a62c1dd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-4
  call: "0xbeefff209270748ddd194831b3fa287a5386f5bc"
  fn: "owner()(address)"
  is: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  says: "this Safe owns the vault 'Smokehouse USDC'"
  for: [what, evidence-2, justification]
- id: vault-4-holds
  call: "0xbeefff209270748ddd194831b3fa287a5386f5bc"
  fn: "totalAssets()(uint256)"
  is: 8855360206301
  says: "0xbeefff20 counts deposits of 8,855,360 USDC"
  for: [what, notes]
- id: vault-4-wait
  call: "0xbeefff209270748ddd194831b3fa287a5386f5bc"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-4-guardian
  call: "0xbeefff209270748ddd194831b3fa287a5386f5bc"
  fn: "guardian()(address)"
  is: "0x94aa34975987119197e53e760af1ee5ac80a27d3"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-5
  call: "0xbeefb9f61cc44895d8aec381373555a64191a9c4"
  fn: "owner()(address)"
  is: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  says: "this Safe owns the vault 'Vault Bridge USDC'"
  for: [what, evidence-2, justification]
- id: vault-5-holds
  call: "0xbeefb9f61cc44895d8aec381373555a64191a9c4"
  fn: "totalAssets()(uint256)"
  is: 7289007738151
  says: "0xbeefb9f6 counts deposits of 7,289,007 USDC"
  for: [what, notes]
- id: vault-5-wait
  call: "0xbeefb9f61cc44895d8aec381373555a64191a9c4"
  fn: "timelock()(uint256)"
  is: 604800
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-5-guardian
  call: "0xbeefb9f61cc44895d8aec381373555a64191a9c4"
  fn: "guardian()(address)"
  is: "0xf4f2f5f6badbe05433c4604320ecc56bbecbc04e"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-6
  call: "0xbeef050ecd6a16c4e7bffbb52ebba7846c4b8cd4"
  fn: "owner()(address)"
  is: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  says: "this Safe owns the vault 'Steakhouse ETH'"
  for: [what, evidence-2, justification]
- id: vault-6-holds
  call: "0xbeef050ecd6a16c4e7bffbb52ebba7846c4b8cd4"
  fn: "totalAssets()(uint256)"
  is: 3307148722540762038487
  says: "0xbeef050e counts deposits of 3,307 WETH"
  for: [what, notes]
- id: vault-6-wait
  call: "0xbeef050ecd6a16c4e7bffbb52ebba7846c4b8cd4"
  fn: "timelock()(uint256)"
  is: 604800
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-6-guardian
  call: "0xbeef050ecd6a16c4e7bffbb52ebba7846c4b8cd4"
  fn: "guardian()(address)"
  is: "0x4ef090b2c36b34974e244f3699df998e2b9d4fe9"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: dao-rule-beef04
  logs: "0xaec761545fd135db6d04d27c92bcb3951668c67f"
  topic: "0x0f579ad49235a8c1fd9041427e7067b1eb10926bbed380bf6fabc73e0e807644"
  topics: ["0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d"]
  from: 19538837
  to: 19538837
  count: 1
  has: "aec761545fd135db6d04d27c92bcb3951668c67f"
  says: "the guardian 0xaec76154 let one contract alone order it to act, when it was set up"
  for: [notes]
- id: dao-votes-beef04
  call: "0x853e34348ae7eccaa8938a9d2fe7d143d29f3b5f"
  fn: "getVotingToken()(address)"
  is: "0x50063b6b6c7025d49fd42d929429cd8f36bac304"
  says: "that contract counts votes in this token"
  for: [notes]
- id: dao-token-beef04
  call: "0x50063b6b6c7025d49fd42d929429cd8f36bac304"
  fn: "underlying()(address)"
  is: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  says: "the voting token wraps the vault's own shares, so depositors vote"
  for: [notes]
- id: dao-days-beef04
  call: "0x853e34348ae7eccaa8938a9d2fe7d143d29f3b5f"
  fn: "minDuration()(uint64)"
  is: 86400
  says: "a vote stays open for a day at least"
  for: [notes]
- id: dao-rule-beef01
  logs: "0xaa0500198b4425dfc4e272fbe42c8e64e21fc03d"
  topic: "0x0f579ad49235a8c1fd9041427e7067b1eb10926bbed380bf6fabc73e0e807644"
  topics: ["0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d"]
  from: 19296609
  to: 19296609
  count: 1
  has: "aa0500198b4425dfc4e272fbe42c8e64e21fc03d"
  says: "the guardian 0xaa050019 let one contract alone order it to act, when it was set up"
  for: [notes]
- id: dao-votes-beef01
  call: "0x79864900a4d34fb7907de9fe404758de5a4956de"
  fn: "getVotingToken()(address)"
  is: "0x9a16ecb5e4baf5d2073e6bfb3bb9175e11bb94d7"
  says: "that contract counts votes in this token"
  for: [notes]
- id: dao-token-beef01
  call: "0x9a16ecb5e4baf5d2073e6bfb3bb9175e11bb94d7"
  fn: "underlying()(address)"
  is: "0xbeef01735c132ada46aa9aa4c54623caa92a64cb"
  says: "the voting token wraps the vault's own shares, so depositors vote"
  for: [notes]
- id: dao-days-beef01
  call: "0x79864900a4d34fb7907de9fe404758de5a4956de"
  fn: "minDuration()(uint64)"
  is: 86400
  says: "a vote stays open for a day at least"
  for: [notes]
- id: dao-rule-a08043
  logs: "0x4fcd92bf530abdeb5eb7413a63a8eb8f5a62c1dd"
  topic: "0x0f579ad49235a8c1fd9041427e7067b1eb10926bbed380bf6fabc73e0e807644"
  topics: ["0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d"]
  from: 21536766
  to: 21536766
  count: 1
  has: "4fcd92bf530abdeb5eb7413a63a8eb8f5a62c1dd"
  says: "the guardian 0x4fcd92bf let one contract alone order it to act, when it was set up"
  for: [notes]
- id: dao-votes-a08043
  call: "0x1634402ce5a176eb0a7fef631f95d299a43abc5a"
  fn: "getVotingToken()(address)"
  is: "0x150988a8bf2fc5cbfa503320000a237c07603517"
  says: "that contract counts votes in this token"
  for: [notes]
- id: dao-token-a08043
  call: "0x150988a8bf2fc5cbfa503320000a237c07603517"
  fn: "underlying()(address)"
  is: "0xa0804346780b4c2e3be118ac957d1db82f9d7484"
  says: "the voting token wraps the vault's own shares, so depositors vote"
  for: [notes]
- id: dao-days-a08043
  call: "0x1634402ce5a176eb0a7fef631f95d299a43abc5a"
  fn: "minDuration()(uint64)"
  is: 86400
  says: "a vote stays open for a day at least"
  for: [notes]
- id: dao-rule-beefff
  logs: "0x94aa34975987119197e53e760af1ee5ac80a27d3"
  topic: "0x0f579ad49235a8c1fd9041427e7067b1eb10926bbed380bf6fabc73e0e807644"
  topics: ["0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d"]
  from: 21364388
  to: 21364388
  count: 1
  has: "94aa34975987119197e53e760af1ee5ac80a27d3"
  says: "the guardian 0x94aa3497 let one contract alone order it to act, when it was set up"
  for: [notes]
- id: dao-votes-beefff
  call: "0x9fd29f71f32483e60c992cc64e179090958cdaff"
  fn: "getVotingToken()(address)"
  is: "0x92dc122913068c11d91782335f4ed2e771a160a6"
  says: "that contract counts votes in this token"
  for: [notes]
- id: dao-token-beefff
  call: "0x92dc122913068c11d91782335f4ed2e771a160a6"
  fn: "underlying()(address)"
  is: "0xbeefff209270748ddd194831b3fa287a5386f5bc"
  says: "the voting token wraps the vault's own shares, so depositors vote"
  for: [notes]
- id: dao-days-beefff
  call: "0x9fd29f71f32483e60c992cc64e179090958cdaff"
  fn: "minDuration()(uint64)"
  is: 86400
  says: "a vote stays open for a day at least"
  for: [notes]
- id: dao-rule-beef05
  logs: "0x4ef090b2c36b34974e244f3699df998e2b9d4fe9"
  topic: "0x0f579ad49235a8c1fd9041427e7067b1eb10926bbed380bf6fabc73e0e807644"
  topics: ["0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d"]
  from: 19396943
  to: 19396943
  count: 1
  has: "4ef090b2c36b34974e244f3699df998e2b9d4fe9"
  says: "the guardian 0x4ef090b2 let one contract alone order it to act, when it was set up"
  for: [notes]
- id: dao-votes-beef05
  call: "0x6eead5947c9f221b92cc22b11902a02c1b549789"
  fn: "getVotingToken()(address)"
  is: "0xdac1330daf0f4ef9fe15d4ee87d2ce7f67af9f68"
  says: "that contract counts votes in this token"
  for: [notes]
- id: dao-token-beef05
  call: "0xdac1330daf0f4ef9fe15d4ee87d2ce7f67af9f68"
  fn: "underlying()(address)"
  is: "0xbeef050ecd6a16c4e7bffbb52ebba7846c4b8cd4"
  says: "the voting token wraps the vault's own shares, so depositors vote"
  for: [notes]
- id: dao-days-beef05
  call: "0x6eead5947c9f221b92cc22b11902a02c1b549789"
  fn: "minDuration()(uint64)"
  is: 86400
  says: "a vote stays open for a day at least"
  for: [notes]
- id: guardian-safes
  call: "0xf4f2f5f6badbe05433c4604320ecc56bbecbc04e"
  fn: "getOwners()(address[])"
  is: ["0xc3ee005931e07f3d5476544f605bd333158fce77", "0xd0673f989bc3ba9314d0aaf28bfc84e99b7898cc", "0x827e86072b06674a077f592a531dce4590adecdb"]
  says: "the guardian of 0xbeefb9f6 is a Safe, run by these three, Safes too"
  for: [notes]
- id: set-curator
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  lines: [188, 188]
  has: "function setCurator(address newCurator) external onlyOwner {"
  says: "the owner alone names the curator, at once"
  for: [what, evidence-2, notes]
- id: set-allocator
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  lines: [197, 197]
  has: "function setIsAllocator(address newAllocator, bool newIsAllocator) external onlyOwner {"
  says: "the owner alone names who moves the money between markets, at once"
  for: [what, evidence-2, notes]
- id: submit-cap
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  lines: [275, 275]
  has: "uint256 newSupplyCap) external onlyCuratorRole {"
  says: "the curator orders a cap for any market of the same token"
  for: [what, notes]
- id: accept-cap
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  lines: [472, 474]
  has: "afterTimelock("
  says: "the cap counts once the wait is over"
  for: [what, notes]
- id: cancel-rule
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  lines: [436, 436]
  has: "external onlyCuratorOrGuardianRole {"
  says: "the guardian, the curator and the owner can cancel a waiting cap"
  for: [notes]
- id: fee-now
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  line: 231
  has: "function setFee(uint256 newFee) external onlyOwner {"
  says: "the owner alone sets the vault's fee, at once"
  for: [what, notes]
- id: fee-half
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/libraries/ConstantsLib.sol
  line: 19
  has: "uint256 internal constant MAX_FEE = 0.5e18;"
  says: "the fee may be half of the interest"
  for: [what, notes]
- id: fee-to
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  line: 246
  has: "function setFeeRecipient(address newFeeRecipient) external onlyOwner {"
  says: "the owner alone names who gets the fee, at once"
  for: [what, notes]
- id: guardian-waits
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  line: 266
  has: "pendingGuardian.update(newGuardian, timelock);"
  says: "an order to replace the guardian waits as long as a new cap"
  for: [notes]
- id: guardian-keeps
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  line: 429
  has: "function revokePendingGuardian() external onlyGuardianRole {"
  says: "the guardian can cancel its own replacement"
  for: [notes]
- id: stop-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/40f1338ba7b3d074386b234b3a4054647adc4e75/morpho-vault-owners/stop-0a0e559b.txt"
  says: "a run on a fork: what passes at once, what waits, and four of five new markets pass after one cancel"
  for: [what, notes]
- id: move
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  lines: [368, 368]
  has: "external onlyAllocatorRole {"
  says: "who the owner named allocator moves the deposits between markets"
  for: [what, notes]
- id: deposits
  source: "0xbeef047a543e45807105e51a8bbefcc5950fcfba"
  file: src/MetaMorpho.sol
  lines: [531, 531]
  has: "function deposit(uint256 assets, address receiver) public override returns (uint256 shares) {"
  says: "anyone may deposit and gets shares for it, so the money is the depositors'"
  for: [whose, what]
- id: taken-over
  call: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  data: "0x6a761202000000000000000000000000beef047a543e45807105e51a8bbefcc5950fcfba0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024e90956cf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001452e0903fa0a8a0928d605bb51aaf060331a88bad0251a797aa8caec70b5f66061730a3d51c89f5aa1c7f6359255728d8a6a894c0aca12b9508531eb315f3a10041ba13b17464b2fea9e834a446059928324308b0125e9436d0f24cc8af951a0932d4f0f3ed1e11cc8d14ee5846e0a2ebcdac4945fde80d7bdea2f2f01a5cfdbcc2c1b9b0718b329f716be7c583bfc25315f8bcd1f0f5aa1018c18a981743085e010587bc38c226206de3e7cb1b479a2f624837f3b1d8b92e9d8215584bec9e703037e1cb0da4f82d1fb922fc9ae3e7f4ba92d53ce47493b2acaa985655947a061a720b56425360439a84b75cd2cc8306d79ad575bd60920c3743ce54dc07f283ef7a3041bc242fbca006ddfe50153d0ca2acf5fc85a161c1734a2d2118c1debd19f3c48337bf8201359f57b7472ec1067693fcdc09cc4805fb5ca6be8bf1572a68afb851e1b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys as owners, their signatures make a stranger the curator of 0xbeef047a"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  data: "0x6a761202000000000000000000000000beef047a543e45807105e51a8bbefcc5950fcfba0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024e90956cf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001452e0903fa0a8a0928d605bb51aaf060331a88bad0251a797aa8caec70b5f66061730a3d51c89f5aa1c7f6359255728d8a6a894c0aca12b9508531eb315f3a10041ba13b17464b2fea9e834a446059928324308b0125e9436d0f24cc8af951a0932d4f0f3ed1e11cc8d14ee5846e0a2ebcdac4945fde80d7bdea2f2f01a5cfdbcc2c1b9b0718b329f716be7c583bfc25315f8bcd1f0f5aa1018c18a981743085e010587bc38c226206de3e7cb1b479a2f624837f3b1d8b92e9d8215584bec9e703037e1cb0da4f82d1fb922fc9ae3e7f4ba92d53ce47493b2acaa985655947a061a720b56425360439a84b75cd2cc8306d79ad575bd60920c3743ce54dc07f283ef7a3041bc242fbca006ddfe50153d0ca2acf5fc85a161c1734a2d2118c1debd19f3c48337bf8201359f57b7472ec1067693fcdc09cc4805fb5ca6be8bf1572a68afb851e1b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  data: "0x6a761202000000000000000000000000beef047a543e45807105e51a8bbefcc5950fcfba0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024e90956cf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001452e0903fa0a8a0928d605bb51aaf060331a88bad0251a797aa8caec70b5f66061730a3d51c89f5aa1c7f6359255728d8a6a894c0aca12b9508531eb315f3a10041ba13b17464b2fea9e834a446059928324308b0125e9436d0f24cc8af951a0932d4f0f3ed1e11cc8d14ee5846e0a2ebcdac4945fde80d7bdea2f2f01a5cfdbcc2c1b9b0718b329f716be7c583bfc25315f8bcd1f0f5aa1018c18a981743085e010587bc38c226206de3e7cb1b479a2f624837f3b1d8b92e9d8215584bec9e703037e1cb0da4f82d1fb922fc9ae3e7f4ba92d53ce47493b2acaa985655947a061a720b56425360439a84b75cd2cc8306d79ad575bd60920c3743ce54dc07f283ef7a3041bc242fbca006ddfe50153d0ca2acf5fc85a161c1734a2d2118c1debd19f3c48337bf8201359f57b7472ec1067693fcdc09cc4805fb5ca6be8bf1572a68afb851e1b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/883faad4f915c08b971582ab29ea7be8fd615b24/morpho-vault-owners/run-v1-0a0e559b.txt"
  says: "the run on a fork: five test keys, the wait, and what the fake market lends out"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/883faad4f915c08b971582ab29ea7be8fd615b24/morpho-vault-owners/OwnersV1.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c04f9610694a9e07e0d6a361bec53abeadf9cf9e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c04f9610694a9e07e0d6a361bec53abeadf9cf9e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 5-of-9 Safe, plain ECDSA owners; five test keys make a stranger curator of the vault, refused with real owners; six vaults, waits and guardians read; cited run totals $81.7M; users/escrow fit."
  claims: "57b14e7a3a454208c654952d3bca078612aaf275fee987c36dc1287bc1ba24a3"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Run record matches MetaMorpho: guardian cancels caps, replacement, shorter wait; a cancelled cap is re-ordered at once; setFee, setFeeRecipient onlyOwner, max 50%. Five owners, amounts, MEDIUM kept."
  claims: "9c64e2892a38a2be6ce5e48ce609ae03bd72011c42cc0ce77b34cd45c60e9df9"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the two gaps changed: fee-half (ConstantsLib line 19, MAX_FEE = 0.5e18) and fee-to (setFeeRecipient onlyOwner, line 246) read right on the vault source, plus one History line."
  claims: "3889a0409f939c500fb9e49b74ba7acfe00b6ac49d32d7bff6bc122c8497997e"
related: []
---

## What happens

This Safe owns six Morpho vaults such as 'Steakhouse USDT', with $156.9 million of deposits. It obeys five of nine ECDSA keys. A quantum attacker with them gets half of later interest at once and, after 3 to 7 days, lends their money to his own market, unless a guardian cancels each such order.

## Evidence

- [This Safe](https://etherscan.io/address/0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd#readProxyContract) needs five of its nine owners, all ECDSA keys.
- [The vault's code](https://etherscan.io/address/0xbeef047a543e45807105e51a8bbefcc5950fcfba#code) lets the owner alone name its curator and who moves the money, at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/883faad4f915c08b971582ab29ea7be8fd615b24/morpho-vault-owners/run-v1-0a0e559b.txt), five test keys take $81.7 million from the six vaults after seven days.

## Reviewer notes

### Mechanism

The forged owners name their own account curator and allocator. It opens a Morpho market with a worthless token as collateral and its own price, and orders a cap for it. After the wait it moves there what the vault's real markets can pay back, and borrows it all.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, with stablecoins at $1 and ETH at the feed's price. The vaults' deposits were $156.9 million.
- Two amounts: $156.9 million is deposited, $81.7 million is what the run took. The difference is out on loan in real markets; only what those markets hold unborrowed can move at once.
- What a guardian can do, tried on every vault (stop-run): it can cancel each new market, and an order to replace it or to shorten the wait. But the attacker orders many markets at once and orders a cancelled one again at once. Of five, four passed after one cancel. The guardian can't remove the owner.
- With no wait: the owners raise the vault's fee to half of the interest and name who gets it. Interest from before isn't touched.
- Nobody reacts in the run. Depositors can withdraw during the wait, which takes the same cash first. A forger who keeps the vaults could take the rest as loans are paid back, which was not run.
- Who could stop a change during the wait: each vault's guardian can cancel the cap; all were silent in the run. For five vaults it is a DAO that acts only on a vote of the vault's depositors, open for a day at least. Forging the owners' keys doesn't take it, but depositors must notice and vote within the wait. For 0xbeefb9f6 it is a Safe run by three Safes with plain keys, which the same attacker can forge.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent no transactions of their own and are presumed live.
- Today's curators were not read; they are a separate way in.
- A seventh vault of this Safe, 0xbeef47b9, is left out: the run could move nothing from it.

### History

- 2026-12-30: found by reading who owns the largest Morpho vaults (#209).
- 2027-01-01: what a guardian can and can't stop, and the fee that needs no wait, from a run of the orders the owners can give (#209).
- 2027-01-01: checks for the fee's limit and who gets it (#7171).
