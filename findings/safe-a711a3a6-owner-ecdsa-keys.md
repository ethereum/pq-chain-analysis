---
id: safe-a711a3a6-owner-ecdsa-keys
format: 2
title: "Five forged keys can take the money of this 4-of-13 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys and a sender key move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 46828490
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer contract, and list a post-quantum account as the sender in the guard."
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
  says: owner changes need a Safe transaction, so four owners approve them
  for: [action, justification]
- id: threshold
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  fn: "getOwners()(address[])"
  is: ["0x08e13524c5b670236c2281c3806aed7efd909e1a", "0xbac1caf2b30631f1fc598a75bf3b6f2cf18c7d7c", "0x787a469607cc71658ac475e0f45ab58c5854c4b3", "0x055bb67f42b7e415e1110fae1de5d1fa1f872ade", "0x962e531064cfaa5870f84738e5daf204102d16cd", "0x3916108a933576ef168c2f9a266fa1350bfa082e", "0x15543f65bcc409672b7b8ca47dae71f2959982ca", "0x88ad46efb56feeda82066ce370e00fd85f3bb69d", "0x2d8208fe2c173610ae92287c15048b280c28249e", "0x423efdf8d41c194bef85d453a7469eddc6ebcbc5", "0x9c91e1a72cdb31c26459bef0a30e4aa2f425c93b", "0xede4532321a00c32f34fabd65ed12021fce7457d", "0x2f3c238f60ffa5fc88943a0f9db8c5c0b0d94b63"]
  says: "the thirteen owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x08e13524c5b670236c2281c3806aed7efd909e1a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xbac1caf2b30631f1fc598a75bf3b6f2cf18c7d7c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x787a469607cc71658ac475e0f45ab58c5854c4b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x055bb67f42b7e415e1110fae1de5d1fa1f872ade"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x962e531064cfaa5870f84738e5daf204102d16cd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x3916108a933576ef168c2f9a266fa1350bfa082e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x15543f65bcc409672b7b8ca47dae71f2959982ca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x88ad46efb56feeda82066ce370e00fd85f3bb69d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x2d8208fe2c173610ae92287c15048b280c28249e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x423efdf8d41c194bef85d453a7469eddc6ebcbc5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x9c91e1a72cdb31c26459bef0a30e4aa2f425c93b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0xede4532321a00c32f34fabd65ed12021fce7457d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-13
  code: "0x2f3c238f60ffa5fc88943a0f9db8c5c0b0d94b63"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  fn: "nonce()(uint256)"
  is: 81
  says: "the Safe has run 81 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: guard
  storage: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x00000000000000000000000074abe7805541c28f31953b3cda9711dc96278d29"
  says: "a transaction guard is set, EthenaSafeGuard"
  for: [what, action, notes]
- id: guard-sender
  call: "0x74abe7805541c28f31953b3cda9711dc96278d29"
  fn: "executorWhitelist(address)(bool)"
  args: ["0x352040dc5f272563a2d6e0ef7abcd567a7440e8f"]
  is: true
  says: "the guard lets 0x352040dc send transactions"
  for: [what, evidence-2, notes]
- id: sender-key
  code: "0x352040dc5f272563a2d6e0ef7abcd567a7440e8f"
  is: empty
  says: "that sender has no code: a plain key"
  for: [what, evidence-2, notes]
- id: other-sender
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  data: "0x6a7612020000000000000000000000004f5923fc5fd4a93352581b38b7cd26943012decf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004fa38efa4b99ea1efefe70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049da5ef80f69eb47159020d550e015fe14b8f3dfdaa2ac277864615f2114e9549377c582aad371bd33782e00c1e576e77d3a5653ae93be9512e2c5e263de9a5801cd40325497f7e00b6d785e03c35d0229f01aa193fec9dc0be08ea99f595e127682a213002526250c4867c3b456b198fe928c5d6f3ac5ab4e16326db0bdd5dc0181bf987a79103655ec1db13b3f94e7d75dd2a8816b4f0e9a14b875d3765809819e84c84d142ed49300ff167e276536856451990e77658fb45dfb9246ab7cb0228e31b63e484af10422afca0391b12146ef343006ab8e711c7ebeeef80a9a662938c5d0ee2404049afe9054ba2ca916556d41dbb8d8a42ec30a7954f57445d0ef0b0ff1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "the same signatures sent by an unlisted account are refused"
  for: [what, evidence-3, notes]
