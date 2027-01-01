---
id: proxy-0632dcc3-safe-owner-ecdsa
format: 2
title: Safe wallet's funds move on two ECDSA owner keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Two forged owner keys can take everything; the owners can fix it by swapping in post-quantum signer
  contracts.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 20957629
  whose: operator
  basis: held
activity:
  txs_90d:
impact: funds-loss
action: Swap each owner for a post-quantum signer contract answering isValidSignature(bytes,bytes); an owner upgraded
  in place stays forgeable.
evidence_level: source
checks:
- id: proxy-slot
  storage: '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  slot: '0x0'
  is: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: slot 0 of this address holds the Safe 1.3.0 singleton
  for:
  - evidence-2
  - proxy_of
  - upgradeable
  - what
- id: proxy-code
  source: '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  file: Proxy.sol
  lines:
  - 28
  - 30
  has: let success := delegatecall(gas, masterCopy, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the address in slot 0
  for:
  - proxy_of
  - upgradeable
  - what
- id: version
  call: '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  fn: VERSION()(string)
  is: 1.3.0
  says: the Safe answers version 1.3.0
  for:
  - evidence-2
- id: threshold
  call: '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  fn: getThreshold()(uint256)
  is: 2
  says: two owner approvals are required
  for:
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  fn: getOwners()(address[])
  is:
  - '0x2116f47005053ff548386cb0cc902a2141d50caa'
  - '0x2e39edd055956913f4fbe6a328106b6b83f97ddb'
  - '0xe3c0f7db1643b1fc69e5555c307b172922b56719'
  says: the Safe has three owners
  for:
  - evidence-2
  - what
- id: code-1
  code: '0x2116f47005053ff548386cb0cc902a2141d50caa'
  is: empty
  says: 'owner 1 has no code: a plain key'
  for:
  - evidence-2
  - what
- id: code-2
  code: '0x2e39edd055956913f4fbe6a328106b6b83f97ddb'
  is: empty
  says: 'owner 2 has no code: a plain key'
  for:
  - evidence-2
  - what
- id: code-3
  code: '0xe3c0f7db1643b1fc69e5555c307b172922b56719'
  is: empty
  says: 'owner 3 has no code: a plain key'
  for:
  - evidence-2
  - what
- id: nonce-1
  nonce: '0x2116f47005053ff548386cb0cc902a2141d50caa'
  min: 1
  says: owner 1 has sent transactions, so its public key is on-chain
  for:
  - what
- id: nonce-2
  nonce: '0x2e39edd055956913f4fbe6a328106b6b83f97ddb'
  min: 1
  says: owner 2 has sent transactions, so its public key is on-chain
  for:
  - what
- id: nonce-3
  nonce: '0xe3c0f7db1643b1fc69e5555c307b172922b56719'
  min: 1
  says: owner 3 has sent transactions, so its public key is on-chain
  for:
  - what
- id: guard
  storage: '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: no transaction guard is set
  for:
  - evidence-2
  - what
- id: exec-sigs
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for:
  - evidence-1
  - what
- id: exec-any
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes the call or delegatecall the owners signed, with any target, value and data
  for:
  - evidence-1
  - justification
  - upgradeable
  - what
- id: delegatecall
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/Executor.sol
  lines:
  - 15
  - 18
  has: success := delegatecall(txGas, to, add(data, 0x20), mload(data), 0, 0)
  says: a DelegateCall operation runs other code on the Safe's storage, which can rewrite slot 0
  for:
  - upgradeable
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: the default branch recovers the owner's address from an ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: the eth_sign branch also recovers the owner's address with ecrecover
  for:
  - what
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: an owner can also approve by sending the transaction or by an earlier approveHash
  for:
  - what
- id: owner-match
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered address counts if it is an owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: contract-owner
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract owner is asked through isValidSignature with the full signature
  for:
  - action
  - evidence-3
  - justification
- id: legacy-sel
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton uses the legacy isValidSignature(bytes,bytes) selector 0x20c13b0b
  for:
  - action
  - evidence-3
- id: final-sel
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for:
  - action
  - evidence-3
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 108
  has: owners[prevOwner] = newOwner;
  says: swapOwner (authorized) puts a new owner in place of an old one
  for:
  - action
  - evidence-3
  - justification
- id: self-only
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for:
  - action
  - evidence-3
  - justification
- id: safe-nonce
  call: '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  fn: nonce()(uint256)
  is: 201
  says: the Safe has executed 201 owner-approved transactions
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  is: '4598549319000000000000'
  says: the Safe holds 4,598.55 ETH
  for:
  - notes
- id: modules
  call: '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  - '0x0000000000000000000000000000000000000001'
  says: AllowanceModule is the only enabled module
  for:
  - notes
- id: delegates
  call: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  fn: getDelegates(address,uint48,uint8)(address[],uint48)
  args:
  - '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  - 0
  - 50
  is:
  - - '0x4e64c2d06d19d13061e62e291b2c4e9fe5679b93'
    - '0x07a7a2f3307a7537de4b03b534bd71b3c7abe22a'
  - 0
  says: the module lists two delegates for this Safe
  for:
  - notes
- id: tokens-1
  call: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  fn: getTokens(address,address)(address[])
  args:
  - '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  - '0x4e64c2d06d19d13061e62e291b2c4e9fe5679b93'
  is:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x0000000000000000000000000000000000000000'
  says: delegate 1 was ever given allowances in DAI and ETH only
  for:
  - notes
- id: tokens-2
  call: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  fn: getTokens(address,address)(address[])
  args:
  - '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  - '0x07a7a2f3307a7537de4b03b534bd71b3c7abe22a'
  is:
  - '0x0000000000000000000000000000000000000000'
  says: delegate 2 was ever given an allowance in ETH only
  for:
  - notes
- id: allow-1-dai
  call: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args:
  - '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  - '0x4e64c2d06d19d13061e62e291b2c4e9fe5679b93'
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is:
  - 0
  - 0
  - 0
  - 0
  - 1
  says: delegate 1's DAI allowance amount is 0
  for:
  - notes
- id: allow-1-eth
  call: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args:
  - '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  - '0x4e64c2d06d19d13061e62e291b2c4e9fe5679b93'
  - '0x0000000000000000000000000000000000000000'
  is:
  - 0
  - 0
  - 0
  - 0
  - 1
  says: delegate 1's ETH allowance amount is 0
  for:
  - notes
- id: allow-2-eth
  call: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args:
  - '0x0632dcc37b1fabf2cad20538a5390d23c830962e'
  - '0x07a7a2f3307a7537de4b03b534bd71b3c7abe22a'
  - '0x0000000000000000000000000000000000000000'
  is:
  - 0
  - 0
  - 0
  - 0
  - 1
  says: delegate 2's ETH allowance amount is 0
  for:
  - notes
- id: allow-list
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: AlowanceModule.sol
  lines:
  - 79
  - 82
  has: tokens[msg.sender][delegate].push(token);
  says: every token a delegate is given an allowance in is added to its token list
  for:
  - notes
- id: allow-cap
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: AlowanceModule.sol
  line: 168
  has: newSpent <= allowance.amount
  says: a delegate transfer must stay within the allowance amount
  for:
  - notes
- id: replay-to-1
  tx: '0x16a1d468122d1a5ae05007fb587fdefc8ef631d4fc6ee7f4c714340835a16208'
  to: '0x237dee529a47750becdfa8a59a1d766e3e7b5f91'
  says: the family's failing replay was sent to another Safe, not this address
  for:
  - notes
- id: replay-to-2
  tx: '0x5b42f691ac82b8a12e4cc736e5bfc85fa9d46fd1e34ce373948d334cd697acf9'
  to: '0x61a2c600081bf0d5c4c4d7b4a9240ec0a9093cb2'
  says: the family's other failing replay was sent to another Safe, not this address
  for:
  - notes
- id: holds-steth
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0632dcc37b1fabf2cad20538a5390d23c830962e"]
  is: "9059149770147547708437"
  says: "the Safe holds 9,059 stETH"
  for: [what, notes]
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0632dcc37b1fabf2cad20538a5390d23c830962e"]
  is: "4598549319000000000000"
  says: "the Safe holds 4,599 ETH"
  for: [what, notes]
- id: holds-req
  call: "0x8f8221afbb33998d8584a2b05749ba73c37a938a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0632dcc37b1fabf2cad20538a5390d23c830962e"]
  is: "184825673525625281462795992"
  says: "the Safe holds 184,825,674 REQ"
  for: [what, notes]
