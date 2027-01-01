---
id: safe-70a0a7be-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x70a0a7be87deb51e1fab16d4f2bf00be1510e476#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4595654
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the Allowance Module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  fn: "getOwners()(address[])"
  is: ["0x056c5e5fc08a643208f4ba75333427235fd5d59c", "0x638084d3368ab473f0d57dc77da8b09b0308e208", "0x711df822cc70cee1f83d2f03b7aa52dc9507449f", "0xec86d3cc2cb18d29ea6757b3b43bb24ade0ff6b7", "0xe682d2da28bf1e711ee74f0eed3a79789a5a11ce"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x056c5e5fc08a643208f4ba75333427235fd5d59c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x638084d3368ab473f0d57dc77da8b09b0308e208"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x711df822cc70cee1f83d2f03b7aa52dc9507449f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xec86d3cc2cb18d29ea6757b3b43bb24ade0ff6b7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe682d2da28bf1e711ee74f0eed3a79789a5a11ce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  fn: "nonce()(uint256)"
  is: 90
  says: "the Safe has run 90 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xeb37abe000000000000000000000000070a0a7be87deb51e1fab16d4f2bf00be1510e47600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000d585413d916719b8f7436566fa8b7fbcccaecd6e0000000000000000000000009fed2c57095856baf9a882a404905e8659d55baf"
  says: "every delegate the Allowance Module lists for this Safe"
  for: [what, notes]
- id: delegate-1
  code: "0xd585413d916719b8f7436566fa8b7fbcccaecd6e"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-glm
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x70a0a7be87deb51e1fab16d4f2bf00be1510e476", "0xd585413d916719b8f7436566fa8b7fbcccaecd6e", "0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429"]
  is: [1000000000000000000000000, 0, 0, 29965795, 1]
  says: "0xd585413d may send 1,000,000 GLM once"
  for: [what, action, notes]
- id: allowance-1-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a00000000000000000000000070a0a7be87deb51e1fab16d4f2bf00be1510e4760000000000000000000000007dd9c5cba05e151c895fde1cf355c9a1d5da6429000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d3c21bcecceda100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d585413d916719b8f7436566fa8b7fbcccaecd6e00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd585413d916719b8f7436566fa8b7fbcccaecd6e"
  is: "0x"
  says: "that key alone sends 1,000,000 GLM of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a00000000000000000000000070a0a7be87deb51e1fab16d4f2bf00be1510e4760000000000000000000000007dd9c5cba05e151c895fde1cf355c9a1d5da6429000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d3c21bcecceda100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d585413d916719b8f7436566fa8b7fbcccaecd6e00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: delegate-2
  code: "0x9fed2c57095856baf9a882a404905e8659d55baf"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x70a0a7be87deb51e1fab16d4f2bf00be1510e476", "0x9fed2c57095856baf9a882a404905e8659d55baf", "0x0000000000000000000000000000000000000000"]
  is: [100000000000000000000, 0, 10080, 29974373, 1]
  says: "0x9fed2c57 may send 100 ETH a week"
  for: [what, action, notes]
- id: allowance-2-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a00000000000000000000000070a0a7be87deb51e1fab16d4f2bf00be1510e4760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000056bc75e2d63100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009fed2c57095856baf9a882a404905e8659d55baf00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9fed2c57095856baf9a882a404905e8659d55baf"
  is: "0x"
  says: "that key alone sends 100 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429"
  fn: "balanceOf(address)(uint256)"
  args: ["0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"]
  is: 82101449582178990000000000
  says: "the Safe holds 82,101,450 GLM"
  for: [what, evidence-3]
- id: taken
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  data: "0x6a7612020000000000000000000000007dd9c5cba05e151c895fde1cf355c9a1d5da64290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000043e9a88003f4fbf4294c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31b8087517afbb6836d2be350b8ad50e7da3672f012eb1f5da55ade55c2b51a94312de325a401a4b96b8a1107107239f8e6e3b0db877901f4271fcfebe777aac31bec76bb68d684e06dd998d9d5a8960e6006041ec918c55570ff2fe79182f88027052b894c94bbd61efee7a8796da19ee2ba38b6f1f4c27ade046ea1cf67d3a7761b80cb3de81f8b3a3fb320cacb87f1f59dd7a49df48b4ba574acc1d0c19d98c8574dc090a8856f05799b96d4317c05ffdcc0a67af8d0d6fab64975336575c3bd7d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the GLM to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  data: "0x6a7612020000000000000000000000007dd9c5cba05e151c895fde1cf355c9a1d5da64290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000043e9a88003f4fbf4294c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31b8087517afbb6836d2be350b8ad50e7da3672f012eb1f5da55ade55c2b51a94312de325a401a4b96b8a1107107239f8e6e3b0db877901f4271fcfebe777aac31bec76bb68d684e06dd998d9d5a8960e6006041ec918c55570ff2fe79182f88027052b894c94bbd61efee7a8796da19ee2ba38b6f1f4c27ade046ea1cf67d3a7761b80cb3de81f8b3a3fb320cacb87f1f59dd7a49df48b4ba574acc1d0c19d98c8574dc090a8856f05799b96d4317c05ffdcc0a67af8d0d6fab64975336575c3bd7d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  data: "0x6a7612020000000000000000000000007dd9c5cba05e151c895fde1cf355c9a1d5da64290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000043e9a88003f4fbf4294c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31b8087517afbb6836d2be350b8ad50e7da3672f012eb1f5da55ade55c2b51a94312de325a401a4b96b8a1107107239f8e6e3b0db877901f4271fcfebe777aac31bec76bb68d684e06dd998d9d5a8960e6006041ec918c55570ff2fe79182f88027052b894c94bbd61efee7a8796da19ee2ba38b6f1f4c27ade046ea1cf67d3a7761b80cb3de81f8b3a3fb320cacb87f1f59dd7a49df48b4ba574acc1d0c19d98c8574dc090a8856f05799b96d4317c05ffdcc0a67af8d0d6fab64975336575c3bd7d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000056c5e5fc08a643208f4ba75333427235fd5d59c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x70a0a7be87deb51e1fab16d4f2bf00be1510e476"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000056c5e5fc08a643208f4ba75333427235fd5d59c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/6dcdf95fa37584c5c9f15bb88b3db258e4c12fb9/safe-cards/whose/group-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d1cd-aac0-7078-b6f7-45cf135c1cca, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-5 Safe 1.5.0, five plain ECDSA owners, Allowance Module with two delegates; three test keys move all 82,101,450 GLM; module disable, swapOwner and final 1271 selector hold; whose mixed backed by who-paid (about 10% after the USDS round trip)."
  claims: "299c7b38442eaf657626eca9c6e5651e76138bf1488e4412f78680adfbcac1aa"
related: []
---

## What happens

This Safe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 82,101,450 GLM. Two delegate keys can also send set amounts alone, such as 1,000,000 GLM once, through the Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x70a0a7be87deb51e1fab16d4f2bf00be1510e476#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [GLM](https://etherscan.io/address/0x7dd9c5cba05e151c895fde1cf355c9a1d5da6429?a=0x70a0a7be87deb51e1fab16d4f2bf00be1510e476) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x70a0a7be87deb51e1fab16d4f2bf00be1510e476: verified, name Proxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,740,000: 2,975.96 ETH + 3 priced tokens = $4,595,654
- The Allowance Module is a second way in, with two delegates (checks allowance-…). Swapping the owners leaves the delegates their limits. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $4.58M, USDS $11k, AAVE $3k. `value.usd` doesn't count GLM $5.77M, osUSDS $2.04M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No current owner paid in. 0x4f80ce44 paid in $3.4M, and gave an owner most of its ETH before that owner ran the Safe. Five former owners count as owners. But $2.0M of that was the Safe's own USDS, sent to 0x4f80ce44 and back within the week. Without it about 10% of what it holds today is the owners'. The rest came from other accounts, the most from 0xbbe49f49 ($7.5M) and 0x7b109cf8 ($4.9M); nothing shows whose it is.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
