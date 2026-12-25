---
id: bridge-220fa1bd-fixed-signer
format: 2
title: Bridge claims fail if the fixed federation key's account takes real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the key's account takes real code; users cannot make it vouch and nothing here replaces
  the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb75980d5a06416a86e73a023ee856be90f778659'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have the federation key's holder keep its account free of real code; a new key needs a new bridge deployment.
evidence_level: source
checks:
- id: claim
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  lines:
  - 166
  - 169
  has: function claimToken( ClaimTokenData calldata claimData, bytes memory signature ) external returns (bool)
    {
  says: any account can call claimToken; it has no caller gate
  for:
  - evidence-1
  - justification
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
  - justification
  - what
- id: rec
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  line: 245
  has: return signer == ecrecover(hash, v, r, s);
  says: the signature counts only when ecrecover returns the federation address; no other check is tried
  for:
  - evidence-1
  - justification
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
  - whose
- id: sender
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  line: 220
  has: string memory user_bridge = StringsUtil.addressToString(msg.sender);
  says: the signed claim names the account that calls claimToken
  for:
  - what
- id: fixed
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  line: 95
  has: address public immutable federationAddress;
  says: the federation address is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  file: contracts/Bridge.sol
  lines:
  - 124
  - 134
  has: federationAddress = federationAddress_;
  says: the federation address is written in the constructor
  for:
  - action
  - justification
  - what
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
- id: key
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: federationAddress()(address)
  is: '0xfede7509faf888104c835092ff23ca85deda8e97'
  says: the federation key at the block
  for:
  - action
- id: keycode
  code: '0xfede7509faf888104c835092ff23ca85deda8e97'
  is: empty
  says: the federation key has no code at the block
  for:
  - action
- id: token
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: token()(address)
  is: '0x28a98d4626e41cbf3c25d6ed3f5e7f45f046d422'
  says: the bridged token is BOSS at 0x28a98d46
  for:
  - what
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
- id: move
  call: '0x28a98d4626e41cbf3c25d6ed3f5e7f45f046d422'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x5c49e953241910320c3f26262a84e970b1ee23a6'
  - '2558560000000000000000'
  from: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  is: true
  says: the token still lets the bridge send its full balance at the block
  for:
  - what
- id: noproxy
  selector: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgrade function in the code
  for:
  - action
  - justification
- id: claimtx
  tx: '0x408fcf49e398b63fe2f4a2f827666e37a583cc1e164637edb8e03d85f8165796'
  to: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  ok: true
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
  - whose
- id: claimsig
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: verifySignature(bytes32,address,bytes)(bool)
  args:
  - '0x2aece98e84f89a5a7e3b3d63b754a1e03882e0070517086414cbaca11b512763'
  - '0xfede7509faf888104c835092ff23ca85deda8e97'
  - '0xdbe738896a56add38817f2a195e939712b83119f364c3b94a1f5975c538c637b31e92bbf48bd72870e8e6e2ae6c3e6d2bddd1c0e60e0d7cc3d7d9f9dd7a54e661b'
  is: true
  says: the signature in that claim recovers to the federation key
  for:
  - evidence-2
- id: empty
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: verifySignature(bytes32,address,bytes)(bool)
  args:
  - '0x2aece98e84f89a5a7e3b3d63b754a1e03882e0070517086414cbaca11b512763'
  - '0xfede7509faf888104c835092ff23ca85deda8e97'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: false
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
- id: deposits
  logs: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  topic: '0xd633fac417256f0d8dda8fd1aaf94fda56fc40da70683f4a504a4e7bb9dc22bb'
  from: 20884668
  to: 20884668
  has: '0x78b495ffc43e1b61e501935356fb957c1fa9aac2'
  says: a deposit by 0x78b495ff, a different account from the owner
  for:
  - whose
- id: owner
  call: '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  fn: owner()(address)
  is: '0xb75980d5a06416a86e73a023ee856be90f778659'
  says: the owner at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4'
  is: '0'
  says: the bridge holds no ETH
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a rejected account recovers only when its own code vouched in that transaction
  for:
  - justification
  - what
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
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-220fa1bd, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Bridge: BOSS claims need a signature of an immutable federation key, and users submit it. PQ-17
    INFORMATIONAL, funds-locked, unfixed third-party (owner''s 2026-12-19 ruling): claims are the only way out for
    the BOSS held. The path is open; the last claim found is from November 2024. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Bridge: BOSS claims need a signature of an immutable federation key, and users submit it. PQ-17 INFORMATIONAL, funds-locked, unfixed third-party"
  claims: "52d15bfdea0e2299fe10570d8e303a9fd5548cb47e049ea04018cb54102448a5"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "b5958210c5a70aaf59bbd9d24b2e8e78437a2eb571d5727acc6dd7b4d71ca4c4"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and header facts re-ran ok, no other card covers this issue; the owner's function sends ETH only and no function replaces the federation key: CRITICAL by R3/R4."
  claims: "b5958210c5a70aaf59bbd9d24b2e8e78437a2eb571d5727acc6dd7b4d71ca4c4"
related: []
---

## What happens

This bridge pays BOSS tokens to users who submit a claim signed by one federation key, fixed at deployment. If the key's account takes real code, claims fail: users cannot make it vouch. The 2,558.56 BOSS held here leave only by such claims. An EIP-7702 delegation keeps working.

## Evidence

- [claimToken](https://etherscan.io/address/0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4#code) pays its caller only when ecrecover returns the immutable federation address.
- [A claim](https://etherscan.io/tx/0x408fcf49e398b63fe2f4a2f827666e37a583cc1e164637edb8e03d85f8165796) by another account in November 2024 was paid on the federation key's signature.

## Reviewer notes

### Mechanism

claimToken (lines 166-208) has no caller gate. It hashes the claim fields with msg.sender and the chain id (210-236), refuses a used signature or a claimed hash, and requires verifySignature (238-246): a raw ecrecover result equal to the immutable federationAddress (line 95, written in the constructor, line 131). Then it sends the signed amount of the token to msg.sender (203). An empty recovery is the zero address, which never equals the key (the constructor refuses zero). Nothing writes the key later and the contract is not a proxy. The owner's withdrawEther (259-264) sends ETH only. depositToken (143-164) needs no signature, so deposits still go in when claims fail. The path is live at the block: no pause, window or cap, and a claim with a bad signature is refused at the signature check. The claim is sent by the user it names, so the key's code does not run there by itself; warming the key changes the price, not the refusal. Use: the BOSS balance reads the same after the claim in block 21,225,571 (2024-11-20) and at the block. That claim names chain id 17000 (Holesky, a testnet) as its source; whether the key's holder still signs claims is not known.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: verifySignature calls ecrecover alone (line 245).
- Ruled out: a replacement for the key: it is immutable, with no setter and no upgrade path.
- Ruled out: another exit for the BOSS: token.transfer at line 203 is the one outgoing token call, and there is no approve. The owner function sends ETH only.
- Ruled out: a signature checked again after someone relied on it: the claim's signature is checked once, in the call that pays. The contract does not show what the user did on the other chain before the key signed.
- Ruled out: a fixed gas amount: ecrecover is called without a gas limit of its own.
- Ruled out: other tokens: none was listed; the card speaks of BOSS only. Any other token sent here has no way out, with or without the change.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