- id: guard-rule
  source: "0x74abe7805541c28f31953b3cda9711dc96278d29"
  file: EthenaSafeGuard.sol
  line: 325
  has: "if (!executorWhitelist[msgSender]) {"
  says: "the guard refuses every other sender"
  for: [what, evidence-2, notes]
- id: guard-off
  source: "0x74abe7805541c28f31953b3cda9711dc96278d29"
  file: EthenaSafeGuard.sol
  lines: [298, 300]
  has: "if (_isDisableGuardOperation(msg.sender, to, data, operation)) {"
  says: "but anyone may send the removal of the guard once its wait is over"
  for: [notes]
- id: guard-owner
  call: "0x74abe7805541c28f31953b3cda9711dc96278d29"
  fn: "owner()(address)"
  is: "0xa07591b02fbd07d03df21ed9a574f058bf45c344"
  says: "the guard is owned by 0xa07591b0"
  for: [notes]
- id: guard-wait
  call: "0x74abe7805541c28f31953b3cda9711dc96278d29"
  fn: "timelockDelay()(uint256)"
  is: 172800
  says: "that wait is 172,800 seconds, two days"
  for: [notes]
- id: holds
  call: "0x4f5923fc5fd4a93352581b38b7cd26943012decf"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"]
  is: 361040711098501077317466661
  says: "the Safe holds 361,040,711 aEthUSDe"
  for: [what, evidence-3]
- id: taken
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  data: "0x6a7612020000000000000000000000004f5923fc5fd4a93352581b38b7cd26943012decf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004fa38efa4b99ea1efefe70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049da5ef80f69eb47159020d550e015fe14b8f3dfdaa2ac277864615f2114e9549377c582aad371bd33782e00c1e576e77d3a5653ae93be9512e2c5e263de9a5801cd40325497f7e00b6d785e03c35d0229f01aa193fec9dc0be08ea99f595e127682a213002526250c4867c3b456b198fe928c5d6f3ac5ab4e16326db0bdd5dc0181bf987a79103655ec1db13b3f94e7d75dd2a8816b4f0e9a14b875d3765809819e84c84d142ed49300ff167e276536856451990e77658fb45dfb9246ab7cb0228e31b63e484af10422afca0391b12146ef343006ab8e711c7ebeeef80a9a662938c5d0ee2404049afe9054ba2ca916556d41dbb8d8a42ec30a7954f57445d0ef0b0ff1b00000000000000000000000000000000000000000000000000000000"
  from: "0x352040dc5f272563a2d6e0ef7abcd567a7440e8f"
  override:
    "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send 6,017,345 of the aEthUSDe to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  data: "0x6a7612020000000000000000000000004f5923fc5fd4a93352581b38b7cd26943012decf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004fa38efa4b99ea1efefe70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049da5ef80f69eb47159020d550e015fe14b8f3dfdaa2ac277864615f2114e9549377c582aad371bd33782e00c1e576e77d3a5653ae93be9512e2c5e263de9a5801cd40325497f7e00b6d785e03c35d0229f01aa193fec9dc0be08ea99f595e127682a213002526250c4867c3b456b198fe928c5d6f3ac5ab4e16326db0bdd5dc0181bf987a79103655ec1db13b3f94e7d75dd2a8816b4f0e9a14b875d3765809819e84c84d142ed49300ff167e276536856451990e77658fb45dfb9246ab7cb0228e31b63e484af10422afca0391b12146ef343006ab8e711c7ebeeef80a9a662938c5d0ee2404049afe9054ba2ca916556d41dbb8d8a42ec30a7954f57445d0ef0b0ff1b00000000000000000000000000000000000000000000000000000000"
  from: "0x352040dc5f272563a2d6e0ef7abcd567a7440e8f"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  data: "0x6a7612020000000000000000000000004f5923fc5fd4a93352581b38b7cd26943012decf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004fa38efa4b99ea1efefe70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049da5ef80f69eb47159020d550e015fe14b8f3dfdaa2ac277864615f2114e9549377c582aad371bd33782e00c1e576e77d3a5653ae93be9512e2c5e263de9a5801cd40325497f7e00b6d785e03c35d0229f01aa193fec9dc0be08ea99f595e127682a213002526250c4867c3b456b198fe928c5d6f3ac5ab4e16326db0bdd5dc0181bf987a79103655ec1db13b3f94e7d75dd2a8816b4f0e9a14b875d3765809819e84c84d142ed49300ff167e276536856451990e77658fb45dfb9246ab7cb0228e31b63e484af10422afca0391b12146ef343006ab8e711c7ebeeef80a9a662938c5d0ee2404049afe9054ba2ca916556d41dbb8d8a42ec30a7954f57445d0ef0b0ff1b00000000000000000000000000000000000000000000000000000000"
  from: "0x352040dc5f272563a2d6e0ef7abcd567a7440e8f"
  override:
    "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008e13524c5b670236c2281c3806aed7efd909e1a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008e13524c5b670236c2281c3806aed7efd909e1a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"]
  is: [42843968765881355, 38474113200117492, 85458689175727, 9200, 9000, 1024492781928251874]
  says: "Aave counts $428.4M of this Safe's deposits and $384.7M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x4579a27af00a62c0eb156349f31b345c08386419"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"]
  is: 53569999999999999999999997
  says: "the Safe holds 53,570,000 aEthsUSDe"
  for: [what, notes]