- id: payer-owners
  call: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  fn: "getOwners()(address[])"
  is: ["0xe3c0f7db1643b1fc69e5555c307b172922b56719", "0x9709ea50776aec1f5573c4c453e52fc5800c6f4c", "0x2e39edd055956913f4fbe6a328106b6b83f97ddb"]
  at: 10741932
  says: "the multisig that paid the Safe has three owners, two of them owners of the Safe"
  for: [whose, notes]
- id: payer-threshold
  call: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  fn: "required()(uint256)"
  is: 2
  at: 10741932
  says: "two of them are enough to pay out"
  for: [whose, notes]
- id: safe-owners-then
  call: "0x0632dcc37b1fabf2cad20538a5390d23c830962e"
  fn: "getOwners()(address[])"
  is: ["0xfd8a8f2f8cc73f0ea79b150517794f198dffebf1", "0x2e39edd055956913f4fbe6a328106b6b83f97ddb", "0xe3c0f7db1643b1fc69e5555c307b172922b56719"]
  at: 10741932
  says: "the same two accounts owned the Safe at the last payment, as they do today"
  for: [whose, notes]
- id: payer-owners-first
  call: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  fn: "getOwners()(address[])"
  is: ["0xe3c0f7db1643b1fc69e5555c307b172922b56719", "0x9709ea50776aec1f5573c4c453e52fc5800c6f4c", "0x2e39edd055956913f4fbe6a328106b6b83f97ddb"]
  at: 9472323
  says: "the same three at the first payment"
  for: [whose, notes]
