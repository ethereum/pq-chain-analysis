---
id: safe-7f6d23e4-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can take the money of this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f6d23e436099ec78a73c430b16782b0d68585bd#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 20597440
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  fn: "getOwners()(address[])"
  is: ["0x6193a02b4fce8d3629547018cdceb8109aa03203", "0xbfe7b9f24cc1d78dcd5627b7e0c190213ab053f8", "0xd12b02a7888183ce3863fe9e1f7e08b3e9e2679b", "0xb559709b485515a3185858bb6884c40df7cfe7d7", "0x24c681f1aff075c653be1a84064cc6609da981fa", "0x482cbaa0a853fcbae3086ab166f7f7f248cafcf0", "0xcfc403ae995d11ac2a2112cded1241802582e12c"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6193a02b4fce8d3629547018cdceb8109aa03203"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xbfe7b9f24cc1d78dcd5627b7e0c190213ab053f8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd12b02a7888183ce3863fe9e1f7e08b3e9e2679b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xb559709b485515a3185858bb6884c40df7cfe7d7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x24c681f1aff075c653be1a84064cc6609da981fa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x482cbaa0a853fcbae3086ab166f7f7f248cafcf0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xcfc403ae995d11ac2a2112cded1241802582e12c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  fn: "nonce()(uint256)"
  is: 51
  says: "the Safe has run 51 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7f6d23e436099ec78a73c430b16782b0d68585bd"]
  is: 26087762034863265669280
  says: "the Safe holds 26,088 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001618e1b41f48ca97828000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104cdaea512a7e505cbb25796a5a63dfc3603773a893b78d1fa5530f9aeef1af52a6688e2f11ae2f8fb65823ce64d645be563dc643a049b03f4a31dbb0f4a9819481c8f1a91fa0d60f69212f17eb27d09c3ab8fefa8aea859ee104c92041cbde9fe6d77e86c38e0c1b4fa1e470db1909da53a4c6a956788dae3a29e3bb6c66c2a762f1c9a7eb8cfa5b95e52a3b7d3d69a57e290b0b336dfc4a3d49b58aad4b6aba1583e648c38240acc08a7f1a433ea6b76482099da36cc5aa77f5b4aa4fcb203d14ad81cd01c2d911545930f8c4fdc85d0ea344f84e1a9eefefb150be91c67d79dc188db64a2b9892b3c70646aa3cc2c3f0e0eb797900cabca79fb045aab302eca4a09741c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7f6d23e436099ec78a73c430b16782b0d68585bd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send 6,522 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001618e1b41f48ca97828000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104cdaea512a7e505cbb25796a5a63dfc3603773a893b78d1fa5530f9aeef1af52a6688e2f11ae2f8fb65823ce64d645be563dc643a049b03f4a31dbb0f4a9819481c8f1a91fa0d60f69212f17eb27d09c3ab8fefa8aea859ee104c92041cbde9fe6d77e86c38e0c1b4fa1e470db1909da53a4c6a956788dae3a29e3bb6c66c2a762f1c9a7eb8cfa5b95e52a3b7d3d69a57e290b0b336dfc4a3d49b58aad4b6aba1583e648c38240acc08a7f1a433ea6b76482099da36cc5aa77f5b4aa4fcb203d14ad81cd01c2d911545930f8c4fdc85d0ea344f84e1a9eefefb150be91c67d79dc188db64a2b9892b3c70646aa3cc2c3f0e0eb797900cabca79fb045aab302eca4a09741c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001618e1b41f48ca97828000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104cdaea512a7e505cbb25796a5a63dfc3603773a893b78d1fa5530f9aeef1af52a6688e2f11ae2f8fb65823ce64d645be563dc643a049b03f4a31dbb0f4a9819481c8f1a91fa0d60f69212f17eb27d09c3ab8fefa8aea859ee104c92041cbde9fe6d77e86c38e0c1b4fa1e470db1909da53a4c6a956788dae3a29e3bb6c66c2a762f1c9a7eb8cfa5b95e52a3b7d3d69a57e290b0b336dfc4a3d49b58aad4b6aba1583e648c38240acc08a7f1a433ea6b76482099da36cc5aa77f5b4aa4fcb203d14ad81cd01c2d911545930f8c4fdc85d0ea344f84e1a9eefefb150be91c67d79dc188db64a2b9892b3c70646aa3cc2c3f0e0eb797900cabca79fb045aab302eca4a09741c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7f6d23e436099ec78a73c430b16782b0d68585bd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006193a02b4fce8d3629547018cdceb8109aa03203000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006193a02b4fce8d3629547018cdceb8109aa03203000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x7f6d23e436099ec78a73c430b16782b0d68585bd"]
  is: [4448068937723787, 2382491028966832, 1087002742457721, 8100, 7800, 1512255784282504414]
  says: "Aave counts $44.5M of this Safe's deposits and $23.8M of its debt"
  for: [what, justification, notes]
- id: payer-funded-owner
  tx: "0xbb5264a2219440eac1f54f6b1a7d3002ca6a0146cbfb58c0b9c62ff4966314ba"
  to: "0x6193a02b4fce8d3629547018cdceb8109aa03203"
  ok: true
  says: "0xebede4b0 sent 1.00 ETH to owner 0x6193a02b with this transaction, at block 23,776,566"
  for: [notes]
- id: funding-spent
  tx: "0x1ccb6d762c1c945a83b1c4c31febe914888b04d3c2f5869e1b43a19a8738a436"
  to: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  ok: true
  says: "the owner put 1.00 ETH into a Uniswap position with this transaction, at block 23,782,478, before it ran the Safe"
  for: [notes]
