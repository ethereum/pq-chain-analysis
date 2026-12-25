---
id: bridge-220fa1bd-signer-key
format: 2
title: BOSS bridge pays claims on one fixed ECDSA key
status: confirmed
severity: CRITICAL
justification: One forged federation key claims the BOSS held; nobody can change the key, and its own payout isn't a fix.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  name: Bridge
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: '0xb75980d5a06416a86e73a023ee856be90f778659'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the federation key sign the whole BOSS balance over to a bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: claim
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  lines:
  - 166
  - 169
  has: function claimToken( ClaimTokenData calldata claimData, bytes memory signature ) external returns (bool) {
  says: claimToken checks no caller; the code checks only the claim and its signature
  for:
  - evidence-1
  - what
- id: gate
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  lines:
  - 188
  - 191
  has: verifySignature(transaction, federationAddress, signature), "Invalid signature"
  says: a claim must carry a valid signature of federationAddress
  for:
  - evidence-1
  - what
- id: rec
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  line: 245
  has: return signer == ecrecover(hash, v, r, s);
  says: the signature counts only when ecrecover returns the federation address; no other check is tried
  for:
  - evidence-1
  - what
- id: pay
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  lines:
  - 202
  - 205
  has: token.transfer(msg.sender, amountToTransfer)
  says: a passed claim sends the tokens to the caller
  for:
  - evidence-1
  - what
  - justification
  - action
- id: claimtx
  tx: '0x408fcf49e398b63fe2f4a2f827666e37a583cc1e164637edb8e03d85f8165796'
  to: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  ok: 'true'
  says: a user account called the bridge and the call succeeded
  for:
  - evidence-2
- id: claimlog
  logs: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  topic: '0x471c4199d745e0ca8fe7860fc8cf1199b25d36a5fe95ea368226556fbc4d49ac'
  from: 21225571
  to: 21225571
  has: '0x5c49e953241910320c3f26262a84e970b1ee23a6'
  says: that call paid a claim to 0x5c49e953, an account that is not the federation key
  for:
  - evidence-2
- id: claimsig
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: verifySignature(bytes32,address,bytes)(bool)
  args:
  - '0x2aece98e84f89a5a7e3b3d63b754a1e03882e0070517086414cbaca11b512763'
  - '0xfede7509faf888104c835092ff23ca85deda8e97'
  - '0xdbe738896a56add38817f2a195e939712b83119f364c3b94a1f5975c538c637b31e92bbf48bd72870e8e6e2ae6c3e6d2bddd1c0e60e0d7cc3d7d9f9dd7a54e661b'
  is: 'true'
  says: the signature in that claim recovers to the federation key
  for:
  - evidence-2
- id: key
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: federationAddress()(address)
  is: '0xfede7509faf888104c835092ff23ca85deda8e97'
  says: the federation key at the block
  for:
  - what
- id: fixed
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  line: 95
  has: address public immutable federationAddress;
  says: the federation address is immutable
  for:
  - justification
  - action
- id: set
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  lines:
  - 124
  - 134
  has: federationAddress = federationAddress_;
  says: the federation address is written in the constructor
  for:
  - justification
  - action
- id: owner-now
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: owner()(address)
  is: '0xb75980d5a06416a86e73a023ee856be90f778659'
  says: the owner at the block, one account
  for:
  - justification
  - notes
- id: sender
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  line: 220
  has: string memory user_bridge = StringsUtil.addressToString(msg.sender);
  says: the signed claim names the account that calls claimToken, so the key can sign for a chosen caller
  for:
  - what
  - justification
  - action
- id: ethonly
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  lines:
  - 259
  - 264
  has: recipient.transfer(amount);
  says: the owner function moves ETH only, not tokens
  for:
  - what
  - justification
- id: deposit
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  lines:
  - 143
  - 164
  has: token.transferFrom(msg.sender, address(this), amount)
  says: depositToken takes tokens from its caller and asks for no signature
  for:
  - whose
- id: keycode
  code: '0xfede7509faf888104c835092ff23ca85deda8e97'
  is: empty
  says: the federation key has no code at the block
  for:
  - action
  - justification
- id: keynonce
  nonce: '0xfede7509faf888104c835092ff23ca85deda8e97'
  is: 0
  says: the federation key has never sent a transaction
  for:
  - notes
- id: token
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: token()(address)
  is: '0x28a98d4626e41cbf3c25d6ed3f5e7f45f046d422'
  says: the bridged token is BOSS at 0x28a98d46
  for:
  - what
  - evidence-3
- id: symbol
  call: '0x28a98d4626e41cbf3c25d6ed3f5e7f45f046d422'
  fn: symbol()(string)
  is: BOSS
  says: the token calls itself BOSS
  for:
  - what
- id: bal
  call: '0x28a98d4626e41cbf3c25d6ed3f5e7f45f046d422'
  fn: balanceOf(address)(uint256)
  args:
  - '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  is: '2558560000000000000000'
  says: the bridge holds 2,558.56 BOSS
  for:
  - what
  - evidence-3
- id: move
  call: '0x28a98d4626e41cbf3c25d6ed3f5e7f45f046d422'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x5c49e953241910320c3f26262a84e970b1ee23a6'
  - '2558560000000000000000'
  from: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  is: 'true'
  says: the token still lets the bridge send its full balance at the block
  for:
  - what
  - evidence-3
- id: empty
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: verifySignature(bytes32,address,bytes)(bool)
  args:
  - '0x2aece98e84f89a5a7e3b3d63b754a1e03882e0070517086414cbaca11b512763'
  - '0xfede7509faf888104c835092ff23ca85deda8e97'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 'false'
  says: a signature that recovers to nothing does not count as the federation key
  for:
  - what
- id: live
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  data: '0x31bb9c1b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000000053137303030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a30786135343933636164366539386465353061353130393936316636396563623663363464636337343800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a307832386139386434363236653431636266336332356436656433663565376634356630343664343232000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004626f7373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002313800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000013100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5c49e953241910320c3f26262a84e970b1ee23a6'
  reverts_with: Invalid signature
  says: 'at the block a new claim is refused only at the signature check: no pause comes first'
  for:
  - notes
  - what
- id: deposits
  logs: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  topic: '0xd633fac417256f0d8dda8fd1aaf94fda56fc40da70683f4a504a4e7bb9dc22bb'
  from: 20884668
  to: 20884668
  has: '0x78b495ffc43e1b61e501935356fb957c1fa9aac2'
  says: a deposit by 0x78b495ff, a different account from the owner
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  is: '0'
  says: the bridge holds no ETH
  for:
  - notes
- id: balthen
  call: '0x28a98d4626e41cbf3c25d6ed3f5e7f45f046d422'
  fn: balanceOf(address)(uint256)
  args:
  - '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  at: 21225571
  is: '2558560000000000000000'
  says: the bridge held the same 2,558.56 BOSS right after the claim of November 2024
  for:
  - notes
- id: impl-slot
  storage: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - justification
  - action
- id: admin-slot
  storage: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - justification
  - action
- id: noupgrade
  selector: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: upgradeTo(address)
  absent: 'true'
  says: the code has no upgradeTo selector
  for:
  - justification
  - action
- id: noupgrade2
  selector: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: upgradeToAndCall(address,bytes)
  absent: 'true'
  says: the code has no upgradeToAndCall selector
  for:
  - justification
  - action
- id: amount
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  line: 194
  has: uint256 amountToTransfer = StringsUtil.stringToUint(claimData.amount);
  says: the claim pays the amount named in the signed claim fields, with no cap
  for:
  - what
  - justification
  - action
  - notes
- id: whole
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  data: '0x31bb9c1b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000000053137303030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a30786135343933636164366539386465353061353130393936316636396563623663363464636337343800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a307832386139386434363236653431636266336332356436656433663565376634356630343664343232000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004626f7373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002313800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000163235353835363030303030303030303030303030303000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: a claim for the whole 2,558.56 BOSS from a fresh account stops only at the signature check
  for:
  - what
  - justification
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Checks hold: one immutable federation key; claimToken pays on its ecrecover signature; owner moves ETH only; 2,558.56 BOSS held; last claim November 2024.'
  claims: 4024cc4fded4ca18dbe2452dda81590a997f62100227279ce47a9c68d967d7b1
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: the fixed federation key can sign a claim for the whole 2,558.56 BOSS to a chosen caller; a whole-balance claim stops only at the signature; rated MEDIUM."
  claims: "9d905790e8c2309c574cbd5fb479e7a5426dc2773ebe60e47dec1ed79195a0e3"
- who: "skylenet:T-01a2aca1-578f-77c1-9bc8-b12b279626e9, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimToken pays on ecrecover of the immutable federation key (lines 95, 245); no proxy or upgrade; owner moves ETH only; 2,558.56 BOSS held; checks re-run ok"
  claims: "242cd65424e51ce6a3f420f5fc6a984c5bfddd99304bd4f118b4c619eb05229f"
- who: "skylenet:T-01a2acd2-5a17-7158-8b52-a99a52c26cc1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block 26,700,000: claimToken pays on the immutable federation key's ecrecover; no proxy or setter; owner moves ETH only; CRITICAL under R1/R2."
  claims: "242cd65424e51ce6a3f420f5fc6a984c5bfddd99304bd4f118b4c619eb05229f"
related:
- bridge-220fa1bd-fixed-signer
---

## What happens

This bridge pays BOSS tokens to the account that brings a claim signed by one federation key, fixed at deployment. The key can sign a claim for the whole 2,558.56 BOSS balance to a chosen caller address and move it to a new bridge. A quantum attacker who derives the key can claim them.

## Evidence

- [claimToken](https://etherscan.io/address/0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4#code) pays its caller on the fixed key's signature; the key can sign the whole balance for a chosen caller.
- [A claim](https://etherscan.io/tx/0x408fcf49e398b63fe2f4a2f827666e37a583cc1e164637edb8e03d85f8165796) by another account in November 2024 was paid on the federation key's signature.
- The bridge holds [2,558.56 BOSS](https://etherscan.io/address/0x28a98d4626e41cbf3c25d6ed3f5e7f45f046d422) at the block; its owner function moves only ETH.

## Reviewer notes

### Mechanism

claimToken (lines 166-208) does not check msg.sender. It hashes the claim fields with msg.sender and the chain id (210-236), refuses a used signature or a claimed hash, and requires verifySignature (238-246): a raw ecrecover result equal to the immutable federationAddress (line 95, written in the constructor, line 131). Then it sends the signed amount of the token to msg.sender (203). An empty recovery is the zero address, which never equals the key (the constructor refuses zero). Nothing writes the key later and the contract is not a proxy. The owner's withdrawEther (259-264) sends ETH only. depositToken (143-164) needs no signature, so deposits still go in when claims fail. The claim pays the amount named in the signed claim fields with no cap (line 199) to msg.sender (line 203); the hash includes msg.sender (line 220), so the federation key can sign a claim for any chosen caller address. A claim for the whole 2,558.56 BOSS from a fresh account reaches only the signature check and reverts Invalid signature with a dummy signature. The bridge holds 2,558.56 BOSS at the block. The claim is sent by the user it names, so the key's code does not run there by itself; a forger sends from its own account and names itself, and users lose the BOSS held. That claim names chain id 17000 (Holesky, a testnet) as its source; whether the key's holder still signs claims is not known. Rated CRITICAL (R1/R2, the owner, 2026-12-25): nobody who administers it can change the check. The federation key could sign the whole balance to a new bridge, but the forgeable signer paying out the pool isn't a fix.

### Checks

- eth_getCode at block 26,700,000: 4,894 bytes
- EIP-1967 implementation and admin slots zero; no upgradeTo or upgradeToAndCall selector; not a proxy
- owner() at block 26,700,000: 0xb75980d5a06416a86e73a023ee856be90f778659
- Sourcify for 0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0; holds 2,558.56 BOSS
- federation key 0xfede7509faf888104c835092ff23ca85deda8e97 has no code and nonce 0
- Ruled out: another exit for the BOSS: token.transfer at line 203 is the one outgoing token call; the owner function sends ETH only.
- The claim pays the signed amount with no cap; a claim for the whole 2,558.56 BOSS from a fresh account reverts only at the signature check.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.
- 2026-12-25: re-rated CRITICAL to MEDIUM (step 3, the lead's ruling on live signers on #5187): the federation key can sign a claim for the whole balance to any address; the code itself cannot change.
- 2026-12-25: re-rated MEDIUM to CRITICAL (R1/R2, the owner, 2026-12-25): the signers paying out the pool is not a fix.