- id: safe-owners-first
  call: "0x0632dcc37b1fabf2cad20538a5390d23c830962e"
  fn: "getOwners()(address[])"
  is: ["0xfd8a8f2f8cc73f0ea79b150517794f198dffebf1", "0x2e39edd055956913f4fbe6a328106b6b83f97ddb", "0xe3c0f7db1643b1fc69e5555c307b172922b56719"]
  at: 9472323
  says: "and the same two among the Safe's owners then"
  for: [whose, notes]
- id: safe-threshold-first
  call: "0x0632dcc37b1fabf2cad20538a5390d23c830962e"
  fn: "getThreshold()(uint256)"
  is: 2
  at: 9472323
  says: "two owners were enough for the Safe as well"
  for: [whose, notes]
- id: sale-wallet
  call: "0x97208bf5dc25e6fd4719cfc2a3c1d1a59a974c3b"
  fn: "wallet()(address)"
  is: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  says: "the REQ token sale sent the ether it took to that multisig"
  for: [whose, notes]
- id: sale-pays
  source: "0x97208bf5dc25e6fd4719cfc2a3c1d1a59a974c3b"
  file: "RequestTokenSale.sol"
  line: 315
  has: "wallet.transfer(msg.value);"
  says: "each purchase of REQ forwards its ether to the wallet at once"
  for: [whose, notes]
- id: sale-raised
  call: "0x97208bf5dc25e6fd4719cfc2a3c1d1a59a974c3b"
  fn: "weiRaised()(uint256)"
  is: "100000000000000000000000"
  says: "the sale took 100,000 ETH"
  for: [whose, notes]
- id: paid-1
  tx: "0x8748453f04a18e9c0adac5ba7af5fc17b6aeae3ca9e982306a5f1fcf87dcabd8"
  to: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  ok: true
  says: "the multisig sends the Safe 100 ETH"
  for: [whose, notes]
- id: paid-2
  tx: "0xf010a94276609cb831a21bd5d7d689b0b51434c0d8e95452588a0ee240a5c1b0"
  to: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  ok: true
  says: "the multisig sends the Safe 1,000 ETH"
  for: [whose, notes]
- id: paid-3
  tx: "0xba8f5c3705469aff8ff38de6ab45d6431a87cdb1febeeafc3d26715852527bfb"
  to: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  ok: true
  says: "the multisig sends the Safe 3,950 ETH"
  for: [whose, notes]
- id: paid-4
  tx: "0xc1d3a2198e391f8065b8ec67443b24dda39b9fe1a806200fe11436ed364f3eb1"
  to: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  ok: true
  says: "the multisig sends the Safe 5,000 ETH"
  for: [whose, notes]
- id: paid-5
  tx: "0x04abb15ed38274c3e88d689a20243ef98e4f94ef86b3981ba462cc6937411d4c"
  to: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  ok: true
  says: "the multisig sends the Safe 5,000 ETH"
  for: [whose, notes]
- id: paid-6
  tx: "0x27eaeb4c55173da4e33637d4f6aeb07cd6974ead2dd6aafb8cd53e995873c575"
  to: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  ok: true
  says: "the multisig sends the Safe 5,000 ETH"
  for: [whose, notes]
- id: paid-7
  tx: "0x166eff0756f51c3f2e2b70387e5508ab1413451cde2c71305dc9acdb9f214a60"
  to: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  ok: true
  says: "the multisig sends the Safe 5,000 ETH"
  for: [whose, notes]
