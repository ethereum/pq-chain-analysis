---
id: gnosissafe-ee136c03-owner-ecdsa-keys
format: 2
title: A quantum computer could forge the owner keys that move this Safe's funds
status: candidate
severity: MEDIUM
justification: Four forged owner keys move everything; the owners can fix it by swapping in post-quantum signer
  contracts.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee136c0389733849dd710ac7104e92c6bf497574'
  name: GnosisSafe
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 113823150
  whose:
  basis: held
activity: {}
impact: funds-loss
action: Swap each owner with swapOwner for a post-quantum signer contract that answers Safe 1.3.0's legacy isValidSignature(bytes,bytes).
evidence_level: source
checks:
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: a default owner signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: an eth_sign owner signature is recovered with ECDSA too
  for:
  - notes
- id: is-owner
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: each recovered address must be a distinct owner
  for:
  - evidence-1
  - what
- id: contract-sig
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: an owner that is a contract is asked through isValidSignature, not ecrecover
  for:
  - action
  - evidence-1
  - justification
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: an owner can also approve by sending the transaction or calling approveHash
  for:
  - notes
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  lines:
  - 143
  - 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction runs any call once checkSignatures passes
  for:
  - justification
  - what
- id: exec-call
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: 'success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);'
  says: the approved call is executed with the Safe's funds (value, data, operation chosen by the signers)
  for:
  - justification
  - what
- id: threshold-src
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 230
  has: checkNSignatures(dataHash, data, signatures, _threshold);
  says: threshold-many signatures are required
  for:
  - evidence-1
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 108
  has: owners[newOwner] = owners[oldOwner];
  says: swapOwner replaces an owner with a new address
  for:
  - action
  - justification
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: owner changes are only possible by the Safe calling itself, i.e. through an approved Safe transaction
  for:
  - action
  - justification
- id: owners
  call: '0xee136c0389733849dd710ac7104e92c6bf497574'
  fn: getOwners()(address[])
  is:
  - '0xc9180ff81675b86a73a02e61233e6145658f4488'
  - '0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c'
  - '0x84fd60540cab330011812cb5e342a6db45095fa1'
  - '0x859003b39a165bb775b04657826c397ad84fe208'
  - '0xec224d0dc9d80c1f6d5a486efe2667f040834130'
  - '0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa'
  - '0x27619cacedcd18a08a1cdcb206a6f14196210fce'
  says: the Safe has these 7 owners
  for:
  - evidence-2
  - what
- id: threshold
  call: '0xee136c0389733849dd710ac7104e92c6bf497574'
  fn: getThreshold()(uint256)
  is: 4
  says: 4 owner signatures are required
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: modules
  call: '0xee136c0389733849dd710ac7104e92c6bf497574'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled, so no path executes without owner signatures
  for:
  - evidence-2
  - what
- id: guard
  storage: '0xee136c0389733849dd710ac7104e92c6bf497574'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: no transaction guard is set
  for:
  - notes
- id: singleton
  storage: '0xee136c0389733849dd710ac7104e92c6bf497574'
  slot: '0x0'
  is: '0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: the proxy runs the Safe 1.3.0 singleton
  for:
  - notes
- id: version
  call: '0xee136c0389733849dd710ac7104e92c6bf497574'
  fn: VERSION()(string)
  is: 1.3.0
  says: the Safe answers version 1.3.0
  for:
  - action
- id: safe-nonce
  call: '0xee136c0389733849dd710ac7104e92c6bf497574'
  fn: nonce()(uint256)
  is: 17
  says: the Safe has executed 17 owner-approved transactions, so it is in use
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee136c0389733849dd710ac7104e92c6bf497574'
  is: 14963600033510441822369
  says: the Safe holds about 14,963.6 ETH
  for:
  - notes
  - what
- id: code-1
  code: '0xc9180ff81675b86a73a02e61233e6145658f4488'
  is: empty
  says: 'owner 0xc9180ff81675b86a73a02e61233e6145658f4488 has no code: a plain ECDSA key'
  for:
  - evidence-2
  - what
- id: code-2
  code: '0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c'
  is: empty
  says: 'owner 0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c has no code: a plain ECDSA key'
  for:
  - evidence-2
  - what
- id: code-3
  code: '0x84fd60540cab330011812cb5e342a6db45095fa1'
  is: empty
  says: 'owner 0x84fd60540cab330011812cb5e342a6db45095fa1 has no code: a plain ECDSA key'
  for:
  - evidence-2
  - what