- id: holds-note-1
  call: "0x4c9edd5852cd905f086c759e8383e09bff1e68b3"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"]
  is: 2684093475780000000000000
  says: "the Safe holds 2,684,093 USDe"
  for: [notes]
- id: holds-note-2
  call: "0x9d39a5de30e57443bff2a8307a4256c8797a3497"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"]
  is: 96079111234271400349024
  says: "the Safe holds 96,079 sUSDe"
  for: [notes]
- id: taken-backing
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  data: "0x6a7612020000000000000000000000004579a27af00a62c0eb156349f31b345c083864190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000069e10de76676d0800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010430184895129d74b63d2ba8986da1e2dd4c69a5ff05012eb05609aa3261db6e525fb9011b4eb81250f856c1dc42ac2eb45d00b917b64ce29f579de3503579d0a11bf1b5a84e2bfa1eda920d3d0384c7b21432b3798d5698bcf993d7197e6e3db0c8256a3c5d70f909d024f6394ece06ff96ae4982e4a8a0e8a511f80e9d639792601cd37d5e2faa40eb24d90527e352d71249a68ffb3c76b6eb07892b107607d6ffac099da038370dafc5554fdca662a5f72e8dfbe8fe14fd56caf0b083b08e09c7201cecd5a4eff8bc9447eaf080ac7e457de9c29d1165f82d2938590a4782ecde5dc22ef021c3e99b4b27f501e3b879ae253c0e6bf06c9f1bf5c1294e6332953b5b061c00000000000000000000000000000000000000000000000000000000"
  from: "0x352040dc5f272563a2d6e0ef7abcd567a7440e8f"
  override:
    "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with the same test keys, 8,000,000 aEthsUSDe leave while the debt stays as it is"
  for: [notes]
- id: backing-stays
  call: "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69"
  data: "0x6a7612020000000000000000000000004579a27af00a62c0eb156349f31b345c083864190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000009ed194db19b238c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001048e24381a46b5917cbacb64d02dbc469ef08059b2016a75d52bbd845864dd141142705b08c083e490e8310be0441f27c48c56a655dbee3093a2fa39f2a9c422041b3f450f778488a72f9ed7f7e226cbbc8b242fa52ce18617e67733c04f9055ffad59bf5d8f665bd1bad974f36debb41200939283966f774f498eab43717f3b96481bd89e644de08d2793e8cf3049c1b6053810b9e86721967c8f50655c87f0888f5d2bca6b06f9271550ce624d54f4fc6f75ec9d7a87259e449f3a2a60c520b3e9931c3fb09817b7c33545507d813ec36bfdda4f630a4dc2e0c3ee222919b5edc1672b06a8f4ff3525ec9d4039cdc97ee718230ea011734ee80e5d99fc9235e0c9d7fd1b00000000000000000000000000000000000000000000000000000000"
  from: "0x352040dc5f272563a2d6e0ef7abcd567a7440e8f"
  override:
    "0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "12,000,000 of them cannot: the debt needs them"
  for: [notes]