- id: owner-ran-safe
  tx: "0xb4b332c981aa3df4a45f958cbcb5710fdf237d93746434fefd142f26d0c054fd"
  to: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  ok: true
  says: "owner 0x6193a02b ran a transaction of the Safe after that, at block 23,797,645"
  for: [notes]
- id: paid-by-funder-1
  logs: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000ebede4b0b03af97fe8636458887ec7f1a342ef27"]
  from: 24684839
  to: 24684839
  min: 1
  has: "00000000000000000000000000000000000000000000014542ba12a337c00000"
  says: "0xebede4b0 paid 6,000 ETH into the Safe (its SafeReceived event)"
  for: [notes]
- id: paid-by-funder-2
  logs: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000ebede4b0b03af97fe8636458887ec7f1a342ef27"]
  from: 24468450
  to: 24468450
  min: 1
  has: "0000000000000000000000000000000000000000000000d8d726b7177a800000"
  says: "0xebede4b0 paid 4,000 ETH into the Safe (its SafeReceived event)"
  for: [notes]
- id: paid-by-funder-3
  logs: "0x7f6d23e436099ec78a73c430b16782b0d68585bd"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000ebede4b0b03af97fe8636458887ec7f1a342ef27"]
  from: 24692039
  to: 24692039
  min: 1
  has: "0000000000000000000000000000000000000000000000a2a15d09519be00000"
  says: "0xebede4b0 paid 3,000 ETH into the Safe (its SafeReceived event)"
  for: [notes]
- id: paid-by-funder-4
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000ebede4b0b03af97fe8636458887ec7f1a342ef27", "0x0000000000000000000000007f6d23e436099ec78a73c430b16782b0d68585bd"]
  from: 24433337
  to: 24433337
  min: 1
  has: "000000000000000000000000000000000000000000000000000000e8d4a51000"
  says: "0xebede4b0 paid 1,000,000 USDT into the Safe"
  for: [notes]
- id: paid-by-funder-5
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000ebede4b0b03af97fe8636458887ec7f1a342ef27", "0x0000000000000000000000007f6d23e436099ec78a73c430b16782b0d68585bd"]
  from: 24699275
  to: 24699275
  min: 1
  has: "000000000000000000000000000000000000000000000000000000e8d4a51000"
  says: "0xebede4b0 paid 1,000,000 USDC into the Safe"
  for: [notes]
- id: paid-by-other
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e84a061897afc2e7ff5fb7e3686717c528617487", "0x0000000000000000000000007f6d23e436099ec78a73c430b16782b0d68585bd"]
  from: 23966937
  to: 23966937
  min: 1
  has: "0000000000000000000000000000000000000000000002d5d22414123092c968"
  says: "0xe84a0618 paid 13,389 stETH into the Safe"
  for: [notes]
- id: shared-owners
  call: "0x4093f559f38c4c87c280d64c85396f649c0d9987"
  fn: "getOwners()(address[])"
  at: 24698210
  is: ["0x5add41117904443b0244fec3bcf806bb57b6e942", "0x482cbaa0a853fcbae3086ab166f7f7f248cafcf0", "0x12d430e5496da14a84336e4e0567fdd3f72763ec", "0x43739f914ec7ea77e93c98e95ebbf6ae38491a9f", "0x24c681f1aff075c653be1a84064cc6609da981fa", "0xb559709b485515a3185858bb6884c40df7cfe7d7", "0xcfc403ae995d11ac2a2112cded1241802582e12c", "0xd12b02a7888183ce3863fe9e1f7e08b3e9e2679b"]
  says: "five of this Safe's seven owners were among the eight of Safe 0x4093f559 when it paid in"
  for: [notes]
- id: paid-by-shared
  logs: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004093f559f38c4c87c280d64c85396f649c0d9987", "0x0000000000000000000000007f6d23e436099ec78a73c430b16782b0d68585bd"]
  from: 24698210
  to: 24698210
  has: "00000000000000000000000000000000000000000000039da52240e62ec9874c"
  says: "that Safe paid in 17,075 weETH, the larger of its two payments"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4-of-7 plain-key Safe, no module or guard; taken (6,522 aEthweETH), refused, one-short, swap-run ok; 'less $23.8M' matches Aave's debt; whose=mixed fits (a non-owner paid 13,389 stETH); MEDIUM holds."
  claims: "b7d65be10a0358ef1ab5926bb7df9240ba271a5b83a7a7ac0637f83ee652675e"
related: []
---

## What happens

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take what it holds, above all 26,088 aEthweETH, less the $23.8M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7f6d23e436099ec78a73c430b16782b0d68585bd#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send 6,522 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0x7f6d23e436099ec78a73c430b16782b0d68585bd) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x7f6d23e436099ec78a73c430b16782b0d68585bd: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.80 ETH + 3 priced tokens = $20,597,440, of it $20,592,992 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $44.5M of deposits against $23.8M of debt, so $20.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: no owner paid in. Safe 0x4093f559, which five of these owners also control, paid in $36M (check paid-by-shared) but took out $49M, so it left nothing. 0xebede4b0 paid in 13,000 ETH, 1,000,000 USDT and 1,000,000 USDC, and 0xe84a0618 13,389 stETH. 0xebede4b0 had sent owner 0x6193a02b 1 ETH, but that went into a Uniswap position (check funding-spent) before the owner ran the Safe. So nothing shows whose the rest is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from payments by an account that funded an owner, by the census's test on #6632.
- 2026-12-30: `whose` corrected from `operator` to `mixed`: accounts that are no owner paid in more than 1% (#6709).
- 2026-12-31: back to a candidate with whose empty (mixed before): the payer isn't tied to an owner by the census's ruling on #6753 (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