- id: paid-8
  tx: "0x90605263fe9bc02a631ece7defb3fc0dfd3d6afd4cc8e7daca11c078cbd70d50"
  to: "0xdd76b55ee6dafe0c7c978bff69206d476a5b9ce7"
  ok: true
  says: "the multisig sends the Safe 1,262.5 ETH"
  for: [whose, notes]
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
- who: r-0632dcc3, the row's refuter
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: A Safe 1.3.0 proxy, 2 of 3 owners, all code-less keys that have sent transactions; no guard; 4,598.55
    ETH and stETH at the block. MEDIUM, PQ-12: two forged owner keys move everything; the fix is swapOwner to signer
    contracts answering the legacy isValidSignature(bytes,bytes). The only module, the AllowanceModule, has no live
    allowance for any delegate, so it is not a second path today. Author A-0632dcc3; refuter R-0632dcc3 agreed with
    no objection; the reader changed nothing.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Safe holds 4,598.55 ETH, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "5f40caee6acfdb6cfc4a570c3d1b545c874d6002d9beca9f29a5c583b5fbf1c0"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500: the Safe runs Safe 1.3.0 needing two of its three plain ECDSA owners, with no module and no guard, and holds 9,059 stETH, 4,599 ETH and 184,825,674 REQ. whose operator: the payer multisig 0xdd76b55e sent 26,312.5 ETH in eight payments while it shared two of its three owners with the Safe (threshold 2 on both), and the REQ token sale sent 100,000 ETH to that multisig as its wallet; the sale's proceeds are the seller's."
  claims: "50c3ccf4db86d5508c86ca45af046461d3a2c7a0484d50c1bb15642a44849a2f"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners approve. All three are plain ECDSA keys that have sent transactions, so their public keys are on-chain. A quantum attacker who recovers two can take all it holds, above all 9,059 stETH, 4,599 ETH and 184,825,674 REQ.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) counts an owner whose address ecrecover returns; execTransaction then runs any call or delegatecall.
- [This Safe](https://etherscan.io/address/0x0632dcc37b1fabf2cad20538a5390d23c830962e) runs Safe 1.3.0 with a threshold of 2 of 3; its three owners are plain accounts with empty code; no guard is set.
- [Safe 1.3.0](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) asks a contract owner through isValidSignature(bytes,bytes); swapOwner replaces an owner by a self-call.

## Reviewer notes

### Mechanism

A 110-byte Proxy delegates every call to slot 0, the Safe 1.3.0 singleton 0xd9db270c. execTransaction hashes the Safe transaction with the nonce, calls checkSignatures (threshold 2), then executes any call or delegatecall. checkNSignatures reads one 65-byte slot per required signature: v = 0 asks the owner contract through isValidSignature(bytes,bytes) for 0x20c13b0b; v = 1 accepts the owner as msg.sender or by an earlier approveHash; v > 30 recovers the eth_sign hash with ecrecover; otherwise ecrecover of the hash. The address found must be an owner, in ascending order (GS026). The three owners (0x2116f470, 0x2e39edd0, 0xe3c0f7db) have empty code and nonces 2, 293 and 286, so each has published its public key; a quantum attacker who derives two private keys signs any execTransaction. No guard is set. Owners change through swapOwner, addOwnerWithThreshold and removeOwner, guarded by authorized (msg.sender is the Safe), so the same threshold can replace each key with a post-quantum signer contract that answers the legacy isValidSignature(bytes,bytes); the singleton has no isValidSignature(bytes32,bytes) selector, so a signer that answers only that one does not count. An owner that moves its own account to post-quantum code at the same address stays forgeable: the ECDSA branches recover the address and never ask it. The same delegatecall path lets the owners replace the singleton.

### Checks

- Ruled out: erc1271: a contract owner is asked via isValidSignature(bytes,bytes) only for v = 0; the two ECDSA branches recover the address without asking its code; all three owners have empty code.
- Ruled out: an unused implementation: this address has its own owners and has run 201 transactions.
- Ruled out: modules: AllowanceModule's two delegates have an allowance of 0 for every token they were ever given (DAI, ETH), so a delegate signature moves nothing.
- Whose money: the operator's. All but about 4 of its ETH came from the multisig 0xdd76b55e: 26,312.5 ETH in eight payments (paid-1 to paid-8), besides 375 ETH that swaps gave back. The stETH is that ether, staked. At each payment two accounts owned both wallets, and two were enough for each. The multisig's own money is what buyers paid in the REQ token sale, 100,000 ETH of its 101,001 (sale-wallet, sale-pays, sale-raised): the seller's. From Etherscan's full lists up to block 26,738,500.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: read again at block 26,738,500; the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
- 2027-01-01: `whose` set to operator: the payer is a multisig that the same two accounts control, and it held the token sale's proceeds (#209).