- id: held-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a744b90bb052ede5931df691af94358ebd5fa599/safe-owner-payments/held-today/bridge-pool-a711a3a6.md"
  says: "the owners' share of what it holds now, and where the money from the bridge came from, payment by payment"
  for: [whose, notes]
- id: bought-with
  logs: "0x9d39a5de30e57443bff2a8307a4256c8797a3497"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a711a3a64f2b2d7e05dc3f564d3862d7499c6d69", "0x000000000000000000000000b22161a2222ae7008cb3c54f819025031b1bdc61"]
  from: 25897523
  to: 25918209
  count: 9
  says: "the Safe paid that Safe sUSDe nine times on mainnet"
  for: [whose, notes]
- id: came-back
  logs: "0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000de76a096c5eadddf97af3fe15ee49d32aeda9822", "0x000000000000000000000000a711a3a64f2b2d7e05dc3f564d3862d7499c6d69"]
  from: 25918208
  to: 26011444
  count: 12
  says: "the bridge pool paid the Safe syrupUSDT twelve times"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four test owner keys with the guard's listed sender move 6,017,345 aEthUSDe at the block; an unlisted sender and the real owners' Safe are refused."
  claims: "32b0dfc8067731c6261c381e0d3baf41d19f2dcbff3d009baf8eab0190dd4085"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The false line is gone. Two checks show 8,000,000 aEthsUSDe (~$10M) leaving with the debt unchanged and 12,000,000 refused; I re-ran both. Singleton 1.4.1, legacy selector. mixed holds."
  claims: "9fbd4282d8b409b958d5244f65d12e1e81d22063567461892a64ecd9a5d37681"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both legs reproduce: 73,286,223 sUSDe to Safe b22161a2 (9 txs), 80,010,000 syrupUSDT back (12 txs); on Plasma the Safe has the same 13 owners and the same 80,010,000 went out. 10.7-10.9% matches."
  claims: "636ab19704a411dd23e7f9299f1dc5d7ab089bb762b3360020bcae64255d003b"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $46,828,490 (was $2,805,184), equal to the file: $44,023,306 net deposits; only value, its words and a History line changed; the action's selector fits the singleton."
  claims: "0d9836f1905e0237cd56fbb22bf42b9497a4296fb5ec288616324fdbd4f0f4ae"
related: []
---

## What happens

This Safe runs what four of its thirteen owners sign and a listed account sends, all with ECDSA keys. A quantum attacker who derives four owner keys and that account's can take what it holds, above all 361,040,711 aEthUSDe and 53,570,000 aEthsUSDe, less the $384.7M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69#readProxyContract) needs four of its thirteen owners; its [guard](https://etherscan.io/address/0x74abe7805541c28f31953b3cda9711dc96278d29#code) also needs a listed sender. All are ECDSA keys.
- In a simulation, four test keys in the owners' places make the Safe send 6,017,345 [aEthUSDe](https://etherscan.io/address/0x4f5923fc5fd4a93352581b38b7cd26943012decf?a=0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Sourcify and Etherscan (a Similar Match only) for 0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69: not verified
- value at block 26,738,500: 0.09 ETH + 4 priced tokens = $46,828,490, of it $44,023,306 on deposit, net of debt
- No module is enabled. The guard belongs to 0xa07591b0, who lists the senders. Owner signatures alone can also remove the guard after its wait of two days, so the sender key only saves the attacker that time.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 361,040,711 aEthUSDe ($360.7M), 53,570,000 aEthsUSDe ($67.8M), 2,684,093 USDe ($2.7M), 96,079 sUSDe ($0.1M). It owes $384.7M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The aEthsUSDe backs the debt: in a run 8,000,000 of it, about $10M, leave with the debt unchanged, and 12,000,000 do not.
- Aave counts $428.4M of deposits against $384.7M of debt, so $43.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, not re-run here. Of what the Safe holds today, 10.7 to 10.9% is the owners' by three ways of counting (held-today). Their accounts paid in $6.1M and took out nothing. Other accounts left $48.6M, the largest the Safe 0x2c959e2c with $14.8M, and nothing shows whose that is. $92.7M of syrupUSDT that came over a bridge is the Safe's own: it had bought it on Plasma with its sUSDe (bought-with, came-back, held-today). So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, a check for the guard's owner, and the amounts recounted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-01: the owners' share of today's holdings added, and the money from a bridge traced to the Safe's own sUSDe (#6921); `mixed` stands.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
