---
id: astherusvault-604dd02d-validator-quorum-withdrawal
format: 2
title: Aster vault withdrawals rest on two fixed ECDSA signers and an operator key
status: confirmed
severity: MEDIUM
justification: Fixable only by a vault upgrade that a 4-of-7 Safe schedules through a one-day timelock.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: '0x604dd02d620633ae427888d41bfd15e38483736e'
  name: AstherusVault
  project: aster
  code: verified
  code_url: https://etherscan.io/address/0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f#code
  proxy_of: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 162580610
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Upgrade the vault through the timelock to accept post-quantum signatures instead of the business and ledger ECDSA keys.
evidence_level: source
checks:
- id: operate
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 363
  has: external whenNotPaused onlyRole(OPERATE_ROLE) nonReentrant {
  says: the withdrawal in use is callable only by an operator while not paused
  for: [what, notes]
- id: p2
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 381
  has: WITHDRAW_VALIDATOR.withdrawCheck(userRequestInfo, businessInfo, signatureInfo);
  says: the second withdrawal is approved by the external withdraw validator
  for: [what, evidence-1]
- id: imm
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 84
  has: IAsterWithdrawValidator public immutable WITHDRAW_VALIDATOR;
  says: the withdraw validator is fixed in the implementation
  for: [evidence-1, justification]
- id: pay2
  source: "0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f"
  file: contracts/AstherusVault.sol
  line: 387
  has: "_transfer(userRequestInfo.receiver, tokenAddress, userRequestInfo.amount, realFee);"
  says: "once that contract agrees, the vault pays the receiver named in the request"
  for: [what, evidence-1]
- id: recover-65
  source: "0x1006511304aada32ea80a259dcf140a6ecbd30dc"
  file: contracts/libraries/SignatureChecker.sol
  line: 33
  has: "ECDSA.tryRecover(hash, signature);"
  says: "a normal 65-byte signature is recovered with ECDSA, whatever the signer's code"
  for: [what, evidence-1]
- id: limit
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  lines:
  - 454
  - 455
  has: _pause();
  says: a withdrawal above the hourly USD limit pauses the vault
  for: [what, notes]
- id: hourly
  call: '0x604dd02d620633ae427888d41bfd15e38483736e'
  fn: hourlyLimit()(uint256)
  is: '600000000000000'
  says: the hourly limit is $6M (8 decimals)
  for: [what, evidence-2, notes]
- id: notpaused
  call: '0x604dd02d620633ae427888d41bfd15e38483736e'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for: [evidence-2]
- id: op-count
  call: '0x604dd02d620633ae427888d41bfd15e38483736e'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x26dad9aff0b7a25cb40eba58d2c80f6e8234130942d17bd1ec8f5ad95a48c78e'
  is: '4'
  says: four accounts hold OPERATE_ROLE
  for: [evidence-2, notes]
- id: v-biz
  call: '0x1006511304aada32ea80a259dcf140a6ecbd30dc'
  fn: BUSINESS_SIGNER()(address)
  is: '0x71c91e0cfF08242739EBc4411f36deb400523bD0'
  says: the business signer
  for: [what, evidence-1]
- id: v-ledger
  call: '0x1006511304aada32ea80a259dcf140a6ecbd30dc'
  fn: LEDGER_SIGNER()(address)
  is: '0xA35eB116Bd85F05C56bFD7d62945B394Ad744fbB'
  says: the ledger signer
  for: [what, evidence-1]
- id: v-biz-const
  bytecode: '0x1006511304aada32ea80a259dcf140a6ecbd30dc'
  has: 71c91e0cff08242739ebc4411f36deb400523bd0
  says: the business signer is a constant in the code
  for: [what, justification]
- id: v-ledger-const
  bytecode: '0x1006511304aada32ea80a259dcf140a6ecbd30dc'
  has: a35eb116bd85f05c56bfd7d62945b394ad744fbb
  says: the ledger signer is a constant in the code
  for: [what, justification]
- id: v-biz-eoa
  code: '0x71c91e0cff08242739ebc4411f36deb400523bd0'
  is: empty
  says: the business signer has no code
  for: [what, notes]
- id: v-ledger-eoa
  code: '0xa35eb116bd85f05c56bfd7d62945b394ad744fbb'
  is: empty
  says: the ledger signer has no code
  for: [what, notes]
- id: v-ecrec
  bytecode: '0x1006511304aada32ea80a259dcf140a6ecbd30dc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the withdraw validator calls the ecrecover precompile
  for: [what]
- id: last-withdrawal
  tx: "0x365c363b8957334e9bbb2705b57271e630d876c45e307ffd60711e7f278e4f06"
  to: "0x604dd02d620633ae427888d41bfd15e38483736e"
  ok: true
  says: "a withdrawal by the second path, at block 26,738,397"
  for: [what, evidence-2, notes]
- id: vset-removed
  logs: "0x604dd02d620633ae427888d41bfd15e38483736e"
  topic: "0x0c8edcc44f2d00a6f32a5133026661f75c80a03eba7393a03f76e369c7716f12"
  from: 26577796
  to: 26577796
  count: 1
  has: "5b27f4b3a264145f4decbca5cf5b3a407ed230172d38a35b7be691035815a528"
  says: "that set, the only one ever added, was removed at block 26,577,796"
  for: [notes]
- id: vset-power
  call: "0x604dd02d620633ae427888d41bfd15e38483736e"
  fn: availableValidators(bytes32)(uint256)
  args: ["0x5b27f4b3a264145f4decbca5cf5b3a407ed230172d38a35b7be691035815a528"]
  is: 0
  says: "the set has no power left, so the first path accepts nobody until a new set is added"
  for: [notes]
- id: upgrade
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 148
  has: function _authorizeUpgrade(address newImplementation) internal onlyTimeLock override {}
  says: only the timelock can upgrade the vault
  for: [evidence-3, justification, action]
- id: tl
  call: '0x604dd02d620633ae427888d41bfd15e38483736e'
  fn: TIMELOCK_ADDRESS()(address)
  is: '0x20F4E8cBf7C0062464E1496164B6847112ec41BF'
  says: the timelock address
  for: [evidence-3]
- id: tl-delay
  call: '0x20f4e8cbf7c0062464e1496164b6847112ec41bf'
  fn: getMinDelay()(uint256)
  is: '86400'
  says: the timelock delay is one day
  for: [evidence-3, justification]
- id: tl-proposer
  call: '0x20f4e8cbf7c0062464e1496164b6847112ec41bf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x1FE3Fe2Ddd19AB58B0c56054a5AF217Afb27eCEA'
  is: 'true'
  says: the Safe can propose timelock operations
  for: [evidence-3, justification]
- id: tl-executor
  call: "0x20f4e8cbf7c0062464e1496164b6847112ec41bf"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea"]
  is: true
  says: "the same Safe can execute them"
  for: [evidence-3, justification]
- id: safe-threshold
  call: '0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea'
  fn: getThreshold()(uint256)
  is: '4'
  says: the Safe needs four of its owners
  for: [evidence-3, justification]
- id: safe-owners
  call: "0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea"
  fn: getOwners()(address[])
  is: ["0xe8a17d35ef62944463b54727a8794c56b9283cf7", "0x1b50157cbddc1a10605058c61782be828928b6ee", "0xedcb08f3359ebff9079aeeb1988522710e5b5524", "0x121af8ecbcdae0ebaed236401c3f0d72274ab992", "0x9fde8ab7bf1b72d3c472834186ae5499e2d3682c", "0x9f629c74617bcb41cc050ac7cf7fec36666686c4", "0x5cf079ed2f240646a26d05d26a11a5a2b1c2d09d"]
  says: "the Safe's 7 owners"
  for: [evidence-3, notes]
- id: safe-owner-1
  code: "0xe8a17d35ef62944463b54727a8794c56b9283cf7"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: safe-owner-2
  code: "0x1b50157cbddc1a10605058c61782be828928b6ee"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: safe-owner-3
  code: "0xedcb08f3359ebff9079aeeb1988522710e5b5524"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: safe-owner-4
  code: "0x121af8ecbcdae0ebaed236401c3f0d72274ab992"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: safe-owner-5
  code: "0x9fde8ab7bf1b72d3c472834186ae5499e2d3682c"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: safe-owner-6
  code: "0x9f629c74617bcb41cc050ac7cf7fec36666686c4"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: safe-owner-7
  code: "0x5cf079ed2f240646a26d05d26a11a5a2b1c2d09d"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: upgrade-scheduled
  call: "0x121af8ecbcdae0ebaed236401c3f0d72274ab992"
  data: "0x00000000"
  override:
    "0x1b50157cbddc1a10605058c61782be828928b6ee":
      code: "0x62000024620000715f395f5f620000245f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af16200006c573d5f5f3e3d5ffd5b60205ff3d4d9bdcd59edb59c5855d7422926d5815bd0beb8b099f9f60ab1b6cdfec28cbc34b28a6ee75235b8"
    "0x5cf079ed2f240646a26d05d26a11a5a2b1c2d09d":
      code: "0x62000024620000715f395f5f620000245f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af16200006c573d5f5f3e3d5ffd5b60205ff3d4d9bdcd59edb59c5855d7422926d5815bd0beb8b099f9f60ab1b6cdfec28cbc34b28a6ee75235b8"
    "0x9f629c74617bcb41cc050ac7cf7fec36666686c4":
      code: "0x62000024620000715f395f5f620000245f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af16200006c573d5f5f3e3d5ffd5b60205ff3d4d9bdcd59edb59c5855d7422926d5815bd0beb8b099f9f60ab1b6cdfec28cbc34b28a6ee75235b8"
    "0x121af8ecbcdae0ebaed236401c3f0d72274ab992":
      code: "0x62000004620001135f395f5f620000045f5f731b50157cbddc1a10605058c61782be828928b6ee5af162000035573d5f5f3e3d5ffd5b62000004620001175f395f5f620000045f5f735cf079ed2f240646a26d05d26a11a5a2b1c2d09d5af16200006b573d5f5f3e3d5ffd5b620000046200011b5f395f5f620000045f5f739f629c74617bcb41cc050ac7cf7fec36666686c45af1620000a1573d5f5f3e3d5ffd5b620004246200011f5f395f5f620004245f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af1620000d7573d5f5f3e3d5ffd5b62000024620005435f3960205f620000245f5f7320f4e8cbf7c0062464e1496164b6847112ec41bf5af16200010e573d5f5f3e3d5ffd5b60205ff30000000000000000000000006a76120200000000000000000000000020f4e8cbf7c0062464e1496164b6847112ec41bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000016401d5062a000000000000000000000000604dd02d620633ae427888d41bfd15e38483736e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000001518000000000000000000000000000000000000000000000000000000000000000644f1ef28600000000000000000000000000000000000000000000000000000000000c0de20000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104000000000000000000000000121af8ecbcdae0ebaed236401c3f0d72274ab9920000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001b50157cbddc1a10605058c61782be828928b6ee0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005cf079ed2f240646a26d05d26a11a5a2b1c2d09d0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009f629c74617bcb41cc050ac7cf7fec36666686c400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000d45c443511d5228158350125f66a0933b8e4f169444e76ed15dbf5aaec158887c9e1ad67"
  is: "0x000000000000000000000000000000000000000000000000000000006b357057"
  says: "four owners approve and the Safe schedules an upgrade; the value is the time it may run, a day later"
  for: [evidence-3, justification, action]
- id: upgrade-three-owners
  call: "0x121af8ecbcdae0ebaed236401c3f0d72274ab992"
  data: "0x00000000"
  override:
    "0x1b50157cbddc1a10605058c61782be828928b6ee":
      code: "0x62000024620000715f395f5f620000245f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af16200006c573d5f5f3e3d5ffd5b60205ff3d4d9bdcd59edb59c5855d7422926d5815bd0beb8b099f9f60ab1b6cdfec28cbc34b28a6ee75235b8"
    "0x5cf079ed2f240646a26d05d26a11a5a2b1c2d09d":
      code: "0x62000024620000715f395f5f620000245f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af16200006c573d5f5f3e3d5ffd5b60205ff3d4d9bdcd59edb59c5855d7422926d5815bd0beb8b099f9f60ab1b6cdfec28cbc34b28a6ee75235b8"
    "0x121af8ecbcdae0ebaed236401c3f0d72274ab992":
      code: "0x62000004620000dd5f395f5f620000045f5f731b50157cbddc1a10605058c61782be828928b6ee5af162000035573d5f5f3e3d5ffd5b62000004620000e15f395f5f620000045f5f735cf079ed2f240646a26d05d26a11a5a2b1c2d09d5af16200006b573d5f5f3e3d5ffd5b620003e4620000e55f395f5f620003e45f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af1620000a1573d5f5f3e3d5ffd5b62000024620004c95f3960205f620000245f5f7320f4e8cbf7c0062464e1496164b6847112ec41bf5af1620000d8573d5f5f3e3d5ffd5b60205ff300000000000000006a76120200000000000000000000000020f4e8cbf7c0062464e1496164b6847112ec41bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000016401d5062a000000000000000000000000604dd02d620633ae427888d41bfd15e38483736e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000001518000000000000000000000000000000000000000000000000000000000000000644f1ef28600000000000000000000000000000000000000000000000000000000000c0de200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3000000000000000000000000121af8ecbcdae0ebaed236401c3f0d72274ab9920000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001b50157cbddc1a10605058c61782be828928b6ee0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005cf079ed2f240646a26d05d26a11a5a2b1c2d09d0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000d45c443511d5228158350125f66a0933b8e4f169444e76ed15dbf5aaec158887c9e1ad67"
  reverts_with: GS020
  says: "with three approvals the Safe refuses"
  for: [notes]
- id: upgrade-runs
  call: "0x121af8ecbcdae0ebaed236401c3f0d72274ab992"
  data: "0x00000000"
  override:
    "0x1b50157cbddc1a10605058c61782be828928b6ee":
      code: "0x62000024620000715f395f5f620000245f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af16200006c573d5f5f3e3d5ffd5b60205ff3d4d9bdcd23a8f2b7977d68531f2666ab0ef48886c11c3a7c65a6c107ec58ea89f1d094cee75235b8"
    "0x5cf079ed2f240646a26d05d26a11a5a2b1c2d09d":
      code: "0x62000024620000715f395f5f620000245f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af16200006c573d5f5f3e3d5ffd5b60205ff3d4d9bdcd23a8f2b7977d68531f2666ab0ef48886c11c3a7c65a6c107ec58ea89f1d094cee75235b8"
    "0x9f629c74617bcb41cc050ac7cf7fec36666686c4":
      code: "0x62000024620000715f395f5f620000245f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af16200006c573d5f5f3e3d5ffd5b60205ff3d4d9bdcd23a8f2b7977d68531f2666ab0ef48886c11c3a7c65a6c107ec58ea89f1d094cee75235b8"
    "0x121af8ecbcdae0ebaed236401c3f0d72274ab992":
      code: "0x62000004620001135f395f5f620000045f5f731b50157cbddc1a10605058c61782be828928b6ee5af162000035573d5f5f3e3d5ffd5b62000004620001175f395f5f620000045f5f735cf079ed2f240646a26d05d26a11a5a2b1c2d09d5af16200006b573d5f5f3e3d5ffd5b620000046200011b5f395f5f620000045f5f739f629c74617bcb41cc050ac7cf7fec36666686c45af1620000a1573d5f5f3e3d5ffd5b620004046200011f5f395f5f620004045f5f731fe3fe2ddd19ab58b0c56054a5af217afb27ecea5af1620000d7573d5f5f3e3d5ffd5b62000004620005235f3960205f620000045f5f73604dd02d620633ae427888d41bfd15e38483736e5af16200010e573d5f5f3e3d5ffd5b60205ff30000000000000000000000006a76120200000000000000000000000020f4e8cbf7c0062464e1496164b6847112ec41bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000144134008d3000000000000000000000000604dd02d620633ae427888d41bfd15e38483736e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000644f1ef28600000000000000000000000000000000000000000000000000000000000c0de20000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104000000000000000000000000121af8ecbcdae0ebaed236401c3f0d72274ab9920000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001b50157cbddc1a10605058c61782be828928b6ee0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005cf079ed2f240646a26d05d26a11a5a2b1c2d09d0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009f629c74617bcb41cc050ac7cf7fec36666686c40000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000052d1902d"
    "0x00000000000000000000000000000000000c0de2":
      code: "0x7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc5f5260205ff3"
    "0x20f4e8cbf7c0062464e1496164b6847112ec41bf":
      stateDiff:
        "0x0b2d63d10cbbadb26d7e799872a08d4e704cd020fc987b3da879ad043e03898e": "0x000000000000000000000000000000000000000000000000000000006b341ecd"
  is: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  says: "once that time has passed, the Safe installs the new code and the vault runs it"
  for: [evidence-3, justification, action]
- id: deposit
  source: '0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f'
  file: contracts/AstherusVault.sol
  line: 294
  has: emit Deposit(msg.sender, currency, false, erc20.balanceOf(address(this)) - before, broker);
  says: the tokens held are users' deposits credited to them
  for: [whose]
- id: team
  source: "0x1006511304aada32ea80a259dcf140a6ecbd30dc"
  file: contracts/AsterWithdrawValidator.sol
  line: 26
  has: 'keccak256(bytes("Aster"))'
  says: "the signature domain of the withdrawals is named Aster"
  for: [project]
- id: second-need
  call: "0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the Safe behind the second route needs 4 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x604dd02d620633ae427888d41bfd15e38483736e"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea"]
  is: true
  says: "the Safe holds the role that registers validators"
  for: [evidence-3, notes]
- id: second-power
  call: "0x604dd02d620633ae427888d41bfd15e38483736e"
  from: "0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea"
  data: "0x11b9352f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000000000064"
  is: "0x"
  says: "the Safe can register a validator of its choice at once, on the path unused today"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x604dd02d620633ae427888d41bfd15e38483736e"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x11b9352f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000000000064"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1fa1138554aef44da6b2c6e8c268f9926d674ed1/multisig-power/fork/aster.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review10 (source and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-604dd02d, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-5): Aster''s vault (about $183M) pays withdrawals on ECDSA
    signatures from two thirds of its one registered validator set (3 validators, power 90, all also operators;
    Claude''s log read), or through the immutable withdraw validator''s two fixed ECDSA keys; draws within the $6M
    hourly budget pay out; only a vault upgrade (4-of-7 Safe through a one-day timelock) fixes both paths. Two refuters
    agree; Claude read the sheet.'
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw needs an operator and two fixed ECDSA signers in an immutable validator; the validator set path is dead (power 0). Fix is a timelocked upgrade by a 4-of-7 Safe: MEDIUM."
  claims: "588d885aac0269d98d3ea36c660a17365c111891cb217592ea2bec5e0b7d03c5"
- who: "skylenet:T-01a2c9ed-fa75-704e-8596-e21d083c76b3, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the two fixed ECDSA signers and operator, the 4-of-7 Safe with ADMIN_ROLE that can register a validator at once, and the fork run where four keys empty the vault."
  claims: "ec1d4e1e67d40cf7a355db2fee8a610cc5a582dd1066d6118bcce874666c8635"
related: [gnosissafe-1fe3fe2d-admin-owner-keys]
---

## What happens

Aster's vault holds users' deposits and pays a withdrawal when one of its operators sends it and two fixed signers approve it, both with ECDSA. A quantum attacker who recovers those two keys and one operator's key drains the vault in steps, each under a limit of $6 million an hour.

## Evidence

- [withdraw](https://etherscan.io/address/0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f#code) pays once a [second contract](https://etherscan.io/address/0x1006511304aada32ea80a259dcf140a6ecbd30dc#code) has recovered the business and the ledger signer with ECDSA; both are fixed there.
- Four accounts may send withdrawals, the vault is not paused, and [this one](https://etherscan.io/tx/0x365c363b8957334e9bbb2705b57271e630d876c45e307ffd60711e7f278e4f06) went out that way.
- [_authorizeUpgrade](https://etherscan.io/address/0x2cc878ac49c3bf8b0f2b053af7845ba6590eec4f#code) accepts only the timelock: a [4-of-7 Safe](https://etherscan.io/address/0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea) runs it, with a one-day delay. It can also register validators at once, so four forged keys skip the wait.

## Reviewer notes

### Mechanism

withdraw (AstherusVault.sol 358-389, OPERATE_ROLE) asks the immutable WITHDRAW_VALIDATOR 0x10065113. Its withdrawCheck needs three signatures: the user named in the request, who can be the attacker, BUSINESS_SIGNER 0x71c91e0c and LEDGER_SIGNER 0xa35eb116. A 65-byte signature is recovered with ECDSA whatever the signer's code, so moving a signer's account to post-quantum keys does not end the forgery. checkLimit (450-458) pauses the vault when an hour's total would pass hourlyLimit, $6M; draws under it repeat each hour until someone pauses.

The first path (328-348) needs a registered validator set. The only one ever added was removed at block 26,577,796, so nothing passes there until ADMIN_ROLE adds another.

The fix is an upgrade. The Safe proposes and executes on the timelock. Runs have four owners schedule one and, with the scheduled time set in the past, install it: MEDIUM.

### Checks

- Read from the vault's transactions: 2,482 withdrawals by this path since the validator set was removed, and none by the other since block 26,200,000.
- Ruled out: another way to take the deposits without these signatures: withdrawFee pays accrued fees only (ADMIN_ROLE, 178-191).
- OPERATE_ROLE has four members at the block: three plain accounts and the Safe.
- Not shown here with a run: a payout on test signatures.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: rewritten at block 26,738,500 by parithosh:01a257b2-46d3 (#6541): the validator set it described was removed; the second path is the one in use. MEDIUM holds, now with a run of the upgrade.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x1fe3fe2d reach the same money. Rating unchanged: it rests on the upgrade that fixes the signers, which stays open, not on the timelock's wait.