- id: code-4
  code: '0x859003b39a165bb775b04657826c397ad84fe208'
  is: empty
  says: 'owner 0x859003b39a165bb775b04657826c397ad84fe208 has no code: a plain ECDSA key'
  for:
  - evidence-2
  - what
- id: code-5
  code: '0xec224d0dc9d80c1f6d5a486efe2667f040834130'
  is: empty
  says: 'owner 0xec224d0dc9d80c1f6d5a486efe2667f040834130 has no code: a plain ECDSA key'
  for:
  - evidence-2
  - what
- id: code-6
  code: '0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa'
  is: empty
  says: 'owner 0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa has no code: a plain ECDSA key'
  for:
  - evidence-2
  - what
- id: code-7
  code: '0x27619cacedcd18a08a1cdcb206a6f14196210fce'
  is: empty
  says: 'owner 0x27619cacedcd18a08a1cdcb206a6f14196210fce has no code: a plain ECDSA key'
  for:
  - evidence-2
  - what
- id: nonce-1
  nonce: '0xc9180ff81675b86a73a02e61233e6145658f4488'
  is: 54
  says: owner 0xc9180ff81675b86a73a02e61233e6145658f4488 has sent transactions, which publish its public key
  for:
  - evidence-2
  - what
- id: nonce-2
  nonce: '0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c'
  is: 55
  says: owner 0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c has sent transactions, which publish its public key
  for:
  - evidence-2
  - what
- id: nonce-3
  nonce: '0x84fd60540cab330011812cb5e342a6db45095fa1'
  is: 19
  says: owner 0x84fd60540cab330011812cb5e342a6db45095fa1 has sent transactions, which publish its public key
  for:
  - evidence-2
  - what
- id: nonce-7
  nonce: '0x27619cacedcd18a08a1cdcb206a6f14196210fce'
  is: 5
  says: owner 0x27619cacedcd18a08a1cdcb206a6f14196210fce has sent transactions, which publish its public key
  for:
  - evidence-2
  - what
- id: shared-1
  call: "0xd67f25ef2399a0c769b1a35634c5ce77166714db"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xd67f25ef has the same seven owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xd67f25ef2399a0c769b1a35634c5ce77166714db"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd67f25ef2399a0c769b1a35634c5ce77166714db"]
  is: 70000009020800
  at: 26738500
  says: "it holds 70,000,009 USDT"
  for: [what, notes]
- id: shared-2
  call: "0xf95334a86d09a6eec74d69da344efaca424b13a9"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xf95334a8 has the same seven owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xf95334a86d09a6eec74d69da344efaca424b13a9"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-2-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf95334a86d09a6eec74d69da344efaca424b13a9"]
  is: 50000004010000
  at: 26738500
  says: "it holds 50,000,004 USDT"
  for: [what, notes]
- id: shared-3
  call: "0xf016e1d45ef23bdd414e7a2e4d46e1b34577b508"
  fn: "getOwners()(address[])"
  is: ["0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xf016e1d4 has the same seven owners"
  for: [what, notes]
- id: shared-3-need
  call: "0xf016e1d45ef23bdd414e7a2e4d46e1b34577b508"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-3-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf016e1d45ef23bdd414e7a2e4d46e1b34577b508"]
  is: 153099600514039
  at: 26738500
  says: "it holds 153,099,601 USDT"
  for: [what, notes]
- id: shared-4
  call: "0x1f7370792a057227024e7a8cc15b40e3ed171ffc"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0x1f737079 has the same seven owners"
  for: [what, notes]
- id: shared-4-need
  call: "0x1f7370792a057227024e7a8cc15b40e3ed171ffc"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-4-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1f7370792a057227024e7a8cc15b40e3ed171ffc"]
  is: 250000020020000
  at: 26738500
  says: "it holds 250,000,020 USDT"
  for: [what, notes]
- id: shared-5
  call: "0x76bf215ade956642b056b9043e014988941bbddd"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0x76bf215a has the same seven owners"
  for: [what, notes]
- id: shared-5-need
  call: "0x76bf215ade956642b056b9043e014988941bbddd"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-5-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x76bf215ade956642b056b9043e014988941bbddd"]
  is: 250000003020000
  at: 26738500
  says: "it holds 250,000,003 USDT"
  for: [what, notes]
- id: shared-6
  call: "0xc411ab12837f63935b71b6c6643d0f7000e55e4b"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xc411ab12 has the same seven owners"
  for: [what, notes]
- id: shared-6-need
  call: "0xc411ab12837f63935b71b6c6643d0f7000e55e4b"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-6-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc411ab12837f63935b71b6c6643d0f7000e55e4b"]
  is: 200000017599980
  at: 26738500
  says: "it holds 200,000,018 USDT"
  for: [what, notes]
- id: shared-7
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  fn: "getOwners()(address[])"
  is: ["0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0xe4e3eca6 has the same seven owners"
  for: [what, notes]
- id: shared-7-need
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-7-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe4e3eca65460c14a5245b09fee15a92ba09458b6"]
  is: 103147613989479
  at: 26738500
  says: "it holds 103,147,614 USDT"
  for: [what, notes]
- id: shared-8
  call: "0x469afe803c54a36674c55231489cf4b61da8c1bc"
  fn: "getOwners()(address[])"
  is: ["0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "Safe 0x469afe80 has the same seven owners"
  for: [what, notes]
- id: shared-8-need
  call: "0x469afe803c54a36674c55231489cf4b61da8c1bc"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [what, notes]
- id: shared-8-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x469afe803c54a36674c55231489cf4b61da8c1bc"]
  is: 101589302085471
  at: 26738500
  says: "it holds 101,589,302 USDT"
  for: [what, notes]
- id: holds-mx
  call: "0x11eef04c884e24d9b7b4760e7476d06ddf797f36"
  fn: "balanceOf(address)(uint256)"
  args: ["0xee136c0389733849dd710ac7104e92c6bf497574"]
  is: 80001050000000000000000000
  says: "the Safe holds 80,001,050 MX"
  for: [what, evidence-3, notes]
- id: holds-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xee136c0389733849dd710ac7104e92c6bf497574"]
  is: 85000420000000
  says: "the Safe holds 85,000,420 USDT"
  for: [what, notes]
- id: mx-moves
  call: "0x11eef04c884e24d9b7b4760e7476d06ddf797f36"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000422ce19c4d671ee0280000"
  from: "0xee136c0389733849dd710ac7104e92c6bf497574"
  is: "0x"
  says: "the token lets the Safe send all its MX to a stranger"
  for: [what, evidence-3, notes]
- id: paid-usdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003cc936b795a188f0e246cbb2d74c5bd190aecf18", "0x000000000000000000000000ee136c0389733849dd710ac7104e92c6bf497574"]
  from: 19730958
  to: 19730958
  min: 1
  has: "0000000000000000000000000000000000000000000000000001c6bf52634000"
  says: "0x3cc936b7 paid 500,000,000 USDT into the Safe, its largest payment"
  for: [notes]
- id: paid-mx
  logs: "0x11eef04c884e24d9b7b4760e7476d06ddf797f36"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003cc936b795a188f0e246cbb2d74c5bd190aecf18", "0x000000000000000000000000ee136c0389733849dd710ac7104e92c6bf497574"]
  from: 19730960
  to: 19730960
  min: 1
  has: "00000000000000000000000000000000000000000039e7139a8c08fa06000000"
  says: "0x3cc936b7 paid 70,000,000 MX into the Safe"
  for: [notes]
- id: payer-nonce
  nonce: "0x3cc936b795a188f0e246cbb2d74c5bd190aecf18"
  min: 10000
  says: "0x3cc936b7 is no owner and has sent more than 10,000 transactions"
  for: [notes]
- id: tenth-safe
  call: "0x12c5e4eeeaa20e25847b5453d23246983c512db7"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  at: 26738500
  says: "a tenth Safe, 0x12c5e4ee, has the same seven owners"
  for: [notes]
- id: tenth-safe-need
  call: "0x12c5e4eeeaa20e25847b5453d23246983c512db7"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "and needs four of them"
  for: [notes]
- id: tenth-safe-empty
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x12c5e4eeeaa20e25847b5453d23246983c512db7"]
  is: 0
  at: 26738500
  says: "it holds no USDT"
  for: [notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: r-ee136c03, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-12): a 4-of-7 Safe 1.3.0 (about $113.8M) whose seven owners
    are plain ECDSA keys, four with exposed public keys (exactly the threshold); no module or guard. Fix: swapOwner
    to post-quantum signer contracts answering Safe 1.3.0''s legacy isValidSignature(bytes,bytes) (Claude''s action
    fix; two refuters agreed before it, a fresh one after). whose not established. Claude read the sheet.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: 4 owner signatures are required, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "970a3051a6f4c3e1756233a9d59d48284d4612da1134debf541f9bf458eb7418"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Nine Safes share the same 7 owners and threshold 4; the eight others' USDT balances are checked at block 26,738,500 and the group totals about $1.36B; the card's own checks stand."
  claims: "0043b5a2caecfcdb53c3bae25b6967bae6e58b9c59329653f1260f32741cc358"
related: [safe-d67f25ef-safe-owner-keys, safe-f95334a8-owner-ecdsa-keys, safe-f016e1d4-owner-ecdsa-keys, safe-1f737079-owner-ecdsa-keys, safe-76bf215a-owner-ecdsa-keys, safe-c411ab12-owner-ecdsa-keys, safe-e4e3eca6-owner-ecdsa-keys, safe-469afe80-owner-ecdsa-keys]
---

## What happens

This Safe obeys four of its seven owners, all plain ECDSA keys. Four are already public. Four forged keys take all it holds, above all 80,001,050 MX, 85,000,420 USDT and 14,964 ETH. The same four also open eight more Safes with money; the nine hold 1.26 billion USDT together.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers owner signatures with ECDSA and needs 4 distinct owners; contract owners answer isValidSignature.
- [The Safe](https://etherscan.io/address/0xee136c0389733849dd710ac7104e92c6bf497574#readProxyContract) has threshold 4, 7 owners with no code, no modules; 4 owners have sent transactions.
- It holds [80,001,050 MX](https://etherscan.io/token/0x11eef04c884e24d9b7b4760e7476d06ddf797f36?a=0xee136c0389733849dd710ac7104e92c6bf497574), and the token lets the Safe send them to anyone.

## Reviewer notes

### Mechanism

The proxy runs the Safe 1.3.0 singleton (slot 0). execTransaction (GnosisSafe.sol 143-145, 176) calls checkSignatures, then executes the call or delegatecall the signers chose. checkSignatures requires threshold (4) signatures; checkNSignatures (240-304) accepts per slot: v==0 a contract owner's isValidSignature (285), v==1 an approved hash or msg.sender (291), v>30 ecrecover of the eth_sign hash (295), else ecrecover(dataHash) (299); each must be a distinct owner (301). All 7 owners have no code at the block, so each is satisfied by an ECDSA signature or a transaction it sends (also ECDSA). Owners 0xc9180ff8 (nonce 54), 0x7fd82ad9 (55), 0x84fd6054 (19) and 0x27619cac (5) have sent transactions: exactly the threshold. Fix without a protocol change: an approved Safe transaction calls swapOwner (OwnerManager 94-108, self-call only via SelfAuthorized line 8) to replace each EOA owner with a post-quantum signer contract, which the Safe then checks through isValidSignature only. Rated MEDIUM: fixable, but the fix is the owners migrating.

### Checks

- The isValidSignature branch serves only owners that are contracts, and none is.
- No module is enabled and the guard slot is empty.
- project: Safe wrote the code and doesn't hold these keys; who runs this Safe isn't shown.
- Shared keys: the same seven owners, four signatures each, run eight more Safes. By our price list at block 26,738,500: 0xd67f25ef $85.3M, 0xf95334a8 $65.3M, 0xf016e1d4 $204.5M, 0x1f737079 $249.8M, 0x76bf215a $249.8M, 0xc411ab12 $199.8M, 0xe4e3eca6 $103.0M, 0x469afe80 $101.5M. With this one's $104.8M, $1,363.7M in all, 1,262.8M of it USDT. A tenth, 0x12c5e4ee, has the same owners and was empty.
- MX was worth about $112.9M at DefiLlama's price, which no check re-runs; it trades thinly, and `value.usd` leaves it out.
- Whose money: 0x3cc936b7, no owner, paid in all of it: 1,585.0M USDT (200M went back, the rest of what left to sister Safes), the MX and the ETH. 94,207 accounts paid that account, so the money may be other people's; how much is, isn't shown (#6921, issuecomment-8251508845). Read from Etherscan's full lists up to block 26,738,500, not re-run here beyond the checks.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283); superseded, as are the reviews that say so.
- 2026-12-31: eight more Safes with the same owners named; one forgery takes all nine (#6610).
- 2026-12-31: its largest holding, the MX, named. `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
- 2026-12-31: the group's total given in USDT, which the checks show, and a tenth Safe named (#6959).
